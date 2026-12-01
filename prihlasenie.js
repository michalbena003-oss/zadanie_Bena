const prihlasenieForm = document.getElementById("prihlasenieForm");
const vysledokEl = document.getElementById("vysledok");

// Prihlaseneho pouzivatela zistime zo servera (HttpOnly cookie), nie zo sessionStorage
async function zobrazStavPrihlasenia() {
  const odpoved = await fetch("/api/me");
  if (!odpoved.ok) return;

  const { pouzivatel } = await odpoved.json();
  vysledokEl.innerHTML = "";

  const info = document.createElement("p");
  info.style.color = "green";
  info.textContent = `Prihlaseny pouzivatel: ${pouzivatel.meno} (${pouzivatel.email})`;

  const odhlasitBtn = document.createElement("button");
  odhlasitBtn.textContent = "Odhlasit sa";
  odhlasitBtn.onclick = async () => {
    await fetch("/api/odhlasenie", { method: "POST" });
    vysledokEl.innerHTML = "<p>Boli ste odhlaseny.</p>";
    inicializujStav(); // obnovi stav v topbare (funkcia z app.js)
  };

  vysledokEl.appendChild(info);
  vysledokEl.appendChild(odhlasitBtn);
}

prihlasenieForm.addEventListener("submit", async event => {
  event.preventDefault();

  const udaje = {
    email: document.getElementById("email").value,
    heslo: document.getElementById("heslo").value
  };

  const odpoved = await fetch("/api/prihlasenie", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(udaje)
  });

  const data = await odpoved.json();

  if (!odpoved.ok) {
    vysledokEl.innerHTML = `<p style="color: red;">${data.sprava}</p>`;
    return;
  }

  
  prihlasenieForm.reset();
  zobrazStavPrihlasenia();
  inicializujStav(); // obnovi stav v topbare (funkcia z app.js)
});

zobrazStavPrihlasenia();
