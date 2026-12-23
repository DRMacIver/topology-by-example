# Notebook: Theorem T in Lean (lean/TopologyByExample/Wip/TrivialInPowerRows)
Mathematics: axioms-check-10.md sections 2, 7. No statement below is proved unless marked DONE.

## Design (23 Dec 2026)
- **(E) is a case of the library's row preservation.** Rows {c0 j, c1 j} (j in omega), H = {c_{z(j)}(j) : j in A}. (A, z) escapes N iff H meets
  every W in N which meets all rows. So (E) follows from `RowPreservingFor V Q e`, and the iteration theorem for master conditions from ANY stage
  is `RowHitting.At.conditionalExtension_of_rows` (ProperPreservation/FixedSuccessor). Steps 3 and 4 of the report are then short.
- **Tail.** No quotient poset is needed. Keep one iteration over M; replace "the tail over W" by generic filters G of the last stage with
  `upTo S G = K` for the given K (`Unpredictable/Extend: exists_generic_extending`), and countable submodels of W by `genericSubmodel P_beta N K`.
- **No stationary sets.** S* at limit stages, Cohen at even non-limit stages, R at odd stages (`alternate (limitMix Sstar C) treeSpec`, as in
  MathiasCohenModel). Use xi of cofinality omega1 in a club for S*, and xi+2 for Cohen.
- **Reflection.** Bound g(eta) via aleph2-cc; xi closed under g with a sequence of length omega1 (`exists_closing_omega1_chain`,
  `Unpredictable/Sequence: exists_stage_sequence`).

## Status and decision (23 Dec 2026, 03:2x)
- Reflect.lean DONE (exists_reflecting_stage; standard axioms).
- Escape.lean DONE (exists_generic_escapes = (E) for tails). Reads.lean DONE (codes of reals by sets of pairs (n, p); exists_read_relation).
- **SWITCH to Silver forcing (axioms-8.md, Lemma D, Step 2), read and checked by me.** Lemma D is correct; Step 2 uses no category: 3.4 (1) gives for each a in triv
  one of countably many h. Dropped: FinitelyMeeting, S*, the criterion for meagre families (steps 1, 2, 6). Silver: `silver_finitelyDecisive`, hence row preserving, hence (E);
  `isPicIn_silver`. Everything about (E), codes and reflection serves both routes.
