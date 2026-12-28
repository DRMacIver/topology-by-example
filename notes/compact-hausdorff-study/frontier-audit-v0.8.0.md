# Compact Hausdorff & Set Theory Monographs — Frontier Audit (`v0.8.0` / `v0.3.0`)

**Date:** 2026-12-07
**Compact Hausdorff Monograph:** `monographs/wip/compact-hausdorff/` (`v0.8.0`)
**Set Theory Monograph:** `monographs/wip/set-theory-by-example/` (`v0.3.0`)

---

## 1. Executive Summary

### 1.1 Compact Hausdorff Study (`compact-hausdorff`, `v0.8.0`)
- **Resolved candidates:** **426 / 598 (`71.2%`)** — **179 ZFC** (`29.9%`) + **247 conditional-only** (`41.3%`).
  - `diamond` ($\diamondsuit$): **135**
  - $\mathfrak{s}/2^{\aleph_1}$ regimes (including 9 combined with `binary-souslin-tree`): **43**
  - `ch` ($\mathsf{CH}$): **29**
  - `binary-souslin-tree` ($\mathsf{ST}$): **19**
  - `bounding-number-aleph-one` ($\mathfrak{b} = \aleph_1$): **11**
  - `martins-axiom-sigma-centred ∧ ~ch` (including 2 combined with `binary-souslin-tree`): **7**
  - `martins-axiom-aleph-one ∧ nsv-tower` (`nsv-gamma-n-compact` + sums): **3**
- **Remaining unresolved candidates:** **172 / 598 (`28.8%`)**, of which **111 / 172 (`64.5%`)** are formally refuted in Lean 4 by our conditional exclusion theorems.
- **Minimal unresolved frontier:**
  - **Size-1 and Size-2:** **0 / 1,568 (`100.0%` resolved)**
  - **Size-3:** **7 minimal triples** (down from 36 in `v0.5.0` and 9 in `v0.6.0`, after `nsv-gamma-n-compact` eliminated both `ccc ∧ ~(t≤ω) ∧ T5*` and `Sep ∧ ~(t≤ω) ∧ T5*`).
- **Complete structural layers (10 / 28 at `100%`):** `Fin` (2/2), `Cnt` (3/3), `Met` (8/8), `βℕ` (47/47), `T6*` (25/25), `hPar` (57/57), `LO` (25/25), `Dy` (26/26), `ED` (7/7), `F` (13/13); plus `Sc` at **39 / 43 (`90.7%`)**, `C1` at **66 / 79 (`83.5%`)**, `Rad` at **179 / 218 (`82.1%`)**, `Seq` at **155 / 190 (`81.6%`)**, `FU` at **136 / 171 (`79.5%`)**, `SeqC` at **276 / 353 (`78.2%`)**, `Eb` at **30 / 41 (`73.2%`)**, `hSep` at **49 / 69 (`71.0%`)**, and `Cor` at **57 / 83 (`68.7%`)**.
- **Base spaces:** **105** (`50` ZFC base spaces + `55` conditional-recipe spaces: `52` requiring axioms beyond ZFC and `3` ZFC partner spaces).

### 1.2 Set Theory & Forcing Library (`set-theory-by-example`, `v0.3.0`)
- **Tracked axioms:** **19** (Group A: `CH`, `c=ℵ₂`, `ℵ₂<c`, `ℵ_ω≤c`, `ℵ_ω≤2^c`, `2^{ℵ₁}=c`; Group B: `𝔟=ℵ₁`, `𝔱=ℵ₁`, `𝔱=c`, `𝔰=ℵ₁`, `𝔭=c`, `𝔡=ℵ₁`; Group C: `MA(σ-centred)`, `MA(ℵ₁)`, `OCA(ℵ₁)`; Group D: `⋄`, `ST`, `♣*`, `NSV`).
- **Machine-checked countable transitive models:** **12** (Models 1, 2, 3, 4, 5a, 5b, 6, 7a, 7b, 8, 9, 10).
- **Simultaneous-satisfiability matrix:** **199 / 228 (`87.3%`)** cells verified — **68 / 68 (`100%`)** on Models 1–4 across all 17 non-`NSV`/`OCA` axioms, and **19 / 19 (`100%`)** on Models 6 and 8.
- **Full syntactic ZFC independence:** **19 / 19 (`100%`, 38 unprovability theorems)**, including `ExistsNSVTower`, `OCAAleph1In`, and `DominatingNumberEqAleph1In`.
- **Direct Lean forcing certification of `content/consistency.yaml`:** **14 / 14 (`100%`)**.
- **van Douwen diagram separations:** Models 1, 9, 2, 7b, and 4 realise five strictly distinct cardinal-characteristic regimes (including $\mathfrak{b} = \mathfrak{s} = \mathfrak{d} = \aleph_1 < \mathfrak{c} = \aleph_2$ in random-real Model 9 and $\mathfrak{b} = \mathfrak{s} = \aleph_1 < \mathfrak{d} = \mathfrak{c} = \aleph_2$ in Cohen Model 2).

