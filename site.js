/* Hub Pasino La Grande Motte — interactions (vanilla JS, zéro dépendance) */
(function () {
  // --- Menu mobile ---
  var burger = document.getElementById('burger');
  var nav = document.getElementById('nav');
  if (burger && nav) burger.addEventListener('click', function () { nav.classList.toggle('open'); });

  // --- FAQ accordéon ---
  document.querySelectorAll('.faq-q').forEach(function (q) {
    q.addEventListener('click', function () { q.parentElement.classList.toggle('open'); });
  });

  // --- Cookies / Consent Mode v2 ---
  function getCookie(n){var m=document.cookie.match('(^|;)\\s*'+n+'\\s*=\\s*([^;]+)');return m?m.pop():null;}
  function setCookie(n,v,d){var e=new Date();e.setTime(e.getTime()+d*864e5);document.cookie=n+'='+v+';expires='+e.toUTCString()+';path=/;SameSite=Lax';}
  var banner = document.getElementById('cookie');
  var choice = getCookie('pasino_consent');
  if (choice === 'granted') applyConsent(true);
  else if (choice === 'denied') applyConsent(false);
  else if (banner) banner.classList.add('show');

  function applyConsent(ok){
    if (typeof gtag === 'function') {
      gtag('consent','update',{
        ad_storage: ok?'granted':'denied',
        ad_user_data: ok?'granted':'denied',
        ad_personalization: ok?'granted':'denied',
        analytics_storage: ok?'granted':'denied'
      });
    }
  }
  window.cookieChoice = function (ok) {
    setCookie('pasino_consent', ok ? 'granted' : 'denied', 180);
    applyConsent(ok);
    if (banner) banner.classList.remove('show');
  };

  // --- Formulaire (stub : à brancher sur un webhook Google Sheets / Make) ---
  window.submitForm = function (e) {
    e.preventDefault();
    alert('Merci ! Votre demande a bien été prise en compte.\n\n(Formulaire de démonstration — à brancher sur un back avant mise en production.)');
    e.target.reset();
    return false;
  };
})();
