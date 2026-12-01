function inicializujStav() {
    // 1. Obnovenie temy z localStorage
    const ulozenaTema = localStorage.getItem("tema");
    if (ulozenaTema === "dark") {
        document.body.classList.add("dark-mode");
    }

    const temaBtn = document.getElementById("temaBtn");
    if (temaBtn) {
        temaBtn.onclick = () => {
            document.body.classList.toggle("dark-mode");
            const jeTmavy = document.body.classList.contains("dark-mode");
            localStorage.setItem("tema", jeTmavy ? "dark" : "light");
        };
    }

    // 2. Overenie prihlasenia zo servera (HttpOnly cookie sa posle automaticky)
    const stavEl = document.getElementById("stavPrihlasenia");
    if (!stavEl) return;

    fetch("/api/me")
    .then(res => res.ok ? res.json() : null)
    .then(data => {
        if (data && data.prihlaseny) {
            
            const meno = document.createElement("strong");
            meno.textContent = data.pouzivatel.meno;

            const odhlasitBtn = document.createElement("button");
            odhlasitBtn.textContent = "Odhlasit";
            odhlasitBtn.onclick = () => {
                fetch("/api/odhlasenie", { method: "POST" })
                .then(() => location.reload());
            };
            stavEl.replaceChildren("Prihlaseny: ", meno, " ", odhlasitBtn);
        } else {
            stavEl.innerHTML = `<a href="prihlasenie.html">Neprihlaseny</a>`;
        }
    });
}

fetch("topbar.html")
.then(response => response.text())
.then(html => {
    document.body.insertAdjacentHTML("afterbegin",html);
    
    inicializujStav();
})
.catch(error => {
    console.error("Topbar could not be loaded. Run the website using a local web server (for example Live Server).", error);
});

const button = document.getElementById("changeButton");
const button2 = document.getElementById("themeButton");
const lightmod = document.getElementById("lightmod");
const message = document.getElementById("message");

if (button && message){
    button.addEventListener("click", () => {
    message.textContent = "Výborne!";
    });
}

const nameInput = document.getElementById("nameInput");
const output = document.getElementById("output");

if (nameInput && output){
    nameInput.addEventListener("input", () => {
        const name = nameInput.value;
        output.textContent = `Čauko, ${name}!`;
    });
}
if (button2 && lightmod){
    button2.addEventListener("click", () => {
        lightmod.classList.add("lightmod");
   
    });
}












