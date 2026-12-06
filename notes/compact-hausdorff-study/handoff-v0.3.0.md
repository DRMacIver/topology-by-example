# Compact Hausdorff Study — Pause & Handoff Note (v0.3.0)

**Status:** Paused at the owner's request on 6 December 2026 after Batch 6 and WIP Monograph `v0.3.0` (PR #26, merged to `main` with all CI checks passing). All Lean, content, certificate, and monograph artifacts are clean and verified; resume directly from the priorities and caveats below.

---

## 1. Verified State at `v0.3.0`

- **Ambient slice:** [`content/slices/compact-hausdorff.md`](../../content/slices/compact-hausdorff.md) (`ambient: [compact, t2]`, 28 binary properties; witness list [`notes/compact-hausdorff-study/witnesses.txt`](witnesses.txt); certificate [`content/certificates/compact-hausdorff/manifest.json`](../../content/certificates/compact-hausdorff/manifest.json)).
- **WIP Monograph:** [`monographs/wip/compact-hausdorff/`](../../monographs/wip/compact-hausdorff/) at **Version `0.3.0`** (105 pages, 0 LaTeX warnings, 0 overfull hboxes, 100% pure ASCII, independently audited for mathematical accuracy and verbatim Lean declaration correspondence).
- **Exact classification counts:**

| Metric | v0.1.0 (Batch 3) | v0.2.0 (Batches 4–5) | **v0.3.0 (Batch 6)** |
|---|---:|---:|---:|
| Candidate cover (after ZFC exclusions) | 677 | 619 | **610** (−63.8% from 1,687 baseline) |
| ZFC realised (Lean-verified) | 143 (21.1%) | 163 (26.3%) | **176 (28.9%)** |
| Conditional-only (Lean-verified) | 53 (7.8%) | 113 (18.3%) | **164 (26.9%)** |
| **Total resolved** | **196 (29.0%)** | **276 (44.6%)** | **340 (55.7%)** |
| Remaining unresolved | 481 (71.0%) | 343 (55.4%) | **270 (44.3%)** |
| Size-$\le 2$ frontier (out of 1,568) | — | 0 | **0 (100% resolved)** |
| Minimal size-3 frontier triples | — | 99 | **49 (−50.5%)** |

- **Conditional-only breakdown (164 profiles):**
  - $\diamondsuit$: **97**
  - $\mathfrak{s} = \aleph_1$ / $2^{\aleph_1} = \mathfrak{c}$ (splitting-number & weight dichotomy on cubes / $\beta D(\omega_1)$): **29**
  - $\mathsf{ST}$ (normal binary Souslin tree): **19**
  - $\mathrm{CH}$: **10**
  - $\mathfrak{b} = \aleph_1$: **9**
- **100%-complete layers (7):**
  - `Fin` (2/2 ZFC), `Cnt` (3/3 ZFC), `Met` (8/8 ZFC), `LO` (25/25: 22 ZFC + 3 cond), `Dy` (26/26: 14 ZFC + 12 cond), `ED` (7/7: 6 ZFC + 1 cond), `F` (13/13: 12 ZFC + 1 cond).
- **Near-complete layers:**
  - `hPar`: **56/57 (98.2%)** — 1 row left (same row as `T₆*`)
  - `T₆*`: **24/25 (96.0%)** — 1 row left (same row as `hPar`)
  - `βℕ`: **43/47 (91.5%)** — 4 rows left (all `ccc ∧ βℕ ∧ C`)
  - `Sc`: **34/43 (79.1%)** — 9 rows left (2 in `Eb ∧ T₅* ∧ ¬hPar`, 7 separable)
  - `Eb`: **30/41 (73.2%)** — all 11 remaining rows lie in `Eb ∧ T₅* ∧ ¬hPar` (empty under $\mathsf{MA}(\aleph_1)$)
  - `Cor`: **51/83 (61.4%)** — 32 rows left
  - `hSep`: **36/69 (52.2%)** — 33 rows left

