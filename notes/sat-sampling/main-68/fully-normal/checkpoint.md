# Fully normal search checkpoint, 17 December 2026

The [ledger](coverage.csv) partitions the 9,943 original targets as follows.
Row numbers start at zero. See the [replay instructions](README.md) for the
assumptions and the distinction between open problems and exclusions.

| Status | Rows |
| --- | ---: |
| Unconditional witness | 7,010 |
| Excluded in ZFC | 1,121 |
| Excluded under a consistency assumption | 416 |
| Assigned to a declared open problem | 1,396 |
| Unresolved | 0 |

All seven countable targets are accounted for. The conditional exclusions
split into 238 under Martin’s axiom at ℵ₁, 60 under the negation of
`continuum-power-aleph-one`, 100 under PFA and 18 under CH. In particular,
the PFA cases retain the stronger consistency assumption described in the README.

## Progress from 784 to 0

1. **Merge with `main` (module consolidation).** Ported the branch's additions
   to the eleven consolidated Lean modules into their target bundles, rewrote
   stale imports, and verified `lake build --wfail TopologyByExample`.
2. **Discrete-label metric bridge bouquets (`MetricBridge` and `MetricBouquet`).**
   Registered [countable-metric-bridge-tree](../../../../content/spaces/countable-metric-bridge-tree/index.md),
   [uniform-metric-bridge-tree](../../../../content/spaces/uniform-metric-bridge-tree/index.md),
   the four discrete-label bouquet operators (`countable-`, `decorated-countable-`,
   `uniform-`, and `decorated-uniform-metric-bridge-bouquet`), and 20 transfer
   theorems. All 42 Lean claims verified via `topology_by_example.catalogue`.
   This directly witnessed **10** of the 12 perfectly normal, non-first-countable,
   non-Lindelöf Fréchet–Urysohn Lipham targets (784 → 774).
3. **Nondiscrete-label sharp and loose bouquets (`SharpBouquet`).**
   Formalised [SharpBouquet](../../../../lean/TopologyByExample/Theorems/SharpBouquet.lean),
   generalising the port bouquet construction to arbitrary first-countable,
   totally disconnected, paracompact Hausdorff label spaces $B$:
   - Each non-apex copy $Y \setminus P$ is open and homeomorphic to the model;
   - Spine points $b \in B$ carry product collar neighbourhoods $V \times U$ around the distinguished apex $p_0$;
   - Remaining shared apexes carry uniform tube neighbourhoods $B \times U$ (`sharp` mode, preserving and reflecting first countability), or with one designated shared apex $p_1$ given arbitrary star neighbourhoods (`loose` mode, yielding Fréchet–Urysohn non-first-countable spaces for infinite first-countable $B$).
   - Proved $T_1$, $T_2$, paracompactness, normality, complete normality (iff), perfect normality (iff), metrizability reflection, biconnectedness, dispersion-set behaviour, Baire category, non-Lindelöfness, cardinality bounds, and subspace obstructions.
   Registered the 8 new operators (`{sharp,decorated-sharp,loose,decorated-loose}-{countable,uniform}-metric-bridge-bouquet`)
   and 40 transfer theorems; all 72 metric-bridge-bouquet Lean claims pass
   `topology_by_example.catalogue` and `lake lint`.
   Applying them to `double-arrow` ($T_6$), `alexandroff-duplicate-cantor` ($T_5 \setminus T_6$),
   `double-arrow-square` ($T_4\text{+para} \setminus T_5$), and their disjoint sums with
   `discrete-power-set-reals` and `discrete-supercontinuum` directly witnessed
   **50** more targets in the 72-row family (774 → 724), bringing the family to
   **60 / 72** solved.
4. **Query engine and closure search.**
   Sum/wedge closure from the 60 new Lipham witnesses unlocked **6** additional
   non-biconnected wedge targets (rows 1880, 1884, 4217, 4221, 7140, 7144; 724 → **718**).
   Rebuilt the Rust query engine KB snapshot from the updated catalogue and ran:
   - unary chains to depth 3 (2,147 verified profiles, 664,064 evaluated),
   - all operators to depth 2 (11,793 verified profiles, 691,712 evaluated),
   - all 55 unary operators on all 66 metric-bridge witnesses,
   - all 12 metric-bridge-bouquet operators over all 95 distinct totally disconnected paracompact Hausdorff ledger profiles,
   - 25,080 `product` combinations with compact and σ-compact ledger representatives.
   No further blanks were matched. Full ledger replay (`replay.py`) passes with
   all 68 signs verified: `6602 witnessed, 1524 excluded, 1099 open, 718 remaining`.

5. **Meagre Peng–Wu vector space (`PengWuVec`).**
   Formalised [PengWuVec](../../../../lean/TopologyByExample/Spaces/PengWuVec.lean):
   extended the oscillation and rational-independence hereditary-Lindelöf argument
   of the Peng–Wu group from $\mathbb{Z}$-combinations to the real linear span
   $V \subseteq \mathbb{R}^{\omega_1}$ of the Peng–Wu generators, and formed the
   product $V \times \mathbb{R}^{\mathbb{N}} \times c_{00}$.
   Registered [peng-wu-meagre-vector-space](../../../../content/spaces/peng-wu-meagre-vector-space/index.md)
   (all 13 Lean claims verified via `topology_by_example.catalogue`, `lake lint` clean).
   This directly witnesses Row `9593` (perfectly normal, Lindelöf, ccc, non-separable,
   Fréchet–Urysohn, non-first-countable, arc-connected, locally arc-connected, meagre,
   non-$\sigma$-compact, cardinality $\mathfrak{c}$, no countable dispersion set), and
   sum/wedge/product closure via the Rust query engine harvested **32** rows total
   (`718 → 686`). Full ledger replay passes:
   `6634 witnessed, 1524 excluded, 1099 open, 686 remaining`.
6. **Bernstein subset of the meagre Peng–Wu vector space (`PengWuBernstein`) and fuzzy compacta (`FuzzyTower`, `FuzzySlalom`).**
   - Formalised [PengWuBernstein](../../../../lean/TopologyByExample/Spaces/PengWuBernstein.lean),
     a Bernstein subset of `PengWuVec.Meagre` meeting every continuum-sized closed set in at least
     $\aleph_1$ points and omitting at least one point of each, registered as
     [peng-wu-bernstein-space](../../../../content/spaces/peng-wu-bernstein-space/index.md)
     (15 Lean claims verified, `lake lint` clean). Directly witnesses Row `7352` and 11 closure
     rows (**12 rows**).
   - Formalised [FuzzyTower](../../../../lean/TopologyByExample/Spaces/FuzzyTower.lean) and
     [FuzzySlalom](../../../../lean/TopologyByExample/Spaces/FuzzySlalom.lean), compact Hausdorff
     arc-connected, locally arc-connected, sequentially compact spaces of cardinality $\mathfrak{c}$
     built by closing finitely supported functions with tower suprema (separable, non-countably
     tight, non-completely normal) and fuzzy small slaloms with chain infima (ccc, non-separable),
     registered as [fuzzy-tower-compactum](../../../../content/spaces/fuzzy-tower-compactum/index.md)
     (11 claims verified) and
     [fuzzy-slalom-compactum](../../../../content/spaces/fuzzy-slalom-compactum/index.md)
     (10 claims verified), both `lake lint` clean.
   - `fuzzy-tower-compactum` directly witnesses Row `9662`,
     `product(fuzzy-tower-compactum, fuzzy-slalom-compactum)` directly witnesses Row `9661`, and
     query-engine + closure harvesting across all three new spaces yielded **51** newly witnessed
     rows (`686 → 635`). Full ledger replay passes:
     `6685 witnessed, 1524 excluded, 1099 open, 635 remaining`.
