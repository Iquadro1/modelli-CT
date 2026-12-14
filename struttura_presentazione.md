# Opzioni di struttura per la presentazione del lavoro

Lavoro: **Computed Tomography — Esercizio 4 (dati reali)**, con `82.ipynb` (Data82) e `164.ipynb` (Data164), `CT_lab.pdf` e le figure in `images/82`, `images/164`.

Vincolo di tempo: **3 interventi da 10 minuti ciascuno** (circa 30 minuti totali). La prima parte del file propone le suddivisioni per tre relatori; più avanti ci sono quattro macro-schemi alternativi (A–D) da cui prendere spunti.

---

## Struttura principale: 3 × 10 minuti

Regole comuni a tutte le varianti:
- **6–7 slide per intervento**, circa 1–1.5 minuti per slide; ultimo minuto riservato al passaggio di parola.
- Ogni relatore apre con una slide di **ricapitolazione** (30 secondi) di quanto detto prima.
- Le figure sono **assegnate a un solo intervento**, per evitare ripetizioni.
- Il **terzo relatore** fa anche la sintesi finale, dentro i suoi 10 minuti.

### Variante 1 (consigliata) — una domanda dell’Esercizio 4 a testa

| Relatore | Min | Contenuto | Figure |
|----------|-----|-----------|--------|
| **1 — Solvers e vincoli** (domanda 1) | 0–1 | Titolo, modello `Ax = b`, i due dataset, perché serve regolarizzare | — |
| | 1–3 | TSVD: `svds`, τ = 50…1000, scelta τ ≈ 200–350 | `images/82/tsvds.png` |
| | 3–6 | Kaczmarz vs Cimmino vs SART, `k_list = [10…800]`; Kaczmarz più rapido ma con striature, Cimmino più liscio | `images/82/confronto_metodi.png`, `images/164/confronto_metodi.png` |
| | 6–8 | Rilassamento λ = 0.125 e randomized Kaczmarz: effetto lieve, più smoothing | `images/82/kaz_rilassato.png`, `images/164/kaz_rilassato.png`, `images/82/rand_kaczmarz.png` |
| | 8–10 | Nonnegatività + maschera FOV circolare (r = 0.95) come risposta ai vincoli aggiuntivi | `images/82/cim_bound.png` |
| **2 — Meno dati** (domanda 2) | 0–1 | Recap: fin qui i metodi; ora riduciamo le informazioni | — |
| | 1–3 | Data82 (9840×6724) vs Data164 (19680×26896): risoluzione e quantità di dati | — |
| | 3–6 | Tre sottocampionamenti: 1/3 angoli, 1/3 raggi, limited-angle (80/120); artefatti osservati e regola del PDF | `images/82/cim_sottocampionamento.png`, `images/164/cim_sottocampionamento.png` |
| | 6–8 | Stessa pipeline sui due dataset: cosa cambia davvero; nota tecnica su `opt_adv = struct(...)` e lo stato del workspace MATLAB | `images/164/cim_bound.png` |
| | 8–10 | Robustezza: più dati non basta; serve scegliere vincoli e arresto. Passaggio: “ma quando fermarsi?” | — |
| **3 — Criterio di arresto** (domanda 3) | 0–1 | Recap: abbiamo buone ricostruzioni, ma per quante iterazioni? | — |
| | 1–3 | Semiconvergenza e DP teorico: `‖ρ⁽ᵏ⁾‖² ≤ τ η² m`, τ ≈ 1–2 | Esercizio 3 del PDF |
| | 3–5 | Stima di η dalle righe “aria” (η ≈ 6.4·10⁻³) e risultato `k_DP = ` vuoto | output celle 12–13 / 8–9 |
| | 5–7 | Perché fallisce: residuo al plateau ‖ρ‖ ≈ 3.13 ⇒ ‖ρ‖² ≈ 9.8 contro soglia ≈ 0.8 | `images/82/criteri_arresto.png` |
| | 7–8.5 | Alternative: η dal plateau, L-curve, variazione relativa tra iterate | `images/82/kaczmarz_diff_step.png` |
| | 8.5–10 | Sintesi finale: tabella domanda → risposta → limitazione; chiusura | — |

