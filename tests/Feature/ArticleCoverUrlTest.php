<?php

namespace Tests\Feature;

use App\Models\Article;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class ArticleCoverUrlTest extends TestCase
{
    public function test_missing_cover_file_uses_the_public_placeholder_instead_of_a_broken_image_url(): void
    {
        Storage::fake('public');
        $article = new Article(['cover_image' => 'media/missing-cover.png']);

        $this->assertNull($article->cover_url);
    }

    public function test_existing_cover_file_keeps_its_public_url(): void
    {
        Storage::fake('public');
        Storage::disk('public')->put('media/cover.png', 'test image');
        $article = new Article(['cover_image' => 'media/cover.png']);

        $this->assertSame(Storage::disk('public')->url('media/cover.png'), $article->cover_url);
    }
}