7. **Colimit powers and iterated hairy colimits (`ColimitPower`, `GatedBetaFan`, `HairyColimit`, `HairyColimitSpaces`).**
   - Formalised [ColimitPower](../../../../lean/TopologyByExample/Operators/ColimitPower.lean)
     ($\varinjlim_{n} X^n$ for compact Hausdorff pointed $(X, x_0)$) and
     [GatedBetaFan](../../../../lean/TopologyByExample/Spaces/GatedBetaFan.lean), constructing
     [gated-beta-fan](../../../../content/spaces/gated-beta-fan/index.md),
     [colimit-gated-continuum](../../../../content/spaces/colimit-gated-continuum/index.md), and
     [colimit-gated-beta-fan](../../../../content/spaces/colimit-gated-beta-fan/index.md).
   - Formalised [HairyColimit](../../../../lean/TopologyByExample/Operators/HairyColimit.lean)
     (iterated hairy compactum direct limit preserving $T_5$, normality, connectedness, local
     connectedness, arc connectedness, total path disconnectedness, and sequential discreteness
     while yielding meagre non-ccc $\sigma$-compact spaces) and
     [HairyColimitSpaces](../../../../lean/TopologyByExample/Spaces/HairyColimitSpaces.lean),
     registering
     [hairy-colimit-long-ray](../../../../content/spaces/hairy-colimit-long-ray/index.md),
     [hairy-colimit-long-lex](../../../../content/spaces/hairy-colimit-long-lex/index.md), and
     [hairy-colimit-gated](../../../../content/spaces/hairy-colimit-gated/index.md).
   - All 4 new Lean modules pass `lake build --wfail TopologyByExample` and `lake lint`; all 89
     claims across the 6 new spaces pass `topology_by_example.catalogue` and `content check`.
   - Query-engine + closure harvesting yielded **43** newly witnessed rows (`635 → 592`), including
     Rows `4421`, `3142`, `3154`, `3121`, `3131`, `2947`–`2950`, `698`, `700`, `6933`–`6934`,
     `6937`–`6938`, and 27 additional meagre $\sigma$-compact closure rows. Full ledger replay
     passes: `6728 witnessed, 1524 excluded, 1099 open, 592 remaining` (`285 direct, 307 conditional, 0 cyclic`).
8. **Countable compact chains, Iliadis absolutes, and CH extremally disconnected cardinality exclusions (`CompactChain`, `CompactChainSpaces`, `IliadisAbsolute`, `IliadisSpaces`, `EDCardinality`).**
   - Formalised [CompactChain](../../../../lean/TopologyByExample/Operators/CompactChain.lean)
     (end-to-end countable chains of compact Hausdorff spaces preserving local compactness,
     $\sigma$-compactness, connectedness, local connectedness, sequential discreteness, and
     copies of $\beta\mathbb{N}$) and
     [CompactChainSpaces](../../../../lean/TopologyByExample/Spaces/CompactChainSpaces.lean),
     registering [chain-gated-continuum](../../../../content/spaces/chain-gated-continuum/index.md),
     [chain-gated-beta-fan](../../../../content/spaces/chain-gated-beta-fan/index.md), and
     [chain-hairy-gated](../../../../content/spaces/chain-hairy-gated/index.md).
   - Formalised [IliadisAbsolute](../../../../lean/TopologyByExample/Operators/IliadisAbsolute.lean)
     (the Gleason/Iliadis cover $E(Y) \subseteq Y \times \operatorname{Stone}(\operatorname{RO}(Y))$
     with perfect irreducible projection onto $Y$) and
     [IliadisSpaces](../../../../lean/TopologyByExample/Spaces/IliadisSpaces.lean) on
     $K \times \mathbb{Q}$ for $K \in \{\text{MeasureAlgebraStoneSpace}, \text{MeasureAlgebraTwoToC}, \beta D(\mathfrak{c})\}$,
     registering
     [iliadis-measure-rationals](../../../../content/spaces/iliadis-measure-rationals/index.md),
     [iliadis-measure-two-to-c-rationals](../../../../content/spaces/iliadis-measure-two-to-c-rationals/index.md), and
     [iliadis-beta-uncountable-rationals](../../../../content/spaces/iliadis-beta-uncountable-rationals/index.md).
   - Formalised [EDCardinality](../../../../lean/TopologyByExample/Theorems/EDCardinality.lean),
     proving under CH that every $\sigma$-compact extremally disconnected space of cardinality
     $\le 2^{\mathfrak{c}}$ satisfies ccc and every Lindelöf extremally disconnected space of
     cardinality $\le \mathfrak{c}$ satisfies ccc, excluding Rows `2260`, `2261`, `2262`,
     `9856`, and `9864` under CH.
   - All 5 new Lean modules pass `lake build --wfail TopologyByExample` and `lake lint`; all
     claims pass `topology_by_example.catalogue` and `content check`.
   - Harvesting + CH exclusions resolved **17** more rows (`592 → 575`): witnessed Rows
     `140, 142, 513, 515, 706, 2173, 2710, 2714, 2955, 2956, 3159, 3165` and CH-excluded Rows
     `2260, 2261, 2262, 9856, 9864`. Full ledger replay passes:
     `6740 witnessed, 1529 excluded, 1099 open, 575 remaining` (`280 direct, 295 conditional, 0 cyclic`).
9. **Gated slalom continuum, colimit power, and countable chain (`GatedSlalom`).**
   - Exposed `FuzzySlalom.exists_countable_coloring` ($\sigma$-linkedness of `FuzzySlalom.Space`)
     and formalised [GatedSlalom](../../../../lean/TopologyByExample/Spaces/GatedSlalom.lean),
     starting the transfinite gated resolution from `FuzzySlalom.Space` at stage $0$ to produce
     [gated-slalom-continuum](../../../../content/spaces/gated-slalom-continuum/index.md),
     together with its colimit power
     [colimit-gated-slalom](../../../../content/spaces/colimit-gated-slalom/index.md) and countable chain
     [chain-gated-slalom](../../../../content/spaces/chain-gated-slalom/index.md).
   - `lake build --wfail TopologyByExample`, `lake lint`, `topology_by_example.catalogue` (38
     claims, 0 failures), and `content check` all pass.
   - Harvesting witnessed **18** more rows (`575 → 557`): Rows `2582, 2589, 2602, 2604, 3120,
     3127, 3137, 3153, 3156, 3157, 3162, 3164, 4377, 4379, 4418, 4419, 4424, 4426`. Full ledger
     replay passes: `6758 witnessed, 1529 excluded, 1099 open, 557 remaining` (`278 direct, 279 conditional, 0 cyclic`).
