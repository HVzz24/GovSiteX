


<style>
	.carousel-image{max-height:270px;object-fit:cover;width:100%;}
	.carousel-caption{background:linear-gradient(transparent, rgba(0,0,0,.6));padding:12px 20px;border-radius:4px;}
	.news-card{border:1px solid #eee;padding:12px;margin-bottom:12px;border-radius:6px;background:#fff}
	.news-card .thumb{max-width:100%;height:70px;object-fit:cover;border-radius:4px}
	.embed-responsive{position:relative;display:block;height:0;padding:0;overflow:hidden}
	.embed-responsive.embed-responsive-16by9{padding-bottom:56.25%}
	.embed-responsive .embed-responsive-item{position:absolute;top:0;left:0;width:100%;height:100%}
</style>

<div style="margin-bottom:80px">
	<?php include "slide.php"; ?>
</div>

<section class="section section-no-background m-none">
	<div class="container">
		<div class="row">
			<div class="col-lg-5 col-md-5 col-sm-12 col-xs-12 welcome padding-left-none padding-bottom-40 scroll_effect fadeInUp">
				<h2 class="margin-bottom-25 margin-top-none">Latest <strong>News</strong></h2>
				<div id="myCarousel" class="carousel slide" data-ride="carousel">
					<ol class="carousel-indicators">
					<?php
					$no = 0;
					foreach ($terbaru->result_array() as $ban1){ 
						$active = ($no == 0) ? 'active' : '';
						echo "<li data-target='#myCarousel' data-slide-to='".$no."' class='".$active."'></li>";
						$no++;
					}
					?>
					</ol>

					<div class="carousel-inner">
					<?php
					$no = 0;
					foreach ($terbaru->result_array() as $ban2){ 
						$active = ($no == 0) ? ' active' : '';
						$img = base_url() . "asset/foto_berita/" . $ban2['gambar'];
					?>
						<div class="item<?php echo $active; ?>">
							<a href="<?php echo base_url('berita/detail/'.$ban2['judul_seo']); ?>">
								<img class="carousel-image" src="<?php echo $img; ?>" alt="<?php echo htmlspecialchars($ban2['judul'], ENT_QUOTES); ?>">
								<div class="carousel-caption animated fadeInLeft" style="top:60%;width:100%;">
									<h4 style="margin:0"><a style="color:#fff;" href="<?php echo base_url('berita/detail/'.$ban2['judul_seo']); ?>"><?php echo $ban2['judul']; ?></a></h4>
								</div>
							</a>
						</div>
					<?php
						$no++;
					}
					?>
					</div>

					<a class="left carousel-control" href="#myCarousel" data-slide="prev"> <span class="glyphicon glyphicon-chevron-left"></span> <span class="sr-only">Previous</span> </a>
					<a class="right carousel-control" href="#myCarousel" data-slide="next"> <span class="glyphicon glyphicon-chevron-right"></span> <span class="sr-only">Next</span> </a>
				</div>
			</div>

			<div class="col-md-3" data-wow-delay=".4s">
				<h2 class="mb-lg">Announcements</h2>
				<?php foreach ($pengumuman->result_array() as $h) { ?>
					<div class="recent-posts">
						<article class="post">
							<p><span><i class="fa fa-volume-up"></i></span> &nbsp;<?php echo $h['info']; ?></p>
						</article>
					</div>
				<?php } ?>
			</div>

			<div class="col-md-4" data-wow-delay=".4s">
				<h2 class="mb-lg">Activity <strong>Agenda</strong></h2>
				<?php foreach ($agenda->result_array() as $h) { ?>
					<div class="recent-posts">
						<article class="post">
							<div class="post-meta">
								<span><i class="fa fa-calendar"></i> <?php echo $h['tgl_mulai']; ?> </span>
							</div>
							<h5><a href="<?php echo base_url('agenda/detail/'.$h['tema_seo']); ?>"><?php echo $h['tema']; ?></a></h5>
						</article>
					</div>
				<?php } ?>
			</div>
		</div>
	</div>
</section>


<section class="section section-no-background m-none">
	<div class="container">
		<div class="row">
			<div class="col-md-4" data-wow-delay=".4s">
				<h2 class="mb-lg">Agency <strong>News</strong></h2>
				<?php foreach ($berita1->result_array() as $h) { ?>
					<div class="news-card">
						<div class="row">
							<div class="col-xs-4">
								<a href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><img class="thumb" src="<?php echo base_url('asset/foto_berita/'.$h['gambar']); ?>" alt="<?php echo htmlspecialchars($h['judul'], ENT_QUOTES); ?>"></a>
							</div>
							<div class="col-xs-8">
								<div class="post-meta"><span><i class="fa fa-calendar"></i> <?php echo $h['tanggal'].' '.$h['jam']; ?></span></div>
								<p style="margin:6px 0 0"><a style="color:#333;" href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><?php echo $h['judul']; ?></a></p>
							</div>
						</div>
					</div>
				<?php } ?>
			</div>

			<div class="col-md-4" data-wow-delay=".4s">
				<h2 class="mb-lg">Regional <strong>News</strong></h2>
				<?php foreach ($berita2->result_array() as $h) { ?>
					<div class="news-card">
						<div class="row">
							<div class="col-xs-4">
								<a href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><img class="thumb" src="<?php echo base_url('asset/foto_berita/'.$h['gambar']); ?>" alt="<?php echo htmlspecialchars($h['judul'], ENT_QUOTES); ?>"></a>
							</div>
							<div class="col-xs-8">
								<div class="post-meta"><span><i class="fa fa-calendar"></i> <?php echo $h['tanggal'].' '.$h['jam']; ?></span></div>
								<p style="margin:6px 0 0"><a style="color:#333;" href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><?php echo $h['judul']; ?></a></p>
							</div>
						</div>
					</div>
				<?php } ?>
			</div>

			<div class="col-md-4" data-wow-delay=".4s">
				<h2 class="mb-lg">Public <strong>News</strong></h2>
				<?php foreach ($berita3->result_array() as $h) { ?>
					<div class="news-card">
						<div class="row">
							<div class="col-xs-4">
								<a href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><img class="thumb" src="<?php echo base_url('asset/foto_berita/'.$h['gambar']); ?>" alt="<?php echo htmlspecialchars($h['judul'], ENT_QUOTES); ?>"></a>
							</div>
							<div class="col-xs-8">
								<div class="post-meta"><span><i class="fa fa-calendar"></i> <?php echo $h['tanggal'].' '.$h['jam']; ?></span></div>
								<p style="margin:6px 0 0"><a style="color:#333;" href="<?php echo base_url('berita/detail/'.$h['judul_seo']); ?>"><?php echo $h['judul']; ?></a></p>
							</div>
						</div>
					</div>
				<?php } ?>
			</div>
		</div>
	</div>
</section>

<div class="clearfix"></div>

<section class="section section-no-background m-none">
	<div class="container">
		<div class="row">
			<div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 welcome padding-left-none padding-bottom-40 scroll_effect fadeInUp">
				<h2 class="margin-bottom-25 margin-top-none">GALERI <strong>VIDEO</strong></h2>
				<?php foreach($video1->result_array() as $vid1){ ?>
					<div class="embed-responsive embed-responsive-16by9">
						<iframe class="embed-responsive-item" src="<?php echo str_replace('watch?v=', 'embed/',  $vid1['youtube']); ?>" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
					</div>
				<?php } ?>
			</div>

			<div class="col-lg-4 col-md-4 col-sm-12 col-xs-12 welcome padding-left-none padding-bottom-40 scroll_effect fadeInUp">
				<h2 class="margin-bottom-25 margin-top-none">&nbsp;</h2>
				<?php foreach($video2->result_array() as $vid2){ ?>
					<div class="embed-responsive embed-responsive-16by9">
						<iframe class="embed-responsive-item" src="<?php echo str_replace('watch?v=', 'embed/',  $vid2['youtube']); ?>" frameborder="0" allow="accelerometer; autoplay; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
					</div>
				<?php } ?>
			</div>

			<div class="col-md-4" data-wow-delay=".4s">
				<h2 class="mb-lg"><strong>POLLING</strong></h2>
				<div class="recent-posts">
					<article class="post">
						<?php
						  $t = $this->model_utama->view_where('poling',array('aktif' => 'Y','status' => 'Pertanyaan'))->row_array();
						  echo "<div style='color:#000; font-weight:bold;margin-bottom:8px;'>".htmlspecialchars($t['pilihan'])."</div>";
						  echo "<form method='POST' action='".base_url()."polling/hasil'>";
							  $pilih = $this->model_utama->view_where('poling',array('aktif' => 'Y','status' => 'Jawaban'));
							  foreach ($pilih->result_array() as $p) {
								  echo "<label style='display:block;margin-bottom:6px;'><input class='marginpoling' type='radio' name='pilihan' value='".$p['id_poling']."'/> &nbsp;".htmlspecialchars($p['pilihan'])."</label>";
							  }
							  echo "<div style='margin-top:8px;'><input style='width:110px;padding:6px' type='submit' class='simplebtn' value='Your Choice' /> ";
						  echo "</form>";
						  echo "<a href='".base_url()."polling'><input style='width: 110px; padding:6px;margin-top:6px;' type='button' class='simplebtn' value='Show Result' /></a>";
						?>
					</article>
				</div>
			</div>
		</div>
	</div>
</section>
