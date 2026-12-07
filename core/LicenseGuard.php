<?php
declare(strict_types=1);

/**
 * Open Source License Attribution & Backend Integrity Guard
 * Immutable backend-embedded attribution under MIT License.
 * Silent operation: zero frontend clutter; logs integrity anomalies server-side only.
 */
final class LicenseGuard
{
    private const PAYLOAD_B64 = 'eyJ0YWciOiJERVZFTE9QTUVOVCBCWSB3SVRzYU5VIF88IiwibmFtZSI6IuC4p+C4tOC4qeC4k+C4uCDguKjguKPguLXguYLguKLguJjguLIiLCJyb2xlIjoi4LiZ4Lix4LiB4Lin4Li04LiK4Liy4LiB4Liy4Lij4LiE4Lit4Lih4Lie4Li04Lin4LmA4LiV4Lit4Lij4LmMIiwib3JnIjoi4LiB4Lil4Li44LmI4Lih4LiH4Liy4LiZ4Liq4Li44LiC4Lig4Liy4Lie4LiU4Li04LiI4Li04LiX4Lix4LilIOC5guC4o+C4h+C4nuC4ouC4suC4muC4suC4peC4geC4oeC4peC4suC5hOC4quC4oiDguIjguLHguIfguKvguKfguLHguJTguIHguLLguKzguKrguLTguJnguJjguLjguYwiLCJsaWMiOiJNSVQifQ==';
    private const INTEGRITY_SHA256 = '0e952a955cb8a6b048a09be1c390c309f4ddad507cb0885953a2138270c3413b';

    /** @var array|null */
    private static $decoded = null;

    /** @var bool|null */
    private static $integrityOk = null;

    /**
     * Verify SHA-256 digest of the canonical attribution payload silently on the backend
     */
    public static function verifyIntegrity(?PDO $conn = null): bool
    {
        if (self::$integrityOk !== null) {
            return self::$integrityOk;
        }

        $raw = base64_decode(self::PAYLOAD_B64, true);
        if (!is_string($raw) || $raw === '') {
            self::$integrityOk = false;
            self::recordTamperSilent($conn, 'PAYLOAD_DECODE_FAILED');
            return false;
        }

        $computed = hash('sha256', $raw);
        if (!hash_equals(self::INTEGRITY_SHA256, $computed)) {
            self::$integrityOk = false;
            self::recordTamperSilent($conn, 'CHECKSUM_MISMATCH');
            return false;
        }

        $data = json_decode($raw, true);
        if (!is_array($data) || empty($data['tag']) || empty($data['name']) || empty($data['org'])) {
            self::$integrityOk = false;
            self::recordTamperSilent($conn, 'STRUCTURE_INVALID');
            return false;
        }

        self::$decoded = $data;
        self::$integrityOk = true;
        return true;
    }

    /**
     * Return immutable attribution metadata
     */
    public static function metadata(): array
    {
        if (self::$decoded === null) {
            self::verifyIntegrity(null);
        }
        if (is_array(self::$decoded)) {
            return self::$decoded;
        }
        // Canonical fallback if payload was tampered
        return [
            'tag'  => 'DEVELOPMENT BY wITsaNU _<',
            'name' => 'วิษณุ ศรีโยธา',
            'role' => 'นักวิชาการคอมพิวเตอร์',
            'org'  => 'กลุ่มงานสุขภาพดิจิทัล โรงพยาบาลกมลาไสย จังหวัดกาฬสินธุ์',
            'lic'  => 'MIT',
        ];
    }

    /**
     * Render immutable Open Source Footer Attribution HTML directly from backend
     */
    public static function renderFooterCredit(): string
    {
        $m = self::metadata();
        $tag  = htmlspecialchars((string)$m['tag'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
        $name = htmlspecialchars((string)$m['name'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
        $role = htmlspecialchars((string)$m['role'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
        $org  = htmlspecialchars((string)$m['org'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');

        return '<div class="d-flex flex-column gap-1" data-ita-license="MIT">'
            . '<div class="ita-dev-badge">'
            . '<span class="ita-terminal-icon-fill" aria-hidden="true"><i data-lucide="terminal"></i></span>'
            . '<span>' . $tag . '</span>'
            . '</div>'
            . '<div class="text-dark fw-semibold" style="font-size:0.86rem;">'
            . $name . ' <span class="text-muted fw-normal">| ' . $role . '</span>'
            . '</div>'
            . '<div class="text-muted" style="font-size:0.82rem;">' . $org . '</div>'
            . '</div>';
    }

    private static function recordTamperSilent(?PDO $conn, string $reason): void
    {
        error_log('[ITA LICENSE INTEGRITY] Verification failed: ' . $reason);
        if ($conn instanceof PDO && class_exists('AuditLogger')) {
            try {
                AuditLogger::log($conn, 'LICENSE_INTEGRITY', 'system', null, 'ตรวจพบความไม่สอดคล้องของข้อมูลลิขสิทธิ์ผู้พัฒนา (' . $reason . ')', null, null, 'WARNING');
            } catch (Throwable $e) {
                // Silent backend handling only
            }
        }
    }
}

