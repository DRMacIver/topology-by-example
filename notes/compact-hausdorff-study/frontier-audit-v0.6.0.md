# Compact Hausdorff Study — Frontier Audit (`v0.6.0`)

**Date:** 2026-12-07
**Study:** `compact-hausdorff` (28 properties under ambient `compact ∧ t2`, 598 ZFC candidates)
**Classification status (`v0.6.0`):**
- **ZFC realised:** **179 / 598** (`29.9%`, up from `178` in `v0.5.0`: +1 via `helly-mod-double-arrow`)
- **Conditional-only realised:** **244 / 598** (`40.8%`, up from `185` in `v0.5.0`: **+59** new profiles)
  - `diamond` ($\diamondsuit$): **135** (+33)
  - $\mathfrak{s}/2^{\aleph_1}$ regimes (including 9 combined with `binary-souslin-tree`): **43** (+14)
  - `ch` ($\mathsf{CH}$): **29** (+8)
  - `binary-souslin-tree` ($\mathsf{ST}$): **19** (unchanged)
  - `bounding-number-aleph-one` ($\mathfrak{b} = \aleph_1$): **11** (+1)
  - `martins-axiom-sigma-centred ∧ ~ch` (including 2 combined with `binary-souslin-tree`): **7** (+3)
- **Total resolved:** **423 / 598 (`70.7%`)** (up from `363 / 598 = 60.7%`, **+60 rows**)
- **Remaining unresolved:** **175 / 598 (`29.3%`)** (down from `235`)
- **Base spaces used across witnesses:** **104** (`50` ZFC base spaces + `54` spaces appearing only in conditional recipes: `51` requiring axioms beyond ZFC and `3` ZFC partner spaces)
- **Minimal unresolved frontier:**
  - **Size-1 and Size-2:** **0 / 1,568** (`100.0%` resolved)
  - **Size-3:** **9 triples** (down from **36** in `v0.5.0`!)

---

## 1. What Batches 8 and 9 Cleared

Batches 8 and 9 formalised 10 new Lean 4 modules (9 space-construction files and 1 exclusion-theorem file), 28 new canonical spaces, and 3 new theorem records, clearing 60 additional candidate rows (+1 ZFC, +59 conditional-only) and eliminating 27 of the 36 size-3 frontier triples from `v0.5.0`:

| Module / Family | Axiom Regime | New Rows Cleared | Key Breakthroughs |
|---|---|---|---|
| `CompactHausdorffBatch8QuickWins.lean` | ZFC, $\mathfrak{b}=\aleph_1$, $\mathsf{CH}$, $\diamondsuit$ | +1 ZFC, +8 cond | `HellyModDoubleArrow` (ZFC connected `FU ∧ ¬C1 ∧ Sep ∧ ¬hSep ∧ ¬T5*`); `TodorcevicStrongSCone` ($\mathfrak{b}=\aleph_1$); `NyikosBellaChRadialConnected` ($\mathsf{CH}$ reduced cone); `FedorchukConeDuplicate` / `PartialDuplicate` ($\diamondsuit$ connected `w>c` and `w≤c` non-ccc countably tight Efimov) |
| `CompactHausdorffBatch8QSetCompacta.lean` | $\mathsf{MA}(\sigma\text{-centred}) + \neg\mathsf{CH}$ (+ $\mathsf{ST}$) | +3 cond | `MrowkaQSetCompact` $= \alpha(\Psi(\mathcal{A}_Q))$ (`Sc ∧ FU ∧ ¬C1 ∧ T5* ∧ ¬hPar ∧ ¬hSep`); Silver's $Q$-set theorem on $2^\omega$; ZFC `completelyNormalSpace_onePoint_of_locallyCompact_t2`; joint `ST ∧ MA(σ-centred) ∧ ¬CH` products |
| `CompactHausdorffBatch8ConnectedOstaszewski.lean` | $\diamondsuit$ | +8 cond | `ConnectedOstaszewski` continuum (`hSep ∧ t≤ω ∧ SeqC ∧ T5* ∧ ¬Seq ∧ C`), clearing connected Ostaszewski profiles across Buckets 06, 10, 12 |
| `CompactHausdorffBatch8ChSequentialS.lean` | $\mathsf{CH}$ | +4 cond | `ChSequentialScatteredS` $= \alpha(Y_{\omega_1})$ extending Todorčević's strong S-space by $\mathbb{N}$ (`Sc ∧ Seq ∧ ¬FU ∧ hSep ∧ ¬T5*`), plus wedges clearing Bucket 03 & Bucket 06 |
| `CompactHausdorffBatch8Fedorchuk77.lean` | $\mathfrak{s}=\aleph_1 \land 2^{\aleph_1}=\mathfrak{c}$ (+ $\mathsf{ST}$) | +14 cond | Fedorchuk (1977) pullback-resolutions `Fedorchuk77Zd`, `Fedorchuk77SepZd`, `Fedorchuk77Conn` (first small-cardinality Efimov compacta $|X| \le \mathfrak{c} \land \neg\mathrm{Conv} \land \neg\beta\mathbb{N}$, eliminating all 13 `|X|≤c ∧ ~Conv` size-3 triples from `v0.5.0`!) plus `uniform-cone(fedorchuk-77-sep-zd)` and joint `ST` cube combinations |
| `CompactHausdorffBatch8EfimovDiversity2.lean` | $\diamondsuit$ | +21 cond | ZFC `StalkDuplicate` (`FedorchukStalkDupFull`/`Part`, connected `T5*` Efimov); $\diamondsuit$ `ParovicenkoEfimov` (`FedorchukParovicenkoZd`/`Cone`, `Sep ∧ t≤ω ∧ ¬hSep ∧ ¬T5*` Efimov); $\diamondsuit$ `EfimovNonTightOrd` + 6 derived spaces + `EfimovNonTightSepZd`/`Cone` (clearing non-countably-tight Efimov across `¬T5*` and eliminating the entire `~t≤ω ∧ ~Conv ∧ ~βℕ` size-3 triple!) |
| `CompactHausdorffBatch9Exclusions.lean` | ZFC, $2^{\aleph_1} > \mathfrak{c}$, $\mathsf{MA}(\aleph_1)$ | 3 theorems | ZFC Šapirovskiĭ `|RO(X)| ≤ 𝔠` (`compact_t2_completelyNormal_ccc_weightAtMostContinuum`); $2^{\aleph_1} > \mathfrak{c} \vdash \mathrm{Cor} \land \mathrm{ccc} \land T_5^* \Rightarrow T_6^* \land \mathrm{hPar}$ (refuting all 6 ccc rows of Bucket 02 under $2^{\aleph_1} > \mathfrak{c}$, $\mathsf{CH}$, and $\diamondsuit$); ZFC `hereditarilyParacompactSpace_iff_open_paracompact` |
| `CompactHausdorffBatch9LuzinCompactS.lean` | $\mathsf{CH}$ | +2 cond | `LuzinCompactS` $= (P \times \{1\}) \cup (C \times \{0\})$ (`C1 ∧ hSep ∧ T5* ∧ ¬hPar ∧ ZD`), closing the `C1 ∧ hSep ∧ T5* ∧ ¬hPar` non-connected gap |
| `CompactHausdorffBatch9Ivanov.lean` | $\diamondsuit$ | +3 cond | Ivanov (1978) strong-S Fedorchuk compacta and hereditarily separable squares `IvanovZdSquare`, `IvanovConnSquare` (`hSep ∧ t≤ω ∧ ¬T5* ∧ ¬Conv` Efimov across `ZD`, `¬ZD ∧ ¬C`, `C`) |
| `CompactHausdorffBatch9MeasureFedorchuk.lean` | $\diamondsuit$ | +6 cond | Measure-carrying non-separable Fedorchuk compacta `MeasureFedorchukZd`, `MeasureFedorchukZdProd`, `MeasureFedorchukCone` (`ccc ∧ ¬Sep ∧ t≤ω ∧ ¬Conv ∧ ¬T5*`, plus non-tight sums/wedges with `efimov-non-tight-sep-zd`/`cone`) |

