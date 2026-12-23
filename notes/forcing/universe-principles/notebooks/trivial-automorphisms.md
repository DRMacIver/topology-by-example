# Notebook: Tr without open colouring (lean/TopologyByExample/Wip/TrivialAutomorphisms)
- 23 Dec 2026. Read axioms-check-3/4/6. Library has: Tr (Definitions.lean), OCA=>Tr (Helpers/OcaTrivial: phiOf, liftedAut_phiOf, isTrivial_of_addMap).
- Diamond on S21 is NOT missing: Forcing/Constructible/DiamondStat.lean has DiamondStatIn M (all regular uncountable kappa, stationary systems) in models of V=L,
  exists_ctm_diamondStat. Constant system = S21 gives diamond on S21.
- Paper killing step uses Velickovic lemma INSIDE N_delta (Lean theorems about V do not transfer to a ctm). New elementary killing proof avoids it:
  four mutually generic reals X1,X2,X1∩X2,X1∪X2 (on E). On the class of finite changes, j∈Y[X1] is constant or "i∈X1" (cube lemma: a(u)∧b(v) dep on u∩v,
  a∨b on u∪v). Gives h by explicit formula from forcing relation => in N. J0 (const) finite & h finite-to-one: x∩B not in N. For Delta: compare X, X△Delta.
- Files done: Cubes, Towers (towerPoset, sealing exists_common_extension_of_meets), Trace, Induced, Killing (exists_inducing_relation,
  exists_generic_forall_not_almostEq, exists_extension_deciding_wrongly), Tuples (one generic quadruple suffices; shift by Δ). Next: internal form of Tr.
- Principle.lean (AutomorphismsInduced => Tr; internal form, closed sentence, univ_iff, certificate from a ctm; Codes.image) and Diamond.lean
  (diamond on a stationary set S from DiamondStatIn, constant system) done. All 8 modules build with --wfail; #print axioms: only the three standard ones.

## Plan for the rest (nothing below is proved)
1. Forcing bridge: discharge `Ground` and `GroundQuads` in N_delta (definability of follow/idle/dense sets), and get the generic quadruple from a
   Cohen real over N_delta (linkedPoset is not countable as a set; needs a countable dense/quotient form or countable tower at the stage). CHECK FIRST.
2. S21 stationary in L-like model; coding of names for (Phi, tower) by functions omega2->omega2; reflection to a club of delta. Then DiamondStatIn.on applies.
3. Tower T_lambda of length omega1: successor by (S+), limit by (L) (Dow: omega^omega-cohere, P-cohere); ccc from sealing + club argument.
4. Unfilled image tower stays unfilled in the rest of the iteration (repair of axioms-check-4: lambda where diamond guesses the empty set, Cohen iterand);
   contradiction by Codes.image.
5. Case where Phi is induced on each E of the ideal: glue to a global relation, then AutomorphismsInducedIn at the last model.
6. Row properties and Souslin tree S (P x S ccc), then plain T rows of cells 5 and 3.
- Step (1), paper: a tower with countably many members in N has countable towerPoset and linkedPoset (finite changes of countably many pairs), so
  the quadruple comes from ONE Cohen real over N: state (condition, counter); digit 0 raises the counter, digit 1 moves to the quadruple numbered by
  the counter if it is linked and extends the present one, and resets. No biased product needed. Definability: Forcing/FilterMiller/Calculus (Real, rdef, Term.natRec).
  Files: Stage.lean (Ground, GroundQuads), Run.lean (quadruple from a Cohen real), then the bridge from AddsCohen-type reals (nowhere dense trees).

## Second hand-back (23 Dec 2026): steps 1 and 2 done
First eight modules were moved by the coordinator to OpenProblems/Resolved/UniverseProperties/TrivialAutomorphisms*.lean and Forcing/TrivialAutomorphisms/Diamond.lean.
New files in lean/TopologyByExample/Wip/TrivialAutomorphisms, all build with --wfail, standard axioms only:
- Stage: TowerIn/NameIn (tower by a sequence, name in a model N); TowerIn.ground, TowerIn.groundQuads.
- Run: CohenOver N x; TowerIn.exists_linked (quadruple from one Cohen real); TowerIn.exists_killing (N <= N', Cohen real in N').
- CohenReal: exists_cohenOver, AddsCohen.exists_cohenOver.
- RealNames: ClosureTest (and, of_bound, limit, exists_closed); exists_realNames; RealNames.exists_code (each omega2-sequence of reals of M[G]
  is given by f : omega2 -> omega2 in M; no forcing relation needed); reals of a closed stage = names with numbers below it.
