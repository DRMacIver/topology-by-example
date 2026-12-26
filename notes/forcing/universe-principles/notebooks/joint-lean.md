# Notebook: joint profiles (lean/TopologyByExample/Wip/JointProfiles)

Started 2026-12-23. Plan: Keep.lean (SameReals: BL, SP kept), Profiles.lean (Holds versions with a kept property),
then model files. Facts used:
* Slalom V W is Localizes V V W at full products, so Slalom + CH gives both SP and BL.
* Sacks iteration: sacksIter_slalom gives Bounding; Bounding + Localizes gives Slalom.
* realised_mathias_cohen_* rows have Cohen reals: no BL. *_uniformity rows have non(M) > aleph1: no SP.

2026-12-23 coordinator request: every joint theorem also states ContinuumEqAleph2In (or its negation); factor one theorem per construction returning ground model, poset, generic; then <name>_continuum for all other realised_* theorems. Report factored names (for Wip/SplittingModels, Wip/ConvergenceModels).

## Stage 1 done (with the Sacks part of stage 3); built with --wfail, standard axioms only
* Keep.lean: SameReals keeps BL and SP. Localize.lean: Laver property + d = aleph1 in the last model gives SP
  (`AllLaver.slalomPropertyIn`; no bounding of single iterands needed).
* Profiles.lean: `LastStep W N` (N = W, or Souslin tree extension, or collapse of P(omega1)), `IsGround M power`,
  `exists_withTree_of_iteration`, `exists_withoutTree_of_iteration`, `holds_of_power`, `exists_of_pair`,
  `holds_withQSet`, `exists_of_collapse`. LastStep keeps c = aleph2.
* Iterations.lean: factored `exists_{laver,mathias,miller,sacks}_{tree,noTree} (power)`.
* Localization.lean: 16 joint theorems realised_*_{localization,slalom}. Numbered.lean: Models 11, 11a, 13, 13a, B, B1.
Next: `_continuum` for all other realised_* (open each proof, replace realised_of_* by the versions above; not done for
martin_power / keeping_power, where c > aleph2: state the negation); then 12- and 12P-cells (SP, BL), 3.3 rows, NB.
NB and the collapse: needs an argument for the poset itself, not only NoNewAleph1Sequences (a generic omega2-tower
can be added without new omega1-sequences).

## Stage 1b: `_continuum` (finished)

Files in `Wip/JointProfiles/`: `Values`, `RandomCohen`, `FiniteSupport`, `SouslinFree`, `NoPartition`, `QSets`,
`CreatureQSets` (factored theorems) and `Continuum` (77 theorems `UniverseProfile.realised_*_continuum`, each with
`assert_standard_axioms`). All build with `--wfail`.

- c > aleph2 only in `realised_random_martin_power`, `realised_random_keeping_power`; not c = aleph2 under CH; else c = aleph2.
- Only the last model is given (no ground model or poset) for: `qset_*`, `qset_narrow_*`, `tower_qset_*`,
  `hechler_qset_*`, `qset_largeSplitting_*`, `martinAxiom`, `largeTowerNumber_*`, CH rows, `all_large*` ground.
- Data for the next stages: `exists_noPartition_{tree,noTree}`, `exists_qSet_{noPartition,partition}` give
  `Slalom M W` over a ground model of CH; `exists_qSet_{splitting,unsplit}` give `F.IsLocalizing T` with
  `F.𝒲 = widths M`, `F.𝓑 = Bound M`; `exists_qSet_borel` gives `SplittingAlong.IsPartner T`.
- Next: SP and BL in the 12- and 12P-cells (`Slalom.slalomPropertyIn`, `Slalom.boundedLocalizationIn`, `LastStep`).

## Stages 3 (12-, 12P-cells) and 2 (finished), files in `Wip/JointProfiles/`, all `--wfail`