---

## 2. Reusable Lean 4 Infrastructure Already Built

Before proving anything new, check what already exists in `lean/TopologyByExample/`:

1. **Set-Theoretic Foundations (`lean/TopologyByExample/Axioms/SetTheoryFoundation.lean`, Appendix E of the monograph):**
   - Formalized ZFC implication graph among `Diamond`, `ContinuumHypothesis`, `ExistsBinarySouslinTree`, `MartinAxiomAlephOne`, `MartinAxiomSigmaCentered`, `BoundingNumberAlephOne`, `TowerNumberAlephOne`, `SplittingNumberAlephOne`, `TwoToAlephOneEqContinuum`, `PseudoIntersectionNumberContinuum`, etc.
   - Verified ZFC arrows include `Diamond → CH`, `Diamond → ST`, `CH → (b=ℵ₁, t=ℵ₁, s=ℵ₁)`, `MA(ℵ₁) → ¬ST`, `MA(σ-centered) → p=c → (b=c, s=c, t=c)`, and bridges to the Halbeisen Tier-2 import (check exact theorem names in `SetTheoryFoundation.lean`).
   - **Important:** `TwoToAlephOneEqContinuum` ($2^{\aleph_1} = \mathfrak{c}$) is **already a `¬CH` axiom** in our poset (since under `CH`, $2^{\aleph_1} > 2^{\aleph_0} = \mathfrak{c}$).
2. **Core ZFC Exclusion & Transfer Theorems (Batches 1–6):**
   - Arhangel'skiĭ (`|X| ≤ 2^{χ(X)}`), Šapirovskiĭ / Arhangel'skiĭ–Šapirovskiĭ (`Rad ∧ ccc ⇒ |X| ≤ c ∧ SeqC`), Malyhin (`t≤ω` in finite products of compacta), Mazurkiewicz–Sierpiński, Alster (`Sc ∧ Cor ⇒ Eb`), Rosenthal (`Eb ∧ ccc ⇒ Met`), `Cor ∧ LO ⇒ Met`, `Met ∧ ZD ⇒ LO` (Batch 4A), `T3½ ∧ F ∧ ccc ⇒ ED` (`CompactHausdorffBatch6ZfcEdF.lean`).
   - **Cluster-point Katětov product theorem** (`CompactHausdorffBatch6ZfcEdF.lean`, `product_completelyNormal_compact_t1_infinite_perfectlyNormal`): removes the convergent-sequence hypothesis from Katětov, so `¬T₆*(X) ∧ infinite compact T₁(Y) ⇒ ¬T₅*(X × Y)` fires on products of Efimov spaces (`¬Conv`).
   - **Yakovlev's 1980 covering theorem** (`CompactHausdorffBatch6CorEb.lean`): `eberleinCompact_open_sigmaPointFinite_compactClosure` and `eberleinCompact_hereditarilySigmaMetacompact`.
   - **Parovičenko's 1963 ZFC $\mathbb{N}^*$-surjection theorem** + general `BetaNatCompactification` quotient builder (`CompactHausdorffBatch6SLSpaces.lean`): any nonempty compact Hausdorff `ZD` space of weight $\le \aleph_1$ is a continuous image of $\mathbb{N}^*$, producing a separable compactification $\mathbb{N} \cup L$ inheriting hereditary Lindelöfness / `T₆*` / `hPar` from $L$.
