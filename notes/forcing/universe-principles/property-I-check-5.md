# Referee report on property-I-5.md and on section 2 of property-I-check-4.md (hostile, independent)

23 December 2026. I wrote none of these files. Read in full: property-I-5, property-I-check-4; of property-I-4 only the passages on good chains, 4.5-4.7 and C5. Labels as in BRIEF.md.
Every proof named in the request was reconstructed; nothing was compiled. "a-stage model" means the extension by the part of the iteration below a.

## 0. Errors first

1. **Theorem 1 of property-I-5.md does not follow from cov(M) > aleph1.** The proof needs a point of 2^{omega1} outside aleph1 nowhere dense sets, that is MA_{aleph1} for Fn(omega1,2). MA_{aleph1} for *countable* posets, which is what cov(M) > aleph1 says, is
   strictly weaker: Fuchino-Shelah-Soukup, *Sticks and clubs* (arXiv math/9804153), Theorem 3.8 gives not CH + MA(countable) + club, and their Fact 1.3 says that MA for Fn(omega1,2) makes the stick number equal to c (statements read, and the short proof of 3.8). In that model the statement fails for some B (section 3).
   *Repair:* assume MA_{aleph1}(Fn(omega1,2)); it follows from p > aleph1. Or keep cov(M) > aleph1 and take **A** countable. Corollary 2 assumes MA(aleph1) and is not affected.
2. **Lemma 1 contradicts itself for trivial posets.** It asks for iterands "nontrivial at each stage" and also that every poset of K be used. K contains posets without incompatible conditions, and then no Cohen reals need appear at limits. *Repair:* use Q_z x C at each stage, C Cohen forcing. The three classes K allow this.
3. **Lemma 8 of the report: the replaced conditions r\* need not be conditions.** The definition asks that the intersection for a have *more than* k members, but the cell below only guarantees *at least* k. *Repair:* decreasing numbers along D (section 4).
4. **Lemma 6: a step is missing.** The proof uses that E_t cap alpha_delta is known in the model of stage alpha_delta. E_t may be uncountable below alpha_delta, so the usual closing-off argument does not give this. Repaired in section 4.
5. **Lemma 7 (i) is too short:** "stays ccc" does not give that a *product* of iterands from the two copies is ccc, and cells over towers of cofinality omega1 were not treated. Both repaired.
6. Smaller: Lemma 2 needs U0 nonprincipal; in 1.2 the value cov(M) = aleph2 was asserted without the upper bound (no entry uses it).
7. **The first entry is already in Lean**, by a shorter route: `exists_ctm_martinAxiom_smallSplitting` (Forcing/SmallSplitting/Model.lean), listed in universe-theorems.yaml. The same route is much cheaper than the length omega3.omega2 for the other three (section 6).

No value in the six entries is wrong. **All six may be marked `checked: true`** (with repair 2 noted for the first four and nonprincipality for the last two).

## 1. Verdicts

| Item | Verdict |
|---|---|
| Lemma 1 (length omega3.omega2) | **CORRECT AFTER REPAIR** (error 2) |
| Row MA(aleph1) | **CORRECT**, and in Lean |
| Row t > aleph1 with a Souslin tree | **CORRECT** |
| Row t > aleph1, no Souslin tree, not MA(aleph1) | **CORRECT** |
| Cell 1, plain, no Souslin tree | **CORRECT** |
| Lemma 2 (Blass-Shelah step) | **CORRECT** for nonprincipal U0 |
| Lemma 3 (limits) | **CORRECT** |
| Matrix, (i)-(iii), at 0, successors and limits | **CORRECT** ((ii) must be stated for conditions too, section 2) |
| Cell 3, power and plain, with a tree | **CORRECT** |
| Theorem 1 | **CORRECT AFTER REPAIR**; as stated its proof is wrong, and for general B the statement is consistently **FALSE** |
| Corollary 2, Proposition 3, Remark 4 | **CORRECT** |
| Theorem 5 | **CORRECT** |
| Corollary 6 | **CORRECT** for zero-dimensional M (Theorem 5 is only about clopen b; the words "in general use a function" are not a proof) |
| Theorem 7 | **CORRECT** |
| check-4, Theorems 1, 2, 3 | **CORRECT** |
| check-4, Lemma 4 | **CORRECT** |
| check-4, Lemma 5 | **CORRECT** (two points made explicit) |
| check-4, Lemmas 6, 7, 8 | **CORRECT AFTER REPAIR** |
| check-4, 2.1 (three rows) | **CORRECT** with repair 2 |

