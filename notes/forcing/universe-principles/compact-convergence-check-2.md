# Second referee report on `compact-convergence.md`

Scope: 3.3, 3.4, 4.1 (models A, A1), 5.3, 11.1, the lemma of 11.2 and A in 7b, the reduction for V in random models (11.3), sections 12 and 13,
and T in the plain rows. Proofs were reconstructed on paper. Nothing here is a Lean proof. "Read" means that I read the text in the paper.

## 1. Errors and changes, most important first

1. **Section 13, "I regard B and I as at least as hard as cell 2": FALSE for both as stated.**
   * **B fails in models 2, 3, 5b, 9, 9a-9e, A and A1** (section 3 below). A published space (Dow, *Set-theoretic update on topology*, Theorem 4.4, read) is
     a hereditarily separable compactum without convergent sequences in random extensions. I add a proof that this kind of space is completely normal.
     So not B is realised in 14 more rows.
   * **I fails in model 10** (section 4), because aleph2 = s < c there. The library's Efimov space for s < c nearly gives this. So I has the value `-` in the MA(aleph1) row.
   * What may still be compared with cell 2: B in the Sacks, Miller and Laver models and in rows with t > aleph1; I when s = c.
2. **T fails in the plain T and plain S rows of cell 2B, and in a model of cell 1 plain S** (section 5). So cell 2B plain is realised with `-`, and cell 1 plain S is realised with both values.
   The suggested citation does not support this: Dordal's 1987 model is not the Mathias model. A direct argument replaces it.
3. **Section 11.1 and 13: "B in Cohen models reduces to a completely normal Moore-Mrowka space of weight c" is misstated.** Completely normal Moore-Mrowka spaces exist there already (4.1), and are sequentially compact.
   What is needed is a completely normal, countably tight compactum which is not *sequentially compact*. It exists (section 3), so the paragraph "What is missing" should be deleted.
