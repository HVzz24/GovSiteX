<?php 
        $iden = $this->model_utama->view_where('identitas',array('id_identitas' => 1))->row_array();
        $alamat = $this->model_utama->view_where('mod_alamat',array('id_alamat' => 1))->row_array();
?>

<style>
/* Footer — compact modern look */
.site-footer{ background: linear-gradient(180deg,#0f1724 0%, #111827 100%); color:#d1d5db; padding:48px 0 18px; }
.site-footer a{ color: #e6eef8; text-decoration:none; }
.footer-card{ background: rgba(255,255,255,0.03); border-radius:8px; padding:18px; margin-bottom:18px; }
.footer-card h5{ color:#fff; font-weight:700; margin-bottom:12px; }
.footer-map{ border-radius:6px; overflow:hidden; box-shadow: 0 6px 20px rgba(2,6,23,0.5); border:0; }
.contact-line{ display:block; margin:6px 0; color:#cbd5e1; }
.social-icons{ padding:0; list-style:none; margin:12px 0 0; display:flex; gap:8px; }
.social-icons li a{ display:inline-flex; align-items:center; justify-content:center; width:36px; height:36px; border-radius:6px; color:#fff; background:rgba(255,255,255,0.06); }
.social-icons li a:hover{ transform:translateY(-3px); box-shadow:0 8px 20px rgba(2,6,23,0.5); }
.footer-bottom{ border-top:1px solid rgba(255,255,255,0.03); padding:14px 0; margin-top:20px; color:#9ca3af; }
@media(max-width:767px){ .site-footer{ padding:28px 0 12px; } }
</style>

<footer class="site-footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <div class="footer-card">
                    <h5>Lokasi</h5>
                      <div class="mb-2 contact-line"><?php echo $alamat['alamat']; ?></div>
                    <div style="margin-top:8px;">
                        <iframe class="footer-map" width="100%" height="200" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="<?php echo $iden['maps']; ?>"></iframe>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="footer-card">
                    <h5>Fanspage</h5>
                    <div class="mb-2 contact-line">Follow our official page for updates.</div>
                    <div class="fb-page" data-href="https://www.facebook.com/" data-tabs="timeline" data-width="300" data-height="200" data-small-header="false" data-adapt-container-width="true" data-hide-cover="false" data-show-facepile="true"><blockquote cite="https://www.facebook.com/" class="fb-xfbml-parse-ignore"><a href="https://www.facebook.com/">GovSiteX</a></blockquote></div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="footer-card">
                    <h5>Contact Us</h5>
                    <div class="contact-line"><strong>Phone:</strong> <?php echo htmlspecialchars($iden['no_telp']); ?></div>
                      <div class="contact-line"><?php echo $alamat['alamat']; ?></div>
                    <ul class="social-icons">
                        <li><a href="#" aria-label="Facebook"><i class="fa fa-facebook"></i></a></li>
                        <li><a href="#" aria-label="Twitter"><i class="fa fa-twitter"></i></a></li>
                        <li><a href="#" aria-label="Instagram"><i class="fa fa-instagram"></i></a></li>
                        <li><a href="#" aria-label="YouTube"><i class="fa fa-youtube"></i></a></li>
                    </ul>
                </div>
            </div>
        </div>

        <div class="footer-bottom row">
            <div class="col-md-12 text-center">
                <small>© <?php echo Date('Y'); ?> — Powered by GovSiteX</small>
            </div>
        </div>
    </div>
</footer>
