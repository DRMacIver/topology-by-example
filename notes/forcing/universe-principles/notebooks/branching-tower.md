# Branching tower: Lean notebook (Task 7)

Folder: lean/TopologyByExample/Wip/BranchingTower/. (E) is `TrivialInPowerRows.KeepsEscape` (import of Escape.lean).

Part 2, (E) for the coding posets:
- Step.lean: `Table`, `Hit`, `Closed`, `exists_closedCode` (parameter for all sections used in N).
- Reading.lean: `FiniteRows`, `exists_reading` (one step), `exists_readings` (all values on a finite set F).
- Separated.lean: `Separated I A P` (each A_l almost inside a row of P disjoint from finitely many other A_l');
  `exists_guesses` (guesses in N; uniform along the sequence).
- Fusion.lean: `CanMeet`, `fusion` (variant of BoundedQSet/Fusion with values from sets in N).
- Escape.lean: `codePoset_rowPreservingFor`, `codePoset_keepsEscape`, `codePoset_keepsEscape_of_extension`.
  No tower hypothesis in the extension: if the rows are no tower there, the poset is trivial.

Part 1, the tower:
- DenseTower.lean: `exists_denseTower`: recursion where B_i \ B_{i+1} meets each row of a countable family W infinitely often.
- Then choose A_i inside this difference converging to the i-th branch; this replaces the choice at stage i.
- 11P: same choice after making the differences of the line marks dense.

Fusion and DenseTower are adapted from BoundedQSet.

Coordinator's note (23 Dec): if Q(T,Y) of axioms-11 is ever formalised, Lemma 2.3 is false with (R1);
use (R1*) (for l in Y every branch has infinitely many nodes at which x_l is possible) and rounding
r(m) >= w(r(m-1)+1)^m; see axioms-check-22.md, 2.1. Q(T,Y) is not used in this folder.

## State (23 Dec 2026)
Parts 1 and 2 finished; all eight files build with --wfail, no sorry.
- Tower.lean: `exists_isCones`, `exists_separated`, `exists_branchingTower` (cell 11).
- LineTower.lean: `exists_denseSystem`, `exists_lines_of_system`, `exists_branchingLines` (11P: `Lines` + `Separated`).
Next, part 3: models as in CreatureQSet with these towers; `hrow` of `exists_generic_escapes` from
`codePoset_keepsEscape_of_extension` (needs aleph1 kept: `ProperIteration.iter_aleph1`), `rowPreserving_*` for the
other iterands; random forcing (bounding, needed in 11 and 11P) still needs KeepsEscape and, in 11P, PreservesLines:
not yet searched for in the library.

## Part 3, cell 11 (done, 2026-12-23): `Wip/BranchingTower2/`

- `RandomReal.lean`: random forcing for one real (a8a7's `randomTrees`, `randomSpec`): MakesMeagre,
  GivesBounding, PreservesSouslin, small names; `bounding_of_hasCCC`, `exists_generic_of_embedding`.
- `Stages.lean`: `withTasks_keepsEscape` ((E) at all stages, tasks over a separated tower),
  `randomSilver hT` = random on T, Silver off T, `isBackdrop_randomSilver`.
- `Models.lean`: structure `Prepared S hG` (the hypotheses of T'), theorem
  `exists_prepared_qSet_noPartition_uniformity (sh)`: profile withQSet 1000100(sh), T and S rows.
- T' applies: scratch check BT/ax2.lean (`automorphismsInducedIn_of_silver h.pic h.ch h.escape hG ..`).
- No file imports OpenProblems, also not transitively.
- Next: cell 11P: `Lines.closedPartitionIn` needs PreservesLines for random and Silver iterands.

## Rows with AutomorphismsInducedIn: `Wip/BranchingTower3/` (2026-12-23)

- `HechlerMix.lean`: cell 5 Q, T and S (withQSet 1111100): `withAvoid hB hb` (avoiding posets, sigma-centred, so KeepsEscape;
  no branching tower) over `hechlerMix hT` = even stages Cohen on T / Silver off T, odd stages Hechler. `exists_prepared_qSet_hechler`.
- `AutomorphismRows.lean`: combined rows for cell 11 Q and cell 5 Q (`exists_qSet_{uniformity,hechler}_automorphismsInduced`).
- `withTasks` needs bounding iterands (`IsBackdrop.bounding`; the tower only beats ground functions), so it serves only d = aleph1:
  cells 11, 11P, 12, 12P.
- 7 Q: missing that avoiding posets preserve `intervalRows` (b = aleph1); the library has only `tailRows` (s = aleph1).
- 8 Q: missing non(M) = aleph1 for Q-set posets with countable supports (the library's `Escapes` is for finite supports).

## Cell 1 Q: `Wip/BranchingTower4/` (2026-12-23)

- `KeptTowers.lean`: `keepsTowers_of_rowPreservingFor` (RowPreservingFor tailRows -> KeepsTowers), `towerNumberEqAleph1In_of_keepsTowers`
  (CS iteration over CH, all iterands keep towers -> t = aleph1).
- `SlightIteration.lean`: `IsSlight` = `AvoidCoding.IsTame` without `rows`; `existsQSetIn`, `withTrees`, `no_souslinTree` repeated for it
  (the library proofs never use `rows`; at integration weaken the library theorems and delete the copies).
- `MathiasMix.lean`: `exists_prepared_qSet_of_iterand C sh`: template for any odd iterand C (IsSlight, KeepsEscape, PreservesSouslin):
  Prepared, Q-set, c = aleph2, cov(M) > aleph1, C cofinally, t = aleph1 if C keeps towers. `exists_prepared_qSet_mathias` = 0111100.
- `MathiasRow.lean`: row theorem with AutomorphismsInducedIn, T and S.
- Avoiding posets always add Cohen reals (cov(M) > aleph1 with cofinally many): they serve only 1, 3, 5, 7 (and 8 if non(M) is kept).

### 7 Q (and 3 Q): intervalRows are NOT preserved for arbitrary codes (paper argument, not in Lean)
`Avoid.exists_codes` allows ran x = X = all ground reals (CH). Target A = X minus the eventually zero sequences C. The generic makes A
relatively F_sigma in X; that F_sigma set misses C (countable dense), so it is a sigma-compact subset of the irrationals and is bounded by
one new function. So the ground reals become bounded, and b = aleph1 is not witnessed by ground reals.
LEAD (unchecked): keep X = ground reals but first add aleph1 Cohen reals c_a, and carry the invariant "for countable N, c_d (d = N cap
omega_1) is not dominated by g(y), for each function g coded in N and each y in X^n". One avoiding step looks fine since the bounds for a
name are functions g(F) of the finite promise F in X. Needs a limit theorem with the extra parameter y; RowPreservingOn has none.

## Part 6: 12 Q with trivial automorphisms (Wip/BranchingTower5), finished
- (E) for the one-sided coding is `codePoset_rowPreserving.keepsEscape`.
- Souslin.lean: the one-sided coding preserves Souslin trees. A level gamma(K) for each K from `exists_decided` with the node as parameter, one bound for all K, then `Setting.fusion`.
- SplitSilver.lean: splitting trees with nice (small) names; backdrop split on T, Silver off T.
- OneSidedMix.lean: `withOneSided` = a67c's `taskSpec` at tasks, T elsewhere. Last model from a67c's LastModel.lean.
- Models.lean: `exists_qSet_smallInvariants_automorphismsInduced sh`, profile withQSet true false false false false false false sh. T'' (`Catching`) of a553 is used, not T'.
- Tr recorded and checked in Q rows of 1, 2B, 3, 4, 5, 7, 8, 9, 11, 11P, 12, 12P; no Tr recorded in 10 Q, 6B Q.
- 12P Q taken by a553 (Wip/SplittingTreesQ). Variables with `Ground` need a public import of the defining module.

## Part 7 (23 Dec): 9 Q / 4 Q with Tr, stopped for the wrap-up
DONE: Wip/BranchingTower6/FiniteNormRows.lean: `rowPreservingFor_fkPoset` (all relations with finite rows), `keepsEscape_fkPoset`, `exists_limit_requirements`.
Library posets do not serve as coding poset: codePoset needs Catching (gives non(M) = aleph1), CreatureQSet is two-sided. The one-sided poset is ac76's (Wip/StepRows2).
DESIGN, on paper only, no second reader, nothing in Lean:
- Test at m: finite a below Num.P m; rate c: |a| <= P(m)^(1/2 - 1/(c+3)); bad iff a meets K^delta_m; |K^delta_m| <= 2^m; x_l(m) in K^delta_m for l >= delta, almost all m (tower under CH).
- Iteration: `SuppliedRates.suppliedR_iterate` (SETS of rates; GoodR, OneStepR in RandomGuess/Rates.lean). One notion W of smallness (`TestSystem.Good`) does not suffice, a set of rates does.
- One lemma: proper + LocalizesIn for all widths P^(1/e) => OneStepR. For each i choose in N C_i <= r_i and a slalom S_i which captures the first c rows from i on (finitely many columns
  decided outright); the covers have one rate for all i; goodness gives a late i; take an N-generic q <= C_i. Serves Silver, Miller, trees, fkPoset, L_Y.
- Random: heavy values v (measure >= 1/h(m) below r_i, h = 4^m) form slaloms of a larger rate; the other members of K_m cost <= |K_m|/h(m).
- SuppliedR gives `Avoiding V Num.s' x` at each stage (so L_Y is valid there) and cov(M) = aleph1.
- 4 Q: L_Y, fkPoset, Silver, random, trees; Prepared + BranchingTower4 for Tr; profile withQSet false false true false true false false sh. 9 Q: Miller in place of fkPoset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