- `SmallInvariants`: 8 theorems `realised_*_slalom` (profile, c = aleph2, SP, BL).
- `OneBound` (ambient principle, code suggestion LB), `OneBoundInternal` (internal form, sentence, `univ_iff`),
  `OneBoundModels` (general criterion, `SameReals`, `LocalizesIn`), `OneBoundTower` (generic real of a coideal is sparse;
  `oneBoundLocalizationIn_of_tower`), `QSetLocalization` (6 theorems `realised_qSet_{splitting,unsplit,borel}*_localization`),
  `NontrivialRemainder` (LB refutes Tr; imports OpenProblems, so it belongs in OpenProblems/Resolved, not in Forcing).
- Borel rows: the index set is the generic set itself from some point on (`exists_real_sparse`), simpler than section 3.3,
  which only takes the infinite set of k with next_T(k) large.
- Next: stage 4. compact-convergence.md 2.6 (preservation of omega1-towers by countable support iteration, Mathias keeps
  omega1-towers, reflection), 2.7 (Souslin tree, collapse), 2.2 and 2.1 (rule c = aleph2 = 2^aleph1, NB imply not T).
  After the collapse the claim is about cofinal branches of the matrix, not NB itself: decide the internal principle first.

## Stage 5 (LB, measured rows): finished; coding rows not done

- `QSetMeasured`: `LaverAlternation.IsAlternation.oneBoundLocalizationIn`, `realised_qSet_measured{,_noSouslin}_localization`.
  The proof of `exists_qSet_measured` is repeated, because `exists_isMeasured` drops `F.W = widths M`, `F.B = Bound M`.
- Coding rows (`exists_qSet_coding`, RandomGuess): not done. axioms-3.md section 2 lists these posets as NOT localising;
  axioms-check-3.md confirms only cell 6B. No proof either way that LB holds in these models.

## Stage 4 (T in the Mathias rows): PARTLY done, no model yet

Principle: no strong P-point (`NoStrongPPoint`, internal `NoStrongPPointIn`, one sentence, `univ_iff`).
Done: `StrongPPoint` (c = 2^aleph1 = aleph2, no strong P-point => not T), `StrongPPointInternal`, `StrongPPointRule`,
`StrongPPointKept` (down lemma; posets of size <= aleph1 without new reals; `NoStrongPPointIn.souslinTree`).
To do (informal arguments only, not refereed):
1. Collapse step (needs c = aleph2 < 2^aleph1 in W). p0 forces tau to be a strong P-point. If some p <= p0 decides all
   ground sets, use `Named.of_decided`. Otherwise build in W a binary tree of conditions of height omega1, p_{s0} forcing
   B_s in tau, p_{s1} forcing its complement. Each branch has a lower bound that forces some A_f in tau almost inside all
   chosen sets; A_f, A_g are almost disjoint for f != g, so 2^aleph1 <= c, contradiction.
2. Mathias keeps omega1-towers. Critical nodes (t, X): for every infinite Y in X and every m some extension of (t, Y)
   forces a j >= m in A \ T_x. `pure_decision` and `fusion` give density; x = sup of countably many x_t.
3. Countable support iteration keeps omega1-towers from any intermediate stage (`RowPreservingAt` with
   H = {0} u (omega \ T_d); own copy of `coordinate`/`extension_succ` with a name as parameter).
4. Reflection: a strong P-point U of the last model reflects to a stage d of cofinality omega1; CH there gives an
   omega1-tower generating it; U has a pseudointersection of it, against 3. Look first at Miller/Reflect*,
   MillerModels/CollapseReflection.
5. Joint theorems: `realised_mathias` (last step a Souslin tree, stated explicitly since `LastStep` hides it),
   `realised_mathias_noTree`, `realised_mathias_cohen_noTree`. Not the power rows: the rule needs 2^aleph1 = c.

## Stage 4, steps 2-4: full informal argument (written before formalising)

Tower in a model V: T : omega1 -> [omega]^omega in V, T(y) almost inside T(x) for x < y. FREE in W (W contains V): no
infinite a in W is almost inside all T(x). Finite changes of a do not matter.