Not refereed: section 1.3 and section 2.2 of property-I-5, Corollaries A-C and the gap example of check-4.

## 2. The six models

### 2.1 Length lambda = omega3.omega2
**Lemma 1, reconstructed.** Conditions may be taken as finite functions whose values are names for elements of omega3. By the ccc and aleph3^{aleph0} = aleph3 there are aleph3 of them up to equivalence. aleph3^{aleph1} = aleph3 . aleph2^{aleph1} = aleph3 (Hausdorff), so 2^{aleph1} <= aleph3 at every stage; 2^{aleph2} = aleph3 is not used.
With the factor C each stage adds a real which is new over the stage before, so c >= |lambda| = aleph3. No cardinal is collapsed.
(b) A code of a meagre set is a real, its name uses countably many conditions, and cf(lambda) = omega2, so it lies below omega3.d for some d < omega2. The Cohen real c_d avoids that set. So {c_d : d < omega2} is not meagre, and s <= non(M) <= aleph2 < aleph3 = c.
(c) Q and the dense sets are coded by one subset of omega1, which appears at some omega3.d; if Q is in K at all late stages it is used in a late block, and the filter meets all dense sets of the model of that stage. QED
A poset of size at most aleph1 has an equivalent copy on omega1, so (c) covers all posets of the axioms used.

**K passes to earlier stages.** ccc, and "Q x S is ccc": an uncountable antichain of an earlier model stays one, since omega1 is the same. Sigma-centred: the centring map is a subset of omega1 x omega, so it appears at a late stage. Souslin trees: an uncountable chain or antichain stays one.

**MA(aleph1).** Clear from (c). t <= s <= aleph2 gives ~TC in all six models.

**Sigma-centred with a tree.** Sigma-centred posets have property K; finite-support iterations keep property K; property K forcing keeps every ccc poset of the ground ccc, in particular T. The posets which add a pseudointersection to aleph1 sets have size aleph1 and are sigma-centred, so t > aleph1.

**Filling.** All three steps check. Sigma-centred: aleph1 many witnesses lie in one centred piece, and filling is applied in the ground to that uncountable set of xi. Tree: for some m the tree condition forces that for all n >= m some value below n is missed; the sequence of missed sets is a real, so it is decided.
Every xi which some extension puts into S then respects the decided sequence, and there are uncountably many. Limit: the root is below some g < d; some p_xi|g forces uncountably many p_eta|g into G_g; filling at stage g gives F, and the parts above g have disjoint supports. This covers every cofinality.
In (c) the tree must be pruned (each node has extensions on every level); each Souslin tree contains such a one. MA(aleph1) fails by `Filling.not_martinAxiomAleph1In`. I read its statement: it needs `Fills` and `Recurs`, and `Recurs` concerns only f and omega1.

**Coherent tree.** (P_z x S ccc, and P_z forces Q_z x S ccc) means that S is ccc and Q_z is ccc over the extension by S; the finite-support iteration computed in V[S] is ccc, so P x S is ccc and S stays Souslin. Sigma-centred posets are in K. After forcing with S: a set of aleph1 reals is covered by such a set of V[G] (ccc, size aleph1, no new reals).
So s, b, d, cov(M), non(M) stay above aleph1, {c_d} stays nonmeagre, and P x S has size aleph3, so c = 2^{aleph1} = aleph3.
No Souslin tree remains: the Lean theorem `not_existsBinarySouslinTreeIn` (CoherentTree/Poset.lean) has only the hypotheses "S Souslin, coherent, `MartinAxiomFor`"; **no value of c occurs in it**. So the step in property-I-5 is justified. E and ~C: `souslinTree_not_existsQSetIn` has no hypothesis on c; without an uncountable Q-set t = aleph1.