4. **Section 12, row B does not add up**: 1 + 1 + 98 = 100. The number of unknown rows was 99. The corrected table is in section 6.
5. **Section 3.3, SC implies V: a hypothesis is missing.** The choice of x uses 2^{<c} = c. The statement should be "SC and 2^{<c} = c imply V". (2^{<c} = c already implies that c is regular.) I do not know whether SC alone suffices.
6. **Section 3.3, a slip.** "For p in the countable Cohen poset on R" must be "on the pattern of S_v \ R". With p on R the claim "unboundedly many v with the copy of p in G" fails for p not in G.
7. **4.2, a missing lead.** Dow-Eisworth's model of CH with A also satisfies J (E holds under CH), so it satisfies B by the rule A, J => B. The CH row containing it is a lead for B as well.
8. **11.5, a question with an answer.** The Dow-Shelah Efimov space from b = c is the Stone space of a T-algebra (so stated in Dow's survey, read), an inverse limit of simple extensions of a metrizable space. By Koppelberg's theorem
   (Dow, *Efimov spaces and the splitting number*, Proposition 1, read) it does not map onto [0,1]^{omega1}, so by Sapirovskii it has a point of countable pi-character. It satisfies I and gives no counterexample.
9. **Omission.** The library has a further model, 8a (`exists_ctm_oca_ma_aleph1`: full OCA, MA(aleph1), c = 2^aleph1 = aleph2, no NSV tower, from ZFC alone). It is in neither the brief nor the table. There T +, J + (OCA), V - (t = c); A, B, I are not settled.

## 2. Verdicts

| Result | Verdict |
|---|---|
| 3.3 V in models 2, 3 | CORRECT AFTER REPAIR (item 6) |
| 3.3 SC => V | CORRECT AFTER REPAIR (item 5). SC in models 2 and 3: CORRECT |
| 3.4 (*) for Sacks and Miller forcing | CORRECT. In the Miller step choose an infinitely splitting node a and pass to the cone at a |
| 3.4 preservation of (*) | CORRECT. The sets E cap N, E dense in N, should be put among the D_j at the start; the closure then gives N-genericity at every stage |
| 3.4 V (and SC) in 13 and B | CORRECT |
| 4.1 not A in A and A1 | CORRECT, given Suslin ccc subiterations (Judah-Shelah, not read) |
| 5.3 OCA(aleph1) => J | CORRECT |
| 11.1 theorem and its consequence for weights | CORRECT. Dow's Proposition 2.2 and Corollary 2.3 read with proofs; "Reduces": see item 3 |
| 11.2 lemma; A fails in 7b | CORRECT, given Theorem G of the perfect-normality parcel (checked by its own referee, not by me) |
| 11.3 reduction for V in random models | CORRECT as a conditional statement. Its hypothesis is open |
| 12 counts for T, A, J, V, I as the manuscript has them | CORRECT; B wrong (item 4). All change in section 6 |
| 13 "at least as hard as cell 2" | FALSE for B and I as a whole; plausible for the remainders named in item 1 |
| T by "no towers of length omega2" | the implication is CORRECT; the citation is wrong; the hypothesis holds in the Mathias model (section 5) |

Points I checked with care:
* *3.3.* B*_p lies in W, and R is covered by the earlier S_w, so the index of B*_p is below i_v. L(x) contains the cofinite sets, so countably many members of it in W have an infinite pseudointersection.
  For M in V[G] all but countably many S_v \ R miss the support of M.
* *3.4, limit step.* q forces rho_n into G_{w'}: strengthen q to decide rho_n = r. Then q|w_m is below r|w_m in the separative order for every m, and the support of r is below sup(N cap w').
* *3.4, theorem.* The step "q'|i already forces i in T" needs that i in T is decided in V[G_i], and that the support of q is below i. Both are stated.
* *4.1.* I read MHD 5.2 with its proof. F(a,B,D) is the set of n such that D meets the n-th piece of a partition of a, so Y has a P_g-name. `fsRandom_ground_bound` states what is used. If Y met colour k finitely, a ground function
  exceeding b infinitely often would be eventually below b.
* *5.3.* `oca_not_completelyNormal_gammaN` uses `hOCA` once, on the range of `tripleCode A`. The range of j is closed, so the colouring of the whole square is open.
* *11.2.* Points have countable compact neighbourhoods, so X is first countable. Of two disjoint closed subsets of S one is compact, so S is normal.

## 3. B fails in the Cohen, random and iterated random models

**Principle LS.** There are reals c_t in 2^omega, t in 2^{<omega1}, such that for each hereditarily countable z there is a countable set E_z of nodes with: if t is not in E_z, then c_t takes both values infinitely often on every infinite N in
M(z,t) = L[z, t, (c_{t|b})_{b<|t|}, (e_b)_{b<=|t|}] (e_b fixed surjections of omega onto the countable ordinals b). Moreover, for each H from omega1 to hereditarily countable sets, for club many d one can take E_{H|d} inside 2^{<d}.

**Theorem. LS implies that there is a completely normal, hereditarily separable compact Hausdorff space which is not sequentially compact.** So LS refutes A and B.

*Construction.* X_g = omega u 2^g for g <= omega1. In X_0 = omega u {0} the point 0 is the limit of omega. For s in 2^g and x != s let g_s(x) be the level of x in the clopen base V^s_0 > V^s_1 > ... of s in X_g (V^s_{n+1} removes from V^s_n the integer n
and the points outside C^{s(b)}_{s|b}, b = e_g(n)). X_{g+1} splits each s in 2^g into s0, s1: C^i_s = {x : x|g != s, c_s(g_s(x|g)) = i} u {si}. At limits take inverse limits, and X = X_{omega1}. This is the resolution used in the library
(`EfimovSplittingTower`) with the splitting set depending on the point. The image of X_{g+1} in X_g times a product of two-point spaces is closed, so the spaces are compact Hausdorff; for g < omega1 they are first countable.
*Remark.* For x in 2^{omega1} the level g_s(x|g) depends only on s and on o(x,s), the length of the common part of x and s.

*(a) Not sequentially compact.* Let an infinite B in omega converge to x. Take g with x|g not in E_B. Then N = {g_{x|g}(k) : k in B} is infinite and is split by c_{x|g}, so B is not almost contained in C^{x(g)}_{x|g}. Contradiction.

*(b) Basic step.* Let D be a countable subset of X_g, s in 2^g \ E_D, and s in the closure of D \ {s}. Then {g_s(x) : x in D, x != s} is infinite and split by c_s. So both s0 and s1 are limits of any lift of D to X_{g+1}.

*(c) Uniform step.* Let Y0 be a countable subset of X whose members have distinct restrictions to g0. Let z code Y0|g0, and let g* >= g0 exceed the lengths of all nodes in E_z. **If y in 2^{omega1} and y|g* is in the closure of (Y0|g*) \ {y|g*}, then y is in the closure
of Y0.** Drop the at most one x in Y0 with x|g0 = y|g0. By the remark, the levels g_{y|g}(x|g) for g >= g* are computed from z and y|g. So by (b) and induction y|g is a limit of Y0|g for all g >= g*; limits g are clear.

*(d) For g < omega1, X_g is hereditarily separable and its closed sets are G_delta.* Induction. Successor: let D in Y be countable with D|g dense in Y|g. By (b) each y in Y with y|g not in E_{D|g} u D|g is in the closure of D. The other y lie over countably many nodes, so add them to D.
If F is closed with countable dense set D and p is the map to X_g, then by (b) p^{-1}(p(F)) \ F lies over a countable set of nodes, so it is countable. As p(F) is G_delta, F is G_delta. At a limit g take unions of countable sets, and F is the intersection of the p_b^{-1}(p_b(F)).

*(e) X is hereditarily separable.* Suppose Y = {y_x : x < omega1} in 2^{omega1} is left separated.
If Y|g is uncountable for some g < omega1, thin Y so that the y_x|g are distinct. By (d) some countable initial part Y0 has Y0|g dense in Y|g. Only countably many y_x pass through a node of E_z of length >= g (z codes Y0|g), as their cones above level g are disjoint.
Any later y_x is a limit of Y0 by (b). Contradiction.
If all Y|g are countable: if some r in Y has uncountably many values o(y,r), y in Y, replace Y by a subsequence without r on which o(y_x,r) strictly increases. Otherwise sup{o(y,y') : y in Y, y != y'} < omega1 for each y' in Y. In both cases for club many d, with Y_d = {y_x : x < d},
each y = y_x with x >= d has y|d not in Y_d|d, y|b in Y_d|b for all b < d (in the first case from o(y_x,r) cofinal in d), so y|d is a limit of Y_d|d. Let H code the countable sets Y_d|d. For club many d the nodes in E_{H|d} have length below d, so y is a limit of Y_d by (b). Contradiction.

*(f) X is completely normal.* Let H, K be separated, H0 and D0 countable dense subsets of them, P = cl H cap cl K and P0 a countable dense subset of P. P contains no integer, as integers are isolated. P is disjoint from H u K. Take g* for which (c) holds for each of H0, D0, P0, and the members of
H0 u D0 u P0 have distinct restrictions. **Then P is the preimage of its image in X_{g*}.** Let y|g* be in that image, the closure of P0|g*. If y|g* is a limit of the other points of P0|g*, use (c). If y|g* = p|g* with p in P0, then p is in cl H0 but not in H0, so p|g* is a limit of
points of H0|g* other than itself; by (c) y is in cl H0, and in the same way in cl D0. So P is a G_delta by (d), X \ P is sigma-compact and regular, hence normal. cl H \ P and cl K \ P are disjoint closed sets in it, and contain H and K. QED

**LS holds in the following models.**
* *Cohen and random reals.* Let k^omega = k (k uncountable) in V, and add k Cohen or random reals r_i by the product or the measure algebra. Then c = k. List names t_a (a < k) for the nodes, and let a(t) be the least index of t. Every countable set of ordinals has a countable support. Let S_a in V be a countable support for t_a,
  its restrictions and their indices, and let A_a be countable containing the possible indices of the restrictions. Choose an injection j on k in V with j(a) not in S_a, and put c_t = r_{j(a(t))}. For z with countable support S let E_z = {t : j(a(t)) in S}. If t is not in E_z,
  then M(z,t) lies in an extension not using the coordinate j(a(t)), and c_t is Cohen or random over it, so it splits its infinite sets. For the last clause take countable elementary submodels N containing H: the support of H|d, d = N cap omega1, is in N, and t in E gives a(t) in N, so |t| < d.
  This covers **2, 5b, 9, 9a-9e** (k = aleph2) and the realised random models over MA and restricted MA of cells 6 and 9, including those with k = c singular of cofinality omega1 (there k^omega = k).
* *Model 3* (aleph_omega Cohen reals over L, c = aleph_{omega+1}). Use reals read along sets a_i in [aleph_omega]^omega, i < aleph_{omega+1}, such that any aleph_omega of them become disjoint after removing finite sets (ADS at aleph_omega; it follows from square, so holds in L; from memory).
  A countable S meets only countably many a_i in an infinite set. List the names so that each occurs cofinally and let a(t) be the least index above the indices of all restrictions of t; then recursion gives j with a_{j(a)} almost disjoint from S_a and from the union of the sets used for the possible indices of restrictions.
  For the last clause take a continuous chain N_d (d < omega1) with W_d = {i : a_i cap N_d infinite} in N_{d+1}. If for stationarily many limit d some i in W_d were in no earlier W_e, pressing down on a point of a_i cap N_d (after removing the finite sets) would contradict disjointness.
* *A and A1.* Let c_t(n) be the first bit of the random real of stage w.a(t) + n, where a(t) is a stage at which t and its restrictions have appeared. By finite supports c_t is Cohen over V[G_{w.a(t)}]. Property: **for every sequence of disjoint finite sets I_k in the model M, c contains infinitely many I_k and misses infinitely many I_k.**
  It passes from M to M[r] for r random over M[c]: given a name for (I_k), boundedness gives disjoint finite J_k in M such that J_k contains some I_j with probability at least 1 - 2^{-k}; c contains J_k for infinitely many k, and by Borel-Cantelli, applied in M[c], almost all of these J_k contain some I_j. Missing sets are treated in the same way.
  At finite-support limits of cofinality omega interpret a name by a decreasing sequence of conditions in an earlier model. So c_t splits all infinite sets in the extension by the stages of a countable set S which misses the block of t (Suslin ccc subiterations, as in 4.1). E_z is the set of t whose block meets S.

*Provenance.* Dow's Theorem 4.4 gives the space, hereditary separability and the absence of convergent sequences for random reals with k = c in the ground; his Theorem 3.1 of *Compact C-closed spaces* and the survey indicate the Cohen case. I found no statement that the space is completely normal; my search was short, so this is not a claim that (f) is new.
*Consistency check.* 11.1 requires weight at least k: the space has weight c = k. Jones' lemma requires countable spread in the power rows: the space is hereditarily separable. J holds: the space is countably tight.

**Why this does not cover the other models.** LS gives aleph2 = c many reals c_t such that every infinite set is split by all but countably many. In the Sacks and Miller models some ultrafilter has a base of aleph1 sets, so aleph2 many c_t or their complements contain one base set. LS is false. I also tried
diamond(s^omega) with c_t depending only on the length of t: the points of a set of reals which branch only at levels of one colour then form an uncountable discrete subspace, so complete normality fails. LS also implies s = aleph1, so nothing is gained for t > aleph1. In the Laver model I decided nothing.
**These cases of B stay open; I know of no approach, and find the comparison with cell 2 reasonable for them.** LS (or not B) is a candidate principle for the working list. *Lead:* finite-support iterations of length omega2 of other Suslin ccc posets, such as Hechler forcing (cell 5), where the block property would have to be checked.

## 4. I fails when s < c

**Theorem.** If s <= k < c and some family of k countable subsets of k is cofinal in [k]^omega, then I fails. In particular I fails if s < c and s < aleph_omega.
*Proof.* `Conditional/EfimovSplittingTower.lean` builds under this hypothesis a compact Hausdorff space Z of threads of length omega1, without nontrivial convergent sequences, in which every subspace has pi-character at most k at each point; so Z contains no copy of beta N.
The coordinates are pairs (a, (e,S)): stage a, a label e giving a countable set of earlier coordinates, and a splitting set S. Coordinate (a,(e,S)) resolves the space Z_{a,e} formed by the coordinates fed to it, and has a free bit; a thread is determined by its bits, which are arbitrary (`threadOf`).
Add one label e0 with the empty set of earlier coordinates at every stage. This does not change k. Then Z_{a,e0} is a point and its resolution is a discrete two-point space, so {x : bit of x at (a,(e0,S)) = i} is clopen for every a.
Suppose p in Z has a countable local pi-base (V_n). Shrink V_n to a nonempty basic open set. It depends on finitely many coordinates, hence on the bits at stages <= a_n, because each coordinate is determined by its bit and earlier coordinates. Take a stage b above all a_n, and let U be the clopen set of x with the same bit as p at (b,(e0,S)).
Some V_n lies in U. But V_n contains a thread, and changing its bit at (b,(e0,S)) gives a thread in V_n \ U. So no point of Z has countable pi-character. QED

Formalising this needs only the extra label and the last paragraph; `not_efimovProblem_of_aleph` has the cardinal arithmetic.

*Model 10.* s = aleph2 by 2.4 and c = aleph_{omega+1}. So **I fails in model 10**, and the MA(aleph1) row is realised with not I.
*Rule:* I => s = c or s >= aleph_omega. It contains the rule for s = aleph1.
*Leads:* the other rows with s > aleph1 admit not I if they have models with s = aleph2 < c. For t > aleph1 one can try the iterations of 7a and of the mixed model with length omega3 after aleph2 Cohen reals, with 2.4 giving s <= non(M) <= aleph2.

*What is open: s = c.* A counterexample to I must map onto 2^{omega1} (Sapirovskii), and then has a closed subspace mapping irreducibly onto it, all of whose points have uncountable pi-character. Dow-Shelah's method for b = c starts from a metrizable space and splits one point at a time; such spaces never map onto 2^{omega1}.
One cannot start from 2^{omega1} instead: for a point x its complement is C*-embedded, so there is no clopen partition of the complement with both parts accumulating at x. One has to split closed G_delta sets, and I see no way to keep copies of beta N out. I found no result on this case (Dow, Dow-Shelah, Dow-Fremlin, Dow-Laver forcing,
Geschke, Sobota searched; the papers of Koppelberg and Geschke only through citations; nothing relevant found for Dzamonja). So for s = c the comparison with cell 2 is reasonable. In 6, 6b, 7a, 7b, 8, 8a and 12, s = c, and I is open.

## 5. T in the plain rows of cells 2B and 1

**5.1 The implication.** Let h = aleph2 = c = 2^aleph1, and let (M_a), a < omega2, be a shattering refining matrix *without a cofinal branch*. The sets D_a = union of the A*, A in M_a, are dense open in omega*. A point in all of them would give a cofinal branch. So n(omega*) <= c and T fails by 2.2. One such matrix suffices.
A cofinal branch of a shattering matrix has no infinite pseudointersection, so it is a tower of length omega2. So the absence of such towers is enough. The suggested argument is correct.

**5.2 The citation.** Dordal's paper constructs its own model with h = c = aleph2 and no omega2-tower, by a different iteration (reported by Fischer-Koelbing-Wohofsky, read; Dordal not read). They say in several versions that they do not know whether omega2 is in the tower spectrum of the Mathias model.
But they quote Dow, *Tree pi-bases for beta N - N in various models*, Lemma 2.17: in the Mathias model over CH there is a base matrix of height h without cofinal branches (not read by me). By 5.1 that already gives not T in the Mathias model over CH with 2^aleph1 = aleph2. Independently, 5.3.

**5.3 Theorem (proved here).** Let P be a countable-support iteration of length omega2 over CH of proper posets, each of which keeps every omega1-tower a tower, with the aleph2-chain condition and CH at intermediate stages. Then there is no tower of length omega2 in the extension.
Mathias forcing, Cohen forcing and every poset adding no reals keep omega1-towers.
* *Reflection.* Let b be an omega2-tower in V[G]. For club many d < omega2 of cofinality omega1, b|d is in V[G_d], and every infinite C in V[G_d] fails to be almost contained in some b(x), x < d. So a cofinal omega1-subsequence of b|d is a tower in V[G_d]. b(d) is a pseudointersection of it, a contradiction if the tail keeps towers.
* *Limits.* Cofinality omega1 adds no reals. For cofinality omega let T = (T_x) be a tower and C a name for an infinite set. Take a countable N containing everything, d = N cap omega1. If q_n is N-generic for P_{w_n}, then T is a tower in N[G_n], so no infinite set of N[G_n] is almost contained in T_d. Interpret C in N[G_n] by a decreasing sequence of conditions below the current one:
  it has a member k > n outside T_d, and some condition of N forces k in C. The usual fusion gives q forcing C \ T_d infinite. As the ordinal d and C were arbitrary, T stays a tower.
* *No new reals:* clear. *Cohen:* if p forces C almost contained in all T_x, then one p' and one m force C \ m in T_x for uncountably many x. The set of k > m which some condition below p' forces into C is an infinite pseudointersection.
* *Mathias.* Factor as P(omega)/fin followed by the Mathias-Prikry forcing of the generic Ramsey ultrafilter U. The first adds no reals. Suppose (s,B) forces C almost contained in every T_x. For uncountably many x the same s', m and some B_x in U force C \ m in T_x. Let c_k be the k-th element of C \ m. If every c_k is decided at s' by pure extension, C \ m is a set of the ground model, contained in uncountably many T_x: contradiction.
  Otherwise, by the usual rank on nodes and k, for each such x there is a node t_x extending s' by members of B_x such that c_k is not decided at t_x but is decided at t_x^n for U-many n, with value f(n). One node t serves uncountably many x. f is not constant on a set in U, so it is one-to-one on some set in U. For n in B_x we get f(n) in T_x, so f^{-1}(T_x) is in U for uncountably many x, hence for all x.
  This is excluded by genericity: given B, f one-to-one on B, some T_x does not almost contain f[B], so B' = {n in B : f(n) not in T_x} is infinite and forces f^{-1}(T_x) not in U. QED

I found no published statement of 5.3 for the Mathias model; a search result mentions a theorem of Baumgartner that Mathias forcing preserves towers (not read). Since the papers in 5.2 call the question open, 5.3 deserves an independent check. **Not T in cell 2B does not depend on it for plain Mathias over CH (Dow's lemma), but does for plain S and for cell 1.**

**5.4 The realising models.** A further step is used in Lean, so the hypothesis must be checked after it.
* *Cell 2B, plain T* (`realised_mathias`): the Mathias extension, then forcing with one Souslin tree S. S adds no reals, so the matrix stays one, still shattering. If S added a cofinal branch, one of its aleph1 nodes would force aleph2 of its members, and these define a cofinal branch before. So **T fails**. (It also fails in the plain Mathias model over L, which is in the same row.)
* *Cell 2B, plain S* (`realised_mathias_noTree`): Mathias forcing alternating with R, over 2^aleph1 > aleph2, then the collapse of 2^aleph1 to aleph2. R adds no reals, so 5.3 applies before the collapse. The collapse adds no omega1-sequences. It could add an omega2-*tower*, but it adds no cofinal branch to a given matrix with levels of size c: otherwise build conditions p_f, f in 2^{omega1},
  such that different f force different members of the branch at some level. aleph3 many f are decided by the same level, which has at most aleph2 members. So the matrix has no cofinal branch afterwards, and **T fails**.
* *Cell 1, plain S.* The collapse of the library's power S model (`realised_mathias_cohen_noTree_power`: Mathias, Cohen, R; c = aleph2) is a model of cell 1 plain S (`realised_withoutTree_of_power`). If h = aleph1 there, T fails by 2.2; if h = aleph2, by 5.3 and the collapse argument. So **not T**, while the coherent tree model has T (2.3). Both values are realised.
* *Cell 1, plain T.* T is realised (2.3). Not T: a *lead* by the Mathias-Cohen iteration without R over diamond, which keeps ground Souslin trees; this combination without R is not a named theorem of the library. For the collapse of 7b I do not know the value.
* *Why cell 1 differs from 2B.* 2.3 starts from t = c, where every matrix has cofinal branches. No model of cell 2B arises in that way, since t = c implies cov(M) = c. T in cell 2B plain is not realised.
* The Q rows of 1 and 2B stay open for T. The creature-tower model of 2B contains a tower of length omega2 of generic sets, so the absence of towers is not available there, though a matrix without cofinal branches may exist.

## 6. Corrected table and rows

Changes in the table of section 1: **B `-` in 2, 3, 5b, 9, 9a-9e, A, A1; I `-` in 10.** Add model 8a: T +, A ?, B ?, J +, V -, I ?.

| | decided | both realised | one realised | unknown |
|---|---|---|---|---|
| T | 86 | MA(aleph1); cell 1 plain S | + in cell 1 plain T and the two t > aleph1 rows; - in cell 2B plain T and S | 8: cell 1 Q (2), cell 2 plain and Q (4), cell 2B Q (2) |
| A | none | none | as in the manuscript (23) | 78 |
| B | none | none | - in CH with tree, and in cells 6 and 9 (power and plain, T and S), 7, 8 and 11P (power T and plain T): 15 rows; + in MA(aleph1) | 85 |
| J | 66 | MA(aleph1) | - in t > aleph1 with tree | 33 |
| V | 34 | none | 6 | 61 |
| I | 68 | none | - in MA(aleph1) | 32: cells 1, 2, 2B, 3, 4 (30) and the two other rows with t > aleph1 |

Leads to add: B in the CH row of Dow-Eisworth; not B in cell 5; not I in the other rows with s > aleph1 (section 4); not T in cell 1 plain T.
New rules: LS => ~A, ~B. I => s = c or s >= aleph_omega. h = c = aleph2 = 2^aleph1 with a shattering matrix without cofinal branches => ~T.

Section 13 should then say: values in particular models; rows with published models; preservation questions (V in random, Laver and FS-random models, J in the Q rows); and construction questions only for **B in the Sacks, Miller and Laver models and for t > aleph1, I for s = c, A in 6b and 7a**.
For V in random models I tried to choose M0 by the probabilities P(n in A). Every member of L(x) in W must have divergent sums of all powers of these probabilities, but this allows them to tend to 0, so it does not give q(M) > 0. I agree that the value is open.

## 7. What needs a further check
Sections 3 (f), 3 (LS in models 3, A and A1) and 5.3 are my own arguments and have not been refereed. Not read: Dow 1989 (tree pi-bases), Dordal, Judah-Shelah, the square/ADS theorem. The Lean files were read, not run.

Papers read for this report: Dow, [Compact C-closed spaces need not be sequential](https://webpages.charlotte.edu/adow/Cclosed.pdf) (section 2 with proofs), [Set-theoretic update on topology](https://webpages.charlotte.edu/adow/dow.pdf) (section 4),
[Efimov spaces and the splitting number](https://webpages.charlotte.edu/adow/efimov.pdf) (introduction, Proposition 1), [Laver forcing and converging sequences](https://webpages.charlotte.edu/adow/LaverEfimov.pdf) (introduction); Moore-Hrusak-Dzamonja, [arXiv math/0608641](https://arxiv.org/abs/math/0608641) (5.2);
Tall, [arXiv 1104.3471](https://arxiv.org/abs/1104.3471) (statement of 7.2: PFA(S)[S] gives B); Fischer-Koelbing-Wohofsky, [distributivity spectrum](https://www.logic.univie.ac.at/~vfischer/distributivity07.pdf) (section 3.3).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
