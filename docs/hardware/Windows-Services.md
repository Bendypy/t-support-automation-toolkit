# ⚙️ Windows-services op de achtergrond (`services.msc`)
*(Windows Background Services & Startup Types / خدمات ويندوز في الخلفية)*

**Veiligheidsregel (قاعدة الأمان):** 
> Stop of wijzig **geen onbekende service**. Noteer altijd eerst de oorspronkelijke instelling (*Starttype*).

---

## 🚦 1. De 3 Starttypes (أنواع بدء التشغيل)

| Starttype | NL Beschrijving | Technische Werking (الآلية البرمجية) |
| :--- | :--- | :--- |
| **`Automatisch`** | Start met Windows | Wordt direct bij het opstarten van het OS in het geheugen geladen (bijv. *DHCP Client*, *Print Spooler*). |
| **`Handmatig`** | Start wanneer nodig | Blijft uit totdat een gebruiker, programma of hardware-event de service triggert. |
| **`Uitgeschakeld`** | Kan niet starten | Volledig geblokkeerd; kan ook niet door andere afhankelijke services worden gestart. |

---

## ⚡ 2. Snelle CLI-commando's (PowerShell)
In plaats van zoeken in `services.msc`, kun je een vastgelopen service (zoals de *Print Spooler*) direct herstarten:

```powershell
# Status van een service bekijken
Get-Service -Name "Spooler"

# Vastgelopen Print Spooler direct herstarten (Admin)
Restart-Service -Name "Spooler" -Force