**Pro:** corrispondenza perfetta con il PDF; tre relatori hanno tre storie autonome.
**Contro:** il terzo intervento è il più “tecnico” e rischia di essere il più pesante.

### Variante 2 — Per fase di lavoro

| Relatore | 10 minuti su | Figure principali |
|----------|--------------|-------------------|
| 1 | **Modello e metodi**: problema inverso, dati, TSVD, Kaczmarz/Cimmino/SART | `tsvds.png`, `confronto_metodi.png` |
| 2 | **Esperimenti**: rilassamento, FOV bound, sottocampionamento, confronto tra i due dataset | `kaz_rilassato.png`, `cim_rilassato.png`, `cim_bound.png`, `cim_sottocampionamento.png` |
| 3 | **Analisi critica**: semiconvergenza, DP mancato, alternative, conclusioni e limiti | `criteri_arresto.png`, `kaczmarz_diff_step.png` |

**Pro:** separa nettamente “cosa abbiamo fatto” da “cosa abbiamo capito”.
**Contro:** il secondo intervento è molto denso; va alleggerito con solo 2 figure chiave.

### Variante 3 — Per dataset

| Relatore | 10 minuti su |
|----------|--------------|
| 1 | `Data82` dall’inizio alla fine (TSVD → metodi → vincoli → sottocampionamento) |
| 2 | `Data164`: stessa pipeline, differenze, celle 3–4 corrette, confronto affiancato |
| 3 | Sintesi trasversale: DP su entrambi, limiti comuni, sviluppi |

**Pro:** linea temporale semplice, ognuno parla di “un proprio” notebook.
**Contro:** il terzo ripete molto e `164.ipynb` ha meno analisi (nessun TSVD), quindi i tempi sono disomogenei.

### Consigli pratici per il passaggio di parola

- Il relatore 1 si presenta e dà il **contesto comune** nei primi 60 secondi; gli altri non ripetono l’introduzione.
- Frasi di raccordo: 1→2 «Abbiamo visto come ricostruire; ora togliamo dati»; 2→3 «Abbiamo visto quanto i dati contano; ora quando fermarsi».
- Se arrivano domande, ognuno si riserva l’**ultimo minuto**; la sintesi finale resta al terzo.
- Slide di chiusura unica (usata dal relatore 3): tabella con le tre domande del PDF e, per ciascuna, risposta + limitazione.

---

## Opzione A — Il percorso scientifico classico (macro-schema per un singolo intervento)

Narrativa: *problema → modello → metodi → esperimenti → risultati → conclusioni*. È la più naturale per un esame o una relazione di laboratorio.

| # | Min | Contenuto | Materiale |
|---|-----|-----------|-----------|
| 1 | 1 | Titolo, obiettivo: ricostruire una noce da sinogrammi reali; riferimento a `CT_lab.pdf`, Esercizio 4 | — |
| 2 | 1.5 | Il problema inverso: `A x = b`, ill-posedness, semiconvergenza, perché servono regolarizzazione e vincoli | Esercizi 2–3 del PDF |
| 3 | 1.5 | I dati: Data82 (9840×6724, N=82) e Data164 (19680×26896, N=164), sinogrammi già rumorosi, ground truth solo qualitativa | `datasets/`, cella 2 di entrambi i notebook |
| 4 | 2 | Metodi provati: TSVD, Kaczmarz, Cimmino, SART, randomized Kaczmarz; rilassamento λ=0.125 | `images/82/tsvds.png`, `images/82/confronto_metodi.png` |
| 5 | 2 | Constraints: nonnegatività + FOV circolare (raggio 0.95, `ubound = mask·1.1·max`) | `images/82/cim_bound.png`, `images/164/cim_bound.png` |
| 6 | 2 | Sottocampionamento: 1/3 angoli, 1/3 raggi, limited-angle; confronto con la regola del PDF | `images/82/cim_sottocampionamento.png` |
| 7 | 2 | Criteri di arresto: DP con η stimato dalle righe aria → `k_DP` vuoto; analisi del perché | `images/82/criteri_arresto.png` |
| 8 | 1 | Alternative: plateau del residuo, L-curve, differenze tra iterate | `images/82/kaczmarz_diff_step.png` |
| 9 | 1 | Conclusioni: cosa funziona, cosa no, sviluppi futuri | — |

