# Compact Hausdorff Study — Frontier Audit (`v0.9.0`)

**Date:** 2026-12-07
**Compact Hausdorff Monograph:** `monographs/wip/compact-hausdorff/` (`v0.9.0`)
**Set Theory Monograph:** `monographs/wip/set-theory-by-example/` (`v0.3.0`)

---

## 1. Executive Summary (`v0.9.0`)

- **Resolved candidates:** **436 / 598 (`72.9%`)** — **179 ZFC** (`29.9%`) + **257 conditional-only** (`43.0%`, **+10** new profiles in Batch 12).
  - `diamond` ($\diamondsuit$): **137** (+2)
  - $\mathfrak{s}/2^{\aleph_1}$ regimes (including 10 combined with `binary-souslin-tree`): **44** (+1)
  - `ch` ($\mathsf{CH}$): **32** (+3)
  - `binary-souslin-tree` ($\mathsf{ST}$): **19**
  - `bounding-number-aleph-one` ($\mathfrak{b} = \aleph_1$): **11**
  - `martins-axiom-sigma-centred ∧ ~ch` (including 3 combined with `binary-souslin-tree`): **11** (+4)
  - `martins-axiom-aleph-one ∧ nsv-tower`: **3**
- **Remaining unresolved candidates:** **162 / 598 (`27.1%`)**, of which **106 / 162 (`65.4%`)** are formally refuted in Lean 4 by our conditional exclusion theorems, leaving **56** non-Lean-refuted candidates (down from 61).
- **Minimal unresolved frontier:**
  - **Size-1 and Size-2:** **0 / 1,568 (`100.0%` resolved)**
  - **Size-3:** **7 minimal triples**
- **Complete structural layers (10 / 28 at `100%`):** `Fin` (2/2), `Cnt` (3/3), `Met` (8/8), `βℕ` (47/47), `T6*` (25/25), `hPar` (57/57), `LO` (25/25), `Dy` (26/26), `ED` (7/7), `F` (13/13).
- **Major layer milestones in `v0.9.0`:**
  - **100% of non-Corson `C1` and `FU` profiles resolved!** (`C1`: `70/79 = 88.6%`, all 9 remaining inside `Cor/Eb ∧ T5* ∧ ¬hPar`; `FU`: `145/171 = 84.8%`, all 26 remaining inside `Cor/Eb ∧ T5* ∧ ¬hPar`).
  - `Sc` `39/43` (`90.7%`), `Seq` `164/190` (`86.3%`), `Rad` `188/218` (`86.2%`), `SeqC` `285/353` (`80.7%`), `Conv` `367/474` (`77.4%`), `ZD` `176/231` (`76.2%`), `hSep` `51/69` (`73.9%`), `Eb` `30/41` (`73.2%`), `t≤ω` `255/360` (`70.8%`), `C` `130/184` (`70.7%`), `Cor` `57/83` (`68.7%`).
- **Base spaces:** **109** (`50` ZFC + `59` conditional-only: `56` requiring axioms beyond ZFC + `3` ZFC partner spaces).

---

## 2. What Batch 12 Added Since `v0.8.0`

| Module | Key Verified Constructions & Theorems | Impact |
|---|---|---|
| `Spaces/CompactHausdorffBatch12ConnectedT5.lean` | ZFC engine (`perfectlyNormalSpace_prod_unitInterval`, `completelyNormalSpace_onePoint_prod_Ioc`, `frechetUrysohnSpace_onePoint_prod_Ioc`); `ConeMrowkaQSet.Space` ($\mathsf{MA}(\sigma\text{-centred}) \land \neg\mathsf{CH}$); `ConeKunenLine.Space` ($\mathsf{CH}$); `LuzinCombCompact.Space` ($\mathsf{CH}$) | **+9 resolved profiles** — clears **100% of Bucket 07 (3/3)**, **100% of Bucket 08 (4/4)**, and **Bucket 06 #7–8 (2/2)**; eliminates all 5 previously non-Lean-refuted connected `C1/FU ∧ T5* ∧ ¬hPar` rows! |
| `Spaces/CompactHausdorffBatch12SuslinFedorchuk77.lean` | ZFC irreducible-preimage lemma (`exists_minimal_closed_surj`, `ccc_of_irreducible_surj`), ZFC `prod_not_hasNontrivialConvergentSequence`, ZFC countable-closure Katětov theorem (`perfectlyNormalSpace_of_completelyNormalSpace_prod_of_infinite_compact`); `IrredSuslinFedorchuk77.Space` ($\mathsf{ST} \land \mathfrak{s}=\aleph_1 \land 2^{\aleph_1}=\mathfrak{c}$, Model 2) | **+1 resolved profile** in Bucket 04a (`\|X\|≤c ∧ w≤c ∧ ccc ∧ ¬Sep ∧ ZD ∧ ¬Conv ∧ ¬βℕ`) |
| `Theorems/CompactHausdorffBatch12GruenhageKoszmider.lean` | 15 pure ZFC theorems (2,583 lines): full **Balogh–Fleissner–Shelah ZFC theorem** (`normal_locallyCompact_t2_metalindelof_paracompact_of_cwh`, arbitrary regular and singular cardinals), `corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh`, `eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh`, `corsonCompact_weightLeAlephOne_completelyNormal_hereditarilyParacompact_of_open_alephOneCWH`, `normal_locallyCompact_t2_metacompact_sigmaClosedParacompact_of_card_le_alephOne` | **Eliminates the arbitrary-cardinality reflection gap above $\aleph_1$ completely in ZFC**; reduces the entire 20-row non-ccc `Cor/Eb ∧ T5* ∧ ¬hPar` exclusion to a single `cwH` lemma under $\mathsf{MA}(\aleph_1)$ or $V = L$. |