### 2.2 The matrix
**Lemma 2.** (1) For dense open D in V0 and a stem s, Z_{s,D} is large since (s,A) has an extension in D. If z inside A1 is in Z_{s,D} with witness A, then (s u z, A cap A1) extends (s,A1) and a member of D. Also needed, and true: two conditions of M(U0) compatible in M(U1) are compatible in M(U0), since A cap B is in U0. So M(U0) is a complete suborder over V0.
(2) *Finite statement.* Fix j. If no l works, take for each n a partition of u cap n whose i-th piece contains no member of Z^i_{j,n}. Restrictions of good partitions are good because Z^i_{j,n} increases with n. Koenig in V0 gives a partition of u into B_i; a member z of Z^i_{j,l} inside B_i would be inside B_i cap n for some n >= l above max z.
So no B_i contains a member of the union over l, but one B_i is in U0 and the union is large: contradiction. For the l found, a second use of Koenig gives n such that already every partition of u cap n has the property. That is a statement about finite sets, so it holds in V1. The function g is in V0 because the k arrays are.
c is not dominated, so c(j) >= g(j) for some j >= m, m the maximum of the numbers of the bad sets. A bad set of the first kind (no member of a large Z) is the constant array. Subsets of bad sets are bad, so the cover may be made disjoint. QED
*Domination with <=:* apply the result to f + 1. *Repair:* U0 contains the cofinite sets; then so does U1, and the generic set is infinite.