3. **Conditional Exclusion Theorems (Strict Independence Pairs):**
   - `CH ⊢ |X| ≤ c ⇒ SeqC` and `CH ⊢ ED ∧ w ≤ c ⇒ ccc` (`CompactHausdorffBatch4Independence.lean`).
   - `MA(ℵ₁) ⊢ LO ∧ ccc ⇒ Sep` (Suslin's Hypothesis) and `MA(ℵ₁) ⊢ Cor ∧ ccc ⇒ Met` (`CompactHausdorffBatch4Independence.lean`) — paired with `KunenChCorson.Space` (`CompactHausdorffBatch6ChCorson.lean`) for strict ZFC independence of `Cor ∧ ccc ∧ ¬Met`.
   - **Szentmiklóssy's 1980 theorem** (`CompactHausdorffBatch6SLSpaces.lean`): `MA(ℵ₁) ⊢ Cmp ∧ T₂ ∧ hL ⇒ hSep` (hence `T₆* ⇒ hSep`), via `maAlephOne_compact_t2_ccc_not_iUnion_nowhereDense` — paired with our $\mathsf{ST}$ Parovičenko compactifications (`SuslinParovicenkoZeroDim`, `SuslinParovicenkoInterval`, `SuslinParovicenkoCone`) and `KunenChCorson` for strict ZFC independence of all 12 conditional `T₆*` profiles (including `Sep ∧ T₆* ∧ ¬hSep`).
4. **Reusable Space Construction Engines:**
   - `MeasureAlgebraTwoToC.Space` (`CompactHausdorffBatch6ZfcEdF.lean`): clean Mathlib `Measure.infinitePi` construction of the Stone space of the measure algebra of $\{0,1\}^{\mathcal{P}(\mathbb{R})}$ (`ED ∧ ccc ∧ ¬w≤c`).
   - `FirstCountableCorsonNonEberlein.Space` (`CompactHausdorffBatch6CorEb.lean`): Todorčević's stationary-set tree path space $Y(A)$ via Ulam matrices in ZFC.
   - `KunenChCorson.Space` (`CompactHausdorffBatch6ChCorson.lean`): measure-free combinatorial $\mathrm{CH}$ ccc Corson construction.
   - `CHCompactSSpace.Space` (`CompactHausdorffBatch6SLSpaces.lean`): Kunen-style first-countable compact S-space under `CH` (`C₁ ∧ hSep ∧ ZD ∧ ¬T₅*`).
   - `FedorchukCompactum` (Batch 5) + `ConnectedFedorchuk.Space` + full & partial Alexandroff duplicate framework (`CompactHausdorffBatch6Efimov.lean`): reusable inverse-limit and Alexandroff-duplicate engine under $\diamondsuit$.

---

## 3. Dead Ends, Subtleties, and Pitfalls to Avoid

1. **Do NOT hunt for a ZFC `Eb ∧ T₅* ∧ ¬hPar` space — and do NOT cite $V = L$ / Watson–Balogh for $\sigma$-metacompactness:**
   - Yakovlev's covering theorem proves every Eberlein compactum is hereditarily $\sigma$-metacompact, which implies **hereditarily meta-Lindelöf**, *not* submetacompact (without countable metacompactness, $\sigma$-metacompactness does not imply submetacompactness).
   - Watson (1982) and Balogh (1989) under $V = L$ apply to normal locally compact *metacompact/submetacompact* spaces, not arbitrary meta-Lindelöf spaces.
   - The right external theorem is **Gruenhage–Koszmider (1996)** under $\mathsf{MA}(\aleph_1)$: every normal locally compact **meta-Lindelöf** space is paracompact. Thus all 11 remaining `Eb` rows (`Eb ∧ T₅* ∧ ¬hPar`) are empty under $\mathsf{MA}(\aleph_1)$ and admit no ZFC witness.
2. **Do NOT look for `F ∧ ccc ∧ ¬ED` or `Met ∧ ZD ∧ ¬LO` spaces:**
   - Both are refuted unconditionally in ZFC (`T3½ ∧ F ∧ ccc ⇒ ED` and `Met ∧ ZD ⇒ LO`, already formalized).
3. **Do NOT attempt `|X| ≤ c ∧ ¬SeqC` or `|X| ≤ c ∧ ¬Conv` under `CH` or $\diamondsuit$:**
   - Already formally refuted by `ch_compact_t2_cardAtMostContinuum_sequentiallyCompact` (`CH ⊢ |X|≤c ⇒ SeqC`). All 21+ size-3 triples in this cluster strictly live in **`¬CH`** territory.
4. **Do NOT split $S^1$ at every point hoping for a `ZD ∧ T₆* ∧ hSep ∧ ¬LO` space:**
   - Splitting every point of $S^1$ into $x^-, x^+$ disconnects the circle at every point and yields a space homeomorphic to the Double Arrow (which *is* `LO`). Closing the final `T₆*`/`hPar` row requires a genuinely non-orderable zero-dimensional compactum (see Section 5, Track 1).
5. **Do NOT build Kunen's `CH` ccc Corson compactum via Mathlib Radon measures:**
   - The measure-free combinatorial construction already formalized in `CompactHausdorffBatch6ChCorson.lean` is drastically shorter and cleaner.
6. **Do NOT expect `product` to preserve `hSep`:**
   - `hSep` is not productive even for compacta (S-space square phenomenon), so `F_◇ × F_◇` does not automatically give `hSep ∧ ¬Conv ∧ ¬T₅*` via operator transfer; breaking `T₅*` inside `hSep ∧ ¬Conv` needs either a direct proof that a tailored product stays `hSep` under $\diamondsuit$ or a direct $\diamondsuit$ non-`T₅*` Fedorchuk-like construction.
7. **Remember `Dy ∧ ¬w≤c` already forces `βℕ`:**
   - Because $w(\beta\mathbb{N}) = \mathfrak{c}$, $\{0,1\}^\kappa$ contains $\beta\mathbb{N}$ whenever $\kappa \ge \mathfrak{c}$. Thus dyadic cubes of weight $> \mathfrak{c}$ do *not* resolve `#36` (`¬w≤c ∧ ccc ∧ ¬βℕ`).
8. **Operational / Repo Gotchas:**
   - **Derived properties on existing families:** New ZFC theorems can add a new derived property to an existing space/family member (as happened to `discrete-power-set-reals` in PR #24), causing `tests/test_families_and_their_members` to fail until updated. Always run full `.venv/bin/pytest` before pushing.
   - **Prose & LaTeX hygiene:** `content/` prose lint rejects internal jargon (`base space`, `slices`, inline citations/author names). All `.tex`/`.bib` files under `monographs/` must be 100% pure ASCII. Never modify Volume 1 (`monographs/01-separation-connectedness-covering/`), and always bump `monograph.yaml` SemVer and check `monographs/build.py --check-versions-against origin/main`.
   - **Sandbox note:** `tests/test_study_interface_check.py::test_real_lean_rejects_new_notation_and_inferred_topology` shells out to `lake env`, which fails inside the default sandbox (no `~/.elan` access) but passes in CI and outside the sandbox.

---

## 4. Exact Anatomy of the Remaining 270 Unresolved Candidates

### 4.1 Small Nearly-Closed Layers (Exact Remaining Bitstrings)

Bit order: `Fin, Cnt, |X|≤c, w≤c, Met, Sep, ccc, C₁, FU, Seq, t≤ω, Rad, SeqC, Conv, βℕ, T₆*, hPar, T₅*, hSep, Sc, ZD, ED, F, LO, Dy, Eb, Cor, C`.

1. **Single remaining `T₆*` / `hPar` row (closes BOTH `T₆*` 25/25 and `hPar` 57/57 to 100%!):**
   - `0011011111111101111010000000`:
     `+ |X|≤c, w≤c, Sep, ccc, C₁, FU, Seq, t≤ω, Rad, SeqC, Conv, T₆*, hPar, T₅*, hSep, ZD`
     `(¬Met, ¬LO, ¬Sc, ¬ED, ¬F, ¬Dy, ¬Eb, ¬Cor, ¬C)`.
2. **4 remaining `βℕ` rows (`43/47`):**
   - `0000001000000110000000000001`: `+ ccc, Conv, βℕ, C` (`¬w≤c, ¬Sep`) — **check immediate ZFC win `UniformCone(MeasureAlgebraTwoToC)`!**
   - `0000001000000010000000000001`: `+ ccc, βℕ, C` (`¬w≤c, ¬Sep, ¬Conv`)
   - `0001001000000010000000000001`: `+ w≤c, ccc, βℕ, C` (`¬Sep, ¬Conv`)
   - `0001011000000010000000000001`: `+ w≤c, Sep, ccc, βℕ, C` (`¬Conv`)
3. **9 remaining `Sc` rows (`34/43`):**
   - 2 inside `Eb ∧ T₅* ∧ ¬hPar` (`0000000011111100010110000110` and `0011000011111100010110000110`, empty under $\mathsf{MA}(\aleph_1)$).
   - 2 inside `Sep ∧ Sc ∧ hSep ∧ ¬T₅*`:
     - `0011011001101100001110000000` (`Seq, t≤ω, ¬FU, ¬Rad, hSep, Sc, ZD`)
     - `0011011011111100001110000000` (`FU, Seq, t≤ω, Rad, hSep, Sc, ZD`)
   - 5 inside `Sep ∧ Sc ∧ ¬hSep` (all `|X|≤c, w≤c, Sep, ccc, SeqC, Conv, Sc, ZD`):
     - `0011011000001100010110000000` (`¬t≤ω, ¬Rad, T₅*`)
     - `0011011000011100000110000000` (`¬t≤ω, Rad, ¬T₅*`)
     - `0011011000011100010110000000` (`¬t≤ω, Rad, T₅*`)
     - `0011011000101100010110000000` (`t≤ω, ¬Seq, T₅*`)
     - `0011011011111100010110000000` (`FU, Seq, t≤ω, Rad, T₅*`)
4. **11 remaining `Eb` rows (`30/41`):**
   - All 11 satisfy `Eb ∧ T₅* ∧ ¬hPar`: `{¬|X|≤c, |X|≤c}` × `{¬C₁, C₁}` × `{¬ZD ∧ ¬C, C, ZD ∧ ¬Sc, Sc}` (minus `C₁ ∧ Sc` and `C₁ ∧ ¬|X|≤c`, leaving 4 + 4 + 3 = 11). All empty under $\mathsf{MA}(\aleph_1)$.

### 4.2 All 49 Minimal Size-3 Frontier Triples (Clustered)

| Cluster | Representative Size-3 Triples (and candidate counts) | Total triples in cluster | Mathematical / Axiom Nature |
|---|---|---:|---|
| **1. `ccc ∧ ¬(t≤ω) ∧ T₅*`** | `#1` `ccc ∧ ¬(t≤ω) ∧ T₅*` [50], `#27` `Sep ∧ ¬(t≤ω) ∧ T₅*` [23], `#44` `¬w≤c ∧ ccc ∧ T₅*` [6] | 3 | Biggest single bottleneck; ZFC or conditional (`CH`/`p=c`/`◇` vs `PFA`?) |
| **2. `¬CH` small-card `¬SeqC` / `¬Conv`** | `#2` `|X|≤c ∧ t≤ω ∧ ¬SeqC` [48], `#4–#23, #25, #28, #30, #34` `|X|≤c ∧ ¬Conv` [42–12], `#12` `|X|≤c ∧ ¬SeqC ∧ T₅*` [42], `#35` `|X|≤c ∧ ¬SeqC ∧ hSep` [12] | 26 | **Strictly impossible under `CH`** (needs `¬CH`, e.g. `s=ℵ₁ < c` / `2^{ℵ₁}=c` / Dow–Pichardo-Mendoza) |
| **3. Non-countably-tight Efimov** | `#3` `¬(t≤ω) ∧ ¬Conv ∧ ¬βℕ` [48], `#26` `¬(t≤ω) ∧ ¬Conv ∧ T₅*` [24] | 2 | Needs non-`t≤ω` Efimov (e.g. `◇_{ω₂}`/GCH or Dow–Shelah/Dow–Fremlin) |
| **4. `T₅* ∧ ¬hPar` in `Cor`/`C₁`/`Eb`** | `#24` `Cor ∧ T₅* ∧ ¬hPar` [26], `#29` `C₁ ∧ T₅* ∧ ¬hPar` [21], `#39` `Eb ∧ T₅* ∧ ¬hPar` [11] | 3 | `Eb` empty under `MA(ℵ₁)` (Gruenhage–Koszmider); check Gruenhage/Dow–Gruenhage for `C₁`/`Cor` under `◇`/`CH` |
| **5. Radial `ccc`/`Sep` non-`t≤ω`** | `#31–#33` `Rad ∧ ccc ∧ ¬(FU/Seq/t≤ω)` [14], `#40–#42` `Rad ∧ Sep ∧ ¬(FU/Seq/t≤ω)` [8] | 6 | Forced to have `|X|≤c ∧ SeqC` (Arhangel'skiĭ–Šapirovskiĭ); check Nyikos/Bella/Dow |
| **6. Non-`T₆*` `ccc` Corson** | `#37` `ccc ∧ ¬T₆* ∧ Cor` [12], `#38` `ccc ∧ ¬hPar ∧ Cor` [12], `#45` `ccc ∧ ¬C₁ ∧ Cor` [6], `#46` `ccc ∧ ¬T₅* ∧ Cor` [6] | 4 | All impossible under `MA(ℵ₁)`; check `CH` non-`C₁`/non-`T₅*` Kunen-style ccc Corson variants |
| **7. Large-weight `ccc ∧ ¬βℕ`** | `#36` `¬w≤c ∧ ccc ∧ ¬βℕ` [12] | 1 | **Investigate ZFC theorem vs counterexample!** (Šapirovskiĭ + Gleason projectivity of $\beta\mathbb{N}$: check Juhász / Efimov / Bell) |
| **8. `hSep` finer pockets** | `#43` `¬(|X|≤c) ∧ SeqC ∧ hSep` [6], `#47` `¬Conv ∧ ¬T₅* ∧ hSep` [6], `#48` `¬FU ∧ Seq ∧ hSep` [4], `#49` `Seq ∧ ¬Rad ∧ hSep` [4] | 4 | `#48–#49` tie directly to `hSep ∧ Sc`; `#47` is a non-`T₅*` `hSep` Efimov; `#43` is large-card `SeqC ∧ hSep` (compare Fedorchuk/Juhász) |

---

## 5. Prioritized Future Directions (When Resuming)

Ordered roughly by **leverage per formalization effort**:

1. **Quick ZFC & Layer-Closing Sweep (High leverage, low–medium effort):**
   - **Check `UniformCone(MeasureAlgebraTwoToC)`** for `0000001000000110000000000001` (`ccc ∧ Conv ∧ βℕ ∧ C ∧ ¬w≤c ∧ ¬Sep`): likely a tiny missing fact/harvest entry to push `βℕ` to 44/47 immediately.
   - **Close the single remaining `T₆*` / `hPar` row (`0011011111111101111010000000`)** — one `ZD ∧ Sep ∧ T₆* ∧ hSep ∧ ¬LO` compactum finishes **both** `T₆*` (25/25) and `hPar` (57/57) to 100%, bringing complete layers to **9**. Check literature first (Purisch 1977, van Mill–Wattel 1981 weak-selection criterion, non-orderable zero-dimensional first-countable separable compacta — e.g. closed ZD subsets of non-LO `T₆*` spaces or suitable quotients of the Double Arrow; verify non-orderability cleanly via a topological obstruction such as a non-orderable family of clopen partitions or failure of weak selection).
   - **Check `#36` (`¬w≤c ∧ ccc ∧ ¬βℕ`, 12 candidates):** Verify in Engelking / Juhász (*Cardinal Functions II*) / Hart–van Mill whether `Cmp ∧ T₂ ∧ ccc ∧ w > c ⇒ βℕ` is a ZFC theorem (via Šapirovskiĭ's mapping theorem + Gleason projectivity of $\beta\mathbb{N}$, or check if there is a known counterexample!). If it's a ZFC theorem, proving it eliminates all 12 rows at once.
2. **Formalize Gruenhage–Koszmider's $\mathsf{MA}(\aleph_1)$ Exclusion (`Eb ∧ T₅* ⇒ hPar`, Flagship Independence Boundary #3):**
   - Builds directly on our already-verified Yakovlev covering theorem (`CompactHausdorffBatch6CorEb.lean`) and $\mathsf{MA}(\aleph_1)$ framework (`SetTheoryFoundation.lean`, `CompactHausdorffBatch6SLSpaces.lean`).
   - Machine-checks the exact reason all 11 remaining `Eb` rows have no ZFC witness.
3. **Attack the Three Big Size-3 Frontier Bottlenecks (Conditional / Literature-Backed):**
   - **`ccc ∧ ¬(t≤ω) ∧ T₅*` (50 candidates, #1 triple):** Research whether a compactification of a Franklin–Rajagopalan / Nyikos / Kunen space (or `T₅*` scattered separable non-`t≤ω` space, which simultaneously hits 3 of the 7 remaining `Sc` rows!) exists in ZFC or under `CH`/`◇`/`p=c`.
   - **`¬CH` small-cardinality non-`SeqC` / non-`Conv` compacta (26 of the 49 triples!):** Look for a clean cardinal-characteristic construction (avoiding forcing, e.g. using `s = ℵ₁` + `2^{ℵ₁} = c` or a Dow–Pichardo-Mendoza / Fedorchuk-style $\omega_1$-inverse limit of cardinality $\le 2^{\aleph_1} = \mathfrak{c}$ without forcing) that yields `|X|≤c ∧ t≤ω ∧ ¬SeqC` or `|X|≤c ∧ ¬Conv`. Even ONE witness here wipes out ~20 of the 49 remaining size-3 triples in a single stroke!
   - **`C₁ ∧ T₅* ∧ ¬hPar` & `Cor ∧ T₅* ∧ ¬hPar` (#24, #29) and non-`C₁`/non-`T₅*` `CH` ccc Corson (#37, #38, #45, #46):** Check Gruenhage / Dow–Gruenhage `◇`/`CH` constructions of completely normal non-`hPar` first-countable/Corson compacta, and Kunen-style `CH` ccc Corson compacta failing `C₁` or `T₅*`.
4. **Remaining `Sc` (7 separable rows) & `hSep` (`#43, #47–#49`) & `Rad ∧ ccc ∧ ¬(t≤ω)` (`#31–#33, #40–#42`):**
   - Note that resolving `Sep ∧ Sc ∧ hSep ∧ ¬T₅*` (`Seq ∧ ¬FU` and `FU`) immediately closes `#48` and `#49` as well.
   - Check Nyikos / Bella / Dow on separable radial compacta of uncountable tightness (`#31–#33, #40–#42`, which also hit 2 of the remaining `Sc` rows if scattered!).
5. **Monograph & Series Next Steps (see [`notes/monograph-series-roadmap.md`](../monograph-series-roadmap.md)):**
   - When returning to this monograph: bump `monographs/wip/compact-hausdorff/monograph.yaml` to `0.4.0`, re-run `generate.py`, update chapters + independent audit.
   - Longer-term: layer pairwise **cardinal-invariant polytopes** ($t < \chi$, $d < w$, $c < d$, $\pi\chi < t$, $hd < hL$) on top of this exact pool of compacta, and reuse this infrastructure directly for **Volume 3 (*Continua*, `ambient: [compact, connected, t2]`)** once ready.

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