- Reflect: ReflectsTo, exists_coding, Coding.reflectsTo, exists_guess, ReflectsTo.exists_killing.
S21 stationary + guessing with closure tests was already in Forcing/OCAZFC/Stages (exists_guessing_sequence); Forcing/TrivialAutomorphisms/Diamond is not used.

Notes for step 3 (not proved):
- N_delta = stage St(mu_delta), mu_delta < alpha closed of uncountable cofinality (exists_guess gives them cofinal in alpha). Choose mu_delta AFTER the
  guess at delta: the countable set A cap T_delta is in V_alpha, but is in N_delta only if mu_delta is chosen large enough. Same for names Y (diamondIn_stage).
- The hypothesis of killing "no relation in N_delta induces Phi on the subsets of E in N_delta" has to be reflected from V_alpha: code by exists_code a witness
  Delta for each relation g, and add this function to the closure test (of_bound). Not in exists_guess yet: E is chosen only at alpha, so do it for all E at once.
- The Cohen real over St(mu) in a later stage has to come from the iterands (AddsCohen for a quotient of the iteration).

## Repair of axioms-check-6.md, 2.1 (chain condition of T_lambda) (recorded 23 Dec 2026)
"A cap T_delta is a countable subset of N_delta, so it is in N_delta" is not justified when N_delta is an earlier stage V_{lambda_delta}: the set is in V_lambda
(or V_lambda[b]) only. Repair: at delta first take the guess for A cap T_delta (diamond on omega1 in V_lambda) and choose lambda_delta afterwards, so large
that the guess is in V_{lambda_delta}. Then for club/stationary many delta A cap T_delta is in N_delta and is sealed. Not formalised yet.

## Third hand-back: the two shared pieces (23 Dec 2026, DONE, built with --wfail, no sorry)
Files `Wip/TrivialAutomorphisms/Glue.lean`, `Local.lean`. All results except the last two are about abstract transitive models N in N'.
- **Reflection.** `LocalTo N N' Phi`; `exists_witnessFunction`: one W in N' on P(omega) such that LocalTo holds for EVERY transitive N in N' closed under W.
  A route only has to show that its stages can be closed under one function on reals. Finite supports: `exists_closureTest`, `exists_localTest`.
  `LocalTo.not_induced` gives hypothesis `hn` of `ReflectsTo.exists_killing`.