**Lemma 3.** The hypothesis is used exactly once: Z^i, large for U_{a_i}, is large for U_{a'}, a' the maximum. Correct. No unboundedness has to be preserved here: (iii) for the row a compares only a and a+1.

**The matrix.** The induction hypothesis (ii) should read: *each condition of P_{omega1,b} is equivalent to a condition of P_{a,b} for some a < omega1, and so each countable name for a real is equivalent to a P_{a,b}-name for some a < omega1.*
* *b = 0.* Clear: the part with index z < omega1 has finite support.
* *Successor.* (i) For all pairs a < a': if a' = a''+1 and Z in V_{a,b} is large for U_{a,b}, then it is large for U_{a'',b} by induction and lies in V_{a'',b}, so members of U_{a',b} contain members of it. Limits a' < omega1: Lemma 3. a' = omega1: a member of the union lies in some U_{a'',b}. Then P_{a,b} * M(U_{a,b}) is a complete suborder of P_{a',b} * M(U_{a',b}).
  (ii) U_{omega1,b} is an ultrafilter of V_{omega1,b} by (ii) at b, and it meets V_{a,b} in U_{a,b}. A name for a member is a name for a real, and by the ccc one a < omega1 serves all countably many values. (iii) Lemma 2 (2) with V0 = V_{a,b}, V1 = V_{a+1,b}, whose hypothesis is (iii) at b. The Cohen step is correct: given p and m choose j >= m with c_a(j) > g(j) >= f_p(j).
* *Limit.* (i) as in the text, and incompatibility is preserved because two conditions have bounded support. (ii) cofinality omega: countably many conditions; cofinality omega1 or omega2: reals appear earlier. (iii) decide the value c_a(j) by a member of the filter; the witness q, with q|b' in the filter, is compatible with it and with p. Valid for every cofinality.

**Final model.** b = aleph1 by (ii) and (iii) at omega2. s >= aleph2: aleph1 reals appear at some b < omega2, and M(U_{omega1,b}) adds an infinite set which none of them splits. non(M) <= aleph2 <= cov(M) by the Cohen reals of the factors C. *Missing bound:* cov(M) <= aleph2, because the reals of V_{omega1,b} form a meagre set after the next Cohen real, and all reals are covered by these aleph2 sets.
c = aleph3 from aleph3^{aleph0} = aleph3. All iterands are sigma-centred, the first step has property K, so Souslin trees of W and ccc products of two of them survive.
*Power.* L[H]: aleph2-cc by CH and countably closed, so CH, 2^{aleph1} = aleph4 and diamond hold, and aleph3^{aleph0} = aleph3. The ccc forcing keeps aleph4, so 2^{aleph1} > c and there is no uncountable Q-set.
*Plain.* 2^{aleph1} = aleph3^{aleph1} = aleph3 before S. `RemovesQSets` (Forcing/SouslinExtension/Profile.lean) covers s, b, d, cov(M), non(M), 2^{aleph1} = c, Q-sets, the Borel conjecture and T, for any c. The unbounded family and the nonmeagre set of size aleph2 survive since there are no new reals.

### 2.3 The values
Alephs: ">" means above aleph1. Every entry has all thirteen values, no conflict with the implications of universe-properties.md (checked by a small script), and lies in the cell claimed.

| Entry | c, 2^{aleph1} | t | s | b | d | cov | non | Q-set | MA | Souslin tree | checked |
|---|---|:-:|:-:|:-:|:-:|:-:|:-:|---|---|---|---|
| martin | 3, 3 | > | > | > | > | > | > | yes | yes | no | yes (LEAN) |
| sigma-centred-tree | 3, 3 | > | > | > | > | > | > | yes | no | yes | yes |
| filling | 3, 3 | > | > | > | > | > | > | yes | no | no | yes |
| coherent | 3, 3 | 1 | > | > | > | > | > | no | no | no | yes |
| matrix-power-tree | 3, >= 4 | 1 | > | 1 | > | > | > | no | no | yes | yes |
| matrix-plain-tree | 3, 3 | 1 | > | 1 | > | > | > | no | no | yes | yes |

BN is CH: false. X is 2^{aleph1} > c. D is s = aleph1. C, Hu, Me, R, M are t, b, d, cov(M), non(M) > aleph1. E is "no uncountable Q-set"; t > aleph1 gives one. Z fails since cov(M) > aleph1. Co is MA(aleph1) (Co => MA is the published theorem of Todorcevic and Velickovic). O is "no Souslin tree". Pa fails since d > aleph1.
C2 fails (c = aleph3), TC fails (t <= s <= aleph2 < c), SL holds (s <= aleph2 < c), so ~I by the Lean rule.

## 3. Section 2.1 of property-I-5.md

**Theorem 1.** The computation in the proof is right: a member of q in St(A) has support in I_A and meets [s], so it meets [s u t]; so the preimage of each boundary is nowhere dense. (a) and (b) are right for each u which avoids the preimages. What fails is the existence of u.
*Failure under cov(M) > aleph1 (PROVED HERE from Theorem 3.8 quoted above).* Assume cov(M) > aleph1 and that aleph1 countable sets X_g = {i^g_0, i^g_1, ...} are such that each uncountable subset of omega1 contains one. Let S^g_n be the set of x in 2^{omega1} constant on i^g_0,...,i^g_n and with another value at i^g_{n+1}.
W_g is the union of the S^g_n, n even: a regular open set with support X_g, whose closure and the closure of whose complement both contain the x constant on X_g. Let B' be generated by Clop(2^{omega1}) and all W_g, A_g = Clop(2^{X_g}), **A** the family of the A_g.
Let u be any point of St(B'), over x in 2^{omega1}. Some X_g lies in one of the two fibres of x, so x is constant on X_g; let p = u|A_g. P contains points y with W_g in y and points y' with "not W_g" in y'. For c in y the set N(c) of even n with c cap S^g_n nonempty is infinite. There are at most aleph1 sets N(c), so one set Z of even numbers splits all of them (r >= cov(M) > aleph1).
Then b = the union of the S^g_n, n in Z, has support X_g and splits y, but not y', since b is below W_g. So (a) fails for every u, if B contains these b, for instance for B = RO(2^{omega1}). QED
The proof of Theorem 1 uses nothing about B, so it is wrong as stated. For a B that refutes I the statement is unproved under cov(M) > aleph1; I do not claim that it fails there.
*Repaired theorem.* Assume MA_{aleph1}(Fn(omega1,2)). RO(St(B')) = RO(2^{omega1}) has Fn(omega1,2) as a dense subset, so aleph1 nowhere dense sets of St(B') miss a dense set of points. The rest is unchanged. *Variant:* if **A** is countable, let A\* be the countable algebra generated by its union. The boundaries come from aleph1 closed nowhere dense subsets of the metrizable space St(A\*); now cov(M) > aleph1 is enough, and any u over a good point of St(A\*) works.

**Corollary 2.** Correct, and p > aleph1 is all that is used (Fn(omega1,2) is sigma-centred). After thinning to aleph2 many b^n with supports below one delta, re-index the J_n; both properties of the tower survive.

**Proposition 3.** If all S_k = C cap F_k minus {h} are nonempty, they decrease and have empty intersection, so each S_k is infinite and distinct y^k in S_k exist. Cluster points lie in every C cap F_k, hence in C cap F = {h}; so y^k -> h, a contradiction. In a compactum character is pseudocharacter, which gives chi(h,F_k) <= chi(h,F), also in the finite case. **CORRECT.**

**Theorem 5.** z_e exists since a point of character kappa is no intersection of fewer than kappa open sets. O(e,k) exists since pi is closed. t(e) < kappa uses cf(kappa) > omega, and G uses that kappa is regular. In the choice of y: for i > j the value z_{e_i} is allowed at each place other than k_j, because e_i > t(e_j); and k_i differs from k_j.
For i < j the place k_i is at least g(e_j,k_j), so it is free. The k_i can be chosen since the prescribed sets are infinite. The fibre over y is nonempty as pi is onto. c independent clopen sets give a map onto 2^c, and so a copy of beta N. **CORRECT.**

**Theorem 7.** Points checked. F_k is infinite, and an infinite compactum has a point h in the closure of a countable set that omits it; character <= aleph1 < p would give a convergent sequence, and w(K) <= c = aleph2. If all images of h at levels of E above z_k had character <= aleph1 in the images of F_k, then h would be a point of character <= aleph1 in F_k. The projections L_z -> K_{z_k} are open as limits of open surjections.
v exists since x_{k+1} is not the intersection of aleph1 open sets of R_k, and v is over x_k, so y^{e,k} agrees with x in K_{z_k}. t(e) is a supremum of at most aleph1 ordinals below aleph2. F_{j+1} is inside t(e_j), hence inside e_{j+1}; this is what makes w_{j+1} in O_{j+1} cap N_{F_{j+1}} usable at step j.
Below: w_{j-1} and w_j agree at level z_{k_{j-1}}, and the later agreements are at higher levels; g(e_j,k_j) < k_{j-1}, so O_j contains all w_i, i <= j. **CORRECT.**

## 4. Section 2 of property-I-check-4.md

**Theorem 1.** (a) by compactness. (b) If O_n (n < omega) trace a local pi-base of H at v, then for each N some O_n minus N misses H, hence misses almost all G_j. By compactness some U_{n,j,m} is inside N; f_N(j) is the least such m. At most aleph1 < s <= d functions leave an f not dominated, and the U_{n,j,f(j)} form a countable local pi-base of Y at v. H is nonempty (u is in it), and Shapirovskii's theorem gives the map onto 2^{omega1}. (c) correct. **CORRECT.**

**Theorem 2.** If almost all G_j^delta (j in I) were inside each N_alpha, the same domination argument (aleph1 < d) would give u a countable local pi-base. J_delta is built through countable limits, J\* by t > aleph1. The aleph1 sets {j : y_j^delta in N}, N in a base at z_delta, lie in one ultrafilter, so p > aleph1 gives J. y_j != u, so V or its complement is a neighbourhood of y_j, and countably many bounds are below some delta. **CORRECT.**

**Theorem 3.** *Z_b is closed and scattered.* Closed: it is the intersection of the images of b and of its complement. Limit steps: b comes from an earlier stage and splits the same fibres. Successor: b splits finitely many fibres of the last step; let E be the finite set of their images in Y. Near a point outside E, b comes from the previous stage. So Z_b minus E is locally scattered, hence scattered, and a finite set does no harm.
F_j meets b iff y_j is in cl V_b, by irreducibility. *Claim:* the sets O cap V_b cap W_n are nonempty as v is in each closure, and their closures meet in {v}, so they converge to v. *Main step:* the G_j^delta cap O_j are nonempty closed G_delta sets, and w(Y) <= aleph1 < s gives I' and H'. H' is inside H_delta because, by the choice of J, "infinitely many j" is "almost all j".
H' is inside cl V_b minus V_b, so inside Z_b, and has an isolated point, against (b) for H'. (ii) correct. The length of the chain is never used. **CORRECT.**

**Lemma 4.** Conditions with the same (s,n) are compatible: go to n+1, where |a u b| <= 2^{n-2} is allowed; the new U_n avoids at most 2^{n-2}.2^{-n}|T_n| points. **CORRECT.**

**Lemma 5.** Reconstructed. In an uncountable antichain of Q with one s the maxima are distinct, as conditions with the same s and maximum are compatible (after the first thinning). Two points to make explicit.
(1) Work over V[G_{alpha_delta}] in the quotient and replace r by r restricted to alpha_eta + 1; the statement forced is about that model. This gives D inside [delta,eta]. (2) (W^zeta|n,a) is in the generic filter of C_zeta iff W^zeta_j lies in the intersection for a for all j >= n: such a pair is compatible with every member of the filter, and the filter is generic.
Then r\* is a condition: for j >= n the cells of D decrease and lie in the nonempty intersection for c. After Fodor, eta(delta1) and eta(delta2) are the last members of D for delta1 and delta2, so their cells agree below n. Adding xi to all a\*^zeta keeps every coordinate a condition, because W^xi_j is inside the intersection for c, j >= n. **CORRECT.**

**Lemma 6. CORRECT AFTER REPAIR.** State the hypothesis as: *at each cell coordinate zeta there is a set E^zeta in V[G_zeta], the cell is added with finite a inside E^zeta, and zeta in E_t implies E^zeta = E_t cap zeta; also zeta' in E^zeta implies E^{zeta'} = E^zeta cap zeta'.*
*Missing step.* Let e^t_i (i < omega1) be the chosen cofinal sequence of E_t. E_t cap e^t_i = E^{e^t_i} has a P_{e^t_i}-name in the ground model. By the ccc the function i -> (that name) has only countably many possible values at each i, so for club many delta its restriction to delta is in V[G_{alpha_delta}]. Hence E_t cap alpha_delta is in V[G_{alpha_delta}] for club many delta.
Strengthen r at the start so that it forces E^{eta_t} cap alpha_delta to be this set (eta_t the maximum in question, t in the finite set I). Let D_t be the closure of {eta_t} under zeta -> a^zeta, from alpha_delta on. By the coherence of the E^zeta, r forces D_t cap zeta and E_t cap alpha_delta to be inside E^zeta for zeta in D_t. Other cell coordinates of r are left unchanged.
Now add e = e^t_i above c^t to all a\*, press down i (not e), n and the finite cells. For delta1 < delta2 in the stationary set xi_t may be added for all t at once, since the D_t are disjoint and W^{xi_t}_j is inside W^e_j for j >= n. QED

**Lemma 7. CORRECT AFTER REPAIR.** (i) Two supplements.
*Property K survives ccc forcing:* let Q have property K in V, R be ccc, and let r_i decide the i-th member of an uncountable family of Q as q_i (i < omega1). Uncountably many of the q_i are pairwise compatible, and by the ccc some condition forces uncountably many of the corresponding r_i into the filter. So iterands with property K from the two copies have a product with property K over the model generated by both copies.
*Cells.* If the tower below zeta has countable cofinality, the cell poset is sigma-centred. If it has cofinality omega1 with supremum alpha' < zeta, then by the lemma for alpha' the point was present at stage alpha', so Q_t was used there and gave nonempty U_j inside W^eta_j for almost all j, for each eta of the tower.
Then the conditions (s,F) with U_j inside W^xi_j for all xi in F, j >= |s|, are dense and those with one s are centred. So the poset is sigma-centred. For alpha' = zeta order the stage so that the product comes first.
What remains are the products of the Q_t at stages of cofinality omega1, treated by Lemma 6 in the product iteration; for one tower in both copies (only at the first stage alpha) add the larger xi' to all a\*: W^{xi'}_j is inside W^xi_j for j >= n because xi is in the a\* of xi'.
(ii) correct (below a condition that forces b to be new). (iii) correct. QED

**Lemma 8. CORRECT AFTER REPAIR.** Let zeta_1 < ... < zeta_l be D, K the largest number in r, and give the coordinate zeta_i in r\* the number K + l + 1 - i. Take n so large that |W^zeta_j| > K + l + 1 for zeta in D and j >= n and that the intersections for c have more than K + l members there. Then each coordinate is forced to be a condition: for i > 1 the intersection is W^{zeta_{i-1}}_j, with at least K + l + 2 - i members, more than the number at zeta_i.
Fix K and l in the Fodor step. For delta2 the intersection at zeta_1 with xi added is W^xi_j, with more than K + l members. *Conflict* now means |W^xi_j cap W^eta_j| <= k for some j >= m; for j < n the two cells are equal and have more than k members, which is part of the conditions of Q, and for j >= n one is inside the other and r still forces it to have more than k members.
The second part is right if k >= 1 (always possible), so that the choice without x_j is nonempty. QED

## 5. What may be recorded

* All six entries: `checked: true`. For `small-splitting-martin`, `kind: lean` with source `exists_ctm_martinAxiom_smallSplitting` is justified (its file proves the profile, c = aleph3 and SL).
* In property-I-5.md the hypothesis of Theorem 1 must be changed. Lemmas 6-8 of the report should be cited only in the repaired form. They give no value of I.

## 6. Order of lemmas for Lean

**Do not build the length omega3.omega2.** The library has finite-support iterations of length omega2 (`fsIterPoset`) and lambda = aleph_{omega+1} (`lmaIterPoset`); I found none indexed by omega3 or by omega3.omega2. Use the second and then collapse c to omega3, as in Forcing/SmallSplitting.
Reason: `LargeMASplitting.narrow` holds for **every** book, so any aleph2 Cohen stages give a splitting family of size aleph2, whatever class of posets of size aleph1 is iterated. `collapseAleph3_noNewAleph1Sequences` then keeps everything below. The mathematics is that of section 2.1 with s <= aleph2 obtained from `narrow` in place of non(M) <= aleph2.

*Common part* (new file, `import all` of Examples/LargeMAModel, where most lemmas are private).
1. `lma_exists_book`: `FilteredBook.exists_book` (MixedIteration/Book) with lmaLambda, `lmaNicePreorders`, `lmaIterLe`, `LMAStageGood` for aleph2In, `fsNicePreorders`, `fsIterLe`, `FSStageGood`. Source of the raw book: `lma_exists_bookkeeping_of_gch`. The recursion `b3_exists_dynamic_fsBook` is for aleph2In and must be generalised; this is the main new work.
2. `lma_exists_name`: `FilteredBook.exists_name` with `lmaNicePreorder_support_bound`, `lma_exists_bound_of_hasInjectionIn_aleph1`, `lmaIter_conditioned_build`, `lmaIter_generic_extend`, `lmaIter_generic_restrict`, `lmaIter_extend_subset`.
3. `lma_exists_filter`: `FilteredBook.exists_filter` with `lmaIter_stage_generic_filter`; `exists_transfer` does not mention the iteration.
4. Weaken `hH` in `LargeMASplitting.splittingNumberLeAleph2In` and `lmaIter_adds_lambda_reals` to "the Cohen name F of `lma_cohen_nice` is used cofinally often". Both proofs use the hypothesis only for that F. `exists_cohen` must then return this F with its description. `narrow` and `thin` stay as they are.
5. MA(aleph1) for sigma-centred posets implies `¬ TowerNumberEqAleph1In` and `¬ MeagreCoveringEqAleph1In` with **no hypothesis on c**. The library's route `b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn` needs c = aleph2. Copy `martinAxiomAleph1In_implies_not_towerNumberEqAleph1In` (its poset is sigma-centred) and use `not_meagreCoveringEqAleph1In_of_countable_forcing`.
6. `NoNewAleph1Sequences`: the tower number is preserved (from `powersetIn_omega_eq`, `aleph1In_eq`). The rest exists: `existsBinarySouslinTreeIn_iff`, `meagreCoveringEqAleph1In_iff` and its companions, `existsQSetIn`, `splittingNumberLeAleph2In`.
7. `exists_extension_continuumEqAleph3In`, `SplittingNumberLeAleph2In.splittingNumberSmallIn`: exist.

*Row t > aleph1 with a tree.* 8. Property K for `lmaIterPoset` with sigma-centred iterands and preservation of the tree: the analogue of `fsIter_sigmaCentred_preserves_binarySouslinTree`. 9. MA(aleph1) fails since a tree exists (`martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn`). 10. `holds_largeTowerNumber` with sh = false.

*Row filling.* 11. `lma_fillsRel_limit`: the proof of `Filling.fillsRel_limit` (MixedIteration/Stages, private); its bounds come from the Delta-system and finite supports, not from omega2. Then `fillsRel_fsIter` and `definable_stageFills` for lmaLambda. 12. `fillsRel_of_isSigmaCentredIn`, `fillsRel_souslinTree`, `fills_of_fillsRel`: reuse.
13. After the collapse f still fills (same subsets of omega1: `powersetIn_aleph1In_eq`), then `not_martinAxiomAleph1In`. 14. `holds_largeTowerNumber` with sh = true.

*Row coherent.* 15. `lmaIter_prod_hasCCC` and the book for `TwistGood`: CoherentTree/Iteration, Book, Martin with lmaLambda. The code `exists_isCode` and the twist are independent of the length, but `IsTwistName` mentions `fsDomain M aleph2`. 16. `MartinAxiomFor` in the final model; `not_existsBinarySouslinTreeIn` applies unchanged.
17. Before forcing with S, t > aleph1 gives 2^{aleph1} = c (`existsQSetIn_of_not_towerNumberEqAleph1In`, `ExistsQSetIn.powerAleph1EqContinuumIn`). 18. Forcing with S: `souslinTree_*_iff`, `souslinTree_not_existsQSetIn`; new and short: `SplittingNumberLeAleph2In` and `ContinuumGtAleph2In` persist (`souslinTree_powersetIn_omega_eq`, ccc). 19. Collapse last; profile as in `realised_all_large_noTree`.

Order: 5, 6, 4 (independent of the rest), then 1-3, then the sigma-centred row, filling, coherent. If 1-3 are written for a general regular length kappa with kappa^{aleph1} = kappa, all three rows and the omega2 files share them; I estimate this to be the better investment, but I have not tried it.
If the exact length omega3.omega2 is wanted for its own sake, one needs in addition an iteration indexed by an ordinal that is not a cardinal; I found nothing of that kind in the library.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