---

## 2. What Batches 10–11 and Forcing Batch 3 Added Since `v0.6.0`

| Module | Key Verified Theorems & Models | Impact |
|---|---|---|
| `Forcing/CountablyClosed/Models.lean` | Countably closed forcing (`Add(ω₁, κ)`), Models 5a & 5b, Cohen preservation of `𝔰 = ℵ₁` and `ST` | Certified `ST ∧ 𝔰=ℵ₁ ∧ 2^{ℵ₁}>c` and `CH ∧ ℵ_ω≤2^c` |
| `Forcing/NSVTower/Model.lean` | Three-step ccc forcing Model 6 ($L[\mathrm{Add}(\omega, 1)][\mathbb{Q}_{\mathsf{NSV}}][\mathsf{MA}(\aleph_1)]$) | Certified `MA(ℵ₁) ∧ NSV` inside Lean 4 (`19/19` profile) |
| `Spaces/CompactHausdorffBatch10NSVGammaN.lean` | `NsvGammaNCompact.Space` ($K_{\mathrm{NSV}} = \alpha(\gamma\mathbb{N}(A))$) + `oca_not_completelyNormal_gammaN` | +3 resolved profiles (`423 → 426`), eliminated 2 size-3 triples (`9 → 7`), `Sc` → `39/43` (`90.7%`) |
| `Forcing/{MartinAxiom/CentredModel, CountablyClosed/Models, Examples/StemForcing/Model}` (then one file) | Kunen VII Ex. H10 (`fsIter_sigmaCentred_preserves_binarySouslinTree`), Models 7a & 7b, open matrix cells (`♣*`, `⋄`, `¬(ℵ_ω≤2^c)`, `ExistsNSVTower`) | **14 / 14 (`100%`)** certification of `content/consistency.yaml` |
| `Forcing/{OCAZFC, OpenColouring}` (then one file on the open colouring model) | `OCAAleph1In`, internal NSV Theorem 1.1, pure-CH ccc poset $\mathbb{Q}(Y, K_0)$, Model 8 ($\mathsf{OCA}(\aleph_1) + \mathsf{MA}(\aleph_1) + \neg\mathsf{NSV}$) | Full syntactic ZFC independence of **both** `ExistsNSVTower` and `OCAAleph1In` (`19/19` profile) |
| `Forcing/Examples/RandomAndLargeMA.lean` | `DominatingNumberEqAleph1In`, van Douwen $\mathfrak{s} \le \mathfrak{d}$, Cohen separation ($\mathfrak{b}=\mathfrak{s}=\aleph_1 < \mathfrak{d}=\aleph_2$), Model 9 ($L[\mathrm{Random}(\omega_2)]$, $\omega^\omega$-bounding), Model 10 (length-$\aleph_{\omega+1}$ $\mathsf{MA}(\aleph_1) + \aleph_\omega \le \mathfrak{c}$) | Random-real forcing foundation for Dow–Fremlin (2007) + large-continuum `MA(ℵ₁)` + full van Douwen separations |
| `Theorems/CompactHausdorffBatch11LocallyCompactParacompact.lean` | 26 theorems: clopen Lindelöf / star-countable criteria, Tall (1974) ZFC + `MA(ℵ₁)` locally-ccc metalindelöf paracompactness, Michael–Nagami reduction, Fodor's lemma, Type I metalindelöf paracompactness from $\aleph_1$-cwH, Peg Daniels (1983) ZFC boundedly-metacompact theorem for covers of size $\le \aleph_1$ | Isolates the exact two remaining gaps for full Gruenhage–Koszmider (1996b) under `MA(ℵ₁)` |

---

## 3. The Seven Remaining Minimal Size-3 Frontier Triples

Every one of the **1,568** size-$\le 2$ literal combinations is resolved (`0` remaining). The **7** remaining size-3 triples are:

| # | Minimal Unresolved Size-3 Triple | Unresolved Cands. | Formal / Literature Status |
|---|---|---:|---|
| 1 | $\|X\| \le \mathfrak{c} \land t \le \omega \land \neg\mathrm{SeqC}$ | 48 | **All 48 refuted in Lean** under $\mathfrak{t}=\mathfrak{c}$, $\mathfrak{p}=\mathfrak{c}$, $\mathsf{MA}(\sigma\text{-centred})$, $2^{\aleph_1}>\mathfrak{c}$, $\mathsf{CH}$. Consistency requires random-real forcing (Dow–Fremlin 2007; Model 9 now built in `RandomAndLargeMA.lean`). |
| 2 | $\|X\| \le \mathfrak{c} \land \neg\mathrm{SeqC} \land T_5^*$ | 42 | **All 42 refuted in Lean** under $\mathfrak{t}=\mathfrak{c}$ and $2^{\aleph_1}>\mathfrak{c}$; refuted under $\mathsf{PFA}$ (NSV 1995). Consistency open / deep forcing. |
| 3 | $\neg\mathrm{hPar} \land T_5^* \land \mathrm{Cor}$ | 26 | **6 `ccc` rows refuted in Lean** under both $\mathsf{MA}(\aleph_1)$ and $2^{\aleph_1}>\mathfrak{c}$. All 26 refuted under $\mathsf{MA}(\aleph_1)$ (Gruenhage–Koszmider 1996b + Yakovlev; 26 partial theorems now in Batch 11), $V=L$, and $\mathsf{PFA}(S)[S]$. Consistency is the Arkhangel'skiĭ–Tall / Gruenhage–Koszmider problem. |
| 4 | $\neg(t \le \omega) \land \neg\mathrm{Conv} \land T_5^*$ | 21 | **$T_5^*$ non-tight Efimov compacta — genuinely open** (Juhász–Szentmiklóssy 1992 obstruction). |
| 5 | $\|X\| \le \mathfrak{c} \land \neg\mathrm{SeqC} \land \mathrm{hSep}$ | 12 | **All 12 refuted in Lean** under both $\mathfrak{t}=\mathfrak{c} / 2^{\aleph_1}>\mathfrak{c}$ and $\mathsf{MA}(\aleph_1)$. Refuted under $\mathsf{PFA}$; consistency open. |
| 6 | $\neg\mathrm{hPar} \land T_5^* \land \mathrm{Eb}$ | 11 | Subsector of Triple #3 (`Eb ⊆ Cor`). Same Arkhangel'skiĭ–Tall / Gruenhage–Koszmider barrier. |
| 7 | $\neg(\|X\| \le \mathfrak{c}) \land \mathrm{SeqC} \land \mathrm{hSep}$ | 6 | **All 6 refuted in Lean** under $\mathsf{MA}(\aleph_1)$. The **Dow–Juhász (2021) open problem**. |

---

## 4. Bucket-by-Bucket Summary of All 172 Remaining Unresolved Rows

- **111 / 172 (`64.5%`)** are formally refuted in Lean 4 by our conditional exclusion theorems (`t=c / 2^{ℵ₁}>c: |X|≤c ⇒ SeqC` hits 71; `MA(ℵ₁): ccc ∧ t≤ω ⇒ Sep` hits 29; `2^{ℵ₁}>c: Sep ∧ T5* ⇒ t≤ω` hits 20 [down from 23 after `nsv-gamma-n-compact`]; `MA(ℵ₁): hSep ⇒ T6*` hits 20; `MA(ℵ₁): Cor ∧ ccc ⇒ Met` hits 6; `2^{ℵ₁}>c: Cor ∧ ccc ∧ T5* ⇒ T6*` hits 6; `2^{ℵ₁}>c: Sep ∧ Sc ∧ T5* ⇒ hSep` hits 2 — with overlaps).
- **All 61 / 172** remaining non-Lean-refuted rows fall into exactly four hard frontiers:
  1. **20 non-`ccc` rows of `Cor/Eb ∧ T5* ∧ ¬hPar`** (Buckets 01–02): governed by Gruenhage–Koszmider (1996b) under $\mathsf{MA}(\aleph_1)$, $V=L$, and $\mathsf{PFA}(S)[S]$. Batch 11 formalises 26 core structure theorems (Tall, `MA(ℵ₁)` locally-ccc metalindelöf, Michael–Nagami, Fodor + Type I metalindelöf from $\aleph_1$-cwH, Peg Daniels boundedly metacompact for size $\le \aleph_1$), isolating the exact two remaining gaps:
     - deriving $\aleph_1$-cwH under $\mathsf{MA}(\aleph_1)$ for normal locally compact metalindelöf spaces of unbounded order; and
     - reflecting non-paracompactness from covers of arbitrary cardinality down to $\le \aleph_1$ (Dow–Tall–Weiss reflection).
  2. **12 large-cardinality `t≤ω ∧ ¬Seq ∧ SeqC ∧ ¬hSep` rows** (Bucket 10): refuted under $\mathsf{PFA}$ (Balogh 1989) and coupled to Dow–Juhász (2021).
  3. **24 non-separable `T5* ∧ ¬(t≤ω)` or `ccc ∧ t≤ω ∧ T5* ∧ ¬hSep` Efimov/non-tight rows** (Buckets 04b, 04c, 05b, 11, 12; note Bucket 03 dropped from 3 to 2 and Bucket 11 dropped from 6 to 4 after `nsv-gamma-n-compact`): governed by Juhász–Szentmiklóssy (1992) or $\mathsf{PFA}$/$\mathsf{OCA}$.
  4. **5 non-Lean-refuted connected `C1/FU ∧ T5* ∧ ¬hPar` rows** (part of 9 total across Buckets 06–08): genuinely open (Larson 2007, *OPIT II*, p. 198), with four verified ZFC obstructions documented in `frontier-audit-v0.6.0.md` §4.1.

---

*This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.*
