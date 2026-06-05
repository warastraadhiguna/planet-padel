<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            if (! Schema::hasColumn('users', 'google_id')) {
                $table->string('google_id', 45)->nullable()->after('id');
            }

            if (! Schema::hasColumn('users', 'email_verified_at')) {
                $table->timestamp('email_verified_at')->nullable()->after('email');
            }

            if (! Schema::hasColumn('users', 'username')) {
                $table->string('username')->nullable()->unique()->after('name');
            }

            if (! Schema::hasColumn('users', 'phone')) {
                $table->string('phone', 45)->nullable()->default('')->after('email');
            }

            if (! Schema::hasColumn('users', 'image_url')) {
                $table->string('image_url')->nullable()->after('phone');
            }

            if (! Schema::hasColumn('users', 'current_team_id')) {
                $table->foreignId('current_team_id')->nullable()->after('remember_token');
            }

            if (! Schema::hasColumn('users', 'profile_photo_path')) {
                $table->string('profile_photo_path', 2048)->nullable()->after('current_team_id');
            }

            if (! Schema::hasColumn('users', 'role')) {
                $table->string('role', 20)->default('user');
            }

            if (! Schema::hasColumn('users', 'is_active')) {
                $table->string('is_active', 1)->default('y');
            }
        });

        if (Schema::hasColumn('users', 'phone')) {
            DB::statement("ALTER TABLE `users` MODIFY `phone` varchar(45) NULL DEFAULT ''");
        }

        if (Schema::hasColumn('users', 'email')) {
            DB::statement('ALTER TABLE `users` MODIFY `email` varchar(255) NULL');
        }
    }

    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $columns = array_values(array_filter([
                Schema::hasColumn('users', 'google_id') ? 'google_id' : null,
                Schema::hasColumn('users', 'username') ? 'username' : null,
                Schema::hasColumn('users', 'phone') ? 'phone' : null,
                Schema::hasColumn('users', 'image_url') ? 'image_url' : null,
                Schema::hasColumn('users', 'role') ? 'role' : null,
                Schema::hasColumn('users', 'is_active') ? 'is_active' : null,
            ]));

            if ($columns !== []) {
                $table->dropColumn($columns);
            }
        });
    }
};