---

## 3. Exact Audit of All 162 Remaining Unresolved Candidates

- **106 / 162 (`65.4%`)** are formally refuted in Lean 4 by our conditional exclusion theorems (`t=c / 2^{ℵ₁}>c: |X|≤c ⇒ SeqC` hits 70; `MA(ℵ₁): ccc ∧ t≤ω ⇒ Sep` hits 27; `2^{ℵ₁}>c: Sep ∧ T5* ⇒ t≤ω` hits 20; `MA(ℵ₁): hSep ⇒ T6*` hits 18; `MA(ℵ₁) & 2^{ℵ₁}>c: Cor ∧ ccc ⇒ Met/T6*` hits 6; `2^{ℵ₁}>c: Sep ∧ Sc ∧ T5* ⇒ hSep` hits 2 — with overlaps).
- **All 56 / 162** remaining non-Lean-refuted candidates now fall into **only three** deep forcing / open-problem sectors (Buckets 07 and 08 are **completely empty**, and Bucket 06 contains **only** the 6 Dow–Juhász rows):
  1. **20 non-ccc rows of `Cor/Eb ∧ T5* ∧ ¬hPar`** (Buckets 01–02): reduced in ZFC by Batch 12C to `cwH` of open subspaces; refuted under $\mathsf{MA}(\aleph_1)$ (Gruenhage–Koszmider 1996b), $V = L$ (Fleissner), and $\mathsf{PFA}(S)[S]$ (Larson–Tall 2014). Note that Gruenhage–Koszmider's (1996a) counterexample is normal ($T_4$) but not hereditarily normal ($T_5^*$), so consistency of `Cor/Eb ∧ T5* ∧ ¬hPar` remains open.
  2. **12 large-cardinality `t≤ω ∧ ¬Seq ∧ SeqC ∧ ¬hSep` rows** (Bucket 10, part of 18 total rows): refuted under $\mathsf{PFA}$ (Balogh 1989) and tightly coupled to Dow–Juhász (2021).
  3. **24 non-separable `T5* ∧ ¬(t≤ω)` or `ccc ∧ t≤ω ∧ T5* ∧ ¬hSep` Efimov/non-tight rows** (Buckets 04b, 04c, 05b, 11, 12): governed by Juhász–Szentmiklóssy (1992) or $\mathsf{PFA}$/$\mathsf{OCA}$.

### Mathematical Obstructions Verified During Batch 12 Research (Saved Dead Ends)
- **Ground-model $\sigma$-complete Boolean algebras in $L[\mathrm{Random}(\omega_2)]$ fail `t≤ω`:** Any infinite $\sigma$-complete Boolean algebra $\mathcal{B} \in V$ (including $(\mathcal{P}(\omega)/\mathrm{fin})^V$ in Dow–Fremlin 2007 and $\mathrm{MeasAlg}^V$) contains an independent family of size $\omega_1$, so $\mathrm{St}(\mathcal{B})^{V[G]}$ maps continuously onto $2^{\omega_1}$ and therefore has uncountable tightness (`¬(t≤ω)`). Realising Triple #1 (`|X|≤c ∧ t≤ω ∧ ¬SeqC`) requires a countably tight non-$\sigma$-complete $T$-algebra construction.
- **Plain $\diamondsuit_{\omega_1}$ vs. $\diamondsuit(S)$ for Fleissner's `ℵ₁`-cwH theorem:** Fleissner's (1974) theorem that normal first-countable spaces are $\aleph_1$-cwH requires $\diamondsuit(S)$ for arbitrary stationary sets $S \subseteq \omega_1$ (as in $V = L$), not merely $\diamondsuit_{\omega_1}$.
- **Connected / non-radial variants of `K_NSV` (Buckets 03, 11, 12):** Crossing $\gamma\mathbb{N}(A)$ with $(0, 1]$ breaks $T_5^*$ because $\gamma\mathbb{N}(A)$ contains a closed copy of $\omega_1$ (and $\omega_1 \times [0, 1]$ fails $T_5^*$), while under $\mathsf{MA}(\aleph_1)$ $\mathfrak{p} > \aleph_1$ automatically forces `K_NSV` to be radial.

---

*This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.*