Layer completion milestones in `v0.6.0`:
- **Ten layers at 100%:** `Fin` (2/2), `Cnt` (3/3), `Met` (8/8), `βℕ` (47/47), `T6*` (25/25), `hPar` (57/57), `LO` (25/25), `Dy` (26/26), `ED` (7/7), `F` (13/13).
- **Major advances:** `Sc` `38/43` (`88.4%`, up from `36/43`), `C1` `66/79` (`83.5%`), `Seq` `155/190` (`81.6%`), `Rad` `176/218` (`80.7%`), `FU` `136/171` (`79.5%`), `SeqC` `273/353` (`77.3%`), `hSep` `49/69` (`71.0%`, up from `38/69 = 55.1%`!), `t≤ω` `246/360` (`68.3%`), `~SeqC` `150/245` (`61.2%`).
- **Bucket 09 (`Seq ∧ ¬FU ∧ ¬Sc ∧ ¬hSep`):** reduced to **0 unresolved rows** (completely cleared!).

---

## 2. The Nine Remaining Minimal Size-3 Frontier Triples

Every single one of the **1,568** size-$\le 2$ literal combinations is resolved (`0` remaining). The minimal size-3 frontier has collapsed from **36** triples down to **9**, each corresponding to a known forcing-axiom theorem or an active open problem in set-theoretic topology:

