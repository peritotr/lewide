// Loaded in <head> so a remembered theme is set before the first paint. Without a
// stored choice the page follows the system theme through CSS alone.
(function () {
  var root = document.documentElement;
  try {
    var saved = localStorage.getItem("lewide-theme");
    if (saved === "light" || saved === "dark") root.setAttribute("data-theme", saved);
  } catch (e) {}
  document.addEventListener("DOMContentLoaded", function () {
    var button = document.getElementById("theme-toggle");
    if (!button) return;
    button.addEventListener("click", function () {
      var current = root.getAttribute("data-theme") ||
        (matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");
      var next = current === "dark" ? "light" : "dark";
      root.setAttribute("data-theme", next);
      try { localStorage.setItem("lewide-theme", next); } catch (e) {}
    });
  });
})();
