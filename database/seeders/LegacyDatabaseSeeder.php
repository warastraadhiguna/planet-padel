<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use RuntimeException;

class LegacyDatabaseSeeder extends Seeder
{
    /**
     * Tables that are safe to restore from the old phpMyAdmin dump.
     */
    private const TABLES = [
        'users',
        'operational_days',
        'operational_times',
        'types',
        'benefits',
        'blog_categories',
        'blogs',
        'bookings',
        'buildings',
        'companies',
        'courts',
        'legals',
        'people',
        'questions',
        'receipts',
        'payments',
        'schedules',
        'receipt_details',
        'temp_booking_details',
        'weekly_booking_details',
    ];

    /**
     * Tables with many rows are imported after their parent tables.
     */
    private const TRUNCATE_ORDER = [
        'weekly_booking_details',
        'temp_booking_details',
        'receipt_details',
        'payments',
        'schedules',
        'receipts',
        'questions',
        'people',
        'legals',
        'courts',
        'companies',
        'buildings',
        'bookings',
        'blogs',
        'blog_categories',
        'benefits',
        'types',
        'operational_times',
        'operational_days',
        'users',
    ];

    public function run(): void
    {
        $path = env('LEGACY_SQL_PATH', dirname(base_path(), 2).DIRECTORY_SEPARATOR.'lapangan 13 mei 2026.sql');

        if (! is_file($path)) {
            throw new RuntimeException("Legacy SQL file not found: {$path}");
        }

        DB::statement('SET FOREIGN_KEY_CHECKS=0');

        try {
            $this->prepareLegacySchema();

            if (filter_var(env('LEGACY_SEED_TRUNCATE', true), FILTER_VALIDATE_BOOL)) {
                $this->truncateLegacyTables();
            }

            $this->importInsertStatements($path);
        } finally {
            DB::statement('SET FOREIGN_KEY_CHECKS=1');
        }
    }

    private function prepareLegacySchema(): void
    {
        if (! Schema::hasTable('users')) {
            return;
        }

        if (Schema::hasColumn('users', 'phone')) {
            DB::statement("ALTER TABLE `users` MODIFY `phone` varchar(45) NULL DEFAULT ''");
        }

        if (Schema::hasColumn('users', 'email')) {
            DB::statement('ALTER TABLE `users` MODIFY `email` varchar(255) NULL');
        }
    }

    private function truncateLegacyTables(): void
    {
        foreach (self::TRUNCATE_ORDER as $table) {
            if (Schema::hasTable($table)) {
                DB::table($table)->truncate();
            }
        }
    }

    private function importInsertStatements(string $path): void
    {
        $handle = fopen($path, 'rb');

        if ($handle === false) {
            throw new RuntimeException("Unable to open legacy SQL file: {$path}");
        }

        $statement = '';
        $currentTable = null;

        while (($line = fgets($handle)) !== false) {
            if ($statement === '') {
                if (! preg_match('/^INSERT INTO `([^`]+)` /', $line, $matches)) {
                    continue;
                }

                $currentTable = $matches[1];

                if (! in_array($currentTable, self::TABLES, true)) {
                    $currentTable = null;
                    continue;
                }
            }

            $statement .= $line;

            if (str_ends_with(rtrim($line), ';')) {
                DB::unprepared($this->normalizeStatement($statement));

                $statement = '';
                $currentTable = null;
            }
        }

        fclose($handle);

        if ($statement !== '' && $currentTable !== null) {
            DB::unprepared($this->normalizeStatement($statement));
        }
    }

    private function normalizeStatement(string $statement): string
    {
        return str_replace([
            "'0000-00-00 00:00:00'",
            "'0000-00-00'",
        ], 'NULL', $statement);
    }
}