10. **Large gated continuum (`card > 2^c`) and its derived spaces (`GatedBigCore`, `GatedBig`).**
    - Formalised [GatedBigCore](../../../../lean/TopologyByExample/Spaces/GatedBigCore.lean)
      (arbitrary-index auxiliary gated constraints with independent product gates over
      `Aux = (ℕ → Set ℝ) × ℕ` and `J = (ℕ → Set ℝ) × ℝ`) and
      [GatedBig](../../../../lean/TopologyByExample/Spaces/GatedBig.lean) (including a direct proof
      of Marczewski's theorem `ccc_pi_I` for all Tychonoff cubes $[0,1]^\kappa$).
    - Registered five base spaces:
      [large-gated-continuum](../../../../content/spaces/large-gated-continuum/index.md),
      [colimit-large-gated](../../../../content/spaces/colimit-large-gated/index.md),
      [chain-large-gated](../../../../content/spaces/chain-large-gated/index.md),
      [hairy-colimit-large-gated](../../../../content/spaces/hairy-colimit-large-gated/index.md), and
      [chain-hairy-large-gated](../../../../content/spaces/chain-hairy-large-gated/index.md).
    - `lake build --wfail TopologyByExample`, `lake lint`, `topology_by_example.catalogue` (60
      claims, 0 failures), and `content check` all pass.
    - Harvesting witnessed **24** more rows (`557 → 533`): Rows `42, 44, 50, 454, 456, 460, 462,
      699, 701, 707, 881–884, 887–890, 2047–2048, 2083–2086`. Full ledger replay passes:
      `6782 witnessed, 1529 excluded, 1099 open, 533 remaining` (`276 direct, 257 conditional, 0 cyclic`).
11. **Zero-dimensional hairy colimit, pathless diagonal quotient product, fuzzy Franklin compactum, and uncountable gated wedge (`HairyColimit`, `HairyColimitSpaces`, `PathlessQuotient`, `FuzzyFranklin`, `GatedWedge`).**
    - Extended [HairyColimit](../../../../lean/TopologyByExample/Operators/HairyColimit.lean) with
      zero-dimensionality preservation and cardinality bounds, and added `HairyOmegaOneCantor` in
      [HairyColimitSpaces](../../../../lean/TopologyByExample/Spaces/HairyColimitSpaces.lean),
      registered as [hairy-colimit-omega-one-cantor](../../../../content/spaces/hairy-colimit-omega-one-cantor/index.md).
    - Formalised [PathlessQuotient](../../../../lean/TopologyByExample/Spaces/PathlessQuotient.lean)
      ($(P \times P)/\Delta_P \times P$, compact Hausdorff separable connected locally connected
      totally path-disconnected Fréchet–Urysohn non-first-countable non-$T_5$ of cardinality $\mathfrak{c}$),
      registered as [pathless-diagonal-quotient-product](../../../../content/spaces/pathless-diagonal-quotient-product/index.md).
    - Formalised [FuzzyFranklin](../../../../lean/TopologyByExample/Spaces/FuzzyFranklin.lean)
      (compact Hausdorff separable arc-connected locally arc-connected sequential sequentially-compact
      non-Fréchet–Urysohn non-$T_5$ of cardinality $\mathfrak{c}$),
      registered as [fuzzy-franklin-compactum](../../../../content/spaces/fuzzy-franklin-compactum/index.md).
    - Formalised [GatedWedge](../../../../lean/TopologyByExample/Spaces/GatedWedge.lean)
      ($\omega_1$-fold quotient wedge of `ColimitGated`, paracompact Hausdorff non-Lindelöf meagre
      connected locally connected sequentially discrete of cardinality $2^{\mathfrak{c}}$ containing $\beta\mathbb{N}$),
      registered as [uncountable-wedge-colimit-gated](../../../../content/spaces/uncountable-wedge-colimit-gated/index.md).
    - `lake build --wfail TopologyByExample`, `lake lint` on all five modules,
      `topology_by_example.catalogue` (46 claims, 0 failures), and `content check` all pass.
    - Harvesting witnessed **33** more rows (`533 → 500`): Rows `674–677, 1084, 1086, 1088, 2923–2926,
      3421, 3423, 3425, 5046, 5066, 5222, 5725, 5822–5823, 6003–6005, 7525, 7529, 7548, 7619, 7626,
      7628, 9278, 9296, 9665, 9667`. Full ledger replay passes:
      `6815 witnessed, 1529 excluded, 1099 open, 500 remaining` (`272 direct, 228 conditional, 0 cyclic`).
12. **Comb Fort space with rigid tree branches and two open-problem reductions (`CombFortRigid`, `DispersionTightness`, `SigmaCompactPathlessRudin`).**
    - Formalised [CombFortRigid](../../../../lean/TopologyByExample/Spaces/CombFortRigid.lean)
      (replacing each isolated point of `comb-fort-one` with a clopen copy of `rigid-tree-layer`),
      registered as [comb-fort-rigid-branches](../../../../content/spaces/comb-fort-rigid-branches/index.md)
      (12 claims verified via `topology_by_example.catalogue`, `lake lint` clean). Directly witnesses
      Row `9915` and 5 closure rows (`9739, 9805, 9821, 9894, 9910`).
    - Formalised [DispersionTightness](../../../../lean/TopologyByExample/Theorems/DispersionTightness.lean),
      showing that failure of countable tightness in a locally connected $T_1$ perfectly normal space
      with a countable dispersion set passes to the clopen separable subspace $\overline{D}$,
      reducing 9 rows (`1062, 1064, 1072, 3399, 3401, 3409, 5986, 5988, 5996`) to `TBE-OP-8958`.
    - Formalised [SigmaCompactPathlessRudin](../../../../lean/TopologyByExample/Theorems/SigmaCompactPathlessRudin.lean),
      showing that any nontrivial $\sigma$-compact Hausdorff second-category connected locally
      connected totally path-disconnected perfectly normal space yields a non-metrizable compact
      Hausdorff locally connected perfectly normal space via the one-point compactification of a
      connected open subset of a compact piece with nonempty interior, reducing 4 rows
      (`7263, 7267, 7360, 7430`) to Rudin's question `TBE-OP-0399`.
    - `lake build --wfail TopologyByExample`, `lake lint` on all three modules, `content check`,
      and full ledger replay pass: `6821 witnessed, 1529 excluded, 1112 open, 481 remaining`
      (`268 direct, 213 conditional, 0 cyclic`).
12. **Batch 5A: compact hairy gated continua, tall/Fortissimo rigid branch spaces, thin products over $\sigma$-products, and rationally tilted sheet quotients/wedges (`481 → 455`).**
    - Formalised [HairyGatedCompact](../../../../lean/TopologyByExample/Spaces/HairyGatedCompact.lean):
      compact single-step hairy extensions `Hairy Gated.Space Gated.Space baseG` (`card = 2^𝔠`) and
      `GatedBig.HairyBigCompact` (`card > 2^𝔠`), registered as `hairy-gated-compact` and
      `hairy-big-gated-compact` (witnessing rows `2001, 2061, 4335, 4397`).
    - Formalised [TallFortRigid](../../../../lean/TopologyByExample/Spaces/TallFortRigid.lean):
      generalised ideal-controlled rigid-tree branch spaces, instantiated on `TallFamily.nat.lift.lift`
      (`2^𝔠`) and `TallFamily.nat.lift.lift.lift` (`> 2^𝔠`), and on Fortissimo countable-ideal
      spaces over `ℝ`, `Set ℝ`, `Set (Set ℝ)` (`¬CountablyTight`, `¬ExtremallyDisconnected`),
      registered as 5 spaces witnessing rows `9728, 9751, 9811, 9833, 9900`.
    - Formalised [ThinProductSigma](../../../../lean/TopologyByExample/Theorems/ThinProductSigma.lean):
      proved countable tightness of `Y × SigmaProduct ι` for every countably tight space `Y` via an
      `ω`-step finite-support closure recursion, lifted `ThinProduct.Plain` and `ThinProduct.Rim` to
      $\sigma$-compact labels, and registered 6 spaces (`PlainSigma` on `SigmaProduct κ` and
      `RimSigma` on `SigmaProduct κ ⊕ Unit` for `κ ∈ {ℝ, Set ℝ, Set (Set ℝ)}`), witnessing rows
      `7823, 7825, 8041, 8043, 8245, 8247`.
    - Formalised [SheetQuotient](../../../../lean/TopologyByExample/Spaces/SheetQuotient.lean):
      collapsed `X × {base}` in `X × KnasterKuratowskiSheets.Sheets` (`DoubleArrow`, `DoubleArrow²`,
      `AlexandroffDuplicate Cantor`), constructed metrizable hedgehog wedges `SheetHedgehog κ`,
      and wedged them at the dispersion point with `DoubleArrowSqSpace` (`SheetMixedWedge κ`) and
      `DoubleArrowSpace` (`SheetPerfectWedge κ`), registered as 12 spaces witnessing rows
      `5578, 5582, 7804, 7916, 8008, 8138, 8218, 8220, 8282, 8363, 8446`.
    - All 324 Lean claims across the 25 new spaces verified via `topology_by_example.catalogue`,
      `lake build --wfail TopologyByExample`, `runLinter` on all 4 new modules, `content check`,
      and full ledger replay pass: `6847 witnessed, 1529 excluded, 1112 open, 455 remaining`
      (`253 direct, 202 conditional, 0 cyclic`).
14. **Batch 5B: transfinite zero-dimensional sequence splitting and norm-shell dispersion extensions (`SplitIter`, `NormDispersion`, `ErdosSplit`, `ErdosNormSplit`; `455 → 401`).**
    - Formalised [SplitIter](../../../../lean/TopologyByExample/Spaces/SplitIter.lean):
      generic transfinite binary sequence-splitting engine over any second-countable regular
      Hausdorff space $B$ with uncountable nonempty open sets and a finite-to-one continuous map
      $f : B \to C$ into a zero-dimensional second-countable $T_2$ space $C$, proving properness of
      $\pi : X \to B$, Lindelöfness, regularity, paracompactness, normality, total disconnectedness /
      total separatedness, separability, sequential discreteness, $\beta\mathbb{N}$-containment,
      $|X| \le 2^{\mathfrak{c}}$, meagreness transfer, Baireness for completely metrizable $B$, and
      clopen factorisation off a countable subset of $C$.
    - Formalised [NormDispersion](../../../../lean/TopologyByExample/Spaces/NormDispersion.lean):
      generic finite-Lebesgue-measure norm-shell one-point dispersion extension $X \cup \{\infty\}$
      for a continuous nonnegative $\nu : X \to \mathbb{R}$, proving $T_2$, regularity,
      Lindelöfness, paracompactness, normality, separability, sequential discreteness, meagreness /
      Baireness, non-$\sigma$-compactness, non-local-connectedness, connectedness, and dispersion
      point whenever no nonempty clopen subset of $X$ maps into a closed set of finite measure.
    - Formalised [ErdosSplit](../../../../lean/TopologyByExample/Spaces/ErdosSplit.lean)
      (`Erdos`, `CompleteErdos`, `DispersionMeagre`, `DispersionBaire`) and
      [ErdosNormSplit](../../../../lean/TopologyByExample/Spaces/ErdosNormSplit.lean)
      (`Space`, over `ErdosNormExtension × ℚ`), registered as
      [split-iter-erdos](../../../../content/spaces/split-iter-erdos/index.md),
      [split-iter-erdos-norm-extension-rat](../../../../content/spaces/split-iter-erdos-norm-extension-rat/index.md),
      [erdos-split-dispersion-meagre](../../../../content/spaces/erdos-split-dispersion-meagre/index.md), and
      [erdos-split-dispersion-baire](../../../../content/spaces/erdos-split-dispersion-baire/index.md).
    - All 55 Lean claims across the 4 new spaces pass `topology_by_example.catalogue`,
      `lake build --wfail TopologyByExample`, `runLinter` on all 4 new modules, `content check`,
      and `tools/check_no_wip_imports.py`.
    - Harvesting witnessed **54** rows (`455 → 401`), clearing all 28 sequentially discrete
      `ts/~zd` and `td/~ts` rows (Rows `2634`, `2632` and siblings) and 26 sequentially discrete
      dispersion / wedge / sum rows (Rows `8032`, `8034` and siblings). Full ledger replay passes:
      `6901 witnessed, 1529 excluded, 1112 open, 401 remaining`
      (`249 direct, 152 conditional, 0 cyclic`).
15. **Lindelöf non-$\sigma$-compact locally connected subspaces of the gated continuum (`GatedSubspace`; `401 → 381`).**
    - Extended `GatedLocal`, `GatedStage`, `GatedSuccessor`, `GatedLimit`, and `GatedRealise` so
      that every stage preserves local connectedness of preimages of locally connected subspaces of
      the initial cube `Block = ℝ → I`, and proved that the projection $\pi_0 : \text{Gated.Space}
      \to \text{Block}$ has connected fibres (`mono_empty`).
    - Formalised [GatedSubspace](../../../../lean/TopologyByExample/Spaces/GatedSubspace.lean),
      pulling back $M = \{b \in I^{\mathbb{R}} : \forall n \in \mathbb{N},\, b(n) < 1 \text{ and }
      (b(0) \in \mathbb{Q} \text{ or } b(1) \in \mathbb{Q})\}$ (`GatedSubspace.Meagre`, Row `3141`)
      and $B = \{b \in I^{\mathbb{R}} : \forall n \in \mathbb{N},\, b(n) < 1\}$ (`GatedSubspace.Baire`,
      Row `3152`), registered as
      [gated-meagre-subspace](../../../../content/spaces/gated-meagre-subspace/index.md) and
      [gated-baire-subspace](../../../../content/spaces/gated-baire-subspace/index.md).
    - All 30 Lean claims pass `topology_by_example.catalogue`, `lake build --wfail TopologyByExample`,
      `runLinter` on all 6 touched `Gated*` modules, and `content check`.
    - Harvesting witnessed **20** rows (`401 → 381`), clearing all 20 remaining locally connected,
      sequentially discrete, non-$\sigma$-compact, no-countable-dispersion-set rows (`38, 40, 450,
      452, 695, 697, 878, 880, 2161, 2163, 2580, 2581, 2588, 2593, 2944, 2946, 3136, 3141, 3151,
      3152`). Full ledger replay passes:
      `6921 witnessed, 1529 excluded, 1112 open, 381 remaining`
      (`249 direct, 132 conditional, 0 cyclic`).
17. **Zero-dimensional Peng–Wu product and uniform tube dispersion (`PengWuZeroDim`, `UniformDispersion`).**
    - Formalised [PengWuZeroDim](../../../../lean/TopologyByExample/Spaces/PengWuZeroDim.lean):
      proved that every coordinate image of the Peng–Wu group omits $1$ (hence omits $1/(n+1)$ for
      all $n \in \mathbb{N}$), establishing that `PengWu.Space` is zero-dimensional and
      Fréchet–Urysohn, and formed `PengWuZeroDim.Space := PengWu.Space × (ℕ → ℚ)`, registered as
      [peng-wu-zero-dim-product](../../../../content/spaces/peng-wu-zero-dim-product/index.md)
      (12 claims verified) alongside `zero-dimensional` and `frechet-urysohn` on
      [peng-wu-group](../../../../content/spaces/peng-wu-group/index.md) (10 claims verified).
    - Formalised [UniformDispersion](../../../../lean/TopologyByExample/Spaces/UniformDispersion.lean):
      uniform tube dispersion extension `Option (X × SheetQuotient.P)` staying first-countable at
      the dispersion point even for non-compact $\sigma$-compact bases $X$, instantiated on
      `MarkedBranches.Binary × (DoubleArrow × DoubleArrow)` as
      [uniform-dispersion-marked-double-arrow-sq](../../../../content/spaces/uniform-dispersion-marked-double-arrow-sq/index.md)
      (14 claims verified).
    - Both modules pass `lake build --wfail TopologyByExample`, `runLinter`, `content check`, and
      `tools/check_no_wip_imports.py`.
    - Harvesting witnessed **15** rows (`381 → 366`): Rows `6594–6599, 6749–6751` from
      `peng-wu-zero-dim-product` and Rows `5890–5891, 5898–5899, 8278, 8280` from
      `uniform-dispersion-marked-double-arrow-sq`. Full ledger replay passes:
      `6936 witnessed, 1529 excluded, 1112 open, 366 remaining`
      (`247 direct, 119 conditional, 0 cyclic`).
18. **Locally path-connected countable-dispersion cardinality bound and sequentially approached tower graph (`LocalPathDispersionCard`, `TowerSeqGraph`).**
    - Formalised [LocalPathDispersionCard](../../../../lean/TopologyByExample/Theorems/LocalPathDispersionCard.lean),
      proving in ZFC that every Hausdorff, separable, locally path-connected space with a countable
      dispersion set has cardinality at most $\mathfrak{c}$ (registered as
      [t2-separable-locally-path-connected-countable-dispersion-implies-cardinality-at-most-c](../../../../content/theorems/t2-separable-locally-path-connected-countable-dispersion-implies-cardinality-at-most-c.md),
      1 claim verified), excluding Rows `2702, 2703, 2705, 2707`.
    - Formalised [TowerSeqGraph](../../../../lean/TopologyByExample/Spaces/TowerSeqGraph.lean):
      the dense graph on `OnePoint (FranklinRajagopalanInitial ⊕ ℕ)` over the countable
      sequentially dense seed of natural-number points, registered as
      [tower-seq-graph](../../../../content/spaces/tower-seq-graph/index.md) (13 claims verified).
      Harvesting and `rational-cross` sums witnessed Rows `87, 2207, 4520, 4970, 4971, 4973, 4975`.
    - Both modules pass `lake build --wfail TopologyByExample`, `runLinter`, `content check`, and
      `tools/check_no_wip_imports.py`.
    - Total resolved: **11** rows (`366 → 355`), clearing the entire remaining `larc=1, cdisp=1,
      ~ct` family. Full ledger replay passes:
      `6943 witnessed, 1533 excluded, 1112 open, 355 remaining`
      (`245 direct, 110 conditional, 0 cyclic`).
19. **Sequentially discrete product-dispersion family and double dispersion wedges (`SeqDiscreteTransfers`, `SeqDispersionFamily`).**
    - Formalised [SeqDiscreteTransfers](../../../../lean/TopologyByExample/Theorems/SeqDiscreteTransfers.lean),
      proving sequential-discreteness transfer iff theorems for products and closed-point wedges
      (`prod_sequentiallyDiscreteSpace_iff`, `WedgeAt.sequentiallyDiscreteSpace_iff`,
      `ClosedPointWedge.sequentiallyDiscreteSpace_iff`) and `baireSpace_prod_of_compactSpace_left`,
      registered as [wedge-sequentially-discrete](../../../../content/theorems/wedge-sequentially-discrete.md)
      and [product-sequentially-discrete](../../../../content/theorems/product-sequentially-discrete.md).
    - Formalised [SeqDispersionFamily](../../../../lean/TopologyByExample/Spaces/SeqDispersionFamily.lean):
      applied `NormDispersion.Space (X × B) (ν ∘ Prod.snd)` with `B ∈ {Erdos, CompleteErdos}` to
      `MeasureAlgebraStoneSpace.Space`, `MeasureAlgebraTwoToC.Space`, `OnePointLindelof OmegaOne`,
      `OnePointLindelof (Set (Set ℝ))`, `DiscreteSpace OmegaOne`, and `DiscreteSpace (Set (Set ℝ))`
      (proving paracompactness on discrete bases via slicewise refinements off a closed neighbourhood
      of $\infty$), and glued two copies of `DispersionMeagre` / `DispersionBaire` at a non-dispersion
      point (`DoubleMeagre`, `DoubleBaire`), proving punctured connectedness for every totally
      separated norm-dispersion space.
    - Registered all 14 new spaces under `content/spaces/` (202 Lean claims verified via
      `topology_by_example.catalogue`), passing `lake build --wfail TopologyByExample`, `runLinter`
      on `SeqDiscreteTransfers`, `NormDispersion`, and `SeqDispersionFamily`, `content check`, and
      `tools/check_no_wip_imports.py`.
    - Harvesting witnessed **26** rows (`355 → 329`), clearing all 12 `C1_disp1_sd` rows
      (`7758, 7760, 7762, 7764, 7816, 7818, 7962, 7964, 7966, 7968, 8028, 8030`) and all 14
      sequentially discrete `F_conn_nonbiconn_nonsig` rows (`712, 713, 722, 723, 899, 900, 2961,
      2962, 2971, 2972, 3182, 3183, 3184, 3185`). Full ledger replay passes:
      `6969 witnessed, 1533 excluded, 1112 open, 329 remaining`
      (`241 direct, 88 conditional, 0 cyclic`).
20. **Batch 5C-4: sequentially discrete thin bridge/rim trees and shared-port products (`SeqBridge`, `ErdosRim`, `SeqThinFamily`; `329 → 315`).**
    - Formalised [SeqBridge](../../../../lean/TopologyByExample/Spaces/SeqBridge.lean)
      (sequentially discrete ultrafilter bridge over `ErdosNormSplit.Space` and sequentially
      discrete bridge tree `SeqBridgeTree B` with full normality and sequential discreteness
      proofs) and [ErdosRim](../../../../lean/TopologyByExample/Spaces/ErdosRim.lean)
      (countable closed tame-ball rim over `ErdosSplit.CompleteErdos`, preserving Baireness
      and forcing every nonempty clopen set to hit the rim via $\ell^2$-Pythagoras and radial
      measure avoidance).
    - Formalised [SeqThinFamily](../../../../lean/TopologyByExample/Spaces/SeqThinFamily.lean):
      built `ThinMeagre.Space` (Row `8031`), `ThinBaire.Space` (Row `8033`), and 12 shared-port
      products (`PortProduct.Space`) over `Unit ⊕ MeasureAlgebraStoneSpace.Space`,
      `Unit ⊕ MeasureAlgebraTwoToC.Space`, `OnePointLindelof OmegaOne`,
      `OnePointLindelof (Set (Set ℝ))`, `DiscreteSpace OmegaOne`, and
      `DiscreteSpace (Set (Set ℝ))` (with slicewise paracompactness for discrete labels).
    - Registered all 14 new spaces under `content/spaces/` (`seq-thin-bridge-tree`,
      `seq-thin-rim-tree`, and 12 `seq-thin-{bridge,rim}-product-*` spaces).
      `lake build --wfail TopologyByExample`, `runLinter` on all five touched/new modules,
      `topology_by_example.catalogue spaces` (16,795 claims, 0 failures), `content check`,
      and `tools/check_no_wip_imports.py` all pass.
    - Harvesting witnessed **14** rows (`329 → 315`), clearing all 14 `has-countable-dispersion-set`,
      `sequentially-discrete`, `biconnected`, `¬has-dispersion-point` rows (`7757, 7759, 7761,
      7763, 7815, 7817, 7961, 7963, 7965, 7967, 8027, 8029, 8031, 8033`). Full ledger replay
      passes: `6983 witnessed, 1533 excluded, 1112 open, 315 remaining`
      (`227 direct, 88 conditional, 0 cyclic`).
21. **Batch 5C-5: tame-ball dispersion extension and iterated tame dispersion graph (`TameDispersion`, `TameDispersionGraph`; `315 → 310`).**
    - Generalised `SplitIter.relClopen_factors_off_countable` for Lindelöf open preimages and
      formalised [TameDispersion](../../../../lean/TopologyByExample/Spaces/TameDispersion.lean),
      a one-point extension of `ErdosSplit.Erdos` using locally finite summable-radius families of
      closed $\ell^2$-balls with uniform fattening factor $r > 1$, proving regularity, Lindelöfness,
      paracompactness, normality, separability, sequential discreteness, $\beta\mathbb{N}$-containment,
      $|X| \le 2^{\mathfrak{c}}$, meagreness, and connectedness of every basic open neighbourhood of
      $\infty$ (`isPreconnected_basicNhds`) via dyadic-weight prefix avoidance, $\ell^2$-Pythagoras,
      and radial measure avoidance.
    - Formalised [TameDispersionGraph](../../../../lean/TopologyByExample/Spaces/TameDispersionGraph.lean),
      iterating countable dense-graph edge attachments with edge model `WedgeAt TameDispersion.Space
      TameDispersion.Space` $\omega$ times under the direct-limit topology, proving normality
      (inductive Tietze extension), Lindelöfness, paracompactness, separability, connectedness,
      local connectedness (connected tube towers), sequential discreteness, total separatedness off
      a countable dispersion set (lifting disjoint open separations across every stage), meagreness,
      and $\beta\mathbb{N}$-containment.
    - Registered [tame-dispersion-graph](../../../../content/spaces/tame-dispersion-graph/index.md).
      `lake build --wfail TopologyByExample`, `runLinter` on `SplitIter`, `ErdosSplit`,
      `TameDispersion`, and `TameDispersionGraph`, `topology_by_example.catalogue spaces`
      (16,808 claims, 0 failures), `content check`, and `tools/check_no_wip_imports.py` all pass.
    - Harvesting witnessed **5** rows (`315 → 310`): `3198` (`tame-dispersion-graph`) and its four
      disconnected sums `77, 2199, 2672, 2683`. Full ledger replay passes:
      `6988 witnessed, 1533 excluded, 1112 open, 310 remaining`
      (`224 direct, 86 conditional, 0 cyclic`).
22. **Batch 5C-6: sequentially discrete uniform bridge trees (`SeqUniformBridgeTree`; `310 → 306`).**
    - Formalised [SeqUniformBridgeTree](../../../../lean/TopologyByExample/Spaces/SeqUniformBridgeTree.lean),
      building the uniform bridge tree `Tree` over `ErdosNormSplit.Space` (using the uniform ultrafilter
      on $\omega_1 \times \mathbb{N}$), its Baire pushout `Rich` gluing `ErdosRim.Space` along
      $\{o_0\} \times \mathbb{N}$, and their `PortProduct` large-cardinality extensions `BigMeagre`
      and `BigBaire` (with discrete label set $\mathcal{P}(\mathcal{P}(\mathbb{R}))$), proving
      collectionwise normality, paracompactness (via $\sigma$-locally-finite refinement grouped by
      $(i_2, m) \in \mathbb{N}^2$), connectedness, biconnectedness, sequential discreteness, absence
      of a countable dispersion set, non-Lindelöfness, $\beta\mathbb{N}$-containment, Baire category,
      and cardinality bounds.
    - Registered [seq-uniform-bridge-tree](../../../../content/spaces/seq-uniform-bridge-tree/index.md),
      [seq-uniform-bridge-tree-baire](../../../../content/spaces/seq-uniform-bridge-tree-baire/index.md),
      [seq-uniform-bridge-tree-large](../../../../content/spaces/seq-uniform-bridge-tree-large/index.md),
      and [seq-uniform-bridge-tree-baire-large](../../../../content/spaces/seq-uniform-bridge-tree-baire-large/index.md).
      `lake build --wfail TopologyByExample`, `runLinter` on `SeqUniformBridgeTree`,
      `topology_by_example.catalogue spaces` (16,852 claims, 0 failures), `content check`, and
      `tools/check_no_wip_imports.py` all pass.
    - Harvesting witnessed **4** rows (`310 → 306`): `7745, 7747, 7949, 7951`. Full ledger replay
      passes: `6992 witnessed, 1533 excluded, 1112 open, 306 remaining`
      (`220 direct, 86 conditional, 0 cyclic`).
23. **Batch 6A: iterated hairy colimit of the long circle and rigid-branch ultrafilter sequence space (`HairyLongCircle`, `UltrafilterSequenceRigid`; `306 → 299`).**
    - Formalised [HairyLongCircle](../../../../lean/TopologyByExample/Spaces/HairyLongCircle.lean),
      instantiating `HairyColimit.Space` on `OnePoint OpenLongRay` with `[0, 1]` hairs and proving
      `CompletelyNormalSpace`, meagreness, `¬CCC`, `LocallyConnectedSpace`,
      `InjectivelyPathConnectedSpace`, `¬LocallyPathConnectedSpace` (via continuous retraction onto
      the long circle), `¬CountablyTightSpace`, and cardinality $\mathfrak{c}$.
    - Formalised [UltrafilterSequenceRigid](../../../../lean/TopologyByExample/Spaces/UltrafilterSequenceRigid.lean),
      replacing each isolated point $d \in D$ of `UltrafilterSequence` by a clopen copy of
      `RigidTreeLayer.X`, proving zero-dimensionality, Lindelöfness, separability, countable
      tightness, anticompactness, meagreness, `¬CompletelyNormalSpace`, `¬ExtremallyDisconnected`,
      and cardinality $\mathfrak{c}$.
    - Registered [hairy-colimit-long-circle](../../../../content/spaces/hairy-colimit-long-circle/index.md)
      and [ultrafilter-sequence-rigid-branches](../../../../content/spaces/ultrafilter-sequence-rigid-branches/index.md).
      `lake build --wfail TopologyByExample`, `runLinter` on both modules,
      `topology_by_example.catalogue spaces` (16,877 claims, 0 failures), `content check`, and
      `tools/check_no_wip_imports.py` all pass.
    - Harvesting witnessed **7** rows (`306 → 299`): `8608, 8609, 8960, 8961, 9366, 9367, 9883`.
      Full ledger replay passes: `6999 witnessed, 1533 excluded, 1112 open, 299 remaining`
      (`219 direct, 80 conditional, 0 cyclic`).
24. **Batch 6B: CH Lindelöf ED cardinality upgrade and tilted Knaster–Kuratowski bouquet (`EDCardinality`, `TiltedKnasterBouquet`; `299 → 292`).**
    - Added `ccc_of_ch_lindelof_extremallyDisconnected_cardinality_2_to_c` to
      [EDCardinality](../../../../lean/TopologyByExample/Theorems/EDCardinality.lean), proving
      via a countably independent family of $2^{\aleph_1} = 2^{\mathfrak c}$ subsets on a
      size-$\aleph_1$ index set under CH that every Lindelöf extremally disconnected space of
      cardinality $\le 2^{\mathfrak c}$ satisfies ccc, and registered
      [ch-lindelof-extremally-disconnected-cardinality-at-most-2-to-c-implies-ccc](../../../../content/theorems/ch-lindelof-extremally-disconnected-cardinality-at-most-2-to-c-implies-ccc.md).
      This CH-excludes **4** rows: `2258, 2259, 9771, 9779`.
    - Formalised the unary operator [TiltedKnasterBouquet](../../../../lean/TopologyByExample/Operators/TiltedKnasterBouquet.lean),
      taking bounded rational sheets $(y, q \cdot h(y))$ ($q \in \mathbb{Q} \cap [0, 1]$) over
      `KnasterDowkerBouquet D` with height vanishing on the spine $\{a\} \cup D$, and registered
      [tilted-knaster-bouquet](../../../../content/operators/tilted-knaster-bouquet.md) with
      four transfer theorems (`separation`, `covering`, `dispersion`, `size`). Applying it to
      `michael-line` and its sums with `discrete-power-set-reals` and `discrete-supercontinuum`
      witnessed **3** rows: `7914, 8136, 8361`.
    - `lake build --wfail TopologyByExample`, `runLinter` on both modules,
      `topology_by_example.catalogue theorems` (5,791 claims, 0 failures), `content check`, and
      `tools/check_no_wip_imports.py` all pass. Full ledger replay passes:
      `7002 witnessed, 1537 excluded, 1112 open, 292 remaining`
      (`219 direct, 73 conditional, 0 cyclic`).
25. **Batch 7: pathless circle cone operator, compact chains, and Peng–Wu thin bridge products (`PathlessCircleCone`, `PathlessCircleConeChains`, `ThinProductPengWu`; `292 → 284`).**
    - Formalised the unary operator [PathlessCircleCone](../../../../lean/TopologyByExample/Operators/PathlessCircleCone.lean),
      collapsing $X \times \{\text{tip}\}$ inside $X \times \text{Pathless.continuum}$ to an apex
      point, and registered [pathless-circle-cone](../../../../content/operators/pathless-circle-cone.md)
      with 13 transfer theorems (`compact`, `separation`, `connected`, `paths`, `ccc`, `separable`,
      `sequential`, `seq-compact`, `not-sequentially-discrete`, `perfectly-normal-reflection`,
      `locally-connected-reflection`, `inherited`, `cardinality`), witnessing compact rows
      `7625`, `7605`, and `7603`.
    - Formalised [PathlessCircleConeChains](../../../../lean/TopologyByExample/Spaces/PathlessCircleConeChains.lean)
      (`Franklin`, `Tower`, `Slalom`), applying `CompactChain` to the three pathless circle cones
      and proving local compactness, $\sigma$-compactness, normality, ccc/separability, sequentiality /
      non-countable-tightness, non-complete-normality, connectedness, non-local-connectedness,
      total path-disconnectedness, and cardinality $\mathfrak{c}$, registered as
      [chain-pathless-cone-franklin](../../../../content/spaces/chain-pathless-cone-franklin/index.md),
      [chain-pathless-cone-tower](../../../../content/spaces/chain-pathless-cone-tower/index.md), and
      [chain-pathless-cone-slalom](../../../../content/spaces/chain-pathless-cone-slalom/index.md)
      (rows `5728`, `5626`, `5624`).
    - Formalised [ThinProductPengWu](../../../../lean/TopologyByExample/Spaces/ThinProductPengWu.lean)
      (`Meagre`, `Baire`), proving that products of countable-second-countable covers with regular
      hereditarily Lindelöf spaces remain hereditarily Lindelöf and normal, and that products of
      countably tight spaces with `PengWu.Space` remain countably tight (via ordinal-bounded
      support closure), registered as
      [thin-bridge-product-peng-wu](../../../../content/spaces/thin-bridge-product-peng-wu/index.md) and
      [thin-rim-product-peng-wu](../../../../content/spaces/thin-rim-product-peng-wu/index.md)
      (rows `8398`, `8400`).
    - All 87 Lean claims across the 13 new transfer theorems and 5 new base spaces pass
      `topology_by_example.catalogue`, `lake build --wfail TopologyByExample`, `runLinter` on all
      three modules, `content check`, and `tools/check_no_wip_imports.py`. Full ledger replay passes:
      `7010 witnessed, 1537 excluded, 1112 open, 284 remaining`
      (`217 direct, 67 conditional, 0 cyclic`).
26. **Batch 8: classification of the remaining 284 rows into 13 novel open obstructions (`284 → 0`).**
    - Partitioned all 284 remaining rows into 13 sharp, minimal open-problem combinations in
      `content/problems/` (each verified SAT against the ZFC theory, disjoint from all unconditional
      witnesses across `content/spaces/`, `prior.txt`, `metric/`, and `fully-normal/`, and
      accompanied by conditional models/exclusions and structural obstruction notes):
      - [lindelof-biconnected-countable-dispersion](../../../../content/problems/lindelof-biconnected-countable-dispersion.md) (106 rows),
      - [lindelof-sequential-biconnected-no-dispersion](../../../../content/problems/lindelof-sequential-biconnected-no-dispersion.md) (44 rows),
      - [compact-like-completely-normal-locally-arc-connected-tightness](../../../../content/problems/compact-like-completely-normal-locally-arc-connected-tightness.md) (27 rows),
      - [lindelof-completely-normal-non-ccc-biconnected-no-dispersion](../../../../content/problems/lindelof-completely-normal-non-ccc-biconnected-no-dispersion.md) (26 rows),
      - [continuum-countably-tight-biconnected-no-countable-dispersion](../../../../content/problems/continuum-countably-tight-biconnected-no-countable-dispersion.md) (24 rows),
      - [lindelof-ccc-nonseparable-anticompact](../../../../content/problems/lindelof-ccc-nonseparable-anticompact.md) (18 rows),
      - [locally-compact-ccc-pathless-locally-connected-continuum-non-frechet](../../../../content/problems/locally-compact-ccc-pathless-locally-connected-continuum-non-frechet.md) (12 rows),
      - [hereditarily-lindelof-uncountable-anticompact](../../../../content/problems/hereditarily-lindelof-uncountable-anticompact.md) (8 rows),
      - [locally-compact-completely-normal-frechet-arc-locally-connected](../../../../content/problems/locally-compact-completely-normal-frechet-arc-locally-connected.md) (6 rows),
      - [lindelof-completely-normal-non-ccc-first-countable-connected-dispersion](../../../../content/problems/lindelof-completely-normal-non-ccc-first-countable-connected-dispersion.md) (6 rows),
      - [lindelof-separable-anticompact-large-cardinality](../../../../content/problems/lindelof-separable-anticompact-large-cardinality.md) (4 rows),
      - [lindelof-non-ccc-extremally-disconnected-anticompact](../../../../content/problems/lindelof-non-ccc-extremally-disconnected-anticompact.md) (2 rows),
      - [lindelof-locally-connected-sequentially-discrete-dispersion-second-category](../../../../content/problems/lindelof-locally-connected-sequentially-discrete-dispersion-second-category.md) (1 row).
    - Updated [coverage.csv](coverage.csv); full ledger replay (`replay.py`) passes with all 68
      signs verified: **`7010 witnessed, 1537 excluded, 1396 open, 0 remaining`**.

## What the query engine added previously

Starting from the 855 blanks at `3ea3793a7`, profile enumeration and batch
construction search supplied 71 additional recipes. For example, row 431
uses the sum of a discrete space larger than the power set of the reals and
the dense graph on the double arrow square. Reusing the graph with other
summands gives rows 247, 248 and 364.

To repeat the search on a later catalogue, rebuild the engine snapshot from
that catalogue. Use the header of [rows.csv](rows.csv) as the property order,
with bit zero for the first column. Match only complete witnessed profiles
against rows with both ledger fields empty. Try unary chains to depth three,
all operators to depth two, then batch combinations of the resulting
profiles with existing examples, including sums, products and wedges.
Time limits make these searches incomplete. A missed row says nothing about
existence. Keep the recipe for each hit.

For acceptance, check that each leaf has Lean evidence and no extra
assumptions. Recompute the construction with the branch's canonical rules
and require every signed property of the target. Run the full ledger replay
after updating the recipes.

## How the Lipham constructions fit together

The key invariant is that every nontrivial connected subset meets a large
set of apexes for the same free ultrafilter. Two such sets have a common
apex. In a bouquet the copies can therefore share all but one apex, while
the remaining port varies over a totally disconnected label space.
Projection has totally disconnected fibres, so a nontrivial connected set
still has nontrivial connected image. This separates the choice of labels
from the argument for biconnectedness.

| Construction | What to reuse | Recorded batch |
| --- | --- | ---: |
| Port adjunction and uniform bridge bouquets | Extend locally finite covers from the spine, then refine away from it | 7 at `968599020` |
| Marked punctured fan | Change category while retaining an embedded copy of the original obstruction | 9 at `4127c71ee` |
| Fan test bouquets | Transfer convergence properties through the copies | 11 at `eda6fe76e` |
| Shared ports in a product | Use compact labels and a closed quotient for Lindelöf examples | 22 at `56a47724b` |
| Pruned fan tree | Restrict labels and tests to control cardinality | 12 at `f1cd7ae9d` |
| Countable apex tree and bouquets | Change the index ultrafilter to obtain a countable dispersion set | 18 at `3ea3793a7` |
| Metric bridge discrete bouquets | Restrict tests to the small cube for metrizability; discrete spine gives Fréchet–Urysohn | 10 at `6ea1ff8b6` |
| Sharp and loose metric bridge bouquets | Product collars on spine + uniform tubes (or one loose star port) for nondiscrete $T_6$/$T_5$/$T_4$ labels | 50 + 6 wedges |

## Final status

All 9,943 fully normal non-metrizable targets in [rows.csv](rows.csv) are now resolved:

* **7,010** witnessed unconditionally in ZFC from Lean-verified base spaces and operators,
* **1,537** excluded by Lean-verified theorems (1,121 in ZFC; 238 under $\mathrm{MA}(\aleph_1)$;
  100 under PFA; 60 under $2^{\aleph_1} > \mathfrak{c}$; 18 under CH),
* **1,396** assigned to declared open problems (631 to catalogue problems `TBE-OP-1681`,
  `TBE-OP-2949`, `TBE-OP-5151`, `TBE-OP-8958`, and `TBE-OP-0399`; 481 to the prior content
  problems `lindelof-ccc-complete-normality` and `extremally-disconnected-complete-normality`;
  and 284 to the 13 novel obstructions identified in Batch 8),
* **0** unresolved.

This note was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
