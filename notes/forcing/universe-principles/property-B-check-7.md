# Referee report on `property-B-5.md`: Dow's Efimov space is T5 and hereditarily separable

Material: `property-B-5.md`; A. Dow, arXiv 2012.02758 = [D] (TeX source, sections 1-5 read in full, section 6 in part); `UniverseProperties/Definitions.lean`; the two `values-B*.yaml`; `universe-theorems.yaml`, `universe-principles.yaml`, `universe-combinations.md` (first half). Files `property-B-check-5.md` and `-6.md` appeared while I worked; I did not open them. Item numbers are those of the manuscript.

**Result.** The main claim stands, relative to [D], Theorems 24 and 31. X is HS, T5, compact, infinite and without nontrivial convergent sequences, in Dow's model and over L[Add(omega1, aleph3)]. A, B and K fail there exactly as stated in Lean. Nothing I tried refutes it.

## 0. Errors, most serious first

1. **10.1 is FALSE as stated.** Its proof says that the points of omega are different points of X because the algebra of 2^{<omega} separates them. It does not. In [D], Proposition 25 (pi = id, L = omega), a_{s0} = {k : sigma_k extends s1}, so the codes of t, t0, t00, ... lie in the same sets (checked by machine for lengths up to 6: 127 codes, 64 classes). No later generator separates them. The code of t0^i is in no piece of the branch t000..., so it follows that branch, and then the zeros of every later block. So all these integers give the one point z_t = t followed by zeros. If y = z_t and U_a contains the set of these integers, m gives an eventually constant sequence. *Repair in section 7.* The main claim does not use 10.1.
2. **3.1, Case 2 has a small gap.** Reflection (2.1) replaces the family by another one in V_g, whose stages e(y_u) might be bounded below g. Then the real coding O need not lie in V_{e(y_u)}. *Repair in section 3.*
3. **`dow-efimov` has 12 of the 13 exact values, not 13.** E (no uncountable Q-set) is not determined, and no rule gives it. The entry fits both "plain T" and "Q T" of cell 1. Section 9 gives a model with all 13.
4. **4.1 and 4.3 must also decide names, not only stages.** *Repair in section 2.*
5. **[D] itself has a bookkeeping slip** in Claims 1 and 2 of Theorem 31. It is harmless; *repair in section 4.*
6. Section 6, third bullet, is wrong about 3.1: nothing requires 3.1 to fail under MA(aleph1). What must fail there is 4.5.

## 1. Item 4.2 (the piece index): CORRECT

*Index.* Let x = z|l, w not above x, D = D(z,w) < l. Then w extends the twin (x|D+1)', so a_{x|D+1} is in U_w. By [D], Lemma 8(1), for v > D exactly one of a_{x|v+1} and its complement contains a_{x|D+1} minus finitely many a_{x|i+1}, i < D, all of which are outside U_w. For v < D the set a_{x|v+1} is not in U_w. So whether a_{x|v+1} is in U_w depends on x, D and the generators along x only: it says that D is in hat a^x_v. The index j(x,w) = least j with D in hat a^x_{e_l(j)} exists, because D is in hat a^x_D, and it is computed in V_{e(x)}.

*Block neighbourhoods.* Recomputed from Definition 26(4), and by machine at depth 4: if sigma_{pi(j)} extends t = z|[l,l+n], then c_j lies in N(z,{l,...,l+n}).