- **Elementary proof of Lemma D** (no omega*, works inside a ctm). F lifts an automorphism, triv dense, (h_k) countable family of partial injections capturing all h_a.
  (2') There is n such that every infinite A has an infinite B in triv inside A with h_k inducing F on P(B) for some k <= n. If not: infinite A_n in triv with e_n = h_{A_n},
  h_k(l) != e_n(l) for almost all l in A_n, all k <= n. Choose A'_n inside A_n infinite as in axioms-8 (2), so that with U_k = union_{n>=k} A'_n, E_k = union_{n>=k} e_n[A'_n]:
  E_k and h_k[U_k] are disjoint. The sets U_k cap F^{-1}(E_k) decrease and are infinite (they almost contain A'_k); let c be an infinite pseudo-intersection, in triv by density,
  captured by h_k. Then F(c) =* h_k[c] is almost inside E_k and inside h_k[U_k] up to a finite set: contradiction.
  (3') Colour omega with finitely many colours so that on each class C and for k, j <= n: C inside dom h_k or disjoint from it; h_k = h_j on C, or h_k[C], h_j[C] disjoint
  (3 colours per pair: the graph h_k(l) = h_j(l') has degree <= 2). On C let g_1..g_m be the different functions, C_i = C cap F^{-1}(g_i[C]): almost disjoint, and they cover C mod finite by (2').
  g_i induces F on P(C_i): if F(b) \ g_i[b] or g_i[b] \ F(b) is infinite, pull it back to an infinite b' inside b and take B inside b' from (2'); B is almost inside C_i, so its
  function is g_i; contradiction. So omega is a finite union of members of triv.
- Reflection for countable support iterations is done in M[G], where omega2 is regular (Miller/ReflectClosure.exists_closure, ClosureTest of a419), so no ground-model bound is
  needed. a419's Reflect.lean is about finite support iterations and `ReflectsTo`; ours is about any first-order relation between two reals and a name.
- Left to a419 by the coordinator: "not induced on E" at a stage as such, and the gluing (Lemma D or their version). We do Claims 1-3, 3.4 and the rows first.

## Next (nothing below is proved)
1. Instances of `exists_reflecting_stage`, with p0 in G forcing "F lifts an automorphism": (i) T a b F := (a, b) in F, so R = F restricted to the stage; (ii) a codes (E, h):
   if h does not induce F on P(E), then b inside E witnesses this. (ii) is the reflection of "not induced on E"; (iii) statements on F alone (b ignored).
2. N with an N-generic condition in the stage filter: `Unpredictable.exists_good_heights` for the last poset, then restrict to the stage (csIter_reflect_stage).
3. Local step for Silver at a limit stage (Claims 1-3 of axioms-check-10, one-point intervals), tail by `exists_generic_escapes`.
4. 3.4 for Cohen forcing up to (1): countably many h capture triv. 5. Lemma D (proof above) unless a419 does it. 6. Rows: `alternate (limitMix silver C) treeSpec`, cell 8 S first.

## Shorter local step (Claims 1-3), found 23 Dec, checked by me on paper only. W = model of the stage, F lifts an automorphism of its reals
Aim: each infinite A in W has an infinite B inside A such that a relation in W with finite rows induces F on P(B) cap W. (Lemma D itself: worker a8a7, Wip/TrivialGluing.)
(L1) Forcing. N' in W countable, f1 Silver, reads each real name of N' continuously: E_k(x) for x containing f1 (finite parts decide; from FinitelyDecisive: if a finite A is predense
  below q then each x containing q has a finite part u with q cup u below a member of A). D = omega minus dom f1 inside A, a inside D, c = D minus a infinite. Claim 1 (Escape.lean): for b inside a,
  each generic H containing f1 cup chi_b has k with E_k(x) cap F(a) = F(b). Then there are k and a finite t on c with: E_k(b cup r) cap F(a) = F(b) for ALL r extending t.
  Otherwise build a Silver condition on c by finite pieces refuting all k (cube lemma). So F on P(a) is covered by countably many continuous functions Phi_i in W.
(CUBE) U_k dense open sets of finite conditions on c, given in W: there are Z inside c infinite and g inside c minus Z in W such that g cup d meets all U_k for all d inside Z.
(L2) Trace. Apply CUBE to pairs (b, b') and the closed relations "Phi_i2(b cap b') = Phi_i0(b) cap Phi_i1(b') and Phi_i3(b cup b') = union, from m on, on F(a)". Get B, g, g' with
  (g cup d, g') good for all d inside B; const_or_eval gives countably many (V_n, H_n): for each d inside B some n has F(d) =* (V_n cup H_n[d]) cap F(B); H_n is a function of the value.
(L3) Diagonal. If F is induced on no infinite B' inside B, then for finite-step data (p, R) and n there are p' = p cup d', d' inside R, R' inside R infinite, such that no p' cup e, e inside R', satisfies n.
  Split R = R0 cup R1 cup R2. On F(R0): if V cup H[p] is infinite there, d' = empty. Else if Z = H[R0] cap F(R0) is infinite, take u with F(u) not =* H[u] cap Z, d' = u.
  Else almost all j in F(R0) are undefined, or go to p (no), or to R1, or elsewhere: choose an infinite S in F(R0) avoiding H[R1] or avoiding H[R2]; d' = F^{-1}(S), R' = the avoided one.
  Dependent choice in W, union d of the p_n: contradiction. Uses F only through the Boolean operations, F^{-1}, and F in W.

## Stage 2 (local step for Silver): done in Lean
Files: Cube, Diagonal, Trace, Conditions, Cover, Names, LocalStep, Dense (Wip/TrivialInPowerRows). Axioms: the three standard ones.
- LocalStep.exists_inducedOn_of_silver: the local step at one stage.
- Dense.exists_locallyInduced_stage: arbitrarily large stages of cofinality omega_1 in a reaching set U with Silver there: c in W, ReflectsTo, LocalTo, LocallyInduced W Phi.
- Dense.exists_inducedOn_last: density in the last model.
CORRECTION of the plan for the rows: "Silver at limit stages, Cohen at successor stages" does NOT suffice. exists_candidates_stage needs a separable iterand AT the reflecting stage (cof omega_1), the density needs Silver at a reflecting stage. So both sorts must sit on reaching sets of cofinality omega_1: Wip/TrivialGluing2/Stationary.exists_reaching_split (uses DiamondStatIn) and Reaching.extend.
Remaining link: at a Cohen stage in the complement, transfer density from the last model down to the stage. exists_candidates_stage must be proved for a reaching set (exists_reflecting_stage_in) and with one more closed relation: a -> code of (b, g) with b inside a and g inducing Phi on b in the last model.
Then rows 8 S and 5 S.

## Rows (23 Dec, 04:3x)
DONE in Lean (standard axioms): cell 8 power S and cell 8 power T. Wip/TrivialInPowerRows/PowerRows.lean.
- Ground.lean: exists_isGround_split. Ground model L[Add(omega_1, aleph_3)]: DiamondIn, 2^aleph1 > aleph2, reaching set T with reaching complement.
- ThreeIterands.lean: automorphismsInducedIn_silverMix for the iteration: limit stages in T: A (separable), limit stages outside T: Silver; other even stages: B; odd stages: C.
  B and C are ANY iterands with IsPicIn and KeepsEscape. A new row needs only B, C, their KeepsEscape, and the invariants.
Next, cheapest first: 5 and 7 (B = Hechler, narrow sets: sigma-linked, SigmaLinkedIn.keepsEscape in Wip/TrivialGluing3); 9, 11, 11P (A = random; B = Miller, promise poset, none);
1 (Mathias), 3 (big families), 2B, 6B (random with Mathias or Laver): KeepsEscape for Mathias, Laver, big families is on paper only (axioms-check-8 Lemma 2 and 4a).
Plain rows need the collapse lemma for Tr (Proposition C of axioms-check-8), not in Lean: new automorphisms may appear, so SameReals does not suffice.

## Proposition C and the plain rows of cell 8 (23 Dec): DONE in Lean, standard axioms
Collapse.lean: automorphismsInducedIn_collapse (any CTM with ContinuumEqAleph2In, any A collapsed to omega_2). No extra clause in the invariant and no change of automorphismsInducedIn_silverMix is needed.
Proof: exists_chain (chain of omega_2 conditions, bounds only at stages below omega_2) decides F(t), an almost preimage of t, and for each finite-row relation a failure. The decided values are a lifted automorphism in M.
exists_collapse_automorphismsInduced: v.Holds with largePower = true, c = aleph2, Tr  ->  the same with largePower := false. One application gives the plain row from any power row.
PlainRows.lean: cell 8 plain S and plain T.
Its profile part repeats the proof of UniverseProfile.exists_of_collapse, whose statement hides which last step was used; at integration that theorem should be split.

## Cells 5 and 7 (23 Dec): DONE in Lean, standard axioms. Wip/TrivialInPowerRows2
Iterand.lean: exists_noTree_of_iterand, exists_tree_of_iterand. For an iterand B: IsPicIn, KeepsEscape, AddsReal (S row) or PreservesSouslin (T row), and GivesValues B (the invariants of the last model, for every row preserving C).
The parameter power gives the plain rows too (Collapse.lean). A = Cohen is fixed there, so these theorems do not serve cell 9 (A = random).
HechlerNarrow.lean: cell 5 (Hechler, tailRows), cell 7 (narrow sets, intervalRows), each S and T, power and plain.
Cell 9: A = random (Wip/TrivialGluing3/RandomSpec: isPicIn, separable, keepsEscape), B = Miller. b = s = cov(M) = aleph1 needs axioms-check-10 section 5: (N*) for R, random, Silver, Miller, two steps, limits (5.2, 5.3), and fair sets (5.4). None of this is in Lean yet.

## Cell 1 (23 Dec): DONE in Lean, standard axioms. Wip/TrivialInPowerRows3
MathiasEscape.lean: mathiasPoset_keepsEscape. Shorter than the paper proof (no P(omega)/fin, no generic ultrafilter): decide_predense for the two members of a row gives a pure extension forcing one of them into the named set;
so W = {i : some pure extension of (s,X) forces i in} is in N and meets all rows, hence meets H; by elementarity the pure extension is in N. One fusion_in with infinite sets from N handles all tables and all maximal antichains (exists_countable) of N.
MathiasRows.lean: S and T, power and plain (parameter power). cov(M) > aleph1 comes from the Cohen iterand at the reaching set T, so GivesValues in Iterand.lean now also supplies Reaching M.carrier T (HechlerNarrow adapted, rebuilt).
Next: cell 3 (big families). fmPoset_rowPreservingOn covers directed rows only; needed: KeepsEscape for fmPoset.

## Cell 3 (23 Dec): DONE in Lean, standard axioms. Wip/TrivialInPowerRows3
BigFamilyEscape.lean: fmPoset_keepsEscape. Same argument as for Mathias: exists_pure (Decide) for the two members of a row; W = {i : some extension of p with stem t forces i in} is in N. No windows: Closed.skeleton with
D j = "below a member of the j-th dense set of N", R j = D j and "forces a member of H into the j-th table of N". D is dense below every condition, R need only hold after reflection to N.
BigFamilyModels.lean: S and T, power and plain. b = aleph1 by columnRows/lowerRight.
With A = Cohen the cells are now exhausted: Cohen gives cov(M) > aleph1, and the cells with cov(M) > aleph1 are 1, 3, 5, 7, 8 (all done).
2B by Mathias ALONE is impossible: that model has BoundedLocalizationIn (realised_mathias_tree_compactDenseSystem), and BL => LB => ~Tr are Lean rules. So 2B needs A = random (axioms-11 2.6):
(N*) for random, Silver, Mathias, R gives cov(M) = aleph1, and Borel's conjecture needs the separate argument (T) of 2.6. The row s > aleph1 = b = cov(M) needs A = random, B = big families, with (N*) for fmPoset.
Iterand.lean fixes A = Cohen: generalise to any A with IsPicIn, KeepsEscape, Separable, AddsReal, PreservesSouslin.

## Random + big families: design (23 Dec), files Wip/TrivialInPowerRows4
ae17's property (points stay random) is NOT usable (it gives s = aleph1). Own system, an instance of `RandomGuess.TestSystem`, so the iteration (`supplied_iterate`) is free. Purely combinatorial (N*), no measures in the relation:
- y : N -> N, `slim` set Y of pairs: for each m, for almost all j, |Y_j| * 2^(m j) <= 2^(j^2).
- Test a (order m): finite set of pairs (j,k), all j >= m, |a_j| 2^(m j) <= 2^(j^2); bad if (j, y j) in a. Merging J_m = {(i,n) : i <= n = m+1}. `avoid` <=> each slim Y in N meets the graph of y in a finite set.
- Catch: b = pair(l,h), small of order l; hit iff l codes y|n (n = length) and h <= y j for all j in [n,h]. <=> for h in N: infinitely many n with y j >= h(y|n) for n <= j <= h(y|n).
- In V (CH): y_delta grows faster than all functions of y|j in N. Gives cov(M) = aleph1 (y eventually different from reals of N) and b = aleph1 (catch: y not dominated).
- Silver: `oneStep_of_finitelyDecisive`; tree poset: `oneStep_of_powersets`; both for ANY system with Merges.
- Random: heavy sets of names of tests at order m (prob >= 4^-j) are tests of order m-3; h names by omega^omega-bounding.
- fmPoset: nodes s with a pure limit Y^s of the active name X (all demands united: slim); in N for each u a finite block B(u) of new nodes, whose limits agree with Y^s below N(u) > max u; between n and L(u) use catch with h(u) = max; beyond L(u) use avoid for the slim union of all limits, L(u) growing so fast that the union is slim.

### Progress, far systems (Wip/TrivialInPowerRows4, all compile without warnings)
Tests, Slim (avoid_of_good, catch_of_good, good_of), Stage (IsGround, exists_isGround), Family (Suits, FarSteps,
farSteps_finitelyDecisive, farSteps_totallyProper, supplied_far), Values (cov(M) = b = aleph1 from Supplied),
Relative (Fubini for thin sets, exists_bound), RandomStep (farSteps_random). Next: BigFamily step.

### CORRECTION (23 Dec, later): one notion of smallness is NOT enough for fmPoset
Slim (|Y_j| 2^(mj) <= 2^(j^2) eventually) fails: a name K(m) = W_m ∩ {j <= next generic element}, W_m thin of order m, infinite; the limits W_m are not slim, y may meet every W_m. Fix: RATES (framework Forcing/SuppliedRates, OneStepR, GoodR, suppliedR_iterate). Rate c: test at index m is a set in column m only with at most 2^(c m) elements. Slim := exists c, |Y_j| <= 2^(c j) eventually. Closed under limits, finite/diagonal unions (c+1) and heavy sets of random names (c+2).
- Merge J_m = {(i,m) : i <= m}, rate c -> c+1. Silver: name K of rate c covered by K' in N of rate c+1 below some condition.
- fmPoset, precise plan: single name = downward closed D ⊆ P×ω, A_i = Dense D i, B_i = no extension in D. state (p, a, D): for nodes t ⊆ a of p, y avoids D at t (all codes (j, y j) in Late B). Step 1: pure extension above each t ⊆ a (p[t,a] = far part), stable for the new name and with "for each k the nodes far from t meet the dense set D_k". Step 2: arithmetical in N: windows N(u), B(u), L(u), H(u), pick n by catch, u = y|n. Final q: Z = members of Z_{i+1} inside [a_i, a_{i+1}), S = {s : all s ∩ a_i in S_i}.

### STOPPED for the pull request (23 Dec)
Wip/TrivialInPowerRows4 now holds the RATES version: Tests, Slim, Stage, Family, Values (built --wfail, axioms standard). No rows yet.
trivial-power-random/{Relative,RandomStep}.lean: random step for the abandoned slim system; compiled against the old Tests/Slim, NOT against the present ones.
Next: (1) port them to OneStepR/rates; (2) OneStepR for finitely decisive posets (Silver); (3) fmPoset step (plan above); (4) Iterand for general A, C; (5) rows random + big families; (6) cell 2B.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