**Pro:** copre tutto, ordine logico, facile da seguire.
**Contro:** rischio di essere troppo descrittivo; va scandito bene il tempo.

---

## Opzione B — Tre domande, tre risposte (ideale per 10 min)

Struttura calibrata **esattamente sui tre quesiti dell’Esercizio 4**. Molto efficace se il docente vuole vedere che ogni domanda ha una risposta.

1. **Introduzione (1 min)** — dataset, modello, due risoluzioni.
2. **Domanda 1: “Other constraints or variations?” (3 min)**
   - TSVD e scelta di τ ≈ 200–350 (`tsvds.png`)
   - Kaczmarz/Cimmino/SART a confronto (`confronto_metodi.png`)
   - rilassamento λ = 0.125 e randomized Kaczmarz (`kaz_rilassato.png`, `cim_rilassato.png`, `rand_kaczmarz.png`)
   - nonnegatività + maschera circolare (`cim_bound.png`)
3. **Domanda 2: “Less data” (2.5 min)**
   - Data82 vs Data164: meno dati ⇒ più difficile
   - i tre sottocampionamenti e gli artefatti osservati (`cim_sottocampionamento.png`)
4. **Domanda 3: “Stopping criterion” (3 min)**
   - stima di η dalle righe vuote: η ≈ 6.4·10⁻³
   - soglia τ η² m ≈ 0.8, residuo al plateau ‖ρ‖² ≈ 9.8 ⇒ DP mai soddisfatto
   - criterio alternativo: variazione relativa tra iterate (`kaczmarz_diff_step.png`) o plateau del residuo (`criteri_arresto.png`)
5. **Sintesi finale (0.5 min)** — tabella domanda → risposta → limitazione.

**Pro:** rispondenza perfetta al testo del PDF; pubblico sempre orientato.
**Contro:** meno spazio per approfondimenti metodologici.

---

## Opzione C — Data82 vs Data164 come filo conduttore (confronto)

Narrativa: *stessa pipeline, due risoluzioni: cosa cambia?* Buona se si vuole mostrare il lavoro sui due notebook in modo comparativo.

| Parte | Contenuto |
|-------|-----------|
| 1. Setup | `AIRToolsII`, caricamento dati, `N = sqrt(size(A,2))`; nota sulle differenze di path e sul workspace MATLAB |
| 2. Tabella di confronto | Celle presenti in `82.ipynb` ma non in `164.ipynb` (TSVD, grafico differenze); celle 3–4 inizialmente in errore e poi corrette con `opt_adv = struct(...)` |
| 3. Metodi affiancati | `confronto_metodi.png` dei due dataset uno accanto all’altro |
| 4. Varianti affiancate | rilassamento e FOV bound su entrambi |
| 5. Criterio di arresto | η ≈ 6.42·10⁻³ vs 6.45·10⁻³; stesso fallimento del DP in entrambi |
| 6. Lezione tecnica | stato del workspace MATLAB: `opt_adv.ubound` vecchio passato al nuovo dataset → errore `check_inputs`; importanza di inizializzare le struct |
| 7. Conclusioni | più dati ≠ automaticamente più facile da interpretare; la qualità dipende dai vincoli e dall’arresto |

**Pro:** valorizza il lavoro sui due notebook e mostra anche il debugging.
**Contro:** il confronto può diventare ripetitivo se non si varia il taglio delle figure.

---

## Opzione D — Giallo metodologico: “Perché il discrepancy principle non parte” (per un seminario breve)

Narrativa: *si parte dal fallimento e si risale alla causa*. Coinvolgente e concentrata sul punto più interessante del lavoro.

