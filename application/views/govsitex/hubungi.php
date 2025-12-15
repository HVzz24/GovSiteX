<?php $alamat = $this->model_utama->view_where('mod_alamat',array('id_alamat' => 1))->row_array(); ?>  

<style>
/* Contact page custom styles */
.contact-card{ background: #ffffff; border-radius:10px; padding:22px; box-shadow:0 8px 24px rgba(14,30,37,0.08); }
.contact-iframe{ border-radius:8px; overflow:hidden; box-shadow: 0 8px 20px rgba(2,6,23,0.06); border:0; }
.contact-form .form-control{ border-radius:6px; padding:12px 14px; }
.contact-form .input-group-addon{ background:transparent; border:none; }
.contact-title{ font-weight:700; margin-bottom:14px; }
.contact-submit{ padding:10px 20px; font-weight:600; border-radius:8px; }
.td-warning-author, .td-warning-email, .td-warning-comment{ display:none; color:#e74c3c; font-size:12px; margin-top:6px; }
@media (max-width:767px){ .contact-iframe{ height:260px !important; } }
</style>

<div class="container">
	<div class="row" style="padding-top:15px;"> 
		<div class="col-md-9">
			<div class="blog-post single-post">
				<article class="post blog-single-post">
					<div>
					<header><h2>Contact</h2></header>
					</div>
					<div class="wpb_wrapper wpb_text_column td_block_wrap td_block_wrap vc_column_text  td_block_template_1">
					<div class="td-block-title-wrap"></div>
					<p><span style="font-size:13px"><?php echo $alamat['alamat']; ?></span></p>
					</div>

				</article>
			</div>
		</div>
			
		<div class="wpb_wrapper">
			<div class="contact-card" style="margin-bottom:18px;">
				<iframe class="contact-iframe" width="100%" height="350" frameborder="0" scrolling="no" marginheight="0" marginwidth="0" src="<?php echo "$iden[maps]"; ?>"></iframe>
			</div>

			<div class="vc_row_inner vc_custom_1464855984483  vc_row vc_inner wpb_row td-pb-row">
				<div class="vc_column_inner  wpb_column vc_column_container td-pb-span12">
					<div class="vc_column-inner">
						<div class="wpb_wrapper">
							<div class="wpb_wrapper wpb_text_column td_block_wrap td_block_wrap vc_column_text td_block_template_1">
							<div class="td-block-title-wrap">
								<h4 class="block-title"><span class="td-pulldown-size">Send us a message!</span></h4>
							</div>
							<div role="form" class="wpcf7" id="wpcf7-f4-p244-o1" lang="en-US" dir="ltr">
								<?php echo $this->session->flashdata('message'); ?>
								<div class="screen-reader-response"></div>
								<form action="<?php echo base_url(); ?>hubungi/kirim" method="post" id="commentform" class="comment-form contact-form" novalidate>
									<div class="row">
										<div class="col-md-6">
											<div class="form-group">
												<label class="sr-only" for="author">Name</label>
												<input class="form-control" id="author" name="a" placeholder="Name*" type="text" required>
												<div class="td-warning-author">Please enter your name here</div>
											</div>
										</div>
										<div class="col-md-6">
											<div class="form-group">
												<label class="sr-only" for="email">Email</label>
												<input class="form-control" id="email" name="b" placeholder="Email*" type="email" required>
												<div class="td-warning-email-error">You have entered an incorrect email address!</div>
												<div class="td-warning-email">Please enter your email address here</div>
											</div>
										</div>
									</div>
									<div class="form-group">
										<label class="sr-only" for="comment">Message</label>
										<textarea class="form-control" placeholder="Your Message:" id="comment" name="c" rows="6" required></textarea>
										<div class="td-warning-comment">Please enter your Message!</div>
									</div>
									<div class="form-group row align-items-center">
										<div class="col-md-4" style="padding-top:6px;">
											<?php echo $image; ?>
										</div>
										<div class="col-md-4">
											<input class="form-control" id="url" name="security_code" placeholder="Enter Code Here..." type="text" required>
										</div>
										<div class="col-md-4 text-right">
											<button name="submit" type="submit" id="submit" class="btn btn-primary contact-submit">Send Message</button>
										</div>
									</div>
								</form>
							</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

	</div>
</div>
       
	   
	