| # | Minimal Unresolved Size-3 Triple | Unresolved Cands. | Formal / Literature Status |
|---|---|---|---|
| 1 | $\|X\| \le \mathfrak{c} \land t \le \omega \land \neg\mathrm{SeqC}$ | 48 | **Refuted in Lean** under any of $\mathfrak{t}=\mathfrak{c}$, $\mathfrak{p}=\mathfrak{c}$, $\mathsf{MA}(\sigma\text{-centred})$, $2^{\aleph_1}>\mathfrak{c}$, $\mathsf{CH}$ (`|X| ≤ c ⇒ SeqC`). Requires a forcing model such as Dow–Fremlin (2007) random-real forcing (`t ≤ ω` small Efimov) or Dow–Pichardo-Mendoza; also refuted by $\mathsf{PFA}$ (Balogh 1989). |
| 2 | $\mathrm{ccc} \land \neg(t \le \omega) \land T_5^*$ | 44 | Separable subcase (`23` rows) **refuted in Lean** under $2^{\aleph_1}>\mathfrak{c}$ (Arhangel'skiĭ–Jones). Realising any separable row requires a forcing model of a $T_5^*$ maximal-tower compactification $\gamma\mathbb{N}$ (Nyikos–Soukup–Veličković 1995, refuted under $\mathsf{OCA}$ / $\mathsf{PFA}$); non-separable $\mathrm{ccc} \land \neg(t\le\omega) \land T_5^*$ is likewise refuted by $\mathsf{PFA}$ / open without forcing. |
| 3 | $\|X\| \le \mathfrak{c} \land \neg\mathrm{SeqC} \land T_5^*$ | 42 | **Refuted in Lean** under $\mathfrak{t}=\mathfrak{c}$ and $2^{\aleph_1}>\mathfrak{c}$. Also refuted under $\mathsf{PFA}$ (Nyikos–Soukup–Veličković 1995). Consistency of a $T_5^*$ small-cardinality Efimov / non-SeqC compactum is open / requires specialized forcing beyond Fedorchuk (1977). |
| 4 | $\neg\mathrm{hPar} \land T_5^* \land \mathrm{Cor}$ | 26 | The 6 `ccc` rows are **refuted in Lean** under both $\mathsf{MA}(\aleph_1)$ and $2^{\aleph_1}>\mathfrak{c}$ (Batch 9A). All 26 rows are refuted under $\mathsf{MA}(\aleph_1)$ (Gruenhage–Koszmider 1996b + Yakovlev), under $V=L$ (Balogh 1989 / Fleissner), and under $\mathsf{PFA}(S)[S]$ (Larson–Tall 2014). Whether $\mathrm{Cor} \land T_5^* \land \neg\mathrm{hPar}$ is even consistent (Arkhangel'skiĭ–Tall / Gruenhage–Koszmider problem) is a major open / deep-forcing problem. |
| 5 | $\mathrm{Sep} \land \neg(t \le \omega) \land T_5^*$ | 23 | **All 23 rows refuted in Lean** under $2^{\aleph_1}>\mathfrak{c}$ (and $\mathsf{CH}$) by Arhangel'skiĭ–Jones. Separable subcase of Triple #2; requires a forcing-constructed $T_5^*$ maximal-tower compactification $\gamma\mathbb{N}$ (Nyikos–Soukup–Veličković 1995; refuted under $\mathsf{OCA}$). |
| 6 | $\neg(t \le \omega) \land \neg\mathrm{Conv} \land T_5^*$ | 21 | **$T_5^*$ non-tight Efimov compacta — genuinely open!** Even under $\diamondsuit$, constructing a completely normal non-countably-tight Efimov compactum faces the Juhász–Szentmiklóssy stationary-remainder obstruction (adding a free $\omega_1$-sequence forces a non-normal closed copy or destroys $T_5^*$; see §4.4). |
| 7 | $\|X\| \le \mathfrak{c} \land \neg\mathrm{SeqC} \land \mathrm{hSep}$ | 12 | **All 12 rows refuted in Lean** under BOTH $\mathfrak{t}=\mathfrak{c} / 2^{\aleph_1}>\mathfrak{c}$ AND $\mathsf{MA}(\aleph_1)$ (Szentmiklóssy `hSep ⇒ T6*`). Also refuted under $\mathsf{PFA}$ (no S-spaces). Requires a $\neg\mathsf{CH}$ model with $2^{\aleph_1}=\mathfrak{c}$ and a small-cardinality hereditarily separable non-SeqC compactum (forcing / open). |
| 8 | $\neg\mathrm{hPar} \land T_5^* \land \mathrm{Eb}$ | 11 | Subsector of Triple #4 (`Eb ⊆ Cor`). Refuted under $\mathsf{MA}(\aleph_1)$ (Gruenhage–Koszmider 1996b + Yakovlev's Lean-verified covering theorem), $V=L$, and $\mathsf{PFA}(S)[S]$. No ZFC or standard-axiom construction is known (open / deep forcing; Tall, Pearl *OPIT II*). |
| 9 | $\neg(\|X\| \le \mathfrak{c}) \land \mathrm{SeqC} \land \mathrm{hSep}$ | 6 | **All 6 rows refuted in Lean** under $\mathsf{MA}(\aleph_1)$ (Szentmiklóssy `hSep ⇒ T6*`, hence `C1` and `|X| ≤ c`). This is the **Dow–Juhász (2021) open problem**: whether it is consistent with ZFC that there exists a hereditarily separable, sequentially compact Hausdorff space of cardinality $> \mathfrak{c}$! |

---

## 3. Complete Bucket-by-Bucket Audit of All 175 Remaining Unresolved Rows

Of the **175** remaining unresolved rows:
- **114 / 175 (`65.1%`)** are already formally refuted in Lean 4 by our conditional exclusion theorems (`t=c / 2^{ℵ₁}>c: |X|≤c ⇒ SeqC` hits 71; `MA(ℵ₁): ccc ∧ t≤ω ⇒ Sep` hits 29; `2^{ℵ₁}>c: Sep ∧ T5* ⇒ t≤ω` hits 23; `MA(ℵ₁): hSep ⇒ T6*` hits 20; `MA(ℵ₁): Cor ∧ ccc ⇒ Met` hits 6; `2^{ℵ₁}>c: Cor ∧ ccc ∧ T5* ⇒ T6*` hits 6; `2^{ℵ₁}>c: Sep ∧ Sc ∧ T5* ⇒ hSep` hits 3 — with overlaps).
- **All 61 / 175** remaining non-Lean-refuted rows are governed by deep forcing axioms ($\mathsf{MA}(\aleph_1)$ non-ccc Gruenhage–Koszmider, $V=L$, $\mathsf{PFA}$, $\mathsf{OCA}$, $\mathsf{PFA}(S)[S]$) or genuinely open problems in set-theoretic topology.

| Bucket | Total Unres. | Refuted in Lean 4 | Remaining (Non-Lean-Ref.) | Classification & Research Status |
|---|---:|---:|---:|---|
| **01.** `Eb ∧ T5* ∧ ¬hPar` | 11 | 0 | 11 | **Open / deep forcing.** Refuted under $\mathsf{MA}(\aleph_1)$ (Gruenhage–Koszmider 1996b + our Lean-verified Yakovlev theorem), $V=L$, and $\mathsf{PFA}(S)[S]$. No ZFC, $\mathsf{CH}$, $\diamondsuit$, or $\mathsf{MA}$ construction exists. |
| **02.** `Cor ∧ ¬Eb ∧ T5* ∧ ¬hPar` | 15 | 6 | 9 | **6 `ccc` rows refuted in Lean** under BOTH $\mathsf{MA}(\aleph_1)$ and $2^{\aleph_1}>\mathfrak{c}$ (Batch 9A). All 15 refuted under $\mathsf{MA}(\aleph_1)$, $V=L$, and $\mathsf{PFA}(S)[S]$. Same Arkhangel'skiĭ–Tall / Gruenhage–Koszmider barrier as Bucket 01. |
| **03.** `Sc ∧ ¬Cor` | 3 | 3 | 0 | **All 3 refuted in Lean** under $2^{\aleph_1}>\mathfrak{c}$ (both Arhangel'skiĭ–Jones and scattered-Jones). All 3 are `Sep ∧ ccc ∧ Sc ∧ T5* ∧ ¬hSep` (two `¬t≤ω` = NSV forcing $T_5^*$ maximal-tower $\gamma\mathbb{N}$, refuted under $\mathsf{OCA}$; one `t≤ω ∧ ¬Seq` = $\neg\mathsf{CH}$ $T_5^*$ non-hSep Ostaszewski-like compactum, refuted under $\mathsf{PFA}$). |
| **04a.** Efimov `|X| ≤ c` | 38 | 38 | 0 | **All 38 refuted in Lean** under $\mathfrak{t}=\mathfrak{c}$ and $2^{\aleph_1}>\mathfrak{c}$ (`|X|≤c ⇒ SeqC`). Every remaining row requires `t ≤ ω` (Dow–Fremlin random-real forcing / refuted by $\mathsf{PFA}$), `T5*` (refuted by $\mathsf{PFA}$ / open), `ccc ∧ ¬Sep` (refuted under $\mathsf{MA}(\aleph_1)$ when tight), or non-`ZD` separable small Efimov (`Fedorchuk77SepZd` is zero-dimensional, and its square/products fail `t≤ω` and `T5*`). |
| **04b.** Efimov `|X| > c ∧ t ≤ ω` | 6 | 3 | 3 | **All 6 are `ccc ∧ t≤ω ∧ T5* ∧ ¬hSep ∧ ¬Conv`** (3 non-separable refuted in Lean under $\mathsf{MA}(\aleph_1)$; all 6 refuted under $\mathsf{PFA}$ via Balogh 1989 / NSV 1995). Constructing a `T5* ∧ ¬hSep ∧ ccc` countably tight Efimov space is open even under $\diamondsuit$: every Fedorchuk-type `T5*` construction uses diamond guessing of countable sets and hence forces `hSep`, while measure-carrying (`MeasureFedorchuk`) and Parovičenko (`ParovicenkoEfimov`) constructions break `T5*`! |
| **04c.** Efimov `|X| > c ∧ ¬(t ≤ ω)` | 12 | 3 | 9 | **All 12 are `T5* ∧ ¬(t≤ω) ∧ ¬Conv` (open!).** The 3 `Sep` rows are refuted in Lean under $2^{\aleph_1}>\mathfrak{c}$. All 12 sit inside Triple #6: constructing a `T5*` non-countably-tight Efimov compactum is genuinely open (see §4.4 for the Juhász–Szentmiklóssy obstruction). |
| **05a.** `¬SeqC ∧ Conv ∧ |X| ≤ c` | 33 | 33 | 0 | **All 33 refuted in Lean** under $\mathfrak{t}=\mathfrak{c}$ and $2^{\aleph_1}>\mathfrak{c}$. Every row has either `t ≤ ω` (Triple #1: Dow–Fremlin random-real forcing / refuted by $\mathsf{PFA}$) or `T5*` (Triple #3: refuted by $\mathsf{PFA}$ / open). |
| **05b.** `¬SeqC ∧ Conv ∧ |X| > c` | 6 | 3 | 3 | **All 6 are `ccc ∧ T5* ∧ ¬(t≤ω) ∧ ¬SeqC ∧ Conv`.** The 3 `Sep` rows are refuted in Lean under $2^{\aleph_1}>\mathfrak{c}$; all 6 are refuted under $\mathsf{PFA}$ (Nyikos–Soukup–Veličković 1995). Realising any of them requires forcing a `T5*` non-SeqC `ccc` compactum of uncountable tightness (Triple #2). |
| **06.** `hSep ∧ SeqC ∧ ¬Sc` | 8 | 8 | 0 | **All 8 refuted in Lean** under $\mathsf{MA}(\aleph_1)$ (`hSep ⇒ T6*`). Splits cleanly into: (i) **6 rows** with `|X| > c ∧ hSep ∧ SeqC` — the **Dow–Juhász (2021) open problem** (Triple #9); and (ii) **2 rows** with connected `C1/FU ∧ hSep ∧ T5* ∧ ¬hPar` (unsettled open problem; see §4.1–§4.2). |
| **07.** `C1 ∧ ¬Cor ∧ ¬hSep` | 3 | 1 | 2 | **All 3 are connected `C1 ∧ T5* ∧ ¬hPar`** (`¬ccc`, `ccc ∧ ¬Sep`, `Sep`; the `ccc ∧ ¬Sep` row is refuted in Lean under $\mathsf{MA}(\aleph_1)$). Whether a connected, first-countable, completely normal, non-hereditarily-paracompact compactum exists is an open problem (Larson 2007, *OPIT II*, p. 198; see §4.1 for verified obstructions). |
| **08.** `FU ∧ ¬C1 ∧ ¬Cor ∧ ¬Sc ∧ ¬hSep` | 4 | 1 | 3 | **All 4 are connected `FU ∧ ¬C1 ∧ T5* ∧ ¬hPar`** (the `ccc ∧ ¬Sep` row is refuted in Lean under $\mathsf{MA}(\aleph_1)$). Same connected-$T_5^*$ barrier as Bucket 07 (Katětov's theorem kills $T_5^*$ on cones $\mathrm{Cone}(X)$ whenever $X$ is non-metrizable, and naive connected $Q$-set compactifications fail normality; see §4.1). |
| **10.** `t ≤ ω ∧ ¬Seq ∧ ¬Sc ∧ ¬hSep` | 18 | 6 | 12 | **All 18 are `|X| > c ∧ w ≤ c ∧ t ≤ ω ∧ ¬Seq ∧ SeqC ∧ ¬hSep`** (6 `ccc ∧ ¬Sep` rows refuted in Lean under $\mathsf{MA}(\aleph_1)$). All 18 are refuted under $\mathsf{PFA}$ (Balogh 1989: compact `t≤ω` $\Rightarrow$ `Seq`, and `t≤ω ∧ SeqC` spaces of size $> \mathfrak{c}$ cannot exist under $\mathsf{PFA}$). Under $\diamondsuit$, Ostaszewski-like constructions have cardinality $\aleph_1 = \mathfrak{c}$, whereas obtaining $|X| > \mathfrak{c}$ without losing `SeqC` (or falling into Efimov $\neg\mathrm{SeqC}$) is tightly coupled to the Dow–Juhász (2021) large-cardinality `t≤ω ∧ SeqC` problem! |
| **11.** `Rad ∧ ¬(t ≤ ω) ∧ ¬Sc` | 6 | 3 | 3 | **All 6 are `ccc ∧ Rad ∧ ¬(t≤ω) ∧ T5*`.** The 3 `Sep` rows are refuted in Lean under $2^{\aleph_1}>\mathfrak{c}$; all 6 sit inside Triple #2 (refuted under $\mathsf{OCA}$ / $\mathsf{PFA}$ via Nyikos–Soukup–Veličković 1995; requires a forcing-constructed $T_5^*$ selective tower $\gamma\mathbb{N}$). |
| **12.** `SeqC ∧ ¬(t ≤ ω) ∧ ¬Rad ∧ ¬Sc` | 12 | 6 | 6 | **All 12 are `ccc ∧ T5* ∧ ¬(t≤ω) ∧ SeqC ∧ ¬Rad`.** The 6 `Sep` rows are refuted in Lean under $2^{\aleph_1}>\mathfrak{c}$; all 12 sit inside Triple #2 (refuted under $\mathsf{OCA}$ / $\mathsf{PFA}$ via Nyikos–Soukup–Veličković 1995). |
| **Total** | **175** | **114** | **61** | **Every remaining row is either Lean-refuted (114), deep-forcing-refuted ($\mathsf{PFA}$ / $\mathsf{OCA}$ / $\mathsf{MA}(\aleph_1)$ / $V=L$), or an active open problem.** |

---

## 4. Moderate-Effort Investigations & Verified Obstructions on the Open Frontier

During Batches 8 and 9, we actively investigated several of the most tempting remaining open rows before classifying them as genuine research barriers. We record the concrete obstructions we uncovered so future sessions do not repeat dead ends:

### 4.1 Connected `C1` / `FU` Compacta with `T5* ∧ ¬hPar` (Buckets 06 #7–8, 07, 08)
- **Why cones fail:** By Katětov's obstruction (Lean-verified), $\mathrm{Cone}(X)$ fails $T_5^*$ whenever $X$ is non-metrizable (since $\mathrm{Cone}(X)$ contains $X \times [0, 1]$, hence $X \times (\omega+1)$).
- **Connected Cantor-tree / manifold compactification obstruction (proved in ZFC by Worker 8B):** Attempting to build a connected $T_5^*$ first-countable space as $K(Q) = \mathbb{T} \cup Q \cup 2^\omega$ or $\alpha(\mathbb{T} \cup Q)$ (attaching a $Q$-set of leaves to a locally compact, locally connected $\sigma$-compact open dense manifold/tree $M$) is **provably impossible in ZFC**: in any compact Hausdorff space $K$ containing a locally compact, locally connected $\sigma$-compact open dense subspace $M$, the remainder $K \setminus M$ has at most countably many isolated points (whereas $Q$ would form an uncountable discrete subspace of $K \setminus M$).
- **Polar blow-up / Prüfer surface on a $Q$-set fails normality:** Replacing each point $q \in Q \subseteq \mathbb{R}$ by a semicircle/ray of approach angles fails normality (and hence $T_5^*$) because $A = \{(q, \pi/4) : q \in Q\}$ and $B = \{(q, \pi/2) : q \in Q\}$ have unavoidable crossing open wedges in the upper half-plane.
- **Status:** Open problem in general topology (cf. Larson 2007, *Open Problems in Topology II*, p. 198, on whether a connected $T_5^*$ first-countable non-metrizable / non-$\mathrm{hPar}$ compactum exists without special manifold-forcing constructions such as Nyikos's long pipes / non-metrizable manifolds).

### 4.2 Erratum Caught on Gruenhage–Nyikos Squares $D(Q)^2$ and Naive 2-to-1 Resolutions
- While investigating `C1 ∧ hSep ∧ T5* ∧ ¬hPar` (Bucket 06), we discovered an erratum in the `v0.5.0` monograph prose (`thm:gruenhage-nyikos`): the Gruenhage–Nyikos square $D(Q)^2$ is **`¬hSep`** (not `hSep`), because its anti-diagonal $\{(q, 0), (q, 1)\}$ / reversed-parity diagonal has an uncountable discrete subspace of size $\aleph_1$ (our Lean formalisation already had the correct `¬hSep` value!).
- Similarly, naive 2-to-1 resolutions $K \times \{0, 1\}$ with disjoint $U_0(x), U_1(x)$ always have an uncountable discrete anti-diagonal $\Delta^*$ and fail `hSep`.
- Replacing $D(Q)^2$ with the $\mathsf{CH}$ Luzin compact S-space `LuzinCompactS` $= (P \times \{1\}) \cup (C \times \{0\})$ (Worker 9B) cleanly solved the disconnected `C1 ∧ hSep ∧ T5* ∧ ¬hPar` rows (`ZD` and `¬ZD ∧ ¬C`), leaving only the connected rows (`C1/FU ∧ hSep ∧ T5* ∧ ¬hPar`) genuinely open.

### 4.3 Non-`ccc` Arkhangel'skiĭ–Tall / Gruenhage–Koszmider Exclusion (Buckets 01 & 02)
- In Batch 9A, we proved the ZFC Šapirovskiĭ bound $|RO(X)| \le \mathfrak{c}$ for `Cmp ∧ T2 ∧ T5* ∧ ccc` and deduced $2^{\aleph_1} > \mathfrak{c} \vdash \mathrm{Cor} \land \mathrm{ccc} \land T_5^* \Rightarrow T_6^* \land \mathrm{hPar}$, closing all 6 `ccc` rows of Bucket 02 under both $\mathsf{MA}(\aleph_1)$ and $2^{\aleph_1} > \mathfrak{c}$.
- For the remaining 20 non-`ccc` rows (`11` in `Eb ∧ T5* ∧ ¬hPar` and `9` in `Cor ∧ ¬Eb ∧ ¬ccc ∧ T5* ∧ ¬hPar`), Gruenhage–Koszmider's (1996b) $\mathsf{MA}(\aleph_1)$ refutation requires a delicate Balogh-style elementary-submodel reduction to locally compact meta-Lindelöf spaces of weight $\aleph_1$ paired with a custom $\mathrm{ccc}$ club-filtration forcing poset (not available in our local reference library), while its consistency in any model of ZFC remains an active research frontier (refuted in $V=L$, under $\mathsf{MA}(\aleph_1)$, and under $\mathsf{PFA}(S)[S]$).

### 4.4 `T5*` Non-Tight Efimov Compacta (Bucket 04c) and `T5* ∧ ccc ∧ ¬hSep` Tight Efimov (Bucket 04b)
- In Batch 8F, Worker 8F succeeded in constructing non-tight Efimov compacta (`EfimovNonTightOrd` and its `Sep` / `ccc ∧ ¬Sep` / `¬ccc`, `w≤c` / `w>c`, `ZD` / `¬ZD` / `C` variants) by embedding $\omega_1 + 1$ into a Fedorchuk-style inverse system — clearing 12 of the 24 rows in Bucket 04c and completely eliminating the size-3 triple `¬(t≤ω) ∧ ¬Conv ∧ ¬βℕ`.
- However, all 12 remaining rows of Bucket 04c require **`T5* ∧ ¬(t≤ω) ∧ ¬Conv`** (Triple #6). By Arhangel'skiĭ's free-sequence theorem, any compactum failing $t \le \omega$ contains an uncountable free sequence $(x_\alpha)_{\alpha < \omega_1}$ (a copy of an ordinal/free-sequence spine); preserving $T_5^*$ across the interaction between an uncountable free sequence and a Fedorchuk splitting mechanism without introducing a convergent sequence or a copy of $\beta\mathbb{N}$ runs directly into the Juhász–Szentmiklóssy stationary-remainder obstruction and remains an open problem.
- Likewise, the 6 remaining rows of Bucket 04b all require **`ccc ∧ t≤ω ∧ T5* ∧ ¬hSep ∧ ¬Conv`**: every Fedorchuk-style $\diamondsuit$ construction proving $T_5^*$ seals all countable sets and forces `hSep`, while breaking `hSep` while retaining `ccc` (via measure-carrying inverse limits in Batch 9D or Parovičenko quotients in Batch 8F) breaks $T_5^*$.

### 4.5 Large-Cardinality `t≤ω ∧ SeqC` Compacta (Buckets 06 #1–6 & 10)
- Every single one of the 6 remaining `hSep ∧ |X| > c ∧ SeqC` rows (Bucket 06, Triple #9) is the **Dow–Juhász (2021) open problem**: whether a hereditarily separable sequentially compact Hausdorff space of cardinality $> \mathfrak{c}$ can exist in any model of ZFC.
- All 18 remaining rows of Bucket 10 (`|X| > c ∧ w ≤ c ∧ t ≤ ω ∧ ¬Seq ∧ SeqC ∧ ¬hSep`) are its non-`hSep` sibling: refuted under $\mathsf{PFA}$ (Balogh 1989), and requiring a large-cardinality (`> c`) countably tight, sequentially compact, non-sequential compactum of weight $\le \mathfrak{c}$. Standard $\diamondsuit$ Ostaszewski spaces have cardinality $\aleph_1 = \mathfrak{c}$, while products with large spaces either break $t \le \omega$ (e.g. $\beta\mathbb{N}$, $[0,1]^{\omega_1}$) or break $\mathrm{SeqC}$ (e.g. $F_\diamondsuit$).

---

## 5. Summary Assessment

With **423 / 598 (`70.7%`)** profiles formally resolved in Lean 4, **0 / 1,568** unresolved size-$\le 2$ combinations, **10** structural layers at **100%**, **114 / 175 (`65.1%`)** unresolved rows already refuted by Lean-verified conditional exclusion theorems, and all **9** remaining size-3 frontier triples reduced to landmark forcing/open problems (Dow–Fremlin random-real forcing, Dow–Juhász 2021, Nyikos–Soukup–Veličković 1995, Arkhangel'skiĭ–Tall / Gruenhage–Koszmider 1996b, $T_5^*$ non-tight Efimov, and connected `C1/FU ∧ T5* ∧ ¬hPar`), the remaining frontier of the `compact-hausdorff` table now cleanly represents genuine research problems rather than unharvested textbook or folklore constructions.

---

*This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.*