1. **Il colpo di scena (1 min)** — output: `eta stimata = 6.4231e-03 | k_DP = ` (vuoto) in entrambi i notebook, con Kaczmarz e Cimmino.
2. **Cosa dice la teoria (2 min)** — DP del PDF: `‖ρ^(k)‖² ≤ τ η² m`, τ ≈ 1–2, η nota nei problemi sintetici.
3. **L’indizio (2 min)** — η stimato dalle righe “aria” del sinogramma; `criteri_arresto.png`: il residuo sale subito a ‖ρ‖ ≈ 3.13 e fa plateau.
4. **I numeri (1 min)** — soglia ≈ 0.81 vs ‖ρ‖² ≈ 9.8: serve un τ ≈ 24, cioè un η ≈ 3 volte più grande.
5. **La spiegazione (2 min)** — dati reali inconsistenti col modello: rumore non Gaussiano, beam-hardening, errori di geometria; il residuo converge al residuo LS, non al noise floor.
6. **Le alternative (2 min)** — stimare η dal plateau, L-curve, variazione relativa tra iterate; poiché non si ha `x_ex` vero, usare la reconstruction di riferimento come proxy.
7. **Chiusura (1 min)** — il DP resta lo strumento giusto per i dati sintetici; sui dati reali va ricalibrato.

**Pro:** originale, focus su un risultato concreto, poche figure.
**Contro:** lascia fuori buona parte dei metodi provati; adatto solo se la presentazione è corta o tematica.

---

## Blocchi riutilizzabili (valgono per tutte le opzioni)

**Figure chiave da tenere a portata di mano**
- `images/82/tsvds.png` — regolarizzazione via troncamento SVD
- `images/82/confronto_metodi.png`, `images/164/confronto_metodi.png` — Kaczmarz / Cimmino / SART
- `images/82/kaz_rilassato.png`, `images/82/cim_rilassato.png` — effetto di λ = 0.125
- `images/82/cim_bound.png` — vincolo FOV circolare
- `images/82/cim_sottocampionamento.png` — angoli / raggi / limited-angle
- `images/82/kaczmarz_diff_step.png` — criterio di arresto senza η
- `images/82/criteri_arresto.png` — L-curve e plateau del residuo

**Numeri da citare**
- `k_list = [10, 30, 50, 80, 150, 300, 800]`, `kmax = 1000` per il DP
- `Data82`: A 9840×6724, N=82, η ≈ 6.42·10⁻³
- `Data164`: A 19680×26896, N=164, η ≈ 6.45·10⁻³
- soglia DP = `τ η² m` con τ = 2 → ≈ 0.8 (82), ≈ 1.6 (164)
- plateau residuo ‖ρ‖ ≈ 3.13 (82) ⇒ ‖ρ‖² ≈ 9.8, ~12 volte la soglia
- maschera FOV: raggio 0.95, `umax = 1.1 · max(X_cim(:,2))`

**Frase di chiusura tipo**
> I metodi iterativi con vincoli (nonnegatività e supporto circolare) danno ricostruzioni stabili e confrontabili su entrambe le risoluzioni; il punto aperto della domanda 3 è che, su dati reali, η non è stimabile dalle sole righe vuote: il discrepancy principle va ricalibrato sul plateau del residuo.

---

## Suggerimento finale

- Per **3 relatori × 10 minuti**: usare la **Variante 1** (una domanda dell’Esercizio 4 a testa). È quella che distribuisce meglio i contenuti e dà tre storie autonome. In alternativa, la Variante 2 se si preferisce dividere per fase di lavoro.
- I paragrafi seguenti (Opzioni A–D) restano utili come **macro-schemi**: l’Opzione A è lo schema completo da cui è stata ricavata la Variante 1; l’Opzione D coincide con il terzo intervento; l’Opzione C con il secondo.
- Se invece si presenta **da soli**, scegliere l’Opzione A (12–15 min) o l’Opzione B (≤ 10 min).
- In ogni caso, chiudere con una slide di **limitazioni**: nessun errore quantitativo rispetto a `GroundTruthReconstruction.mat` (confronto solo visivo), DP non risolto, `164.ipynb` privo di TSVD e del grafico delle differenze.
