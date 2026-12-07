<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration {
    public function up(): void
    {
        $categoryExists = DB::table('categories')
            ->where('slug', 'ekstrakurikuler')
            ->orWhere('name', 'Ekstrakurikuler')
            ->exists();

        if (! $categoryExists) {
            DB::table('categories')->insert([
                'name' => 'Ekstrakurikuler',
                'slug' => 'ekstrakurikuler',
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
    }

    public function down(): void
    {
        // Keep the category because articles may already use it.
    }
};
