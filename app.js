document.getElementById('greet-btn').addEventListener('click', function () {
  var greeting = document.getElementById('greeting');
  greeting.textContent = 'Guten Tag!';
  greeting.classList.remove('hidden');
  greeting.classList.add('visible');
});