- **Gluing.** `exists_partialInj` (finite rows -> one-to-one partial function; uses a Cohen real over N in N'), `finite_ne` (uniqueness),
  `induces_of_dense` (no Cohen real; for ADF + cohering, route A'), `exists_global` / `exists_inducesMap` (Report 8, 3.4; route T).
- 3.4 needs only: names `CohenNames N x E` in N, decisions consistent along x. "Not meagre" is used as: for each f in N some set of triv
  contains infinitely many [n, f n) (`LargeDomains.of_intervals`). Baire category in N is replaced by one choice of countably many infinite sets.
- 3.4 uses that h_a is one-to-one; the relations of step 1-2 only have finite rows. `exists_partialInj` closes this gap.
- Still to do for route T: from a failure of `Escapes (N[x])` to `Matches` (names listed in N); `hlarge` (3.3, claims 1-3).
- Still to do for A': step 3 (tower, sealing, ccc), steps 4-6 for a row with a Q-set.

## Fourth hand-back: step 3 of Theorem A' (23 Dec 2026, DONE relative to three hypotheses; built with --wfail, no sorry, standard axioms)
Files `Wip/TrivialAutomorphisms/`: Generic, Filtration, Codes, Seal, Step, Recursion, Tower, Chain, Unfilled.
- Main: `exists_codedRun` (CH in W, Filtration W N, Reflecting W N F, Splits W F, F not induced on omega => CodedRun);
  `CodedRun.exists_sealed` (sequences of dense sets in W have countable predense parts), `CodedRun.isCountableIn_of_antichain` (ccc in W),
  `CodedRun.exists_wrong` (no name for a filler; ground-model density statement, not yet put into an extension W[T]).
- CORRECTION of the "Repair" note above: no diamond on omega1 and no guess before the choice of N_delta is needed. axioms-check-4.md 3.3 is right;
  only the reason in axioms-check-6.md 2.1 is wrong. Use `Filtration.capture`: S in W, S <= omega1 x omega, has h : omega1 -> omega1 in W with
  S cap (delta x omega) in N eps as soon as h maps delta into eps. Club many delta are closed under h, and delta < eps(delta).
- HYPOTHESES NOT DERIVED: (a) Filtration for a stage of cofinality omega1 (from countable supports of nice names; Cohen reals from the iterands);
  (b) Reflecting along it (exists_localTest); (c) Splits, from omega^omega-cohering / P-cohering (steps 4-5).
- Then: iterate the tower posets with the bookkeeping, keep the unfilled towers unfilled, properties of the row (step 6).
- Row (tentative): cell 8 with a Q-set (Forcing/QSetIteration); axioms-check-3.md 6.8. Properties of that row under the tower posets not checked.

## Fifth hand-back: items 1 and 2 done (Filtration and Reflecting at stages of cofinality omega_1)
Files (Wip/TrivialAutomorphisms), all built with --wfail, axioms propext, Classical.choice, Quot.sound only:
- StageFiltration: `CofinalSeq`, `exists_cofinal_stages`, `stage`, `mem_st_iff`, `stage_def`, `filtration_stage`.
- StageCohen: `exists_cohenTest`: if the last model has cov(M) > aleph_1, closed stages alpha contain Cohen reals over all
  stages mu < alpha. No bookkeeping is used.
- StageReflect: `exists_stageTest`, `exists_filtered_guess` (GCH + DiamondStatIn in M): all hypotheses of
  `exists_codedRun` except `Splits`, at a stage where the guess is right and which passes any given closure test.
Next: item 3 (`Splits` from the cohering principles, axioms-check-3.md 6.3, axioms-check-4.md 3.5), then item 4.
Row for item 4: cell 8 Q with a Souslin tree of the ground (`realised_qset_tree`; `exists_qset_iteration False`). To keep:
ccc and size aleph_1; c = 2^aleph_1 = aleph_2; the Q-set; cov(M) > aleph_1; non(M) = aleph_1 by the escaping sequence;
the ground Souslin tree; and, for Tr itself, unfilled towers. Then `realised_qset_noTree` uses all Souslin trees.
Preservation by the tower posets is on paper only (axioms-check-3.md 6.4: each real is in V[G_mu][c], c Cohen).

## Sixth hand-back: item 3 done relative to `SplitsStages` (23 Dec 2026)
Files (Wip/TrivialAutomorphisms), all built with --wfail, axioms propext, Classical.choice, Quot.sound only:
- Tail: `AutIn.exists_tail` (Dow's Lemma 2.4 with a simpler proof; the density of the trivial ideal is not used).
- Cofinal: `FunTower`, `exists_cofinal_tower` (CH in N: cofinal omega_1-tower of one-to-one functions on a definable directed family).
- Split: `SplitsTowers N V` (hypothesis), `exists_split` (abstract models N in V).
- StageSplits: `SplitsStages`, `splits_top` (Splits in the last model), `exists_splitTest` (reflection to closed stages),
  `exists_codedRun_stage` (GCH + DiamondStatIn in M, cov(M) > aleph_1 and SplitsStages for the iteration => a guessed stage with a CodedRun).
- The omega^omega-cohering / P-cohering principles of axioms-check-3.md 6.3 are NOT used, so 6.3 is neither checked nor needed.
LEFT for item 4: prove `SplitsStages`. Paper plan, not formalised: unfilled towers stay unfilled under sigma-linked posets (pairwise
compatible conditions make the union one-to-one), under finite-support limits, and under tower posets, because by sealing each new real
is in W[c], c Cohen; the two sets c, c' come from the next Cohen real.
Wip/TowerAutomorphisms (seen 23 Dec): no lemma keeping `Escapes` or function towers unfilled; nothing imported.

## Seventh hand-back: `SplitsStages` reduced to two conditions on the iterands (23 Dec 2026)
Files (Wip/TrivialAutomorphisms2), all built with --wfail, no sorry, axioms propext, Classical.choice, Quot.sound only:
- Fillers: `Unfilled`, `FunTower.exists_single` (countably many candidates), `FunTower.exists_restrict`, `NoFill N P R`,
  `NoFill.unfilled` (generic extension keeps unfilled towers), `LinkedRel.noFill` (union of countably many linked sets).
- CohenSplit: `CohenRel` (preorder equivalent to Cohen forcing), `CohenRel.linked`, `exists_split_cohen`.
- KeptTowers: `KeepsTowers hG` (every good iterand has NoFill), `CohenStages hG` (CohenRel iterands cofinally),
  `unfilled_stage` (all later stages, limits included), `splitsStages : KeepsTowers hG -> CohenStages hG -> SplitsStages hG`.
NOT PROVED: that the tower posets of a CodedRun satisfy NoFill (paper: sealing gives each new real in W[c], c Cohen;
not formalised), and that an iteration with KeepsTowers and CohenStages exists.
Next: NoFill for tower posets; third case of `Nice`; bookkeeping for 8 Q (T); `CodedRun.exists_wrong` in the extension => Tr.

## CORRECTION to the seventh hand-back (23 Dec 2026): `KeepsTowers` is false at tower stages
`splitsStages` (KeptTowers) is a correct theorem, but its hypothesis `KeepsTowers` (NoFill over the FULL stage model at every good
stage) cannot hold in an iteration that uses a tower poset. Also `SplitsStages` asks for the splitting of the towers of ALL stages of
uncountable cofinality, which includes the tower stages; that is not available.
**Counterexample.** Let T be the poset of a CodedRun in W, (B_xi, A_xi) its tower, A_xi = X_xi cap B_xi. Put
S_xi = {(n, 2n + chi_{A_xi}(n)) : n in B_xi}. This is a FunTower of W (one-to-one, increasing mod finite).
- No filler in W: a filler r in W is one-to-one, r contains almost all of S_xi. Let Z = {n : (n, 2n+1) in r}, a real of W, so Z in N_eps for
  a late eps. Choose delta with eps(delta) late and B_delta (or an infinite E in B_delta minus the earlier B's, E in N_{eps delta}): X_delta is
  generic over N_{eps(delta)}, so X_delta and Z differ at infinitely many points of E. But r contains (n, 2n+chi_{X_delta}(n)) for almost all n in
  B_delta and is a function, so X_delta =* Z on E. Contradiction.
- Filler in W[H]: {(n, 2n + chi_X(n))}, X the generic set. So NoFill W T fails.
The error was mine: the paper (axioms-check-3.md 6.3, axioms-check-4.md 3.2) claims preservation only for towers of EARLIER models V[G_nu],
nu < mu, and axioms-check-6.md section 0 item 1 says explicitly that the later use is wrong and repairs it.

**What is true (Lemma E).** W filtered by N_eps, eps < omega_1; T the poset of a CodedRun; H generic for T over W. Let S be a FunTower of
N_{eta_0} which is unfilled in N_eps for all eps >= eta_0. Then S is unfilled in W[H].
Proof. Let r in W[H] be one-to-one and contain all S_xi mod finite, with a monotone table Y in W: p in r iff some q in H has p in Y_q.
1. For each pair p the set D_p of conditions which put p into r or force p out of r is dense. The families D = (D_p) and D^+ = (conditions
   putting p into r)_p are subsets of omega_1 x omega in W. Closing off gives delta >= eta_0 such that D cap delta and D^+ cap delta are in
   N := N_{eps(delta)} and D_p cap T_delta is dense in T_delta. By sealing it is predense in T.
2. H_delta = {q in T_delta : some member of H extends q} meets each dense set of T_delta in N (sealing again) and its members are pairwise
   compatible in T_delta (the union of two conditions of a tower with a common extension is a condition of the same tower).
   Neither needs that H_delta is generic over W, and it is not.
3. p in r iff some q in H_delta extends a member of D^+_p cap T_delta. (If p in r, H meets D_p cap T_delta below; that member cannot force p out.)
   So r has a table in N for the countable poset T_delta.
4. A countable poset is a countable union of linked sets, so NoFill N T_delta. The proof of `NoFill.unfilled` uses of the extension only: the
   filter meets the dense sets of N, compatibility, and the table of r. So some S_xi is not contained in r mod finite. QED
Consequence for the iteration: at a tower stage beta (cofinality omega_1) all towers of stages nu < beta stay unfilled; a tower which first
appears at a stage nu is protected only if the iterand at nu itself is linked. Successor stages are never tower stages, so the restrictions
S|c, S|c' (which appear at a successor) are protected. `SplitsStages` must be restricted to the stages nu where the iterand is linked, and
`splits_top` needs such stages closed for a given closure test (axioms-check-6.md: the stages where diamond guesses the empty set).

## Eighth hand-back: step 1 done in corrected form (23 Dec 2026)
All built with --wfail, no sorry, axioms propext, Classical.choice, Quot.sound only.
- Fillers: `FilterOver` (dense sets of N met, pairwise compatible; weaker than generic), `NoFill.exists_infinite`.
- TowerKeeps: Lemma E = `CodedRun.unfilled`; `TowerRel W P R U pi` (the preorder is equivalent to the tower poset),
  `exists_sealed_above`, `filterOver_trace`, `noFill_countRel`. The counterexample to NoFill is on paper only (see CORRECTION).
- KeptTowers (restated): `Harmless` (NoFill at the stage), `TowerStage`, `KeepsTowers` (each stage < omega_2 is one or the other),
  `unfilled_stage` (from a harmless stage), `harmless_succ`, `splitsStages : ... -> SplitsStages hG (Harmless hG)`.
- TrivialAutomorphisms/StageSplits (edited): `SplitsStages hG Z`, `StationaryStages M Z`; `splits_top` and `exists_codedRun_stage`
  take a class Z of stages with `StationaryStages M Z` and `SplitsStages hG Z`.
OWED BY THE ITERATION: `KeepsTowers`; `CohenStages`; `StationaryStages M (Harmless hG)` (paper: stages where diamond guesses the empty set;
needs a second clause in `exists_guess`, not proved); a `TowerRel` for the iterand at the guessed stages.

## Ninth hand-back: the book (23 Dec 2026)
All built with --wfail, no sorry, axioms propext, Classical.choice, Quot.sound only. Folder Wip/TrivialAutomorphisms2.
- Uniform, UniformTerms, UniformStep: `UPred M P`: one formula with parameters in M which is correct in all transitive N containing M.
- RunTable, RunModel, TowerData: the formula `Iterand` (tower data exist and R is a preorder for some; or none exist and R = R_0).
- TowerOrder: `exists_relData` (preorder of omega_1 for a tower), `RelData.bounded` (ccc), `exists_cohenRel` (R_0 = Cohen forcing).
- Params, StageRun: meaning at a stage: `TowerData.stageRun`, `exists_towerData`, `exists_iterand`, `exists_iterand_formula`.
- TowerBook: `exists_towerBook` (any definable property A at successors), `IsTowerBook.keepsTowers / cohenStages / stationaryStages /
  splitsStages`. Stationarity: guess the IDENTITY function; at a stage where the guess is right there is no tower (`CodedRun.large`
  fails because the identity is induced), so the iterand is R_0. No second clause of `exists_guess` is needed.
- NiceBook: `noFill_of_settles`, `Nice.noFill`, `exists_nice_towerBook` (nice relations at successors, `Book.Returns`; s arbitrary).
- TowerStage: `IsTowerBook.exists_tower_stage`: each non-induced lifted automorphism has a closed stage whose iterand is its tower.
- Split/Tower.lean changed: `CodedRun` has the new field `seq` (the sequence of numbers is in W).
OWED: (a) not MeagreCoveringEqAleph1In in the last model (from `cohenStages`); (b) ccc, size, continuum, Q-set for this book: the existing
theorems assume `Nice` at EVERY good stage, so tower stages need the preservation of `Escapes` and of the Souslin tree;
(c) `exists_wrong` with the weaker hypothesis (`StageRun.closed` instead of `Reflecting`), then the generic real refutes the automorphism: Tr;
(d) the instance d, I with omega injecting into I, and the row 8 Q T.

## Tenth hand-back: stopped for the pull request (23 Dec 2026); no new Lean file. Plan, nothing below is formalised
- Point 1: `Book.Ready` uses only `Returns` (given by `exists_nice_towerBook`), so its lemmas should give not cov(M) = aleph_1, cardinals and Q-set.
- Point 4 (Tr). (i) `exists_wrong` uses `Reflecting` only through mem, func, lifts and closure of N eps under F: weaken the hypothesis in
  Splitting/Unfilled.lean itself (then `StageRun.closed` suffices) instead of copying the proof.
  (ii) No Z in W[H] has Z cap F(B_d) =* F(X_d cap B_d) for all d. Table for r = {(n, 2n + chi_Z n)}; choose q0 in H below which the table is
  consistent and decides every n; name: "yes" also for conditions incompatible with q0, so that it is coherent and dense everywhere; then (i).
  (iii) S_d = {(n, 2n + chi_{F(X_d cap B_d)} n) : n in F(B_d)} is a FunTower of W, unfilled in W[H] by (ii). Stage alpha+1 is harmless
  (`harmless_succ`), so `unfilled_stage` keeps it unfilled in the last model; F(generic set) would fill it. Contradiction with
  `exists_tower_stage`; Ind on univ gives `AutomorphismsInducedIn`.
- Point 2 (open): `Escapes` at tower stages by the trace argument of TowerKeeps; ground Souslin tree at tower stages (product ccc) not worked out.
- Point 3 (open): also needs `DiamondStatIn` in M_0[omega_1 Cohen reals]; no preservation lemma looked up yet.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