**A. One Mathias step.** T free in V, m Mathias generic over V => T free in V[m].
Let p = (s, X0) force that A is an infinite subset of omega. Write (t, Y) for conditions, nodes t of (s, X0).
CRIT(x, t, X): for all infinite Y in X and all m, some extension of (t, Y) forces some j >= m into A, j not in T(x).
Hereditary in X; monotone in x (T(y) minus T(x) is finite, raise m).
A1. For every (t0, X) below p there are Y in X and x with CRIT(x, t0', Y) for some node t0' (tail of Y). Suppose not, below (t0, X).
  V_m(t, X): for all Y in X there are Z in Y, j >= m with (t, Z) forcing j in A. Hereditary. Joinable: let V_m hold at (t+k, X
  above k) for all k in X, let Y in X. By fusion there is B in Y such that for k in B some j >= m is forced into A by (t+k, B above k);
  g(k) = least such j. If g is constant = j on an infinite K in B then (t, K) forces j in A. Otherwise g is finite-to-one after
  no value is taken infinitely often, J = g[B] is infinite, so J minus T(x) is infinite for some x, K = {k in B : g(k) not in T(x)} is
  infinite, and CRIT(x, t, K): for Y in K and m pick k in Y with g(k) >= m. Contradiction.
  Pure decision: some B in X has V_m(t0, B), or V_m at no node below B. The latter is false, (t0, B) forces A unbounded. So
  (*) for all Y in X, all m there are Z in Y, j >= m with (t0, Z) forcing j in A.
  By fusion with R(u, X) = "(t0, X) forces some j above all entries of u into A" there is B such that for all nodes u of (t0, B) some
  j_u above u is forced by (t0, B above u). J = {j : some node u, (t0, B above u) forces j in A} is infinite, J minus T(x) infinite for
  some x, and CRIT(x, t0, B): given Y, m take j in J, j >= m, not in T(x), with node u; (t0, Y above u) forces j. Contradiction.
A2. Fusion with R(t, X) = "(exists x CRIT(x,t,X)) or no Y in X has (exists x CRIT(x,t,Y))" gives B in X0; x = sup of the countably many
  x_t. Then (s, B) forces A not almost inside T(x): below any (t, Z) there is by A1 a critical (t', Y), t' a node of B, so the first
  alternative holds at t', so CRIT(x, t', B above t') and some extension of (t', Y) forces some j >= m in A minus T(x).

**B. Iterations.** P a countable support iteration of proper posets such that at each stage c every omega1-tower of V[G_c] free in
V[G_c] is free in V[G_{c+1}]. Let T in V[G_b], b = a+1, be free in V[G_b]. Then T is free in V[G_e], e >= b.
Row relation E: i in row m iff i >= m, so "W meets all rows" = W infinite. RowPreservingAt(V, Q, E, c, H) for T = c and
H = omega minus T(d): let N' be a countable elementary submodel with T in N', in which every infinite W in N' meets H. Put d' = N' cap omega1.
  d' > d: T(d) in N' does not meet H, contradiction. d' <= d: let q be (N', Q)-generic, g through q, W in N'[g] infinite. T is free in V[g],
  so some x has W not almost inside T(x), and by elementarity x in N'[g] cap omega1 = d' <= d; hence W is not inside T(d). So W meets H.
  Only one model N' and one generic g occur; no isomorphism of models is used, and no name is compared between two models.