*The induction.* Closure gives j >= m_l: the levels e_l(j'), j' < m_l, are in F*, are below l, and are < D or already treated. Deciding j needs only an extension below the coordinate e(z|l). Then psi_l is lengthened (the coordinates between m_l and j are filled arbitrarily, as Q_perm consists of injections of integers). Stages increase strictly along z, so later coordinates are untouched, and statements already forced stay forced. w is an arbitrary name; it does not matter that it may depend on the same permutation, since only D is used.

## 2. Items 4.1, 4.3, 4.4, 4.5

**4.1: CORRECT AFTER REPAIR.** Add: at the top block l let p decide e(z|l) = s, *a P_s-name for z|l*, and the part of z in the block; then extend p|s so that p(s) is an actual injection psi_l. All later work concerns z|l' for l' < l, whose value and stage are given by P_s-names, so it extends p only below s and psi_l stays fixed. The highest untreated block decreases, so the process ends. Without the names one could fear that a lower block changes psi_l, and hence F*.

**4.3(i): CORRECT.** Add to the choice of p_u: it decides e(y_u) and a P_{e(y_u)}-name for y_u, and a P_{f_u}-name for y_u, where f_u is the first stage containing it. For the Laver coordinates take conditions with decided stems; on the root the stems agree, and T_u cap T_v is the greatest lower bound, so r0 is in G whenever p_u and p_v are.

**4.3(ii): CORRECT.** The circularity is gone. F_u* and a are fixed in the ground model. Then a condition makes T stationary (ccc), and only afterwards, in V[G], are lambda, T', g and T'' chosen. Nothing is fed back into F_u*. I checked in particular:
* *g.* If e(y_u) is not constant on a stationary set, g is a limit. Countable cofinality is excluded by countable completeness of the ideal, cofinality >= aleph2 because there are only aleph1 values. With g_x (x < omega1) cofinal in g and h(v) the least x with e(y_v) <= g_x, the set {u : e(y_u) > g_x for all x < u} is stationary by diagonal intersection, and the u closed under h form a club. This gives e(y_v) < e(y_u) for v < u.
* *The claim.* y_v is in V_{e(y_u)}, so D(y_u,y_v) is decided by s in G|e(y_u). As y_v is not an initial segment of z_u, D < length(y_v), and there w_v and z_v agree, so D(z_u,w_v) = D. Closed blocks have l >= length(y_u) > D; the other levels are in a, below D. So 4.2 applies to r = s with r0 above e(y_u).
* *Conclusion.* Otherwise y_v is contained in y_u for all v < u in T'', so these nodes lie on one branch, which (ii) excludes.

**4.4: CORRECT.** D_v is decided by p_v, and z_u|u = z|u by p_u. Closed blocks are >= u > D_v, and the levels in a are < v <= D_v.

**4.5: CORRECT.** A space that is not HS has a left-separated subset of type omega1, which gives z_u and F_u as used. The three cases (uncountably many restrictions to one level; countable levels without a stationary branch; one branch) are exhaustive.

*The attack on new points.* Points that appear late are covered: e(z_u|l) is defined for every countable limit l, whenever z_u appears, because cf(omega2) > omega. *Limits of the iteration:* no preservation at limits is used. The argument is made once, for the whole poset, with finite supports and a Delta-system, so there is no limit step that could fail. An uncountable discrete set is left-separated, so it is excluded as well.

## 3. Item 3.1 (X^d is HL): CORRECT AFTER REPAIR; and item 2.1: CORRECT

**2.1.** Reconstructed; fine. Finite-support iterations of sigma-centred posets have property K, also as tails over V_{e+1} or V_g.

**3.1, Case 1.** Correct. One condition psi forces the relation for all pairs of an uncountable set of V_e. If the index of y_v is >= m and y_v satisfies the conditions at the levels of F below l, lengthening psi puts z_v into N(z_u,F).

**3.1, Case 2, the gap.** O is coded by a real of V_g: the countable tree U, the values of its generators, and the set of basic open sets contained in some O_u. This real is in some V_{g'} with g' < g. The proof needs e(y_u) >= g' for large u. The family obtained from 2.1 is a different family, and only e(y_u) < g is clear.

*Repair in full.* As cf(g) = omega1 also in V_g, fix there an increasing sequence g_u (u < omega1) cofinal in g. Thin the family in the final model so that g_u <= e(y_u) < e(y_v) for u < v. Apply 2.1 to the objects (u, z_u), with R saying: the first coordinates increase, g_u <= e(y_u) < e(y_v), t is the prescribed string, and z_v is not in N(z_u,F). R is absolute and coded in V_g. The family found in V_g has stages cofinal in g. Now choose l0 and U for this family. QED

*Two steps that look wrong but are right.*
* "y_v|l0 is in K for all large v": O also contains O_u for u > v. But there are only countably many basic sets, so O is the union of the O_u with u < u*, for some countable u*; then v > u* suffices.
* *Absoluteness.* "K meets the j-th piece of y_u" says that a branch of the countable tree U avoids a coded open set and first differs from y_u at a level with index j. This is Sigma^1_1 in reals of V_{e(y_u)}, so the set J of such j is in V_{e(y_u)}. If J is infinite, genericity of pi gives j in J beyond the generators of F below l with sigma_{pi(j)} in [t]. The witness x is then in O_u by the index lemma, and in K, a contradiction. O_u is open because N(z_u,F) is clopen and X^d -> X^{l0} is a closed map.

If l = 0, all y_u are empty and (1.a) ends the proof.

## 4. Item 1.1 (the ground L[Add(omega1, aleph3)]): CORRECT, relative to [D] after repair

I looked for uses of 2^aleph1 = aleph2 in [D].
* *Theorem 24.* The diamond sequence guesses codes (x|d, names of length omega1), each a subset of omega1. One ultrafilter serves all x, however many there are, because at stage d only x|d and the guessed names enter: B_n and the points x_beta depend on x|d alone. The submodels are of H(omega2); an ultrafilter and a branch x are elements of it by CH. No list of 2^{omega1} is used.
* *Lemma 30.* One name at a time.
* *Theorem 31.* Least names in a well-order of H(aleph2). For a < omega2, |P_a| = aleph1, so CH and diamond hold in V_a.
* *The ground.* Diamond holds, since Add(omega1, aleph3) = Add(omega1, aleph3) x Add(omega1, 1) and Add(omega1, 1) forces it. CH holds, 2^aleph1 = aleph3, and the poset has the aleph2-chain condition, so cardinals are preserved. In the end c = aleph2^aleph0 = aleph2 < 2^aleph1 = aleph3.

*A small slip in [D].* In Claim 2, V_mu is written as V[G_{a+1}] extended by Fn(omega1,2), with a = sup(E cap mu). This holds only for the first Laver stage after a: between consecutive members of E there are further stages of cofinality omega1, with posets L(D). *Repair:* prove by induction on all stages b that the current algebra has the ScP in V_b. Cohen steps, Q_perm and limits are covered by Lemmas 15 and 30. At a Laver stage mu let n = sup(S^2_1 cap mu); then mu = n + omega1, so V_mu is a Cohen extension of V_n or V_{n+1} by Fn(omega1,2), where diamond holds, and Theorem 24 applies. The displayed set in the proof of Theorem 24 has S(d,t^j) where property (5) has the full S_{t^j}; the set in (5) is smaller, so the conclusion is unaffected.

I checked the statements and the logic of Lemmas 15, 17, 18, 20, 21, 23, 30 and Theorem 24 to this extent, not every line. "Relative to [D]" should stay in the entries.

## 5. Items 5.1, 5.2: CORRECT

**5.1.** *Does T5 follow from separating in one quotient?* Yes. If z|d is not in cl(L0|d) for z in A, and symmetrically for B, then A|d and B|d are separated in X^d, because cl(B|d) = cl(L0|d). X^d is compact and HL, hence perfectly normal and T5, and preimages of disjoint open sets are disjoint and open. A d that works also works when enlarged, so one d serves both sides.

*The claim.* l(z) exists: the set of l is closed because a basic neighbourhood uses finitely many levels, and it is bounded because z is not in cl L0. The points w(z) exist by compactness. In 4.3 no w_v is in N(z_u,F_u) at all, and case (i) is met by thinning to u >= l0. In the one-branch case z is in cl A and in cl L0, so z is in neither A nor B.

*A simplification.* The club, C.11.5 and the ScP are not needed. phi_z(cl L0) minus the top point is closed and not compact in Y_z. Y_z is countably compact, since an infinite closed discrete countable set would give a sequence of X converging to z. A bounded closed subset of Y_z is countable and countably compact, so compact. Hence the set is unbounded in omega1, which gives w'_v in cl L0 with D_v >= v. So **5.1 needs of [D] only that X has no nontrivial convergent sequence.**

**5.2.** Compact Hausdorff: a Stone space. Infinite: clear. Countably tight: HS. No convergent sequence: [D], Proposition 10, as every countable branch is split. Separable: the principal ultrafilters are dense. Against the Lean statements:
* `B`: X is compact, T2, `CompletelyNormalSpace` (separated sets have disjoint neighbourhoods, which is 5.1), and not `SeqCompactSpace`: an injective sequence has no convergent subsequence. **B fails.**
* `A`: X is compact, T2 and countably tight. If it were sequential it would be discrete, hence finite. **A fails.**
* `K`: X is compact, T2 and HS. If it were perfectly normal it would be first countable, and an infinite first countable compactum has a nontrivial convergent sequence. **K fails.** (K also fails by the rule ~O => ~K.)

All three quantify over `X : Type`; X has 2^aleph1 points, so there is no universe problem.

## 6. Item 5.3 (general form): CORRECT

Checked for cf(k) = omega1 and larger. In 4.3(ii) g may equal k, which is harmless. Countable branches appear before k because cf(k) > omega. With section 5, the ScP hypothesis can be weakened to "X has no nontrivial convergent sequence in the final model". For Cohen reals over any ground the ScP starts trivially (no uncountable branches of 2^{<omega}) and is kept by [D], Lemmas 15 and 30. So A, B and K fail after a finite-support iteration of aleph1 Cohen reals over any model.

## 7. Section 10
**10.1: CORRECT AFTER REPAIR.** Add the hypothesis that U_a does not contain the set I_y = {n : the point of n is y}. Then the generic real m has only finitely many members in I_y. The points of the remaining members differ from y and converge to y, and infinitely many of them are different, because a constant subsequence with value other than y cannot converge to y. Such U_a exist for every uncountable y: y is not isolated, so U_y together with the complement of I_y has the finite intersection property. "The covering property forces y to be countable" must read "y countable or I_y in U_a". The conclusion of section 10 (no value for the library's 7b) is unchanged.
**10.2, 10.3:** records of attempts, not results; not refereed.

## 8. Does it prove too much?
* **MA(aleph1), Szentmiklossy.** Under MA(aleph1) a countably tight compactum of countable spread is HL, so 4.5 must fail there, as X is never HL when it has uncountable branches. It does: 4.3 needs that p_u and p_v have a common extension r0 with r0(e(z_u|l)) = psi_l exactly, on an uncountable set. Sigma-centred iterands give this and arbitrary ccc iterands do not. Dow's models keep a Souslin tree and have t = aleph1, so MA(aleph1) fails. 3.1 has no such obligation.
* **MA(sigma-centred).** 2.1, 3.1 and 4.5 survive bookkeeping that gives p = c = aleph2. This is consistent with the rules: a Souslin tree survives, and ~O => ~K. There 5.1 breaks where it should, as X then has convergent sequences.
* **The rules.** I put all 666 clauses (with duplicates) of the rule files and of all `values-*.yaml` into a SAT solver with each entry and c = aleph2. Both are consistent. Rules giving A: PF with TC. B: {A,J}, {SA,J}, {C,J,KC}, {C,O1,SZ}, {Co,O1}, {SR,SZ}, PF. K: MA, Co, FM, SZ. In both models C, Co, MA, FM, PF and SZ fail. In the power row SR and J hold, so SZ and SA must fail, and X itself refutes both. All points of X have character aleph1, so KC is not refuted by X.
* **Models of B in `values-B-proof.yaml`.** No conflict. All but three satisfy Souslin's hypothesis or CH. `pfa-tree-A-B` has C. `pfa-tree-forced-plainTree-B` lies in the same cell and row as section 9 below, and `laver-property-tree-forced-plainTree-B` in cell 2B. These come from countable-support iterations followed by a tree, not from finite-support iterations with Q_perm cofinally. So, if the second is right, B is independent of the 13 values in cell 1, plain T.

## 9. The 13 exact values

| | BN | X | D | C | Hu | Me | R | M | E | Z | Co | O | Pa |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `dow-efimov` | F | F | F | F | T | T | T | T | **not known** | F | F | F | F |
| `dow-efimov-power` | F | T | F | F | T | T | T | T | T | F | F | F | F |

*Reasons.* c = aleph2: BN fails. s = aleph2: D fails. b = aleph2 (Laver reals cofinally): Hu, and so Me. cov(M) = aleph2 (Cohen reals cofinally): R, and so Z fails. non(M) >= b: M. t = aleph1: a point of X has character aleph1, and p > aleph1 would give a convergent sequence, so C fails, and so Co fails. A Souslin tree of the ground survives sigma-centred iterations: O fails. Pa => ~Me: Pa fails. X holds exactly when 2^aleph1 > c, and X => E. In Dow's own ground 2^aleph1 = aleph2 = c, so X fails, and E is open: the posets L(D) are not definable, so the method for no Q-sets in `universe-combinations.md` does not apply.

**A plain T model with all 13 values (new here, needs a second reader).** Over the power model force with the partial functions of size <= aleph1 from omega2 to P(omega1). No new omega1-sequences of ground-model elements appear, so X has the same points and clopen algebra, and HS, HL of X^d and the absence of convergent sequences persist. For T5 let A, B be separated in the extension, with countable dense sets H0, L0, which are old. Then A is in cl H0 minus cl L0 and B in cl L0 minus cl H0. These two sets are separated in the old model, so 5.1 gives a d for them, and it serves A and B. Now 2^aleph1 = c = aleph2. A Q-set of size aleph1 would be one in the old model, which is impossible there as 2^aleph1 > c. The other values and the Souslin tree persist. So ~A, ~B, ~K hold with `~BN, ~X, ~D, ~C, Hu, Me, R, M, E, ~Z, ~Co, ~O, ~Pa`. The library has this collapse: `Forcing/PowerCollapse/Realised.lean`, `realised_withTree_of_power`.

## 10. Entries which may be marked `checked: true`
* **`dow-efimov-power`: yes.** All its values are confirmed; the omitted Me, E, Z, Co, Pa follow by rules.
* **`dow-efimov`: yes**, for the values listed. Do not attach it to "plain T" or "Q T" of cell 1.
* Keep "relative to Dow, Theorem 31" in both, and add "property-B-check-7.md (repair of 3.1, Case 2)".
* A new entry for the model of section 9: not checked.

| item | verdict |
|---|---|
| 1 (notation, 1.a), 1.1 | CORRECT (1.1 relative to [D], with the repair in section 4) |
| 2.1 | CORRECT |
| 3.1 | CORRECT AFTER REPAIR (section 3) |
| 4.1 | CORRECT AFTER REPAIR (section 2) |
| 4.2, 4.3(i), 4.3(ii), 4.4, 4.5 | CORRECT (4.3 with the names added, section 2) |
| 5.1, 5.2, 5.3 | CORRECT |
| 10.1 | FALSE as stated; CORRECT AFTER REPAIR (section 7) |

## 11. Outline for Lean
File names are from the source tree; I read headers and statements, not proofs.
1. **Combinatorics in ZFC (no forcing).** T-algebras on 2^{<omega1} as a structure on `Branch` = `OmegaOne -> Bool`: generators, the space, the index lemma (4.2, first half), the quotients X^d. Model: `Theorems/SplittingCompacta/Space.lean` (`Branch`, `AgreeBelow`, `IsDiff`, `System`, `level`, `side`).
2. **An abstract theorem.** From (a) HS, (b) every X^d HL, (c) no nontrivial convergent sequence, (d) the one-branch statement 4.4 and the two-family statement 4.3, derive T5 and then ~A, ~B, ~K. Models: `Theorems/SplittingCompacta/Normal.lean`, `Separable.lean`, and `OpenProblems/Resolved/SplittingCompacta.lean`, whose last steps can be copied. Do this first; it fixes the interface.
3. **A combinatorial principle** (as LS is for Cohen models): a T-algebra with (a)-(d), stated for models by a closed sentence, with a bridge as in `Forcing/SplittingCompacta/Internal.lean` and `Bridge.lean`.
4. **Iteration.** Finite-support iteration of length omega2 with sigma-centred iterands: `Forcing/Iteration/FiniteSupport.lean` and the model 7b files (`Examples/SigmaCentredPart1.lean`, `SigmaCentredModel7b.lean`; `b2MathiasPrikryPoset` is private and must be exposed or restated). Mathias-Prikry posets for the ultrafilters may replace L(D) only if [D], Theorem 24 is re-proved for them; otherwise L(D) is a new poset. The ground L[Add(omega1, aleph3)] is in the proof of `exists_ctm_model7b_predicts` (`RandomExtension/Borel.lean`, private) and in `LargePower/Ground.lean`.
5. **Preservation of the ScP:** [D], Lemmas 15, 17, 18, 20, 21, 23, Theorem 24, Lemma 30. This is the largest part and has no counterpart in the library. It needs diamond in V_a, no new uncountable branches, `fodor_omegaOne` and a stationary Delta-system lemma.
6. **2.1, 4.1-4.4, 3.1.** Needed: decided stems and actual injections on a dense set, a Delta-system (`exists_uncountable_delta_system`), strictly increasing stages along a branch, and Sigma^1_1 absoluteness for branches of a countable tree. For 3.1 the absoluteness can be avoided by proving directly that such a set of branches is empty exactly when a tree is well founded.
7. **Profiles.** t = aleph1 from X itself; s, b, cov(M) from cofinal generic reals; the Souslin tree as in model 7b; then `PowerCollapse` for the plain row.

*A cheaper first target* is 5.3 for aleph1 Cohen reals over any ground: the ScP is needed only for Cohen forcing and Lemma 30, there are no ultrafilters and no diamond, and steps 1-3 and 6 are tested in full.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
