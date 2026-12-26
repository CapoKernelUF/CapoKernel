# 🖥️ CapoKernel

**CapoKernel** è un kernel sperimentale sviluppato interamente in **Assembly x86 a 16 bit**, progettato per esplorare il funzionamento dei sistemi operativi a basso livello e interagire direttamente con le funzionalità BIOS e l'hardware del computer.

Il progetto nasce con l'obiettivo di costruire un piccolo ambiente operativo indipendente, dotato di shell interattiva, gestione della memoria, filesystem temporaneo, comunicazione seriale e funzionalità multimediali.

## ⚙️ Caratteristiche principali

- **Interactive Shell:** interfaccia a riga di comando per interagire con il kernel attraverso comandi personalizzati.
- **RAM Detection:** rilevamento della memoria disponibile tramite interrupt BIOS.
- **RAM Filesystem:** filesystem temporaneo in memoria con creazione e visualizzazione dei file.
- **Wi-Fi Communication:** comunicazione seriale tramite COM1 con dispositivi compatibili con comandi AT, inclusa la scansione delle reti Wi-Fi.
- **Assembly Interpreter:** interprete integrato per leggere ed eseguire istruzioni Assembly supportate da file di testo `EXE.ASM`.
- **BIOS Integration:** utilizzo degli interrupt BIOS per tastiera, schermo, timer, orologio e accesso ai dispositivi di archiviazione.
- **PC Speaker Audio:** riproduzione di note musicali attraverso il timer programmabile PIT e lo speaker del PC.
- **Custom ASCII Graphics:** schermate e grafiche ASCII personalizzate.

## 🧠 Dettagli tecnici

| Componente | Tecnologia |
|---|---|
| Architettura | x86 |
| Modalità operativa | 16-bit Real Mode |
| Linguaggio | NASM Assembly |
| Interfaccia | Command-Line Shell |
| Display | BIOS INT 10h |
| Tastiera | BIOS INT 16h |
| Timer / RTC | BIOS INT 1Ah |
| RAM Detection | BIOS INT 12h / INT 15h |
| Storage | FAT12 |
| Comunicazione | UART Serial COM1 |
| Audio | PIT Channel 2 / PC Speaker |

## 💻 Filosofia del progetto

CapoKernel non è semplicemente una shell: è un progetto di sperimentazione low-level che riunisce diverse funzionalità tipiche di un ambiente operativo in un unico kernel Assembly.

Ogni componente è sviluppato per approfondire il rapporto tra software, processore, memoria e periferiche hardware.

## 🚧 Stato dello sviluppo

**Experimental / Work in Progress**

Il progetto è in continua evoluzione. Nuove funzionalità, miglioramenti e sperimentazioni vengono aggiunti progressivamente.

## 👨‍💻 Autore

Sviluppato con passione per la programmazione Assembly, l'informatica low-level e lo sviluppo di sistemi operativi.

---

**CapoKernel – Built from scratch, written in Assembly.**
