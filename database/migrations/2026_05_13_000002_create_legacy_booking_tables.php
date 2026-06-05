<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        $this->createIfMissing('operational_days', function (Blueprint $table) {
            $table->tinyIncrements('id');
            $table->string('name', 20);
            $table->unsignedTinyInteger('index');
        });

        $this->createIfMissing('operational_times', function (Blueprint $table) {
            $table->tinyIncrements('id');
            $table->string('name', 11);
            $table->unsignedTinyInteger('index');
        });

        $this->createIfMissing('types', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->string('name', 45);
            $table->string('image_url');
            $table->unsignedTinyInteger('index');
            $table->timestamps();
        });

        $this->createIfMissing('benefits', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->string('name', 100);
            $table->text('note');
            $table->timestamps();
        });

        $this->createIfMissing('blog_categories', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->string('name', 100);
            $table->timestamps();
        });

        $this->createIfMissing('blogs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('blog_category_id')->constrained();
            $table->string('title');
            $table->text('summary');
            $table->longText('contain');
            $table->string('image_url');
            $table->string('is_published', 1);
            $table->timestamps();
        });

        $this->createIfMissing('bookings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->timestamps();
        });

        $this->createIfMissing('buildings', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('type_id')->constrained();
            $table->string('code', 10);
            $table->string('name', 100);
            $table->text('note');
            $table->text('address');
            $table->text('facilities');
            $table->text('operational_times');
            $table->string('google_location_url')->nullable();
            $table->string('phone', 100);
            $table->string('image_url');
            $table->string('star', 3);
            $table->string('is_bookable', 1);
            $table->string('is_active', 1);
            $table->timestamps();
        });

        $this->createIfMissing('companies', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->constrained();
            $table->string('name');
            $table->text('address');
            $table->string('city', 100);
            $table->string('phone', 45);
            $table->string('email');
            $table->string('tagline');
            $table->text('note')->nullable();
            $table->string('instagram')->nullable();
            $table->string('facebook')->nullable();
            $table->text('google_map')->nullable();
            $table->string('youtube')->nullable();
            $table->string('logo_url')->nullable();
            $table->string('icon_url');
            $table->string('banner_url')->nullable();
            $table->timestamps();
        });

        $this->createIfMissing('courts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('building_id')->constrained();
            $table->string('code', 10);
            $table->string('name', 100);
            $table->text('note');
            $table->text('price');
            $table->string('image_url');
            $table->string('is_active', 1);
            $table->timestamps();
        });

        $this->createIfMissing('legals', function (Blueprint $table) {
            $table->tinyIncrements('id');
            $table->foreignId('user_id')->constrained();
            $table->text('privacy_policy');
            $table->text('return_refund_policy');
            $table->text('terms_conditions');
            $table->dateTime('created_at');
            $table->dateTime('updated_at');
        });

        $this->createIfMissing('people', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->string('name');
            $table->text('address')->nullable();
            $table->string('phone', 45);
            $table->string('note', 45)->nullable();
            $table->string('image')->nullable();
            $table->string('is_active', 1);
            $table->timestamps();
        });

        $this->createIfMissing('questions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->string('question', 250);
            $table->text('answer');
            $table->unsignedTinyInteger('index');
            $table->string('is_published', 1)->default('y');
            $table->timestamps();
        });

        $this->createIfMissing('receipts', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('updated_user_id')->nullable()->constrained('users');
            $table->string('number', 25);
            $table->string('name');
            $table->string('email');
            $table->string('phone', 45);
            $table->text('note')->nullable();
            $table->float('discount')->default(0);
            $table->string('status', 1)->default('0')->comment('0=unpaid, 1=paid');
            $table->timestamps();
        });

        $this->createIfMissing('payments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('receipt_id')->constrained()->cascadeOnDelete();
            $table->foreignId('user_id')->constrained();
            $table->float('value');
            $table->dateTime('created_at');
            $table->dateTime('updated_at');
        });

        $this->createIfMissing('schedules', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('court_id')->constrained()->cascadeOnDelete();
            $table->unsignedTinyInteger('operational_day_id');
            $table->unsignedTinyInteger('operational_time_id');
            $table->float('price');
            $table->string('is_active', 1);
            $table->timestamps();

            $table->foreign('operational_day_id')->references('id')->on('operational_days');
            $table->foreign('operational_time_id')->references('id')->on('operational_times');
        });

        $this->createIfMissing('receipt_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('receipt_id')->constrained()->cascadeOnDelete();
            $table->foreignId('schedule_id')->constrained();
            $table->date('booking_date');
            $table->float('price');
            $table->timestamps();
        });

        $this->createIfMissing('temp_booking_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('schedule_id')->constrained();
            $table->date('booking_date');
            $table->boolean('is_booked')->default(false);
            $table->timestamps();
        });

        $this->createIfMissing('weekly_booking_details', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained();
            $table->foreignId('updated_user_id')->constrained('users');
            $table->foreignId('schedule_id')->constrained();
            $table->timestamps();
        });

        $this->seedOperationalDays();
        $this->seedOperationalTimes();
    }

    public function down(): void
    {
        Schema::disableForeignKeyConstraints();

        foreach ([
            'weekly_booking_details',
            'temp_booking_details',
            'receipt_details',
            'schedules',
            'payments',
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
        ] as $table) {
            Schema::dropIfExists($table);
        }

        Schema::enableForeignKeyConstraints();
    }

    private function createIfMissing(string $table, \Closure $callback): void
    {
        if (! Schema::hasTable($table)) {
            Schema::create($table, $callback);
        }
    }

    private function seedOperationalDays(): void
    {
        foreach ([
            ['id' => 1, 'name' => 'Senin', 'index' => 1],
            ['id' => 2, 'name' => 'Selasa', 'index' => 2],
            ['id' => 3, 'name' => 'Rabu', 'index' => 3],
            ['id' => 4, 'name' => 'Kamis', 'index' => 4],
            ['id' => 5, 'name' => 'Jumat', 'index' => 5],
            ['id' => 6, 'name' => 'Sabtu', 'index' => 6],
            ['id' => 7, 'name' => 'Minggu', 'index' => 7],
        ] as $day) {
            DB::table('operational_days')->updateOrInsert(['id' => $day['id']], $day);
        }
    }

    private function seedOperationalTimes(): void
    {
        foreach (range(0, 23) as $hour) {
            $time = [
                'id' => $hour + 1,
                'name' => sprintf('%02d:00-%02d:00', $hour, ($hour + 1) % 24),
                'index' => $hour + 1,
            ];

            DB::table('operational_times')->updateOrInsert(['id' => $time['id']], $time);
        }
    }
};
