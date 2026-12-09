<?php

namespace App\Support;

class WhatsAppContacts
{
    /**
     * Read the current single-number setting as well as the labeled multiline format.
     *
     * @return array<int, array{label: string, number: string}>
     */
    public static function parse(mixed $value): array
    {
        if (! is_string($value) || trim($value) === '') {
            return [];
        }

        $value = trim($value);
        preg_match_all(
            '/Admin\s*(\d+)\s*(?:\||=|:)\s*(.+?)(?=\s+Admin\s*\d+\s*(?:\||=|:)|$)/iu',
            $value,
            $matches,
            PREG_SET_ORDER,
        );

        if ($matches !== []) {
            return array_values(array_map(static fn (array $match): array => [
                'label' => 'Admin '.(int) $match[1],
                'number' => trim($match[2], " \t\n\r\0\x0B()"),
            ], $matches));
        }

        $lines = preg_split('/\R+/u', $value, -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $contacts = [];
        foreach ($lines as $index => $line) {
            $parts = explode('|', trim($line), 2);
            if (count($parts) === 2) {
                $contacts[] = ['label' => trim($parts[0]) ?: 'Admin '.($index + 1), 'number' => trim($parts[1])];
            } else {
                $contacts[] = ['label' => 'Admin '.($index + 1), 'number' => trim($line)];
            }
        }

        return $contacts;
    }

    public static function internationalNumber(string $number): ?string
    {
        $digits = preg_replace('/\D+/', '', $number) ?? '';
        if (str_starts_with($digits, '0')) {
            $digits = '62'.substr($digits, 1);
        } elseif (str_starts_with($digits, '8')) {
            $digits = '62'.$digits;
        }

        return preg_match('/^62[0-9]{8,13}$/', $digits) === 1 ? $digits : null;
    }
}
