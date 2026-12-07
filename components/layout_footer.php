<?php
declare(strict_types=1);

$basePath = $basePath ?? '';
$orgCfg   = isset($conn) ? AppConfig::all($conn) : AppConfig::defaults();
$orgFull  = isset($conn) ? AppConfig::orgFullTitle($conn) : 'หน่วยงาน';
require_once __DIR__ . '/smart_search_modal.php';
?>
  </div><!-- /.container-fluid -->
</main>

<footer class="ita-footer">
  <div class="container-fluid px-0">
    <div class="row align-items-center gy-3">
      <div class="col-12 col-lg-7">
        <?= LicenseGuard::renderFooterCredit() ?>
      </div>
      <div class="col-12 col-lg-5 text-lg-end">
        <div class="small text-muted">
          ระบบประเมินคุณธรรมและความโปร่งใสในการดำเนินงาน (ITA)
        </div>
        <div class="small text-muted mt-1">
          &copy; <?= e((string)((int)date('Y') + 543)) ?> <?= e($orgFull) ?>
        </div>
      </div>
    </div>
  </div>
</footer>

</div><!-- /.ita-main-area -->
</div><!-- /.ita-app-shell -->

<!-- Bootstrap v5.3.9 Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous" onerror="var s=document.createElement('script');s.src='<?= e($basePath) ?>assets/js/bootstrap.bundle.min.js';document.head.appendChild(s);"></script>

<!-- Lucide Icons (Latest) -->
<script src="https://cdn.jsdelivr.net/npm/lucide@latest/dist/umd/lucide.min.js"></script>

<!-- Chart.js v4.6.2 + DataLabels -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.6.2/dist/chart.umd.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.2.0/dist/chartjs-plugin-datalabels.min.js"></script>

<!-- SweetAlert2 v11.26.26 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.26.26/dist/sweetalert2.all.min.js"></script>

<!-- Tom Select v2.7.0 Complete -->
<script src="https://cdn.jsdelivr.net/npm/tom-select@2.7.0/dist/js/tom-select.complete.min.js"></script>

<!-- ITA Application Script -->
<script src="<?= e($basePath) ?>assets/js/ita-app.js?v=<?= e(ITA_APP_VERSION) ?>.3"></script>

<?php if (!empty($flashMsg)): ?>
<script>
  document.addEventListener('DOMContentLoaded', function () {
    if (window.ITAApp && typeof window.ITAApp.toast === 'function') {
      window.ITAApp.toast(<?= json_encode($flashMsg['type'], JSON_UNESCAPED_UNICODE) ?>, <?= json_encode($flashMsg['message'], JSON_UNESCAPED_UNICODE) ?>);
    }
  });
</script>
<?php endif; ?>

<?php if (!empty($extraScripts)): ?>
  <?= $extraScripts ?>
<?php endif; ?>
</body>
</html>
