{block name="title" prepend}{$LNG.siteTitleIndex}{/block}
{block name="content"}
<section>
	<h1>{$descHeader}</h1>
	<p class="desc">{$descText}</p>
	<p class="desc"><ul id="desc_list">{foreach $gameInformations as $info}<li>{$info}</li>{/foreach}</ul></p>
</section>
<section>
	<div class="contentbox">
		<h1>{$LNG.loginHeader}</h1>
		<form id="login" name="login" action="index.php?page=login" data-action="index.php?page=login" method="post">
			<div class="row">
				<label for="universe">{$LNG.universe}</label>
				<select name="uni" id="universe" class="changeAction">{html_options options=$universeSelect selected=$UNI}</select>
			</div>
			<div class="row">
				<label for="username">{$LNG.loginUsername}</label>
				<input name="username" id="username" type="text">
			</div>
			<div class="row">
				<label for="password">{$LNG.loginPassword}</label>
				<input name="password" id="password" type="password">
			</div>
			<div class="row">
				<input type="submit" value="{$LNG.loginButton}">
			</div>
		</form>
		{if $facebookEnable}<a href="#" data-href="index.php?page=externalAuth&method=facebook" class="fb_login"><img src="styles/resource/images/facebook/fb-connect-large.webp" alt=""></a>{/if}<!-- http://b.static.ak.fbcdn.net/rsrc.php/zB6N8/hash/4li2k73z.webp -->
		<br><span class="small">{$loginInfo}</span>
	</div>
</section>
<section>
	<div class="button-box">
		<a href="index.php?page=register" class="button-important">{$LNG.buttonRegister}</a>
	</div>
	<div class="button-box">
		{if $mailEnable}
		<div class="button-group">
			<a href="index.php?page=lostPassword" class="button">{$LNG.buttonLostPassword}</a>
			<a href="index.php?page=screens" class="button">{$LNG.buttonScreenshot}</a>
		</div>
		{else}
		<a href="index.php?page=screens" class="button">{$LNG.buttonScreenshot}</a>
		{/if}
	</div>
</section>
{/block}
{block name="script" append}
<script>{if $code}alert({$code|json});{/if}</script>
{/block}