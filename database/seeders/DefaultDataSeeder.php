<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use RuntimeException;

class DefaultDataSeeder extends Seeder
{
    private const TABLES = [
        'users',
        'categories',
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
        'categories',
        'users',
    ];

    public function run(): void
    {
        $path = database_path('seeders/data/default_seed.sql');

        if (! is_file($path)) {
            throw new RuntimeException("Default seed SQL file not found: {$path}");
        }

        DB::statement('SET FOREIGN_KEY_CHECKS=0');

        try {
            $this->truncateTables();
            $this->importInsertStatements($path);
        } finally {
            DB::statement('SET FOREIGN_KEY_CHECKS=1');
        }
    }

    private function truncateTables(): void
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
            throw new RuntimeException("Unable to open default seed SQL file: {$path}");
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