Names. sigma a P_b-name for T, p1 forces sigma to be a tower free in V[G_b] and nu to be a name for omega minus sigma(d), and a is in dom p1.
  tau = {(s, r) : (s, t) in nu, r <= t, r <= p1}. If p1 in K then K evaluates tau as omega minus sigma^K(d); if not, as the
  empty set, and then the hypothesis of RowPreservingAt fails (omega in N' misses it). As a is in dom r for all pairs, tau is a P_c-name only
  for c >= b, so ExtendsAt for tau is trivial at stages c+1 <= b (q = r). The parameter of the submodels is sigma (its value lies in N[K]).
  d = N cap omega1 for the submodel N fixed first; p1 is chosen after N and q0, q1 <= q0, p1 stays N-generic. HitAt for q1 at stage b: the case
  d' = d above with Q trivial. End: r master at stage e below p, K through r, W = value of the name of a pseudointersection minus m, all in
  N[K]; each meets omega minus T(d), so the set is not almost inside T(d).

**C. Reflection.** U a strong P-point in the last model V[G]. `StageReflect.reflect` with the test (f subset of omega x omega): if row 0 of f
is in U then this is forced by stage beta (FamilyTrace), and if all rows of f are in U then a pseudointersection of them in U is forced by
stage beta. Gives a stage a < omega2 with u = U cap V[G_a] in V[G_a], u a P-point there. CH in V[G_a] gives an enumeration e of u in type
omega1 and by recursion a tower T in u with T(x) almost inside e(x); T is free in V[G_a]. T has at most aleph1 members, so U contains a
pseudointersection of T; but T is free in V[G_{a+1}] by A and in V[G] by B. Contradiction.

### Lean for steps 2-3 (stage 4)
- `Wip/JointProfiles/MathiasTowers.lean`: `Mathias.noPseudointersection` (part A), built.
- `Wip/JointProfiles/TowerRows.lean`: `IsTowerOn`, `FreeIn`, `IsTowerOn.rowPreservingAt`, built.
- `Wip/JointProfiles/TowerIteration.lean`: `freeIn_iterate` (part B; tower appears at a successor
  stage a+1, name parameter via own copies of `coordinate`/`extension_succ`).
- Next: part C (reflection of a strong P-point) and the tree row.

## Stage 4, parts C and D: done in Lean
- `TowerMathias`: `IsTowerOn.countablyDirected`, `freeIn_mathias`, `freeIn_mathiasIter`.
- `IteratedStrongPPoint`: `noStrongPPointIn_of_freeIn` (any AllPic iteration over CH which keeps free towers of
  the stages), `Mathias.noStrongPPointIn`.
- `MathiasStrongPPoint`: `exists_mathias_tree_noStrongPPoint`, `realised_mathias_noStrongPPoint`
  (profile, c = aleph2, NP, BL, MG, separation, unpredictability in one model).
- Open: step 1 (the collapse keeps NP), rows `realised_mathias_noTree`, `realised_mathias_cohen_noTree`.
  For these `freeIn_iterate` needs `hstep` for the poset destroying Souslin trees and for Cohen forcing.

## Stage 4, collapse and noTree rows: done in Lean (Wip/JointProfiles)
- `StrongPPointCollapse`: `NoStrongPPointIn.collapseAleph2` (only c = aleph2 in the ground model is needed, not
  2^aleph1 > c; the binary tree of conditions planned in step 1 is replaced by one sequence of length omega2: r_x decides
  the x-th real and forces a pseudointersection of the earlier reals which it puts into the ultrafilter; the sets
  put in form a strong P-point of the ground model by regularity of omega2), `LastStep.noStrongPPointIn`.
- `TowerSteps`: `KeepsTowers N Q`, for Mathias, totally proper and countable posets; `freeIn_csIter`.
  Countable posets: for (q, m) let J be the set of j > m which some r <= q puts into the new set. J is infinite, so the
  indices x with J inside T(x) are bounded; take the supremum of countably many bounds.
- `NoTreeStrongPPoint`: `noStrongPPointIn_souslinFree` (any iterand which keeps towers), the two noTree rows.
- Rows with T undecided and not X: qSet_borel{,_noSouslin} prolong an omega2-tower at even stages, so stages of
  cofinality omega1 add a pseudointersection of an omega1-tower and `KeepsTowers` fails. tower_qset_* and all_large
  are finite support iterations. For the all_large combination use Mathias/Cohen with a last Souslin tree: missing is
  the preservation of the pair of Souslin trees by the mixed iteration (and a bound for 2^aleph1).

# Parcel J (Wip/TightnessKept): ZFC part and 8 Q done in Lean
- Principle `InseparableSteps`: each increasing omega1-tower A has g with a < g a such that no W almost contains
  A(g a) \ A(a) for uncountably many a and is almost disjoint from it for uncountably many a. No club enumeration needed.
- Files: `InseparableSteps` (=> no gamma(A) is completely normal => J), `Internal` (InseparableStepsIn, sentence, univ_iff),
  `Continuum` (CH => principle; no recursion, one choice of g), `Steps` (successor stages), `Iterate` (limits, Theorem 1),
  `QSets` (8 Q tree/noTree), `Rule` (=> UniverseProperty.J; belongs in OpenProblems/Resolved).
- (K*) is not used. Induction hypothesis = inseparability of the fixed sequence Y in the stage model itself (weaker than (G),
  which Cohen reals destroy). Iterands: `LocallyCompatible` (countable family), `CountableTraces`, `Settles`. Limits by
  `catches_limit` of SouslinFree/Preserve with E = sets almost disjoint only from boundedly many Y(a).
- E4 of the check is respected: `inseparable_extend` starts at any stage b0 and Y lies in that stage's extension.
- To do for 5 Q, 1 Q, 7 Q: `KeepsSteps` for their books: LocallyCompatible for Hechler, avoiding, Laver-Prikry, random
  iterands (relations fsEvalRel, books as triples b hb hbf: use Book <b,hb,hbf>), traces are already covered.
- DONE 5 Q, 1 Q, 7 Q (six rows), in Wip/TightnessKept: `Stems` (one lemma `exists_locallyCompatible_of_stems` covers Hechler,
  avoiding, Laver-Prikry (= Avoid.IsCopy with side conditions `dual N U`) and the narrow-set poset of 7 Q;
  `Book.UsesStems` => inseparable steps), `HechlerRows` (5 Q), `TowerRows` (1 Q), `NarrowRows` (7 Q).
  Neighbourhood of p=(t,psi) for q=(s,phi)<=p: conditions xi=(t,chi) with (s,chi)<=(t,chi); index (t,s).
- 7 Q uses the poset of sequences avoiding narrow sets, not random forcing. `Avoid/Tower.exists_stems_extension` are public
  and give the ground model, Book and generic filter; the constructions repeat the private proofs in HechlerQSet/TowerQSet Model.

# Wip/FiniteSupportAlpha: Al and Mp in random models
- `SparseCodes`: a sparse family gives a null code with the same or more hits (tail of the family, pruned complement tree).
- `RandomSubmodels`: `randomPoset_exists_random_over`: any D of size < kappa of subsets of a countable ground set lies piecewise in a
  submodel over which a real is random. `randomPoset_eventuallyDifferentIn` (MillerModels/RandomDifferent) could be derived from it.
- `NullCoveringModels`: cov(N) = c after kappa random reals (`AvoidsSparseIn`), kept by `LastStep` for kappa = aleph2.
- `NullUniformity`: principle non(N) = aleph1 (`NullUniformityEqAleph1In`, sentence, univ_iff), from a Sierpinski set.
- `NullRules`: NE => ~Mp (cov(N) <= r), NU, NE,NU => ~Al. `RandomRows`: ten joint theorems.
- De-duplication: `TightnessKept/{Hechler,Tower,Narrow}Rows` import `JointProfiles.Continuum`, which imports the three Model files, so the
  Model files cannot import the public versions. `Stems` and `Iterate` do not import them: move the constructions into the
  Model files (which then import Stems/Iterate) and delete them from the Rows files. Needs permission to edit the Rows files.
- De-duplication DONE: `Avoid/Tower.exists_stems_extension` live in HechlerQSet/Model and TowerQSet/Model; `exists_qset_model`
  (RandomTreeIteration/QSet) returns M, d, the Book and the stages, and NarrowRows derives inseparable steps from it.
  `exists_random_large` also states kappa^omega = kappa and c <= kappa, and RandomRows uses it.
- Coding cells (10 Q T, Q S): Mp follows from a3fc's CodingModels (MR, MG, MB) and the rule miller-principles => Mp; ~Al from ~Hu.

# Wip/TightnessFails: ~K (2026-12-23)
- 12 rows with ~K on paper only. A (8 rows): CS iterations of Mathias, Mathias+Cohen, Hechler, Laver with treePoset, both powers; principle CD
  (`ExistsCompactDenseSystemIn`). B (2): random over Martin (Moore 5.2; ~K is not a consequence of a proved principle there). C (2): 2B Q S, 6B Q S
  (perfect-normality-4 thm 5.3, measured creatures with Q-sets).
- Group A uses points instead of finite sets: `IsOstaszewskiIn N T` = every loose set of points has all late points in its closure. It equals
  `IsHitIn 1` of the parallel files Wip/HitSystems (`HitBridge.isHitIn_one_iff`, `keepsHit_one_iff`), which had the Laver rows at the same time.
- OUTCOME: Forcing/HitSystems (other agent) has all rows with ~K of group A, with and without trees. My step files (`Points`, `Limit`, `Iterate`, `Stems`, `Hechler`, `Targets`,
  `Laver`, `Convergent`, `MathiasPoints`, `Mathias`, `HitBridge`) are a second proof and redundant. My `Rows` had the same theorem names and was removed.
- What remains of use: `JoinedRows`, four theorems for the S rows (Laver, Mathias, Mathias+Cohen, Hechler), built on HitSystems, which add
  `UnpredictabilityPrincipleIn` to the same model N (the HitSystems notebook lists this as not joined).
- `Points` (criteria), `Limit`+`Iterate` (iterations, treePoset by isDenseIn_treePoset, last step), `Stems` (countably many kinds of conditions; countable posets;
  cluster points), `Hechler`, `Targets` (countably many targets; reflection of witnesses to submodels), `Laver`, `Convergent` (definable convergent subsequence),
  `MathiasPoints`, `Mathias`.
- Mathias: near (t,X) quantifies over all smaller Y; "densely good" is hereditary and joinable, so the library `pure_decision` applies. No finite-stem
  bookkeeping in the final fusion: decreasing sequence in K for tasks (stem, target), then a pseudointersection.

# FB with random reals (cells 6 and 9, S rows): paper proof, NO second reader, no Lean yet (2026-12-23)
Question: do Theorems 9.2, 9.3 of perfect-normality.md give FB (`FreeOrBounded`) or only L? **They give FB.** No space is needed.
**Theorem A.** V satisfies MA(aleph1), kappa >= aleph2, R = random poset with kappa coordinates. Then V^R satisfies FB. (So both rows of cell 6: `exists_random_martin(_power)`.)
Let r be a name of a relation on w1, e(a,b) in R the truth value of a r b for a<b. A name of size aleph1 uses a set I0 of aleph1 coordinates. Let p0 force that r has no uncountable bounded set (bounded: each finite subset has a strict upper bound).
*Free side.* Q = finite sets a of countable ordinals with mu(p0 & OR_{x in a, x<b} e(x,b)) < mu(p0)/2 for all b in a; more points = stronger. Subsets of conditions are conditions, so no functions p(b) in R_b
 (as in 9.2) are needed. If Q is ccc, MA gives an uncountable H all of whose finite subsets are in Q; phi_b = p0 minus OR_{x in H, x<b} e(x,b) has measure >= mu(p0)/2; some condition below p0 puts uncountably many phi_b into G. They form a free set. As `Forcing/RandomSouslin/Destroy.lean`.
*Bounded side.* If Q is not ccc: Delta-system with root c, disjoint increasing parts a_xi of size n, slack eps. For xi<eta failure gives i,j with mu(p0 & e(a_xi(i),a_eta(j))) >= eps/n =: d. With a uniform ultrafilter D fix i,j
 and an uncountable Gamma: for xi in Gamma this holds for D-almost all eta. Write E(xi,eta) = p0 & e(a_xi(i),a_eta(j)), and for x in R, c finite in Gamma: lam(x,c) = lim_D mu(x & AND_{xi in c} E(xi,eta)).
 (1) lam is the law of a measure nu on 2^{I0} x 2^Gamma with first marginal mu. (2) **Sampling lemma:** with fresh coordinates u_xi (xi in Gamma, outside I0) there are b_xi in R with mu(x & AND_{xi in c} b_xi) = lam(x,c) for all c and all x with support in I0.
 (3) If x forces "{a_xi(i) : xi in c} has no strict upper bound" (an event with support in I0), then lam(x,c)=0, so x is disjoint from AND b_xi. So all finite subsets of A = {a_xi(i) : b_xi in G} are bounded. mu(b_xi) >= d for all xi in Gamma, so by the ccc some condition makes A uncountable. It is below p0. Contradiction. QED
 Here kappa >= aleph2 gives the fresh coordinates. Neither the covering number of the null ideal, nor translations, nor the zero-one law (step 1 of 9.2 and its repair) is used.
*Proof of (2).* Recursion on xi: h_xi = conditional probability of the coordinate xi of nu given I0 and the coordinates below xi, evaluated at (r, b_{<xi}); b_xi = [u_xi < h_xi]. h_xi depends on countably many coordinates.
**What does not work (tried):** (a) limits of E(xi,eta) as sets in ultrapower coordinates: clopen approximations of E(xi,eta) may need unboundedly many coordinates along D (parity of k(eta) coordinates), as D is not countably complete.
 (b) MA in V for finite approximations to (b_xi): not ccc (all E_xi the same coin, copied to different coordinates). (c) greedy choice of b_xi without fresh randomness: mass is lost after w steps.
**Lean.** 9.2 uses Maharam's theorem at this place ("embeds in that of 2^{w1}"). It is not in the library; (2) replaces it. Suggested form: work over M1 = M[G0], G0 = the coordinates in I0. There lam gives a function on finite subsets of Gamma, and
 xi in A iff u_xi < lim_n P(E_xi | pattern of A on the first n members of xi). This is a recursion in M[G] with parameters lam, enumerations of the xi, and u. The law is an external computation with `coinMeasure` and Levy's upward theorem in Mathlib.
 Parts: free side (template Destroy.lean); heavy pairs with an ultrafilter in M (template `isCountableIn_of_acceptable`, Unrelated.lean); lam read in M[G0]; the sampling recursion; assembly.
**Theorem B (cell 9, new models as in 9.3).** The same with P** of 9.3: replace Z by the closure of the columns x_b in 2^{w1}, x_b(a)=1 iff a<b and a r b, and 1-g_c by "z(c)=0". (dagger) becomes: nu{z(c)=1} -> 0 as c -> w1 for nu in the compact set of measures on
 the name of this closure; otherwise the sampling lemma gives an uncountable bounded set (a positive E_c is a nonempty relatively open set of the closure, so contains a column x_b, b > max c). ccc, Lemma 8.3 and "keeps B unbounded" are then as in 9.3.
 The existing models `exists_random_keeping(_power)` do NOT follow: P** needs limits of columns, so a stage with CH; `KeepingMartinAxiomIn` speaks only about posets of size aleph1 of the last ground model. A new iteration is needed.

## HereditaryRandom (cell 6, FB in random extensions of MA(aleph_1)): state at wrap-up
Dir lean/TopologyByExample/Wip/HereditaryRandom. All built, no sorry: Name, Free, Heavy, Threshold, Sampling, Density,
Algebra, Dominated, Trace, Sample (exists_sample), Bounded (IsHeavy.not_forcesNoLarge), Coins (exists_isThreshold,
isSubRep_randomPoset). Reader's repair: the support set must contain the support of p0. Correction: IsScale.meas must use the
ambient sigma-algebra m0 (it had elaborated to mp, making IsThreshold unsatisfiable); fixed.
Remaining: Support.lean. (1) Phi : omega_1 x omega_1 -> maximal antichains deciding (a,b) in E, by exists_selector_of_definable;
Z = support (randomPoset_support_card_le) + omega + support of p0, |Z| <= aleph_1. (2) j : omega_1 x omega -> kappa \ Z as in
RandomEscape/Columns `reserve` (needs aleph_2 <= kappa). (3) hypothesis hz of not_forcesNoLarge: event = union of the
antichain members in E, a.e. (cf. ae_flip_iff in RandomSouslin/QSet). (4) FreeOrBoundedIn: exists_not_acceptableCCC +
exists_isHeavy + exists_isThreshold + not_forcesNoLarge. (5) joint theorems from exists_random_martin(_power).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
