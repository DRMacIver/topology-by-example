# Mp in the rows with one observed value (round 10, step 2)

Started 03:54:46 UTC (`date`), 23 December 2026. Written to the coordinator's question: 57 rows have only one value of Mp; which value is it, and can the other be obtained with c > aleph2?

## 1. The 57 rows (computed 03:55-03:58)

- *Method.* A script in my scratch directory imports `tools/universe_rows.py` at the default level `paper` and repeats the computation of `undecided` for Mp. The result is forced in 26 rows, both values in 10, one value in 57, neither in 8, matching the coordinator's count.
- **In all 57 rows the one observed value is Mp false.** Every row has Me (d > aleph1), BN false (no CH) and Pa false.
- For each row I asked the clause set two questions: is Mp consistent with the row plus C2, and with the row plus not C2?
  - Mp with not C2 is allowed in all 57.
  - Mp with C2 is excluded in 49 rows (group B) and allowed in 8 (group A: rows 1, 2, 18, 19, 20, 21, 46, 47).
- *Observed models.* In 55 rows every observed model with a value for Mp has C2. In rows 47 and 53 the only observed models are random-real models with power extensions and not C2 (`realised_random_keeping_power`, `realised_random_martin_power`).
- *The split is exact.* Every B row has Hu or R (b > aleph1 or cov(M) > aleph1), and every A row has neither. I checked this by reading the table below.

| # | row | group |
|---|---|---|
| 1 | ~BN ~X ~D ~C ~Hu Me ~R M ~E ~Z ~Co ~O ~Pa | A |
| 2 | ~BN ~X ~D ~C ~Hu Me ~R M ~E ~Z ~Co O ~Pa | A |
| 3 | ~BN ~X ~D ~C ~Hu Me R M ~E ~Z ~Co ~O ~Pa | B |
| 4 | ~BN ~X ~D ~C ~Hu Me R M ~E ~Z ~Co O ~Pa | B |
| 5 | ~BN ~X ~D ~C ~Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 6 | ~BN ~X ~D ~C ~Hu Me R M E ~Z ~Co O ~Pa | B |
| 7 | ~BN ~X ~D ~C Hu Me ~R M ~E Z ~Co ~O ~Pa | B |
| 8 | ~BN ~X ~D ~C Hu Me ~R M ~E Z ~Co O ~Pa | B |
| 9 | ~BN ~X ~D ~C Hu Me ~R M E Z ~Co ~O ~Pa | B |
| 10 | ~BN ~X ~D ~C Hu Me ~R M E Z ~Co O ~Pa | B |
| 11 | ~BN ~X ~D ~C Hu Me R M ~E ~Z ~Co ~O ~Pa | B |
| 12 | ~BN ~X ~D ~C Hu Me R M ~E ~Z ~Co O ~Pa | B |
| 13 | ~BN ~X ~D ~C Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 14 | ~BN ~X ~D ~C Hu Me R M E ~Z ~Co O ~Pa | B |
| 15 | ~BN ~X ~D C Hu Me R M ~E ~Z ~Co ~O ~Pa | B |
| 16 | ~BN ~X ~D C Hu Me R M ~E ~Z ~Co O ~Pa | B |
| 17 | ~BN ~X ~D C Hu Me R M ~E ~Z Co O ~Pa | B |
| 18 | ~BN ~X D ~C ~Hu Me ~R M ~E ~Z ~Co ~O ~Pa | A |
| 19 | ~BN ~X D ~C ~Hu Me ~R M ~E ~Z ~Co O ~Pa | A |
| 20 | ~BN ~X D ~C ~Hu Me ~R M E ~Z ~Co ~O ~Pa | A |
| 21 | ~BN ~X D ~C ~Hu Me ~R M E ~Z ~Co O ~Pa | A |
| 22 | ~BN ~X D ~C ~Hu Me R ~M ~E ~Z ~Co ~O ~Pa | B |
| 23 | ~BN ~X D ~C ~Hu Me R ~M ~E ~Z ~Co O ~Pa | B |
| 24 | ~BN ~X D ~C ~Hu Me R ~M E ~Z ~Co ~O ~Pa | B |
| 25 | ~BN ~X D ~C ~Hu Me R ~M E ~Z ~Co O ~Pa | B |
| 26 | ~BN ~X D ~C ~Hu Me R M ~E ~Z ~Co ~O ~Pa | B |
| 27 | ~BN ~X D ~C ~Hu Me R M ~E ~Z ~Co O ~Pa | B |
| 28 | ~BN ~X D ~C ~Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 29 | ~BN ~X D ~C ~Hu Me R M E ~Z ~Co O ~Pa | B |
| 30 | ~BN ~X D ~C Hu Me ~R M ~E Z ~Co ~O ~Pa | B |
| 31 | ~BN ~X D ~C Hu Me ~R M ~E Z ~Co O ~Pa | B |
| 32 | ~BN ~X D ~C Hu Me ~R M E ~Z ~Co ~O ~Pa | B |
| 33 | ~BN ~X D ~C Hu Me ~R M E ~Z ~Co O ~Pa | B |
| 34 | ~BN ~X D ~C Hu Me ~R M E Z ~Co ~O ~Pa | B |
| 35 | ~BN ~X D ~C Hu Me ~R M E Z ~Co O ~Pa | B |
| 36 | ~BN ~X D ~C Hu Me R M ~E ~Z ~Co ~O ~Pa | B |
| 37 | ~BN ~X D ~C Hu Me R M ~E ~Z ~Co O ~Pa | B |
| 38 | ~BN ~X D ~C Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 39 | ~BN ~X D ~C Hu Me R M E ~Z ~Co O ~Pa | B |
| 40 | ~BN X ~D ~C ~Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 41 | ~BN X ~D ~C ~Hu Me R M E ~Z ~Co O ~Pa | B |
| 42 | ~BN X ~D ~C Hu Me ~R M E Z ~Co ~O ~Pa | B |
| 43 | ~BN X ~D ~C Hu Me ~R M E Z ~Co O ~Pa | B |
| 44 | ~BN X ~D ~C Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 45 | ~BN X ~D ~C Hu Me R M E ~Z ~Co O ~Pa | B |
| 46 | ~BN X D ~C ~Hu Me ~R M E ~Z ~Co ~O ~Pa | A |
| 47 | ~BN X D ~C ~Hu Me ~R M E ~Z ~Co O ~Pa | A |
| 48 | ~BN X D ~C ~Hu Me R ~M E ~Z ~Co ~O ~Pa | B |
| 49 | ~BN X D ~C ~Hu Me R ~M E ~Z ~Co O ~Pa | B |
| 50 | ~BN X D ~C ~Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 51 | ~BN X D ~C ~Hu Me R M E ~Z ~Co O ~Pa | B |
| 52 | ~BN X D ~C Hu Me ~R M E ~Z ~Co ~O ~Pa | B |
| 53 | ~BN X D ~C Hu Me ~R M E ~Z ~Co O ~Pa | B |
| 54 | ~BN X D ~C Hu Me ~R M E Z ~Co ~O ~Pa | B |
| 55 | ~BN X D ~C Hu Me ~R M E Z ~Co O ~Pa | B |
| 56 | ~BN X D ~C Hu Me R M E ~Z ~Co ~O ~Pa | B |
| 57 | ~BN X D ~C Hu Me R M E ~Z ~Co O ~Pa | B |

## 2. Rules referring to C2 (notes/forcing/universe-theorems.yaml, read 03:58)

- Rules giving not Mp from C2: line 16 (`~bounding-number-aleph-one, continuum-aleph-two => ~Mp`) and line 17 (the same for cov(M)). Line 227 (`C2, Mp => MR`) is used in Mp's closure.
- The other rules with C2: lines 56, 100, 105, 106, 158, 160, 163, 182, 191 (`MG, MR => C2`), 193, 213, 223, 235, 238, 239, 248, 249. None of these concludes anything about Mp directly.
- Group B is excluded at c = aleph2 by lines 16 and 17 alone. The ZFC reason (menger-alpha.md sec. 3, 5): Mp implies b < d and cov(M) < d, so Hu or R gives d >= aleph3 > c.
- Rows 47 and 53 have not Mp in their random models without C2: cov(N) = c >= d and r >= cov(N), so d <= r, which gives not Mp (menger-alpha.md sec. 3).

## 3. Can the other value, Mp true, be obtained with c = aleph3? (03:58:30 on)

### Necessary conditions (PROVED HERE from menger-alpha.md sec. 3 and 5)

- Mp implies d <= c, r = u < d and cov(M) <= r.
- The inequality cov(M) <= r is standard (PUBLISHED, not re-read in this round).
- So any model with cov(M) = c has not Mp.

### The tools named by the coordinator

- **Finite-support iterations of length kappa, cf(kappa) = c = aleph3.** Every family of fewer than kappa meagre Borel codes appears at an earlier stage, and a Cohen real added at a later limit of cofinality omega avoids them. So cov(M) >= cf(kappa) in general, here cov(M) >= aleph3 = c, and **not Mp** (PROVED HERE, standard).
- **`exists_ctm_martinAxiom_smallSplitting`** (SmallSplitting/Model.lean; I read the docstring and theorem list). The model is a finite-support MA iteration with c > aleph_omega, followed by a collapse of c to omega3 that adds no omega2-sequences.
  - The iteration has length aleph_(omega+1) (docstring of SmallSplitting/LargeIteration.lean, read), so by the first bullet cov(M) >= aleph_(omega+1) > aleph2 before the collapse. (I do not claim the model satisfies MA(countable); its docstring states MA(aleph1).) The reals are unchanged, and every aleph2-family of meagre sets lies in the ground model, so cov(M) = aleph3 = c after the collapse.
  - Hence **not Mp** (PROVED HERE, one reader). The same holds for any model with MA(countable), or with t = c (LEAN, `TC_imp_not_Mp`).
- **`exists_powerExtension`** (RestrictedMartin/PowerExtension.lean, statement read). The extension `OmegaCovers` the original model, so it has the same reals, and it makes 2^aleph1 > c.
  - Mp is a statement about subsets of the real line and their Menger property, and those are decided by the reals (GUESS that `OmegaCovers` means the same reals and the same countable sets of reals; I read only the statement).
  - So Mp keeps its value, and c keeps its value too. This tool does not leave c = aleph2.
- **RestrictedMartin iterations.** These are finite-support ccc iterations. If their length has cofinality c, the first bullet gives not Mp.

So **no row of the 57 gets Mp true from these tools.** Each model they give has cov(M) = c, or the reals of a model with c = aleph2.

### What a realisation would need

- *Group B* (Hu or R): c >= d >= aleph3 and aleph2 <= max(b, cov(M)) <= r = u < d.
  - [WITHDRAWN 04:01: the lead given here, a finite-support Canjar iteration of length omega2 over aleph3 Cohen reals, was already excluded. menger-alpha-2.md Theorem C [2R]: finite-support ccc iterations of length of uncountable cofinality never force Mp, because add(Menger) <= cf(length).]
  - [CORRECTED 04:01] That u < g implies Mp is NOT published as far as I know. It is a question (arXiv 1903.03170, Problem 4.3), as our own menger-alpha-2.md says. What is published is Mp in the Miller model. Since g <= b^+ (Shelah), a route through u < g needs u = aleph2 < g = aleph3 = c. I know no model of that. All the u < g models I know have u = aleph1. This last statement is not checked.
- *Group A* (b = cov(M) = aleph1, non(M) > aleph1): c = aleph2 is not excluded by the rules. Mp with C2 forces MR (line 227), so the Miller-type models (`menger_product_of_miller`) are the candidates.
  - Those need non(M) > aleph1 while cov(N) = aleph1. cov(N) = aleph1 is forced because r >= cov(N) and r < d = aleph2.
  - [CORRECTED 04:04] MR + MG + MB is consistent with non(M) > aleph1: `exists_filterMiller_tree_principles` and `exists_filterMiller_noTree_principles` (cell 4, universe-theorems.yaml lines 562 on; entries read, declarations not reread). I wrote here that this was undecided, which was an oversight. See section 6 for what is left of group A.

## 4. Group B: is Mp with b > aleph1 or cov(M) > aleph1 possible? (round 11, from 04:00:57)

Notation: b(U) is the cofinality of the ultrapower of omega by U; add is add(Menger). Of the 49 rows, 31 have Hu (b > aleph1) and 18 have R without Hu (rows 3-6, 22-29, 40, 41, 48-51).

### 4.1 What Mp gives in ZFC (collected)

- r = u < d = add, d regular; b, cov(M), cov(N) <= u (menger-alpha-2.md section 1, menger-alpha-3.md 3.1).
- NCF, or some ultrafilter with b(U) < d (menger-alpha-3.md Corollary 11). NCF is equivalent to "u < b(U) for every U" (arXiv 2503.18615, section 6, read; cited there to Banakh-Blass).
- b, g <= add <= cf(d) (arXiv math/0510680, read in full), and b, g <= b(U) for every U (arXiv math/9611210, read in full).

### 4.2 Theorem R (PROVED HERE, one reader, from the cited facts)

*Assume Mp. Then u < g, or add > max{b, g}.*

Proof. Mp gives add = d and b <= u < d. If add = max{b, g}, then g = d > u. QED

Consequences.
- **If u < g**, then b = u (g <= b^+, Shelah) and g = d = c (Blass). In a group B row u >= max(b, cov(M)) >= aleph2, so c >= aleph3. Also u < g implies the Filter Dichotomy (Blass-Laflamme, PUBLISHED, not read).
  So such a model answers "Is the Filter Dichotomy consistent with c >= aleph3?" (TBE-OP-1665, from Blass's Handbook chapter) with yes. It also answers negatively Todorcevic's question whether u < g implies c = aleph2.
- **If add > max{b, g}**, the model answers "Is add(Menger) = max{b, g}?" (TBE-OP-0575, Tsaban's survey, Problem 6.12) with no.
- In the 18 rows with R and not Hu the first case is impossible (u = b = aleph1 < cov(M) <= u), so a model there must have add > max{b, g}.
- **So a model of Mp in any of the 49 rows settles TBE-OP-1665 or TBE-OP-0575.** Conversely, a proof that add = max{b, g} would refute Mp in the 18 rows. Together with a positive answer to Todorcevic's question it would refute it in all 49.
- This is a reduction for the realising side only. A refutation of Mp in the rows could be easier than those problems: I know no implication from "Mp fails in group B" to an answer to either.

### 4.3 Refuting side: attempts

- **Attempt 1: exclude ultrafilters with b(U) < d.**
  *Lemma N* (PROVED HERE). If U is contained in a Menger set V of infinite sets, then add <= b(U).
  Proof. For f let C_f = {(a, v) : a in P(omega), v in V, a meets (n, f(n)] for almost all n in v}. It is F_sigma in P(omega) x V, which is Menger as P(omega) is compact, so its projection K_f is Menger. Each a in K_f is infinite, since v is.
  Let the f_i, i < b(U), be cofinal modulo U. For infinite a the function n -> min(a minus (n+1)) is below some f_i on a set v in U, and v is in V, so a is in K_(f_i). So the b(U) Menger sets K_(f_i) cover the set of all infinite sets, which is not Menger. QED
  So under Mp, an ultrafilter with b(U) < d lies in no Menger set of infinite sets. This strengthens the case "U Menger" of menger-alpha-3.md 3.3 (3).
  *Stops at:* finding V. For an ultrafilter W with a base of size u < d, all sets V_f = {a : a meets (n, f(n)] for W-almost all n} are Menger (each is a union of u compact sets). But U lies in some V_f iff U and W are nearly coherent, and they are not when b(U) < d = b(W).
- **Attempt 2: a finer version of Theorem 10 (menger-alpha-3.md) without ultrafilters.** Its proof needs only sets a_alpha (alpha < d) whose changes dominate, such that for every b all but fewer than d of the a_alpha and of their complements have infinitely many gaps [n, b(n)].
  At a stage one has a directed set E of fewer than d functions and an interval partition z not dominated by E. Let I_b be the set of i such that the i-th interval of z contains some [n, b(n)]. One needs c with c and its complement both meeting every I_b infinitely often.
  This fails exactly when {I_b : b in E} generates an ultrafilter. If u < d, it does fail for suitable E: for B in a base let b_B(n) be the next element of B after n; an interval containing [n, b_B(n)] meets B; so if B lies in the union of the intervals with index in c, then I_(b_B) is inside c. If d <= r, it never fails.
  *Conclusion* (PROVED HERE): this method refutes Mp only when u >= d, which is the known theorem. It cannot reach group B.
- **Attempt 3: Mp implies g = d, through semifilters.** Suppose fewer than d groupwise dense families have empty intersection. As add = d, one of their complements, a semifilter F, lies in no Menger set of infinite sets. So by the sets V_f above, for every f there is a_f in F with gaps [n, f(n)] at W-almost all n, and {a_f} with the finite sets is Menger.
  To refute Mp one needs a second Menger set whose product with this one maps onto a dominating set. The natural candidate, the sets meeting every member of F, gives infinite intersections with the a_f, but the finite sets, which are needed to make {a_f} Menger, spoil the map.
  *Stops at:* the G_delta condition "a meets k infinitely often" is not closed, so nothing passes to the product.
- **Attempt 4: use b > aleph1 or cov(M) > aleph1 directly.** Under R without Hu, I tried to build an ultrafilter with b(U) = b = aleph1 by making an unbounded aleph1-sequence cofinal, using Cohen reals over small models. *Stops at:* there are at least d steps and only cov(M) <= u < d of them can be met generically. Under Hu no use of b > aleph1 was found beyond u >= b.

### 4.4 Realising side: attempts

- **Attempt 1: Blass-Shelah models with arbitrary regular u < d.** Mp fails there: add = u < d (arXiv 1903.03170, Theorem 2.16, Lemma 2.17 and Remark 2.18, reread). As recorded in menger-alpha-3.md 3.3 (3), some b(U) < d there, so NCF fails too (not reproved).
- **Attempt 2: any model whose reals are an increasing union of length u of models with unbounded reals over each.** Excluded by menger-alpha-2.md, Lemma B [2R]. It covers finite supports, matrix iterations, and short iterations over Cohen reals.
- **Attempt 3: countable supports.** At most c = aleph2, so excluded.
- **Attempt 4: literature for u < g, FD or NCF with c >= aleph3** (four searches, 04:01-04:02, and one on add(Menger)). I found no model. Moore's survey lists the u < g question as open, and our catalogue records 1665 and 0575 as open. A page of our own site turned up for TBE-OP-0942; its award is for the consistency under CH only and gives nothing here.
- *Stops at:* by Theorem R any success answers 1665 or 0575.
- MR + MG + MB for c = aleph3: MR and MG would be read as u < g, and MB as a statement about u functions. I have not checked that the proof of `menger_product_of_miller` goes through with u in place of aleph1.

## 5. Log for group B

I read `date` at 04:00:57, 04:01:15, 04:01:33, 04:02:18, 04:03:52, 04:04:55 and once before writing this section (04:06:53). I did not call `date` between the attempts of 4.3, so there is no time per attempt, contrary to the instruction. Searches and reading: 04:00:57-04:04:55, both sides together. Attempts and Theorem R: 04:04:55-04:06:53. **Both sides are far below 30 minutes.** Nothing here has a second reader.

## 6. Group A (b = cov(M) = aleph1, non(M) > aleph1)

- The question whether MR + MG + MB is consistent with non(M) > aleph1 is settled by the library: yes, in cell 4 without a Q-set (both values of Mp are seen there).
- The 8 rows left are cell 4 with a Q-set (rows 1, 2) and cell 9 (rows 18-21, 46, 47). With c = aleph2, Mp needs u = aleph1 in all of them, so in cell 9 a model of u = s = aleph1 < non(M) = d = aleph2. The attempts are in menger-alpha-5.md, side (1), and menger-alpha-6.md. No new attempt was made this round.

## 7. Group B again (round 12)

add = add(Menger); W is an ultrafilter with a base of size u; "x <=_W f" means that x(n) <= f(n) for W-almost all n. Known results used: Mp gives u < d = add (4.1); d = b(W) when u < d (since d <= u b(W) and b(W) <= d). One reader for all proofs.

### 7.1 Theorem A (PROVED HERE): the Menger sets when u < add

*Let u < add. (1) Every Menger set Z inside omega^omega is <=_W-bounded. (2) A set X of reals is Menger iff for each G_delta set G containing X there are u compact sets inside G which cover X. (3) add = d = b(W); so d is regular.*

*Proof.* (1) For B in the base let B^ be the compact set of all sets containing B. B^ x Z is Menger. So the union of the B^ x Z, which is W x Z, is Menger. Map (b, z) to the function n -> max{z(i) : i <= min(b minus n)}. This is continuous on W x Z, so some f, increasing, is not dominated by any value. If z is not <=_W f, let b = {n : z(n) > f(n)}, in W. Then the value at (b, z) is at n at least f(min(b minus n)) >= f(n). Contradiction. (Take f so that no value is >= f everywhere; finite changes make no difference.)
(2) Let X be Menger. G is a closed set in some product K x omega^omega, K compact, up to homeomorphism; let Z be the image of X in omega^omega under x -> the running maxima of the second coordinate. By (1) Z <=_W f. For B in the base the increasing z with z <= f on B are bounded everywhere by f(min(B minus n)), so they lie in a compact set, and its preimage in G is compact.
Conversely, let X be covered in this way for each G, and Phi : X -> omega^omega continuous. Phi extends to a G_delta set G. The image of the union of u compact subsets of G is bounded by u functions, so it is not dominating, as u < d.
(3) Let X be a union of kappa < d Menger sets X_i, Phi as before. Phi[X_i] <=_W f_i by (1). As b(W) = d > kappa, some f bounds all f_i modulo W. So Phi[X] <=_W f, and f + 1 is not dominated by a member of Phi[X]. QED

(2) is known under the stronger hypothesis u < g (arXiv 1303.3597, Theorem 4.4, read in an earlier round). I found no source with u < add; two searches (04:21).
*Consequence.* Under Mp all Menger subsets of [omega]^omega lie in the sets V_f of 4.3 (W fixed), one for each f. So an ultrafilter lies in a Menger set of infinite sets iff it is nearly coherent to W. This closes the gap of Attempt 1 in 4.3 in the negative: **the set V sought there never exists under Mp.** So Lemma N can give no refutation.

### 7.2 Theorem B (PROVED HERE): concentrated sets are productively Menger when u < add

*Let u < add. Let X be d-concentrated on a countable subset Q, and Y Menger. Then X x Y is Menger.*

*Proof.* Replacing X, Y (inside [0, 1], say) by their preimages under the binary expansion map 2^omega -> [0, 1], which is perfect with fibres of at most two points, let both be zero-dimensional; the preimage of X is again d-concentrated on a countable set, and that of Y is Menger. By Theorem A add = d, regular. Let Phi : X x Y -> omega^omega be continuous with increasing values; I show that Phi is not dominating. List Q as q_0, q_1, ..., each member infinitely often.
(a) Phi(q_i, .)[Y] is Menger; by Theorem A (1) and countability there is f with {n : Phi(q_i, y)(n) <= f(n)} in W for all i, y.
(b) Y is Lindelof and zero-dimensional, so there are continuous r_i : Y -> omega^omega with r_i(y) increasing and: if x in X has distance less than 1/r_i(y)(n) from q_i, then Phi(x, y) and Phi(q_i, y) agree up to n. Let rho_i be increasing with r_i(y) <=_W rho_i for all y.
(c) Let t(y)(j) be the least n >= j such that for each i <= j some n_i in [j, n] satisfies Phi(q_i, y)(n_i) <= f(n_i) and r_i(y)(n_i) <= rho_i(n_i). It exists by (a), (b), and t is continuous. Let g be increasing with t(y) <=_W g for all y.
(d) For B in the base let e_B(i) = min(B minus i), and let U(B, k) be the union over i >= k of the balls around q_i of radius 1/rho_i(g(e_B(i))). It is open and contains Q. So all points of X outside a set Z with fewer than d elements lie in all the sets U(B, k) (u < d, d regular).
Let x be in X minus Z and y in Y. Choose B in the base inside {j : t(y)(j) <= g(j)}. For infinitely many i, x is in the i-th ball for B. Let j = e_B(i) >= i. There is n_i in [j, g(j)] as in (c), and r_i(y)(n_i) <= rho_i(n_i) <= rho_i(g(j)). So Phi(x, y)(n_i) = Phi(q_i, y)(n_i) <= f(n_i). As n_i >= i, this happens at infinitely many n. So f + 1 is dominated by no Phi(x, y) with x outside Z.
Z x Y is a union of fewer than d = add Menger sets, so Phi[Z x Y] is not dominating. The union of two sets of increasing functions which are not dominating is not dominating. QED

*Consequence.* **In every row, a refutation of Mp has only two forms: u >= add, or a pair of Menger sets neither of which is d-concentrated on a countable set.** The usual Menger sets which exist in ZFC are of the excluded kind. menger-alpha.md 3.8-3.9 had this under u < g only. In Theorem 10 of menger-alpha-3.md the sets are {a_alpha} with Fin, d-concentrated on Fin; so its two ultrafilters, both of cofinality d and not nearly coherent, do not exist when u < add.

### 7.3 Attempts of this round

* **Refuting 5: a Menger ultrafilter of cofinality < d.** Between 04:16:45 and 04:20:21. Two ultrafilters which are not nearly coherent have a non-Menger product: take sets a, b in them whose points are f-far apart; the function n -> max(min(a minus n), min(b minus n)) is then at least f. So under Mp all Menger ultrafilters are nearly coherent to W and have cofinality d. *Stops:* no such ultrafilter exists, by 7.1.
* **Refuting 6: d-concentrated sets built from U and U', neither nearly coherent to W.** Same interval. One gets a_alpha in U and b_alpha in U', f_alpha-far, both escaping any fewer than d functions. *Stops:* the product with Fin; and in general by Theorem B.
* **Refuting 7: add <= b^+.** 04:22:01-04:23:18, with the reading of Shelah's proof of g <= b^+ (arXiv math/0612353, read in full). If "u < add implies add <= b^+" holds, then Mp gives u = b and d = b^+, and **Mp fails in all 18 rows with cov(M) > aleph1 = b**, as u >= cov(M).
  Shelah's proof takes b^+ groupwise dense families, each inside a family of sets sparse along a fixed base tree. For the Menger ideal one would need b^+ Menger sets with a union which is not Menger, or one Menger set which is not <=_W-bounded. By 7.1 the Menger subsets of [omega]^omega are the subsets of the V_f which have the covering property (2), and the V_f, f in a dominating family, form a chain modulo W of cofinality d. So no short covering can be found inside u < add; one must build in ZFC, from b^+ < d, a Menger set which is not <=_W-bounded.
  *Stops:* I know no ZFC construction of a Menger set which is not concentrated in the sense of 7.2 or sigma-compact.
* **Proving Mp from u < add** (it would make Mp equivalent to u < add). Same interval as Refuting 5. By 7.1 it is enough to cover X x Y by fewer than d compact rectangles inside a given G_delta set. For a fixed y there are u compact sets for X. *Stops:* the index in the base of W depends on the pair (point of X, y). For a countable Q one takes maxima over i <= j in step (c); for u many compact sets this has no counterpart. Under u < g this is Problem 4.3 of arXiv 1903.03170.
* **Realising 5: iterations again, with 7.1 as the test.** Same interval as Refuting 7. A model needs an ultrafilter with a base of size u >= aleph2 and every Menger set <=_W-bounded. In iterations with finite supports W is built along a chain of length cofinal in u, and the ground model reals of each stage form a Menger set (menger-alpha-2.md, Lemma B); the union of these u sets is everything, so add <= u. With countable supports c <= aleph2.
  *Stops:* as in 4.4; 7.1 gives a sharper test, but no new kind of iteration.

Targets which would decide rows: (T1) u < add implies add <= b^+ (kills the 18 rows with R and not Hu). (T2) the same with "u < g" as conclusion; then only FD with c >= aleph3 remains.

### 7.4 Time

`date` was read at 04:16:45, 04:20:21, 04:21:36, 04:22:01, 04:22:04 and 04:23:18. Refuting side, reading and searches included: 04:16:45-04:23:18, about 6 minutes, in which the realising attempt is contained; I did not time it apart. With round 11 this is still **below 30 minutes for each side**, so nothing here is a candidate for the list of open problems. No second reader for 7.1 and 7.2.

## 8. Group B, round 13: one long effort (coordinator's list)

Every attempt below has `date` immediately before and after it, written here as soon as the attempt ended.

### 8.1 Excluding side

* **E1. Is Theorem A in the literature? Consistency checks.** 04:26:33-04:28:18.
  Searches: one extended web search; then read arXiv 2602.16046 (Kladz-Duda, Szewczak, Zdomskyy) sections 2-5, arXiv 1401.2283 (Chodounsky, Repovs, Zdomskyy) around Theorem 16, and arXiv 1603.03361 (Szewczak, Tsaban) section 2 in full.
  Found: X is U-Menger iff every cusco image in [omega]^omega is <=_U-bounded (2602.16046 Theorem 2.1, quoting Miller-Tsaban-Zdomskyy). Under NCF, Scheepers spaces are U-Menger for all U (2602.16046 Proposition 5.1, read with its proof). u < d gives b(U) = d for an ultrafilter U with a base of size u (1401.2283, quoting Blass).
  So **Theorem A (1) says exactly: under u < add, Menger = W-Menger.** I found no source with the hypothesis u < add. The covering form (2) is in the literature under u < g (1303.3597, Theorem 4.4) and, for the weaker property U_fin(O, Omega) and with kappa = u, under NCF (1303.3597, Theorem 4.1). Correction at 04:56, see E16: the earlier sentence said "only under u < g".
  *Check against Szewczak-Tsaban Theorem 2.7 (read with its proof).* If X inside [N]^infinity contains a d-unbounded set (d regular), then X x Y is not Menger for some d-concentrated Y. With Theorem B this gives: under u < add no Menger X inside [N]^infinity contains a d-unbounded set.
  Theorem A (2) proves this directly: X is covered by u compact subsets of [N]^infinity, each <=-bounded, so each holds fewer than d points of a d-unbounded set, and u < d = cf(d). The two theorems agree. Note that X u Fin (X d-unbounded) is Menger, while X itself is not: Menger is not kept under removing a countable set, so no contradiction arises.
* **E2. T1 reduced.** 04:28:18-04:29:15 (the date read after writing E1 and E2). Under u < add, add = d = b(W) (Theorem A (3)). So T1 ("u < add implies add <= b^+") says: **u < add implies d <= b^+**. With b^+ < d, a union of b^+ Menger sets is <=_W-bounded, being a union of b^+ < b(W) bounded sets. So T1 cannot be proved by a short union of Menger sets, as in Shelah's g <= b^+. One needs a single Menger subset of omega^omega which is <=_W-unbounded.
  Such a set has size at least d and no d-unbounded subset (E1). Every Hurewicz set is <=_W-bounded. Menger sets of size below d are bounded. d-concentrated sets are concentrated on a countable set, which leaves [N]^infinity. *Stops:* no ZFC source of Menger, W-unbounded subsets of omega^omega.

* **E3. An ultrafilter U with b(U) < d (case (ii) of Corollary 11) against Theorem A.** 04:29:22-04:32:20. Two minutes of this were lost to a shell command of mine that hung.
  Under Mp either NCF holds or some U has b(U) < d. In the second case it is enough to find a U-Menger subset Z of omega^omega which is <=_W-unbounded: U-Menger implies Menger, and Theorem A (1) forbids such a set.
  (a) U-scales Y (KSZ: Y u Fin is U-Menger) have size b(U) < d, and sets of size below d are <=_W-bounded. No use.
  (b) Sets of size d. Take P in U, Q in W disjoint, a W-scale (d_alpha) and x_alpha = h on P, >= d_alpha on Q. Then D = {x_alpha} is d-unbounded and <=_U-bounded, and D u Fin is Menger, being d-concentrated on Fin. But D u Fin is not a subset of omega^omega. By Theorem B it is productively Menger under u < add, and by E1 its trace D on [N]^infinity is not Menger. So nothing follows.
  *Stops:* all U-Menger sets of size >= d that I can build are concentrated on Fin. This is the same obstacle as in E2.
  *Remark on the coordinator's list.* "A set of size cov(M) = d = c" is impossible under Mp, as cov(M) <= u < d. In the 18 rows one only has aleph1 = b < cov(M) <= u < d.

* **E4. Shelah's base tree for the Menger ideal.** E4, E5 and E6 together: 04:32:38-04:33:51 (`date` before E4 and after writing E6; reading of arXiv 2503.18615, Pawlikowski, Szewczak, Zdomskyy, sections 1-2, at 04:33:12). The times first written here for E4-E6 were estimates ahead of the clock and were replaced by these.
  The levels of Shelah's base tree (math/0612353, Lemma 2.1) are almost disjoint families, and his groupwise dense families are built from them. The Menger counterpart would be an almost disjoint family X inside [N]^infinity, of size c, which is Menger and <=_W-unbounded.
  By Theorem A (2) with G = [N]^infinity, an almost disjoint family inside [N]^infinity is Menger iff it is covered by u compact subsets of [N]^infinity. Such a family is a union of u <=-bounded sets, so it is <=_W-bounded.
  *Stops:* the base tree gives nothing beyond E2. Club guessing or PCF: the only regular cardinal at hand is d = b(W) = cf(omega^omega/W). I found no second scale whose comparison with this one could force d = b^+.
* **E5. The 18 rows, b = aleph1 < cov(M): Cohen-type sets and b-scales.** (inside 04:32:38-04:33:51).
  Every set of size below d is Menger, and under Mp cov(M) <= u < d. So a set of size cov(M), Cohen-generic or not, and its products with b-scales (size b < d) are Menger for trivial reasons. Any counterexample needs a factor of size at least d.
  For b-scale sets the published product theorems point the other way. In arXiv 2503.18615 (read: Theorems 2.2, 4.1 and their statements in the introduction), finite powers of kappa-fin-unbounded sets times S1(Gamma_Bor, Gamma_Bor)-sets satisfy S1(Gamma, Omega), in ZFC; with gamma-sets, for kappa <= cov(M). The negative Theorem 5.8 there needs CH, and Theorem 5.1 needs cov(M) = c, which is impossible under Mp.
  *Stops:* no factor of size >= d with a Cohen structure is Menger, unless it is concentrated on a countable set, and then Theorem B applies.
* **E6. Theorem 10 with one ultrafilter of small cofinality.** (inside 04:32:38-04:33:51). Let b(U) = kappa < d (case (ii)), W as before, U and W not nearly coherent. Copy the proof of Theorem 10 (menger-alpha-3.md) with W in the role of U'.
  The functions g_alpha must lie above b_gamma, gamma < alpha, modulo U, which is impossible for alpha >= kappa. Try instead g_alpha above c_(beta(alpha)), with (c_beta) cofinal modulo U and each beta used d times.
  Then for a function b only those alpha with beta(alpha) >= beta are caught, and d many others remain. So A u Fin is not d-concentrated on Fin; it is a union of kappa pieces, none of which is concentrated.
  *Stops:* Theorem 10 needs cofinality d on both sides, and Corollary 11 (ii) cannot be ruled out this way.

* **E7. Ultrafilters as Menger sets; Blass's proof of "u < g implies NCF".** 04:34:15-04:35:40 for the mathematics, together with the start of R1 below (searches and reading 04:35:01-04:35:29).
  (a) Under u < add, W is Menger, as a union of u compact sets B^. By Theorem A (1) it is <=_W-bounded, which also follows from b(W) = d > u directly: a check of A (1), not a gain.
  (b) If U' is not nearly coherent to W, then U' is not Menger (menger-alpha-3.md 3.3 (3), with Theorem A). This again gives nothing against case (ii), since nothing makes U' Menger.
  (c) I wanted to adapt Blass's proof that u < g implies NCF to u < add. Blass's Handbook chapter is not at the address I tried, which returned an HTML page and no PDF. One search found Blass 1990 (Arch. Math. Logic 30) only as a catalogue entry; not read. Not attempted further.

* **E8. "u < add implies g = d" through the complements of groupwise dense families.** 04:38:14-04:39:28.
  Let G_alpha (alpha < kappa < d) be groupwise dense with empty intersection, and C_alpha = [omega]^omega minus G_alpha, which is closed upwards under almost inclusion. Then the union of the C_alpha is [omega]^omega, which is not Menger.
  *If each C_alpha lies in a Menger subset of [omega]^omega,* then under u < add the union is Menger (kappa < d = add), a contradiction. So u < add would give g >= d, hence g = d, and with u < d this is u < g (T2).
  Test case. For an ultrafilter U, G_U = [omega]^omega minus U is groupwise dense: for a partition into intervals, the union of the even-numbered or of the odd-numbered intervals is not in U. Its complement is U. For U = W the complement is Menger under u < add, as a union of u compact sets. For U not nearly coherent to W, U is not Menger (E7 (b)).
  So the hypothesis fails for G_U, and the reduction needs a further idea. Covering [omega]^omega by kappa ultrafilters of character <= u needs kappa u >= c: every infinite set must contain a base member, and an almost disjoint family of size c needs c different members. So these G_U alone never have an intersection that is empty for kappa < d <= c, which makes them harmless test cases.
  *Stops:* I have no description of the complements of general groupwise dense families as subsets of Menger sets. This is exactly where Banakh-Zdomskyy's proof of g <= add runs in the other direction.

* **E9. Non-nearly-coherent ultrafilters are <=_W-unbounded; a test model for T2.** 04:39:28-04:40:49.
  *Lemma U (PROVED HERE).* If an ultrafilter U' is not nearly coherent to W, then U' (as a set of enumerations) is not <=_W-bounded.
  *Proof.* Suppose every a in U' has a(n) <= f(n) for W-almost all n, with f increasing. Take an interval partition with end points i_(k+1) > f(i_k) and, by the failure of near coherence (as in Theorem 10), P in U' and Q in W whose interval numbers differ by at least 2. Let q in Q, in the k-th interval, satisfy P(q) <= f(q); this holds for W-many q, so for some.
  Then P has more than q >= i_k elements below f(q) < i_(k+2). But P meets none of the intervals k-1, k, k+1, so these elements lie below i_(k-1) < i_k. Contradiction. QED
  So in E8 the complements of the groupwise dense families G_U' are <=_W-unbounded exactly when U' fails near coherence with W: **the reduction of E8 can work only under NCF.**
  The plan "(I) u < add implies NCF; (II) NCF and u < add imply g = d" is then the natural route to T2.
  *Test of (II), and of T2 itself.* Read: Mildenberger-Shelah, *The near coherence of filters principle does not imply the filter dichotomy principle* (Trans. AMS 361 (2009)), revised preprint from the author's page, introduction and section 5 headings.
  Their model is a countable-support iteration of length omega2 over CH which keeps one P-point E. So u = aleph1, NCF holds, FD fails, hence u < g fails, so g = aleph1, and d = c = aleph2.
  **If add(Menger) = aleph2 in this model, T2 is false and add > max{b, g} there**, which would answer TBE-OP-0575. If add(Menger) = aleph1, then Mp fails there and the model is no test.
  *Stops:* I did not determine add(Menger) in that model. By Theorem A, add = aleph2 there iff every Menger subset of omega^omega is <=_E-bounded. Their non-meagre filter which is not nearly ultra is the natural candidate for a Menger set which is not, but I have no proof either way.

* **E10. Sets concentrated on a sigma-compact subset of omega^omega.** 04:41:20-04:43:12. Concentration on a countable set leaves [N]^infinity (E2). Concentration on a sigma-compact K inside omega^omega does not, so these are the next candidates for a Menger, <=_W-unbounded subset of omega^omega.
  Take K = the union of the K_m = {x : x <= m everywhere}. For a nondecreasing unbounded t let x_t = t^(-1), that is, x_t(i) = the least m with t(m) > i.
  Then x_t restricted to n lies in K_m restricted to n iff n <= t(m). So for a set T of such functions, X = K u {x_t : t in T} is d-concentrated on K iff T is d-unbounded (the tube lemma for each K_m). Then X is Menger.
  *Lemma K (PROVED HERE; uses only u < d).* For every d-unbounded T as above, X is <=_W-bounded.
  *Proof.* Let D be a dominating family of size d of increasing functions >= id. If X is not bounded, then for each f in D some t_f in T has x_(t_f) >_W f (W is an ultrafilter), that is, t_f(f(n)) <= n for n in some Q_f in W.
  Fewer than d distinct t_f would form a <=_W-bounded set (b(W) = d), and that is impossible since D is dominating. So there are d many distinct t_f.
  As t_f is nondecreasing and f >= id, t_f(m) <= min{n in Q_f : n >= m}. Q_f contains a base member B_f. There are u < d base members and d is regular, so one B serves for d many f, and these t_f lie below m -> min(B minus m) everywhere. This contradicts d-unboundedness. QED
  *Stops:* sigma-compactly concentrated sets of this form are <=_W-bounded in ZFC from u < d alone, so they cannot refute u < add. They are a check of Theorem A (1) in a new family of Menger sets. The general sigma-compact K was not treated.

* **E11. Shelah's proof of g <= b^+ carried over to add(Menger).** 04:46:01-04:47:08. Read: Shelah, *Groupwise density cannot be much bigger than the unbounded number* (dl37), Theorem 2.2 and its proof.
  The proof gives b^+ groupwise dense families A_beta, each downward closed, such that no infinite B is almost contained in a member of every A_beta.
  *Carried over.* Let C_beta = [omega]^omega minus A_beta. Each C_beta is a semifilter (closed under almost supersets), and the union of the C_beta is [omega]^omega. If every C_beta were Menger, then u < add would give add <= b^+. Since add = d by Theorem A (3), this is T1 (and T1 already refutes Mp in the 18 cov(M) > aleph1 = b rows).
  *Test of "C_beta is Menger".* (a) A meagre semifilter lies in a sigma-compact subset of [omega]^omega (the sets meeting all intervals of one partition from some point on), hence in a Menger set.
  (b) Under u < add, Theorem A (1) and Lemma U (E9) show: if C_beta contains an ultrafilter U' that is not nearly coherent to W, then C_beta is not Menger.
  (c) An ultrafilter U' lies in C_beta iff U' misses A_beta. Shelah's sets A^+_(beta,xi) are unions of intervals of arbitrary partitions m_xi, thinned by the almost disjoint tree B of his Lemma 2.1. I see no reason why an ultrafilter missing A_beta should be nearly coherent to W.
  *Stops:* the route needs, for each beta, that every ultrafilter avoiding A_beta is nearly coherent to W. That amounts to NCF again (as in E9), relative to Shelah's families. Not obtained.

* **E12. (I) "u < add implies NCF" by Blass's proof of "u < g implies NCF".** 04:47:09-04:47:47 (thinking from 04:47:09, writing from 04:47:36).
  *Blass's argument, reconstructed (PROVED HERE; I did not read his text).* For an infinite X subset of omega, let Pi_X be the interval partition with end points in X, and for B subset of omega let Pi_X(B) be the union of the Pi_X-intervals meeting B. Fix an ultrafilter U and a base {B_alpha : alpha < u} of W. Let G_alpha be the set of X with Pi_X(B_alpha) in U.
  Then G_alpha is closed under almost subsets: a smaller X gives a coarser partition, and finitely many changes alter only finitely many intervals. G_alpha is also groupwise dense: for any interval partition P, pick infinitely many P-intervals so far apart that a point of B_alpha lies between any two picked ones; their union X has every Pi_X-interval meeting B_alpha, so Pi_X(B_alpha) is cofinite and in U.
  An X in every G_alpha gives a finite-to-one map f (the interval index of Pi_X) with f(B) in f(U) for all B in W. So f(W) is contained in f(U), and both are ultrafilters, so they are equal and U, W are nearly coherent. With u < g such an X exists, which gives NCF.
  *Carried over to add.* Let C_alpha = [omega]^omega minus G_alpha, a semifilter. If U is not nearly coherent to W, the C_alpha (alpha < u) cover [omega]^omega, which is not Menger. So under u < add, **NCF follows if every C_alpha is Menger.**
  *Test of "C_alpha is Menger".* X lies in C_alpha iff the Pi_X-intervals disjoint from B_alpha have union in U, that is, iff X is "dense inside the gaps of B_alpha on a U-large set".
  If B_alpha is in U, then C_alpha is empty. If B_alpha is not in U, then **C_alpha is not <=_W-bounded, hence not Menger under u < add** (Theorem A (1)) (PROVED HERE, 04:47:47-04:48:19; first written with a planned end time, corrected at once).
  *Proof.* Let D be the complement of B_alpha, so D is in U. For A in U with A inside D, the set X = A u (A+1) lies in C_alpha: each interval [a, a+1) = {a} misses B_alpha, and their union A is in U.
  Suppose e_X <= f on a set S in W for all such X. For n in S and k = floor(n/2) we get e_A(k) <= e_X(n) <= F(k) = max(f(2k), f(2k+1)), and the k's form a member of W' = h(W), where h(n) = floor(n/2).
  So {e_A : A in U, A inside D} is <=_(W')-bounded by F, and so is all of U, since e_A <= e_(A n D). But W' is nearly coherent to W, so U is not nearly coherent to W', and Lemma U (E9) with W' in place of W gives a contradiction. QED
  So the C_alpha that are not empty are never Menger: the direct translation fails, and only because of the U-large sparse sets.
  *Stops:* Blass's families have non-Menger complements. A proof of (I) needs families whose complements are W-bounded, for instance by intersecting C_alpha with a W-large constraint. I did not find one.

* **E13. Ultrafilters of small character are nearly coherent to W; groupwise dense families with Menger complements.** 04:48:27-04:49:00.
  *Proposition N (PROVED HERE).* Assume u < add. Then **every ultrafilter U' with character chi(U') < add is nearly coherent to W.** So a failure of NCF needs an ultrafilter of character >= add = d.
  *Proof.* For a base member B of U', the set {X : B almost contained in X} is the union over n of the compact sets {X : B minus n is a subset of X}, which lie in [omega]^omega. So U' is a union of chi(U') many compact sets, hence Menger since chi(U') < add. Its enumerations are therefore <=_W-bounded (Theorem A (1); the map X -> e_X is continuous), and Lemma U (E9) gives near coherence. QED
  *Groupwise dense families with Menger complements (PROVED HERE).* For increasing f let G_f be the set of X such that for every c, |X n [0, f(n))| <= n - c for W-almost all n. (Counting is used instead of the enumeration, so a finite change of X moves the count by a constant and no shift of W is needed; W need not be shift-invariant.)
  G_f is closed under almost subsets, and it is groupwise dense: a sparse enough union of intervals has at most one element below f(n), for all n.
  Its complement is the union, over c and over S in a base of W, of the sets {X : |X n [0, f(n))| >= n - c + 1 for all n in S}. These sets are closed and contain only infinite sets, so they are compact in [omega]^omega. So the complement is a union of u compact sets, and it is Menger under u < add.
  *Stops:* to reach NCF or g = d one needs such families with empty intersection, that is, a family of fewer than d functions f such that no X is W-above all of them. That would contradict b(W) = d, so **families of the form G_f always have nonempty intersection when there are fewer than d of them.** The Menger-complement families I can build are exactly the harmless ones.

* **E14. Where NCF enters, and the literature on NCF with large continuum.** 04:52:31-04:53:32 (search and reading), writing to 04:53:47.
  In every group B row, Mp gives c >= d >= aleph3 (R2). So if (I) "u < add implies NCF" were proved, a group B model of Mp would be a model of NCF with c >= aleph3.
  Read: Moore's survey, section 13. NCF is known from countable-support iterations over CH (Blass-Shelah, and Blass's Miller-model result), all with c = aleph2. Two web searches found no model of NCF with c >= aleph3, and also no source that calls this question open. So I record **no** open-problem status for it.
  The catalogue already has TBE-OP-1665 (the filter dichotomy with c >= aleph3). FD implies NCF, so a solution of TBE-OP-1665 would also give NCF with c >= aleph3.
  *Consequence for strategy.* An excluding proof through (I) does not have to defeat a known model. A realising construction through (I) would be at least as hard as producing NCF with c >= aleph3, which nobody seems to have done.
  *Stops:* (I) itself is not proved (E12 shows why Blass's families do not transfer). No refutation of (I) either: under u < add, Proposition N leaves only ultrafilters of character >= d as possible witnesses against NCF.

* **E15. (I) from Proposition N: shrinking a witness against NCF.** 04:53:47-04:54:21.
  *Aim.* Assume u < add and an ultrafilter U is not nearly coherent to W. Find an ultrafilter U' of character < d that is still not nearly coherent to W; this contradicts Proposition N and proves (I).
  *Attempt.* Near coherence of U and W through an interval partition Pi survives passing to a coarser partition. Fix a family D of interval partitions that is cofinal under coarsening, of size d. For each Pi in D choose P_Pi in U and Q_Pi in W whose Pi-index sets are disjoint.
  Any ultrafilter U' containing all P_Pi (Pi in D) is again not nearly coherent to W. But that is d many sets, and the filter they generate may have no extension of character < d.
  *Variant.* Use b(W) = d to replace "cofinal under coarsening" by "cofinal modulo W", which is a family of the same size d, since W-cofinality is b(W) = d. Fewer than d partitions are never W-cofinal, so the count cannot be lowered this way.
  *Stops:* the witness against near coherence has size d in both versions, exactly at the bound of Proposition N. (I) remains unproved. This is the precise gap: Proposition N covers character < d, and NCF failures can live at character d.

* **E16. Are Theorems A and B in the literature? Rereading Miller-Tsaban-Zdomskyy (arXiv 1303.3597, section 4).** 04:55:05-04:56:48. Read: Theorems 4.1, 4.3, 4.4, 4.7, Corollaries 4.2 and 4.5, Problem 4.8 and the paragraph before it.
  - *Theorem 4.1 (NCF):* X satisfies U_fin(O, Omega) iff X is covered, inside any G_delta of a compactum, by fewer than d compact sets, and then by u of them. *Corollary 4.2 (NCF):* add(U_fin(O, Omega)) = d.
    Their proof extends a centred family to an ultrafilter U and uses NCF to move the bound from U to the ultrafilter V of character u. This is our Theorem A (2), (3), but for the weaker property U_fin(O, Omega) and under NCF rather than u < add.
  - *Theorem 4.4 and Corollary 4.5 (u < g):* the same for Menger, S_fin(O, O), since u < g makes U_fin(O, Omega) equal to Menger.
  - *Theorem 4.3 (NCF):* a d-concentrated space times a U_fin(O, Omega) space is Menger. *Theorem 4.7 (u < g):* every member of the class K_d, which contains the d-concentrated spaces, is productively Menger.
    This is our Theorem B under NCF (with the larger class of factors U_fin(O, Omega)) and under u < g (with the larger class K_d).
  - *Status of Mp in 2013:* they call the consistency of "Menger is closed under finite products" a notorious open problem, and reduce it to Problem 4.8 (is K_d the class of Menger spaces in the superperfect set model?). For sets of reals it was settled later by Zdomskyy in the Miller model (arXiv 1806.10385, read in an earlier round). Whether u < g alone gives Mp is still asked in 1903.03170, Problem 4.3 (menger-alpha-2.md section 1b).
  *Verdict.* Theorems A and B have published analogues under NCF and under u < g, with essentially the same proofs: projection method, and transfer of bounds through an ultrafilter of character u. I found no version with the hypothesis u < add. Our proofs replace NCF by Theorem A (1) (Menger = W-Menger), which we derived from u < add directly.
  Neither hypothesis implies the other as far as I know: u < add implies NCF is (I), open in this note (E12, E15), and NCF implies u < add would need add(Menger) = d under NCF, whereas MTZ give this only for U_fin(O, Omega). So **A and B are variants of MTZ 4.1-4.7 under a different hypothesis**, not new phenomena; I do not claim novelty.

* **E17. T2 ("u < add implies u < g") reduced to a semifilter dichotomy.** 04:57:24-04:58:19.
  *Facts (PROVED HERE).* Let G be closed under almost subsets and C = [omega]^omega minus G, a semifilter. For finite-to-one h let h(C) be the semifilter generated by the images h[X], X in C. Then h(C) is the set of A with h^(-1)(A) in C, since C is upward closed.
  G is groupwise dense iff for every interval partition some infinite union of intervals lies outside C, that is, **iff h(C) is not [omega]^omega for every finite-to-one h.**
  *Lemma D (PROVED HERE).* Assume u < add, so b(W) = d. If fewer than d groupwise dense families G_i all have complements C_i that are <=_W-bounded (as sets of enumerations, or by counting as in E13), then the G_i have a common member. So if all groupwise dense families have bounded complements, then g >= d, hence g = d > u.
  *Proof.* Let f_i bound C_i. Then G_i contains G_(f_i) of E13, since a set outside G_(f_i) is bounded by f_i. Fewer than d functions are <=_W-bounded by one g, and a set X with |X n [0, g(n))| <= n/2 for all n lies in every G_(f_i). QED
  *Reduction.* Under u < add, T2 follows from the **dichotomy (SD_W): every semifilter S is either <=_W-bounded or satisfies h(S) = [omega]^omega for some finite-to-one h.**
  Tests: a meagre semifilter is bounded (it lies in a sigma-compact set). Is an ultrafilter nearly coherent to W bounded? For W itself, yes: W is a union of u compact sets and b(W) = d > u. For U' with h(U') = h(W): yes, see E18, where the GUESS of the first version is proved (the first draft of this paragraph stated it without proof). An ultrafilter not nearly coherent to W violates (SD_W) (Lemma U), so (SD_W) implies NCF.
  Under u < g, the semifilter trichotomy (every semifilter is coherent to the cofinite filter, to an ultrafilter or to [omega]^omega) would imply (SD_W) by these tests (PROVED HERE with E18; for an S coherent to an ultrafilter V', use h(S) = h(V'), NCF and E18 (c) for h(V')). So **u < g implies (SD_W), and (SD_W) implies NCF**, under u < add.
  *Stops:* (SD_W) is a trichotomy-type statement, and u < add gives it only for semifilters of character < d (as in Proposition N). The gap is again at character d.

* **E18. The GUESS of E17: are ultrafilters nearly coherent to W bounded?** 04:58:19-04:58:48.
  Let h be an interval partition {I_k} and V = h(W), an ultrafilter of character <= u. The ultrafilters U' with h(U') = V form the closed fibre over V in the Stone-Cech remainder.
  (a) *Selector type (PROVED HERE).* For a selector s (s(k) in I_k), s(V) = {X : {k : s(k) in X} in V} lies in the fibre. It has the base {s[A] : A in a base of V}, so its character is <= u < add. Hence it is Menger (as in Proposition N) and bounded.
  (b) *Other fibre points.* The fibre corresponds to the ultrafilters on the reduced product of the finite algebras P(I_k) modulo V, which is atomic by Los's theorem. The atoms are the selector types (a), but an atomic algebra also has non-principal ultrafilters, so the fibre contains ultrafilters that are not of selector type. Their character can be as large as c.
  (c) *All fibre points (PROVED HERE, 04:58:48-04:59:23; an end time written in advance was corrected).* Assume u < add. **Every ultrafilter U' nearly coherent to W is <=_W-bounded.**
  *Proof.* Let h(U') = h(W) = V for the interval partition {I_k}. V has character <= u < add, so it is Menger and, as a set of enumerations, <=_W-bounded by some g (Theorem A (1)).
  Let X be in U'. Then h[X] is in V, so e_(h[X])(n) <= g(n) for n in some S in W. For n in S, X meets at least n + 1 of the blocks I_0, ..., I_(g(n)), so e_X(n) <= f(n) := max I_(g(n)). So f bounds U' modulo W. QED
  So under u < add **an ultrafilter is <=_W-bounded iff it is nearly coherent to W** (with Lemma U). The pessimism of (b), written first, was unfounded. (b) is kept only as the description of the fibre.
  *Stops:* the boundedness question is settled. It is still open here whether "bounded" gives "Menger" for ultrafilters of character >= d. (Answered in E21: it does not; Fubini products are bounded but not Menger.)

* **E19. Refuting (I) in ZFC + u < add: building an ultrafilter not nearly coherent to W by induction.** 05:06:43-05:07:28.
  *Aim.* Under u < add, construct an ultrafilter that is not nearly coherent to W. Then NCF fails, and so would (SD_W). This is the excluding direction for T2 only in the sense of mapping the terrain: it would show that the route through (I) is closed.
  *Set-up (PROVED HERE).* Let {h_alpha : alpha < d} be interval partitions, cofinal under coarsening (d is regular under Mp). It is enough to build a filter F, generated by d sets, such that for every alpha some P in F and Q in W have disjoint h_alpha-index sets. Then every ultrafilter extending F is not nearly coherent to W.
  At stage alpha, F_alpha is generated by fewer than d sets. We need some A in V = h_alpha(W) with h_alpha^(-1)(omega minus A) positive for F_alpha.
  *Lemma (PROVED HERE).* No such A exists iff h_alpha(F_alpha) = h_alpha(W). (If every A in V contains a member of h_alpha(F_alpha) modulo finite, then V is contained in the filter h_alpha(F_alpha), and the two are equal since V is ultra.)
  *Attempt.* Avoid h_alpha(F_alpha) = h_alpha(W) at every stage. If F_alpha has character < u, then h_alpha(F_alpha) cannot equal an ultrafilter (its character is >= u), so the first u stages are free.
  From stage u on, F_alpha may have character >= u. Then h_alpha(F_alpha) = h_alpha(W) is possible, and it happens if F_alpha already contains a base of an ultrafilter nearly coherent to W.
  To block this one would need the sets added earlier to make h_alpha(F_alpha) differ from h_alpha(W) for all later alpha at once. But disjointness for h_beta does not survive passage to a coarser h_alpha.
  *Stops:* the induction runs into the case h_alpha(F_alpha) = h_alpha(W) with character between u and d. This is the gap of Proposition N seen from the other side, and neither direction of (I) is settled.

* **E20. Tsaban-Zdomskyy's characterisation (arXiv math/0510680, Theorem 4) run backwards.** 05:07:28-05:08:17 (search for ZFC upper bounds on add(Menger), then reading), writing to 05:08:43.
  *Search.* No ZFC upper bound on add(Menger) better than cf(d) was found. The papers I found (math/0510680; Zdomskyy, CMUC 46 (2005); 1903.03170) give b, g <= add(Menger) <= cf(d) only. So **T1 (add <= b^+ under u < add) has no published proof or refutation** in what I found. I do not call it open.
  *Theorem 4 (read).* X is Menger iff for each continuous image Y of X in omega^omega, G_Y = {a : a^+ is not <=* f for every f in Y} is groupwise dense. Here a^+(n) = min{k in a : k > n}. This is how g <= add(Menger) is proved.
  *Backwards (PROVED HERE).* If every groupwise dense G contains G_Y for some Menger Y, then fewer than add many G_i contain G_(Y_i), and the union Y of the Y_i is Menger. Then G_Y is groupwise dense and lies in every G_i, so g >= add = d under u < add: this is T2.
  For a given G, the best choice is Y = {b^+ : b not in G}, since then G_Y is contained in G (take b = a). So the condition says that the complement of G is Menger, which is the condition of E8. Under u < add, with Theorem A (1), it amounts to the W-boundedness of the complement (Lemma D and (SD_W) of E17).
  *Stops:* Theorem 4 run backwards gives exactly (SD_W) again: three different routes (E8, E17, E20) meet at the same dichotomy. That is evidence that (SD_W), or the character-d gap behind it, is the real content of T2.

* **E21. Bounded does not give Menger for ultrafilters; W is a strong P-point.** 05:12:21-05:13:14 (search, and rereading arXiv 1401.2283, Theorem 1.1, Proposition 3.4 and the definition before it), writing to 05:13:56.
  *Read (PUBLISHED, read).* 1401.2283, Theorem 1.1: for a filter F, Mathias forcing M_F adds no dominating real iff F is Menger. Proposition 3.4: every Menger filter is a strong P^+-filter. The text notes, citing its Claim 2.3, that strong P^+-filters are P^+-filters. For an ultrafilter, F^+ = F, and a P^+-ultrafilter is a P-point. So **every Menger ultrafilter is a P-point.**
  *Example (PROVED HERE, except the folklore step marked).* Let U' be the Fubini product W ⊗ W, moved to omega by a bijection of omega x omega with omega. The map h(m, n) = max(m, n) is finite-to-one. For fixed m, {n : max(m, n) in A} agrees with A up to finitely many points, so h(W ⊗ W) = W. Hence U' is nearly coherent to W. (PROVED HERE, 05:13:56-05:14:26; an end time written in advance was corrected.) Enumerate omega x omega by max, so that g = h o e^(-1) is nondecreasing, finite-to-one, with g(n) <= n and g(U'') = W, where U'' is the copy of U' on omega.
  Choose a_0 < a_1 < ... with every n >= a_(k+1) satisfying g(n) >= a_k (possible since g is finite-to-one), and let f(n) = k on [a_k, a_(k+1)). Then f(g(n)) is f(n) or f(n) - 1.
  If f o g = f on a U''-set, then f(U'') = f(W). Otherwise f o g = f - 1 on a U''-set, and one of the maps floor(f/2) or floor((f+1)/2) agrees with its composite with g on a U''-set, according to the parity of f there. Either way some finite-to-one map sends U'' and W to the same ultrafilter.
  U' is not a P-point, since Fubini products never are. So U' is not Menger, but it is <=_W-bounded by E18 (c).
  *Consequences.* (1) The question at the end of E18 is answered: **bounded does not imply Menger for ultrafilters**, and (I) is **not** equivalent to "every ultrafilter is Menger". The latter is false in ZFC, because Fubini products exist.
  (2) Under u < add, W is Menger (a union of u compact sets), so **W is a strong P-point** (Laflamme's notion). This strengthens Ketonen's "P-point" for this W. (Added at 05:17: it already follows from u < d. By Benhamou-Dobrinen-Ozalp, arXiv 2511.01050, PUBLISHED (not read; from a search summary), the strong P-points are the P-points that are not Tukey above omega^omega. A P-point of character u < d cannot be Tukey above omega^omega, whose cofinality is d. So this is no new information.)
  *Stops:* E21 corrects a wrong lead. It does not move (I) or T1.

* **E22. Every counterexample to T1, T2 or (I) answers TBE-OP-0575.** 05:16:14-05:17:02 (with a search on strong P-points, 05:16:14-05:16:50).
  *Proposition O (PROVED HERE).* Each of the following is consistent only if add(Menger) > max{b, g} is consistent:
  (a) u < add and NCF fails (refuting (I)); (b) u < add and g <= u (refuting T2); (c) u < add and add > b^+ (refuting T1).
  *Proof.* Under u < add we have add = d > u >= b. (a): NCF fails, so u < g fails (Blass: u < g implies NCF), so g <= u < add. (b): g <= u < add directly. (c): add > b^+ >= g (Shelah). In each case add > max{b, g}. QED
  *Consequence.* The excluding side's targets (prove T1, T2 or (I) from u < add) cannot be refuted by any model without solving TBE-OP-0575. Proving them, on the other hand, would show that u < add implies u < g, or bound d by b^+. In the 18 cov(M) > aleph1 = b rows, T1 refutes Mp, and T2 does too, since u < g forces b = u >= cov(M) > aleph1.
  *A test case.* Mildenberger's models with exactly two or three near-coherence classes (JML 2023, found in the search) have NCF false. If one of them satisfied u < add, (I) would fail. I did not read the paper; by Proposition O that would also settle TBE-OP-0575.
  *Stops:* this is a reduction, not a proof. It explains why every attempt on T1, T2 and (I) (E8-E21) ends at the same place.

* **E23. Scale and PCF-type arguments for T1 (the coordinator's suggestion "PCF-type or club guessing with d = b^+ missing").** 05:18:31-05:19:09.
  *Set-up.* Under u < add, b(W) = d is regular, so there is a <=_W-increasing cofinal W-scale <f_alpha : alpha < d>. A refutation of "u < add, d >= b^(++)" would need b^+ Menger sets whose union is not Menger.
  *Lemma (PROVED HERE): scale arguments cannot do it.* Let Y_i (i < kappa < d) be Menger. Every continuous image of the union is the union of the images of the Y_i. These are W-bounded (Theorem A (1)), and fewer than d = b(W) bounds have a common W-bound. So every image of the union is W-bounded, and the union is Menger by Theorem A. This only re-proves add >= d.
  So any covering argument by "small pieces of a scale" is blocked. Club guessing on S^d_(b) or S^d_omega selects cofinal subsequences of the scale, and these are W-bounded below each limit of cofinality < d. That is the same obstruction.
  *Is T1 a consequence of u < d alone?* If Blass-Shelah 257 has b = aleph1 with nu = aleph2, delta = aleph3, then u < d holds with d > b^+, and T1 must use add > u beyond u < d. Whether b = aleph1 there is open in this note (R24). So it is not known here whether T1 needs more than u < d.
  *Stops:* T1 cannot come from the cofinal structure of omega^omega/W, which is fully explained by b(W) = d. It must come from combinatorics that relate Menger sets to the order <=* (b) and not only to <=_W, as in Shelah's g <= b^+ proof (E11). I found no such argument.

* **E24. The 18 rows directly: an unbounded omega1-chain against the P-point W.** 05:19:09-05:19:41.
  *Assume* u < add, cov(M) > aleph1 = b, d >= aleph3, and look for a contradiction. Fix a <=*-increasing unbounded chain f_alpha (alpha < omega1) of increasing functions. It is W-bounded by some g (aleph1 < d = b(W)).
  Let B_alpha = {n : f_alpha(n) <= g(n)}, which lies in W. For alpha < beta, B_beta is almost contained in B_alpha, so these sets form a decreasing omega1-tower in W.
  *Lemma (PROVED HERE).* No infinite B is almost contained in every B_alpha. Otherwise f_alpha restricted to B is <=* g restricted to B for all alpha. Since the f_alpha are increasing, f_alpha(n) <= g(min(B minus n)) for almost all n, so the chain is bounded: contradiction.
  So W contains an omega1-tower without pseudo-intersection. A P-point need not diagonalise aleph1 sets, so this is no contradiction. It shows that W is not a P_(aleph2)-point, which is consistent with character u >= aleph2.
  *Using cov(M) > aleph1.* There is a real c that is Cohen over the aleph1-sized set {f_alpha, B_alpha, g}. It splits every B_alpha. But W's base has size u >= aleph2, so nothing forces c, or its complement, to fail to contain a base member. No contradiction.
  *Stops:* the hypotheses of the 18 rows fit together at this level: W is a non-P_(aleph2) P-point of character >= aleph2, there is an omega1-tower, and Cohen reals exist over aleph1-sized sets. The refutation, if there is one, needs a construction of size d, as in E19 and E23.

* **E25. (SD_W) is equivalent to u < g under u < add; the filter case and FD.** 05:21:56-05:22:40.
  *Proposition E (PROVED HERE).* Assume u < add. Then **(SD_W) holds iff u < g.** So T2 is equivalent to (SD_W).
  *Proof.* (SD_W) implies g >= d > u by Lemma D (E17). Conversely, u < g implies (SD_W) by E17 with E18 (c). QED
  *Filters.* A filter F always has h(F) different from [omega]^omega, so (SD_W) restricted to filters says that **every filter is <=_W-bounded**.
  *Lemma F (PROVED HERE).* Under u < add, the filter dichotomy FD (every filter is meagre or nearly ultra, that is, h(F) is an ultrafilter for some finite-to-one h) implies that every filter is W-bounded.
  *Proof.* Meagre filters lie in sigma-compact sets, so they are bounded. If h(F) = V is an ultrafilter, then V is nearly coherent to W, since FD implies NCF. So V is bounded (E18 (c)), and the block argument of E18 (c) bounds F. QED
  *Where the gap is.* So under u < add, FD gives (SD_W) for filters, while (SD_W) for all semifilters is u < g. Mildenberger-Shelah (the NCF-not-FD paper read in E9, its introduction) record as open **whether u < g is strictly stronger than FD**. T2 sits exactly in that gap: from filters to semifilters.
  *Stops:* the passage from filters to semifilters is the content of "FD vs u < g", which Mildenberger and Shelah describe as open. I did not find a way to use add > u to make it.

* **E26. A ZFC counterexample to (SD_W) under u < add?** 05:22:47-05:23:26.
  *Aim.* Build, from u < add alone, a semifilter S that is W-unbounded and has h(S) different from [omega]^omega for every h. By Proposition E this would refute T2 outright, so it is the refuting side of T2. (By Proposition O it would also settle TBE-OP-0575, provided u < add is consistent with it; Mp models of group A give u < add.)
  *Attempt 1.* S generated upward by sets X_alpha with e_(X_alpha) >_W f_alpha along a W-scale. To keep h(S) proper one needs, for every h, an infinite A such that no X_alpha is almost contained in h^(-1)(A).
    If the X_alpha all lie inside one set D, this needs infinitely many h-blocks disjoint from D for every h. That fails for every infinite D: some h has a point of D in each block. So the X_alpha must be spread out, and then h with blocks adapted to the X_alpha tends to make h(S) everything. No control.
  *Attempt 2.* Take S to be the upward closure of an ultrafilter U' that is not nearly coherent to W. Then S is W-unbounded (Lemma U) and h(S) = h(U') is proper. But such U' exists only if NCF fails, which is (I) again, and for character < d it is impossible (Proposition N).
  *Attempt 3.* Take S to be a non-meagre filter that is not nearly ultra, as in Mildenberger-Shelah's NCF-not-FD model. Under u < add with FD failing, such an F might be W-unbounded. That would give (SD_W) failing, hence u < g failing, with NCF true. Whether u < add holds in their model is the question of E9: unknown.
  *Stops:* each construction of a counterexample needs a semifilter of character >= d that the ZFC hypotheses do not provide. All three attempts stop at the same character-d gap.

* **E27. (I) against the count of near-coherence classes.** 05:25:11-05:25:56. Search, then Banakh-Blass (dl19), Theorem 1 and the lines after it.
  *Read (PUBLISHED, read).* Banakh-Blass, Theorem 1: the number of near-coherence classes is finite or 2^c, and it is 2^c if u >= d. So finitely many classes imply u < d.
  *From the search summary (PUBLISHED, not read).* Cancino-Guzmán-Hrušák list as open whether u < d is equivalent to "finitely many near-coherence classes".
  *Relation to (I) (PROVED HERE from these).* Under u < add we have u < d. (I) says that there is exactly one class. A positive answer to the Cancino-Guzmán-Hrušák question would give only "finitely many classes" under u < add.
  With Proposition N, every class other than W's contains only ultrafilters of character >= d. So under u < add: **either NCF holds, or there are 2 <= n < omega classes, or there are 2^c classes, and in the last two cases every class other than W's consists of ultrafilters of character >= d.**
  *Test case.* Mildenberger's models with exactly two or three classes (JML 2023, not read) are models of u < d by Banakh-Blass. If u < add held in one of them, (I) would fail and TBE-OP-0575 would be settled (Proposition O). Whether u < add holds there I did not determine.
  *Stops:* no progress on (I) itself. The count does not separate the cases.

* **E28. What a refutation of Mp in the 18 rows has to use.** 05:26:59-05:27:21.
  *(a) (PROVED HERE.)* Under u < add, a Menger set X with |X| < add is productively Menger. For Menger Y, X x Y is the union of the fewer than add Menger sets {x} x Y. So a pair of Menger sets with non-Menger product has both factors of size >= add = d.
  *(b) (PUBLISHED, read in earlier rounds: Zdomskyy, arXiv 1806.10385.)* In the Miller model Mp holds, with u = aleph1 < add = d = aleph2 and b = cov(M) = aleph1. So no argument from "u < add + b = aleph1" alone refutes Mp. A refutation in the 18 rows must use cov(M) >= aleph2 or d >= aleph3.
  *(c) (PROVED HERE.)* The hypothesis cov(M) > aleph1 gives Cohen reals over aleph1-sized sets. Constructions of length aleph1 or of length cov(M) <= u < d produce sets of size < d, and these are harmless by (a).
    So cov(M) can enter only through a construction of length d, in which the Cohen reals over small sets are used at d many stages. Such a construction must keep the set Menger, which under u < add means W-bounded with all continuous images W-bounded.
  *(d)* By (b) and (c), the lever I can see is d >= aleph3 = b^(++), that is T1. T1 would refute the 18 rows; I have not shown that a refutation must go through T1. This agrees with the reductions of E2 and E23, reached by a different route.
  *Stops:* no construction of length d using Cohen reals over small sets produced a W-unbounded Menger set. Each attempt (E2, E10) ended W-bounded.

* **E29. T1 from a coideal version of (SD_W), through Shelah's g_f <= b^+.** 05:27:39-05:28:17. Uses Shelah (dl37), Definition 2.3 and Theorem 2.5 (read at E11): g_f is the least number of groupwise dense ideals I_alpha with no infinite B in all of them, and g_f <= b^+.
  *Proposition T (PROVED HERE).* Assume u < add. Suppose every groupwise dense ideal I has a <=_W-bounded coideal I^+ = [omega]^omega minus I. Then g_f >= d, hence d <= b^+, which is T1.
  *Proof.* As in Lemma D (E17): I_i contains G_(f_i) whenever f_i bounds I^+_i. For fewer than d ideals there is a common g, and a set X sparse relative to g lies in every G_(f_i), hence in every I_i. QED
  *(SD_W^co)* = "every coideal S with h(S) different from [omega]^omega for all h is W-bounded". By the facts of E17, I is groupwise dense iff h(I^+) is never [omega]^omega. So the hypothesis of Proposition T is (SD_W^co), and **T1 follows from (SD_W^co) under u < add.**
  *Placement.* Filters lie inside coideals, which lie inside semifilters: (SD_W) for filters follows from FD (Lemma F), (SD_W) for semifilters is u < g (Proposition E), and **(SD_W^co) lies in between and gives T1**.
  For the 18 rows: Mp in such a row (d >= b^(++)) would give a groupwise dense ideal with a W-unbounded coideal. That is a concrete object a refutation could aim at.
  *Stops:* I could not prove (SD_W^co). For a coideal S = I^+ the dual filter I* lies inside S, and FD bounds I*, but S itself is much larger. The partition regularity of S (if A u B is in S then A or B is) is the extra property to exploit, and I did not find how.

* **E30. Strength of (SD_W^co).** 05:28:17-05:28:54.
  *(a) (PROVED HERE.)* Every ultrafilter is a coideal, and for an ultrafilter U', h(U') is never [omega]^omega. So (SD_W^co) gives every ultrafilter W-bounded, hence nearly coherent to W (Lemma U). So **(SD_W^co) implies NCF**, and the route of Proposition T to T1 passes through (I).
  *(b) (PROVED HERE.)* For a non-meagre filter F, the coideal F^+ has h(F^+) = h(F)^+, which is not [omega]^omega because h(F) is not the cofinite filter. So (SD_W^co) bounds F^+ for every non-meagre filter F.
    I tried to derive FD from this. Take f bounding F^+ and h the blocks of f. If h(F) is not ultra, both h^(-1)(A) and h^(-1)(omega minus A) are F-positive, and both are bounded. That is consistent, since both can meet many blocks below f(n) for W-many n. No contradiction, so FD does not follow this way.
  *(c)* So (SD_W^co) implies NCF, and FD follows if (SD_W^co) is strengthened from boundedness to a block form ("meets almost every block on a W-set"). I did not pursue the block form.
  *Stops:* (SD_W^co) is at least NCF in strength. Any proof of T1 by Proposition T contains a proof of (I) under u < add, which E12-E19 did not achieve.

* **E31. (I) through Menger bases: closed.** 05:28:54-05:29:19.
  *Idea.* If an ultrafilter U' has a Menger base B', then B' is W-bounded (Theorem A (1)), and so is U' (supersets have smaller enumerations), so U' is nearly coherent to W (E18 (c) and Lemma U). This would give (I) for all U' with a Menger base.
  *(PROVED HERE.)* U' has a Menger base iff U' is Menger. The upward closure of B' is the image of B' x P(omega) under (Y, Z) -> Y u Z. That map is continuous, and a Menger set times a compact set is Menger.
  By E21, Menger ultrafilters are P-points, while Fubini products such as W ⊗ W are never P-points. So the idea covers only (some) P-points, and it cannot give (I), which concerns all ultrafilters.
  *Stops:* (I) must be proved for non-P-points, which have no Menger base. Any proof of (I) needs a W-bounding argument that does not go through Menger-ness of U' itself, for example through a finite-to-one image h(U') that is Menger. Such an image is a P-point when it exists.
    So (I) reduces to: **under u < add, every ultrafilter has a finite-to-one image that is a Menger P-point** (sufficient, by E18 (c)). This is a "P-point below every ultrafilter" statement. It fails in Shelah's models without P-points, but there u >= d anyway.

* **E32. (I) as a statement about images of small character.** 05:30:03-05:30:21.
  *Proposition I (PROVED HERE).* Assume u < add. Then **(I) (NCF) holds iff every ultrafilter has a finite-to-one image of character < d.**
  *Proof.* If NCF holds, then for each U' some h has h(U') = h(W), whose character is <= u < d. Conversely, let h(U') = V with chi(V) < d. Then V is Menger (a union of chi(V) < add compact sets), hence W-bounded (Theorem A (1)). The block argument of E18 (c) then bounds U', so U' is nearly coherent to W (Lemma U). QED
  *Remarks.* (1) The condition is a pure ultrafilter statement, "every ultrafilter has a finite-to-one image of character < d". It mentions neither Menger sets nor W. (2) Under u < d alone I cannot prove the equivalence, because the converse direction uses Theorem A (1). (Corrected at 05:30: the first version claimed that a model of u < d with 2^c classes would refute the image statement, which does not follow.) (3) So (I) under u < add is the "small images" form of NCF; the extra hypothesis add > u entered only through Theorem A (1).
  *Stops:* I see no way to produce small-character images of an arbitrary ultrafilter of character >= d from u < add. The Fubini-type ultrafilters have small images (E21), so a counterexample would have to be "image-rigid" at character d.

* **E33. T1, T2 and (I) in every known model of u < add.** 05:31:44-05:32:08.
  *Known models of u < add (from this note and earlier rounds).* The Miller model (Zdomskyy: Mp), the Blass-Shelah and Matet countable-support u < g models (u < g gives g <= add, so u < add), and the models of section 1c of menger-alpha-2.md (u < g). All have c = aleph2.
  *(PROVED HERE.)* In each of them: T1 holds, since d <= c = aleph2 <= b^+. T2 holds, since u < g holds there. (I) holds, since u < g implies NCF. In each, u = aleph1, and Mp holds where it was checked.
  *Consequence.* No known model separates u < add from u < g. By Proposition O, any separating model settles TBE-OP-0575, and by R2/R17 it needs c >= aleph3 (for T1) or a new kind of c = aleph2 model in which g <= u < add (for T2, (I)).
    The natural c = aleph2 test cases are the Mildenberger-Shelah NCF-not-FD models (c = aleph2, u kept at aleph1, by their introduction, read in E9) and Mildenberger's two- and three-class models (not read). Whether add(Menger) = aleph2 there is the open point recorded in E9 and E27.
  *Stops:* the excluding side's three targets hold in all known models, so they cannot be refuted by any model in hand. Proving them is the remaining task, and E8-E32 map where every route stops.

* **E34. W is never a P_(b^+)-point; consequences for the 18 rows.** 05:33:16-05:33:38.
  *Proposition W (PROVED HERE, generalising E24).* If U is an ultrafilter with b < b(U), then U is not a P_(b^+)-point: some b-sequence of members of U has no pseudo-intersection in U, indeed no infinite pseudo-intersection at all.
  *Proof.* Take a <=*-increasing unbounded chain of increasing functions f_alpha (alpha < b). It is U-bounded by some g, since b < b(U). The sets B_alpha = {n : f_alpha(n) <= g(n)} lie in U and decrease modulo finite. An infinite pseudo-intersection B would bound the chain, by the argument of E24. QED
  *For Mp.* Under u < add, b(W) = d > b, so W is a P-point (Ketonen) of character u that is not a P_(b^+)-point. In the 18 rows (b = aleph1, u >= aleph2) W is a P-point of character >= aleph2 that is not a P_(aleph2)-point.
  Such ultrafilters exist in ZFC-consistent situations (e.g. Cohen-type models), so this is no contradiction. But it rules out the "simple P_(aleph2)-point" constructions of Blass-Shelah 1987 as sources of W in these rows.
  *Stops:* a constraint on W, not a refutation.

### 8.2 Realising side

* **R1. Literature on u < g and b < g above aleph2.** 04:35:01-04:35:40. Read: Mildenberger-Shelah, *Increasing the groupwise density number by c.c.c. forcing*, Ann. Pure Appl. Logic 149 (2007), the introduction (author's copy).
  They get aleph2 = b < g = u = c = aleph3 and say that it is open how to keep u small. Their construction does not push g above b^+, and they prove g <= d_b, a cardinal defined there.
  All models of b < g they knew had aleph1 = b < g = c = aleph2. Their model has u = d = c, so Mp fails there (Mp gives u < d).
  So **"u < g with b = aleph2, d = aleph3" is not available in the literature I read, and Mildenberger-Shelah record that keeping u small is open.** As noted before, a model of Mp in a Hu row with u < g would answer that question as well.

* **R2. Is b > aleph1 with u < g at c = aleph2 really excluded in group B?** 04:36:01-04:36:14. Yes, by this clause: Mp gives u < d (menger-alpha-2.md section 1), and b, cov(M) <= u.
  A group B row has b > aleph1 or cov(M) > aleph1, so u >= aleph2, d >= aleph3 and c >= aleph3. Hence every group B row with C2 refutes Mp, and **no model with c = aleph2 can realise Mp in group B**, whatever u and g are.
  For u < g alone, b > aleph1 with c = aleph2 is impossible as well: u < g gives g = d = c and b = u (Blass), so b = u < c = aleph2 means b = aleph1. Countable-support iterations of length omega2 over CH give c <= aleph2 and are excluded.
* **R3. Matrix iterations (Blass-Shelah, Brendle-Fischer) for u < g with b = aleph2, d = aleph3.** 04:36:14-04:36:37.
  *Test (Lemma B, menger-alpha-2.md, [2R]).* If the reals are the union of a chain of models V_xi, xi < lambda, each with a real unbounded over it in the final model, then add(Menger) <= cf(lambda). So a model of Mp needs **every such chain to have cofinality at least d**.
  A matrix iteration of height kappa and length lambda has two such chains: the rows (kappa, if each row model gets an unbounded real from the next row, as with the Hechler or Cohen reals used there) and the columns (lambda, finite supports). In the Blass-Shelah type constructions the small ultrafilter is built along the chain of length u.
  So under Mp the chain would need cofinality >= d > u. Then the ultrafilter base of size u must come from somewhere other than the chain: from the ground model (but its sets are split by later Cohen reals, and cov(M) <= u) or from a short cofinal subsequence (impossible, cf >= d > u).
  *Stops:* every matrix iteration I know adds Cohen reals cofinally often in each row and column. That gives cov(M) >= cf(lambda) >= d > u, against cov(M) <= u (the argument of Theorem C). **Matrix iterations with Cohen reals at limits are excluded**, and this covers Brendle-Fischer.
  For u < g with b = aleph2 one would also need the Mildenberger-Shelah question (R1), which is open by their own statement.

* **R4. Products in place of iterations: countable-support products of length omega3.** 04:36:37-04:38:14. The aim is to get past Lemma B, since the reals of a product form a directed union and not a chain of small cofinality. The chain through the coordinates has length omega3 = d, so Lemma B allows add = d.
  *Assume* (GUESS, not checked) that a countable-support product of aleph3 copies of a proper poset Q, over GCH, is proper and keeps aleph1 and aleph2. Then every real depends on countably many coordinates.
  - b = aleph1 whenever Q adds a real unbounded over the ground. Let f_alpha be the generic of coordinate alpha < omega1, read as a function. Any g lies in V[G_C], C countable, and for alpha not in C the generic at alpha is Q^V-generic over V[G_C]. If Q^V adds there a real which g does not dominate (true for Miller forcing: unboundedness over the ground is a dense property, and the same argument works over V[G_C]), then g does not bound the f_alpha.
    *So products never give b > aleph1.* Dominating reals over V[G_C] cannot come from a poset of V. Mathias forcing of V does not add a real dominating V[G_C]: the conditions do not see the new functions.
  - cov(M) > aleph1 would need Q^V to add Cohen reals over V[G_C], so Q would add Cohen reals. Cohen and random forcing with countable supports are not proper products in the needed sense; their countable-support product is no longer ccc and adds countable partial functions.
  *Stops:* products cannot reach group B (b > aleph1 is impossible; cov(M) > aleph1 needs a proper, product-friendly poset adding Cohen reals, which I do not know).
  Side remark, outside group B: a product of aleph3 Miller forcings over GCH would, if proper and if it keeps a P-point of the ground, give u = aleph1 < d = c = aleph3 with no chain of cofinality below d. This is a *lead* for Mp with c = aleph3 and b = cov(M) = aleph1, and no more: I have proved neither its properness nor Mp there. **Withdrawn at 05:01 by R12 (b), (c): in such a product add(Menger) = aleph1, so Mp fails.**

* **R5. Which methods remain for group B?** 04:43:38-04:44:19 (thinking), then writing to 04:44:40. Group B with Mp needs aleph2 <= max(b, cov(M)) <= u < d <= c, so c >= aleph3, and cov(M) < d.
  (a) Finite-support ccc iterations with nontrivial iterands cofinally often: excluded (Theorem C, menger-alpha-2.md, [2R]).
  (b) Countable-support iterations of length omega2: c <= aleph2. Longer ones collapse the continuum (menger-alpha-3.md 3.4 (2)). Excluded.
  (c) Countable-support products: **b = aleph1 if the coordinate poset is Miller, Laver or Mathias-like** (PROVED HERE, completing R4). Let g lie in V[G_C], C countable, and let T be a tree condition of V at a fresh coordinate. Above a splitting node s of length n choose a successor value > g(n); the part of T above it is again a condition of V. So the generic of the fresh coordinate is not dominated by g.
    For cov(M) > aleph1 the coordinates would have to add Cohen reals over V[G_C].
  (d) Adding many Cohen reals at the end or side by side: cov(M) = c, so u = c = d and Mp fails.
  (e) Template iterations (Shelah) of ccc posets: GUESS, excluded as in (a), provided there is a chain of complete sub-iterations of cofinality cf(c) which covers the template. I have not checked that such a chain exists.
  (f) Mixed-support iterations, and Blass-Shelah forcing with ultrafilters at large continuum: not examined.
  *Stops:* no method in (a)-(e) can work. (f) is open in this note. Any success answers TBE-OP-1665 or TBE-OP-0575 (Theorem R).

* **R6. Literature: u < g with b > aleph1 is a published open question.** 04:44:40-04:45:47. Read: J. T. Moore, *What makes the continuum aleph2*, the survey written for Woodin's 60th birthday, section 13 and Problem 14.12. Obtained from the author's Cornell page.
  Moore records Todorcevic's question "does u < g imply u = aleph1?" (his Question 13.6) and notes that, since g <= b^+ (Shelah), it is equivalent to "does u < g imply c = aleph2?". Problem 14.12 asks the same for the semifilter trichotomy, which is equivalent to u < g.
  This repeats menger-alpha-2.md section 1b, which was read in an earlier round from the same survey; it was reread here.
  *Consequence for group B.* Take a Hu row (b > aleph1) and a model of Mp with u < g. Then u = b > aleph1 (Blass), so u < g there answers Todorcevic's question in the negative.
  So in the 31 Hu rows the branch "u < g" of Theorem R is **at least as hard as Todorcevic's question**, which is published as open; I found no later solution in the searches of this round. The other branch, add > max{b, g}, is TBE-OP-0575.
  The 18 rows with cov(M) > aleph1 = b cannot use u < g at all: u < g gives b = u >= cov(M) > aleph1, a contradiction. So only add > max{b, g} remains there, and with it T1.

* **R7. Blass-Shelah's ccc model of u < d (Israel J. Math. 65 (1989), "Ultrafilters with small generating sets").** 04:49:23-04:50:14. Read: the abstract, the theorem and the construction paragraphs, from Shelah's archive copy.
  *Construction.* Over GCH, with nu < delta regular, add delta Cohen reals, then do a finite-support iteration of length nu of Mathias forcings Q(U_zeta) relative to ultrafilters chosen with care. The final model has u = nu and d = delta = c.
  *Mp there: fails (PROVED HERE, from Lemma B, menger-alpha-2.md [2R]).* The reals of the final model are the union of the chain V(delta, zeta), zeta < nu, since the iteration has finite supports and the ccc. At each limit of countable cofinality the finite-support iteration adds a Cohen real, which is unbounded over the earlier model.
  So Lemma B gives add(Menger) <= cf(nu) = u, and Mp, which needs u < add, fails. This is also an instance of Theorem C.
  *Consequence.* The first published u < d model with freedom in both values does not give Mp. Any model of Mp needs the ultrafilter of character u to be built **without a chain of cofinality u** whose members miss unbounded reals over them. This points to countable-support iterations or products. The iterations are limited to c <= aleph2, and the products of tree forcings give b = aleph1 (R4, R5), so neither reaches group B as it stands.

* **R8. No model of Mp ends by adding uncountably many Cohen reals.** 04:50:35-04:51:28.
  *Proposition K (PROVED HERE, from the proof of Lemma B, menger-alpha-2.md).* Let V be any model, kappa >= aleph1 and C_kappa the finite-support product of kappa Cohen forcings. In V[C_kappa], add(Menger) = aleph1, so Mp fails.
  *Proof.* Write C_kappa = C_A x C_(omega1) with |A| = kappa, splitting off omega1 coordinates. Let V_xi = V[C_A][C_xi] for xi < omega1.
  By the ccc every real of the final model has a name using countably many coordinates, so it lies in some V_xi. V_(xi+1) contains a Cohen real over V_xi, which is unbounded over it.
  The proof of Lemma B uses only these two facts about the chain: R_xi = [N]^infinity n V_xi is Menger, because every continuous image of it in omega^omega is coded in some V_eta, lies in V_eta, and is not dominating. So [N]^infinity is a union of aleph1 Menger sets, and add(Menger) <= aleph1. QED
  *Consequence for group B.* In the 18 rows with cov(M) > aleph1 = b, the large cov(M) cannot come from a final block of Cohen reals, nor from any final segment of the construction that is a product of Cohen forcings. Together with Theorem C (FS iterations) and R4/R5, the Cohen reals would have to be added by a forcing that is neither a finite-support iteration nor a Cohen product at the end.
  I know no such construction with cov(M) > aleph1 and u < d. Countable-support iterations with Cohen iterands keep c <= aleph2 (R2, R5).

* **R9. Shelah's large-continuum oracle framework (Sh:895, *Large continuum, oracles*, arXiv 0707.1818) as a route past Theorem C.** 04:51:28-04:52:15, writing to 04:52:31. Read: abstract, section 0 (the description of the iteration), and the end of section 5.
  *What it is.* Over GCH with lambda = lambda^(<lambda) > aleph1, the forcing is the increasing union of P_(k_eps), eps < lambda^+. Each P_(k_eps) is the limit of a finite-support iteration of length lambda with iterands of size < lambda. It is ccc and gives MA_(<lambda) and c = lambda^+, and it can give cov(M) = lambda.
  *Why it escapes our obstructions (PROVED HERE, as checks).* The reals are the union of the chain V^(P_(k_eps)), eps < lambda^+. So Lemma B gives only add <= lambda^+ = c, which is no obstruction.
  Theorem C's bound cov(M) >= cf(length) does not hold, because Shelah gets cov(M) = lambda < lambda^+. Proposition K (R8) does not apply, since the forcing does not end with a Cohen product.
  *What Mp would need there.* MA_(<lambda) gives b >= lambda, so u >= lambda, and Mp needs u < d <= lambda^+. Hence b = u = lambda, d = add = c = lambda^+: this is a Hu row of group B (lambda >= aleph2).
  By Theorem R one needs either u < g, which is a negative answer to Todorcevic's question (R6), or add > max{b, g} = lambda with g <= lambda, which is TBE-OP-0575.
  Shelah's Thesis 0.1 ("results parallel to known results with c = aleph2, replacing aleph1, aleph2 by lambda, lambda^+") suggests aiming for a lambda-version of the Miller model, built with P-point-preserving iterands. Section 5 of the paper only treats random and Hechler reals (non(N) = lambda, b = d = lambda in 5.1), and I saw nothing on ultrafilters.
  *Status:* a **lead**, not a model. (R19 argued that it is excluded, given two GUESSes. R25 shows that the first GUESS fails as stated, so the lead stands.) It was the only construction I found that is not ruled out by Lemma B, Theorem C, Proposition K or the bound c <= aleph2. Realising Mp with it would answer Todorcevic's question or TBE-OP-0575.

* **R10. Products with Cohen forcing, and mixed supports.** 04:53:47-04:54:22 (worked out together with E15, so this interval also counts for E15; a start time written in advance was corrected).
  *Corollary of Proposition K (PROVED HERE).* If P is any forcing and kappa >= aleph1, then P x C_kappa does not force Mp, because V[G x H] = V[G][H] and Proposition K applies over V[G]. So the side-by-side addition of Cohen reals, a common way to raise cov(M) while keeping other values, is excluded for every group B row with Mp.
  *Mixed supports.* An iteration with countable support at the proper coordinates and finite support at Cohen coordinates is not a product. The Cohen reals added at stage alpha are then not Cohen over the later stages. For each such iteration of length omega2, c <= aleph2 still holds whenever the countable-support part is nontrivial on a set of stages of cofinality omega1: the argument of menger-alpha-3.md 3.4 (2) uses only the countable-support limits. I have not checked that argument for mixed supports: GUESS.
  *Stops:* products are excluded outright. Mixed-support iterations would need a new preservation theorem for P-points and would face c <= aleph2 (GUESS), and I have no candidate.

* **R11. The finite-support constructions of b < g above aleph2 (Mildenberger-Shelah, APAL 149 (2007)).** 04:54:31-04:54:53 (reading the introduction again, dl42), writing to 04:55:05.
  *Their model.* A finite-support ccc iteration of length kappa^+ (Matet iterands, plus MA_(<kappa) steps) gives aleph2 = b < g = u = c = aleph3. They say that it is open how to keep u small.
  They also recall the standard argument: if the reals are the union of a chain of intermediate models of cofinality theta, each missing a later real, then g <= theta. This is the analogue for g of our Lemma B.
  *Corollary (PROVED HERE, from Theorem C's two facts).* A finite-support ccc iteration of length lambda, cf(lambda) > omega, with cofinally many atomless iterands **never forces u < g**. Indeed cov(M) >= cf(lambda), while g <= add(Menger) <= cf(lambda) by Lemma B. So g <= cf(lambda) <= cov(M) <= u.
  This is only a mild sharpening of what they say: with finite supports u cannot be kept below g. I did not search whether this corollary is stated somewhere; it follows at once from the chain argument they cite.
  *For group B:* Mp fails in their model (Theorem C, or u = c). Their methods cannot be adapted by finite supports, and their construction is the only one I know with b > aleph1 and g > b.

* **R12. Products in general: no product with aleph1 unbounded factors forces Mp; the R4 lead is withdrawn.** 05:00:21-05:01:19. Read: Chodounsky-Guzman-Verner, arXiv 2608.26454, introduction: countable-support products of Silver forcing give no P-points, with the continuum as large as wished.
  *(a) Silver products.* These are omega^omega-bounding, so d = aleph1 <= u and Mp fails trivially. (Also, under Mp the ultrafilter W is a P-point, by Ketonen with u < d, and these models have none.)
  *(b) Proposition P (PROVED HERE).* Let P be a countable-support product of proper posets Q_i (i in I, |I| >= aleph1), or a finite-support product of ccc posets. Assume that for aleph1 many i, Q_i adds a real unbounded over V[G restricted to I minus {i}]. Then add(Menger) = aleph1 in V[G], so Mp fails.
  *Proof.* Pick such i_xi, xi < omega1, and let A be the rest. Let V_xi = V[G restricted to A][G restricted to {i_eta : eta < xi}].
  Every real of V[G] lies in V[G restricted to J] for a countable J: take a countable elementary submodel N containing a name and a condition that is (N, P)-generic below it. The name is then decided by conditions in N, whose supports lie in N n I. So it lies in some V_xi.
  V_(xi+1) has a real unbounded over V_xi, by the hypothesis on i_xi and since product genericity gives G restricted to {i_xi} generic over V_xi. Lemma B's proof (as in Proposition K) then gives add(Menger) <= aleph1. QED
  *(c) The hypothesis holds for Miller, Laver and Hechler-type tree forcings of V* (PROVED HERE). Let W' be the model of the other coordinates and g in W'. The set of T in Q^V whose stem exceeds g at some place >= m lies in W' and is dense: above a splitting node s of length >= m, the subtree T restricted to s^k with k > g(|s|) is again in V. So the generic real is not dominated by g.
  *Consequence.* **The lead of R4 (countable-support product of aleph3 Miller forcings, u = aleph1 < d = aleph3) is dead:** add(Menger) = aleph1 there and Mp fails. Products of any kind with uncountably many unbounding factors are excluded. Together with Proposition K this covers all products I know.

* **R13. Does the vertical structure of Sh:895 bring Lemma B back?** 05:01:19-05:01:55 (reading Definitions 4.7-4.8, Claims 4.9-4.10 and the remarks on clubs in section 1), writing to 05:02:10.
  *Structure read.* The final ccc forcing is Q* = the union of the P[p_alpha[k]], over k in the generic G_(P*) and alpha in the club E_k of lambda. Each k is a continuous ⋖-increasing sequence of length lambda, and the clubs E_k may shrink as k grows (his remark near Claim 1.23).
  *Test.* If there were a ⋖-increasing sequence M_alpha (alpha < lambda) of intermediate models whose union contains all reals, with a Cohen real over each, then Lemma B would give add(Menger) <= lambda = u. Mp would fail, because Mp needs add = d = lambda^+ (R9).
  A natural candidate is M_alpha = V[G n Q*_alpha], where Q*_alpha is the union of P[p_alpha[k]] over the k with alpha in E_k. Each real lies in one P[p_alpha[k]] (ccc, cf(lambda) > omega), hence in M_alpha for all large alpha in E_k.
  It is unclear whether Q*_alpha is a complete suborder of Q* when lambda^+ many clubs are involved: their intersection need not be a club, so for a fixed alpha the pieces need not cohere. (GUESS: on a stationary set of alpha they do, which would bring Lemma B back.)
  *Stops:* I could not decide this from the paper in the time spent. If the GUESS holds, the R9 lead is dead, like every ccc construction with a vertical chain of length lambda. If it fails, R9 stays a lead.

* **R14. Template and ultrapower iterations (Shelah's u < a).** 05:02:10-05:02:48 (search, then the survey arXiv 2101.11494, Theorem 16 and the lines after it). Shelah's model of u < a (from a measurable cardinal) satisfies **u = b = d = mu < a = c = lambda** by the statement there. So u = d and Mp fails (Mp needs u < d).
  The template models of d < a have d small, below a = c, and say nothing about u < d. I found no template model with u < d.
  *Stops:* the known models of these methods have u = d. A template construction aiming at u < d would have to build an ultrafilter of small character, which the ultrapower method does not do as described.
* **R15. Partition products and side conditions with c = aleph3 (Gilton-Neeman, arXiv 1904.10516).** 05:02:48-05:03:36. Read: the introduction and the start of section 2.
  Partition products are finite-support ccc iterations with restricted memory. The paper notes that iterations whose proper initial segments satisfy CH reach only c <= aleph2, which is why a new kind of poset is needed.
  Their Theorem 1.4 adds FA(aleph2, Knaster(aleph1)). Cohen forcing is Knaster, so meeting aleph2 dense sets of it gives cov(M) >= aleph3 = c. So u = c and **Mp fails in the model of Theorem 1.4.** For the model of Theorem 1.3 I did not determine cov(M).
  *Assessment (GUESS):* restricted-memory FS iterations add Cohen reals generic over large submodels, which tends to push cov(M) up to c. Small u can be had by ccc means (Blass-Shelah, R7: Mathias forcings relative to ultrafilters, which are sigma-centred). So a partition-product version of R7 is conceivable, but I have not seen one, and R7 itself fails Mp by Lemma B. (Corrected at 05:04: the first version said that P-points need non-ccc iterands, which R7 refutes.)
  *Stops:* no candidate. Method noted for later.

* **R16. Theorem C' (a stronger Theorem C without ccc or cov(M)), and what a model of Mp must look like.** 05:04:00-05:04:48.
  *Theorem C' (PROVED HERE).* Let V_xi (xi < lambda, cf(lambda) > omega) be an increasing chain of models whose union contains every real of V[G]. Assume that for cofinally many xi some real of V[G] is Cohen over V_xi. Then u >= cf(lambda) >= add(Menger) in V[G], so Mp fails.
  *Proof.* add(Menger) <= cf(lambda) by Lemma B, since a Cohen real is unbounded. Suppose u < cf(lambda), and let {B_alpha : alpha < u} be a base of an ultrafilter W. Each B_alpha lies in some V_xi, so all lie in one V_delta.
  A real c that is Cohen over V_delta splits every infinite B in V_delta (the sets {x : x n B finite} and {x : B minus x finite} are meagre and coded in V_delta). But W contains c or its complement, hence some B_alpha almost contained in one of them. Contradiction. So cf(lambda) <= u < d = add(Menger) under Mp, which contradicts Lemma B. QED
  This covers finite-support iterations of any proper posets, mixed-support iterations that add Cohen reals at cofinally many stages (R10), and matrix iterations (R3). For Theorem C, ccc and cov(M) are not needed.
  *Consequence: anatomy of a model of Mp (PROVED HERE, from Lemma B and Theorem C').* Take any increasing chain of models of cofinality theta > omega covering the reals, with an unbounded real over each member. Then theta >= d.
  The base of W lies in one member V_delta (since u < d <= theta), and no later real is Cohen over V_delta. So the whole tail of the construction above V_delta must preserve "W n V_delta generates an ultrafilter", along a tail of cofinality >= d >= aleph3 in group B.
  Countable-support iterations preserve P-points but collapse to c <= aleph2 after omega2 steps (menger-alpha-3.md 3.4 (2)). Finite supports add Cohen reals. Products are excluded by Proposition P.
  So in group B a model of Mp needs **a P-point-preserving construction of uncountable-cofinality length >= aleph3 that is neither a countable-support iteration nor a product**. I know of no such method; Sh:895 (R9, R13) is ccc and adds Cohen reals over its vertical stages, so if the GUESS of R13 holds it is excluded by Theorem C'.

* **R17. The countable-support barrier c <= aleph2, proved (it was used without proof or source).** 05:04:48-05:05:39 (searches; no source found), then the proof, writing to 05:06:27.
  menger-alpha-3.md 3.4 (2) and R2, R5, R16 use "a countable-support iteration collapses the continuum to aleph1 after omega1 steps that add reals". Two searches found no statement of it; Moore's survey and Gilton-Neeman's introduction do not state it.
  *Proposition S (PROVED HERE).* Let P_(omega1) be a countable-support iteration of proper posets such that cofinally many iterands Q_beta add a new real. Then P_(omega1) forces |2^omega n V| = aleph1. Applied over each V[G_alpha], this gives CH in V[G_(omega1)].
  *Proof.* For each beta with Q_beta adding a new real r_beta, fix a P_(beta+1)-name k_beta for some place where neither value of r_beta(k_beta) is forced by the trivial condition of Q_beta. Fix limits delta < omega1 and increasing such beta^delta_n (n < omega) cofinal in delta, and let c_delta(n) = r_(beta^delta_n)(k_(beta^delta_n)).
  Given x in 2^omega n V and a condition p, choose delta above the (countable) support of p. Extend p by putting, at each coordinate beta^delta_n, a name for a condition of Q_beta forcing r_beta(k_beta) = x(n). This is a condition: the support stays countable and p is trivial at these coordinates. It forces c_delta = x.
  So by density every ground real equals some c_delta, delta < omega1, and the reals of V have size aleph1. The same argument over V[G_alpha] (with the tail iteration) collapses the reals of V[G_alpha]. Since properness puts every real of V[G_(omega1)] into some V[G_alpha], alpha < omega1, CH holds. QED
  *Consequence.* A countable-support iteration of length lambda with reals added cofinally has CH at every stage of cofinality omega1. Hence c <= aleph2 in the final model when cf(lambda) > omega. Its reals are the increasing union of the reals of V[G_alpha], alpha of cofinality omega1, each of size aleph1, and a strictly increasing chain of sets of size aleph1 has at most omega2 distinct members. For cf(lambda) = omega I did not check the bound; Lemma B and Theorem C' need cf(lambda) > omega anyway. The barrier used in R2, R5 and R16 is now proved, not assumed.

* **R18. Single-step forcings with a support structure (creature "big products", Goldstern-Shelah, Kellner-Shelah).** 05:08:43-05:09:16.
  By Proposition S (R17) every countable-support iteration is out, by Theorem C' every iteration adding Cohen reals cofinally is out, and by Proposition P products are out. What is left are single forcings of size >= aleph3 that are not iterations.
  The constructions I know for c >= aleph3 with many different values are creature forcings with a product-like support (Goldstern-Shelah's many simple cardinal invariants, Kellner-Shelah's decisive creatures and large continuum); I know them by description only and did not read them in this round.
  *Proposition P' (PROVED HERE).* Let P have complete suborders P_J (J a subset of the index set I), increasing in J, such that every real of V[G] lies in V[G n P_J] for a countable J. Suppose there are aleph1 indices i_xi such that P_(J u {i_xi}) adds a real unbounded over V[G n P_J], for every J not containing i_xi. Then add(Menger) = aleph1, so Mp fails.
  *Proof.* The chain J_xi = A u {i_eta : eta < xi} (A = I minus {i_xi : xi < omega1}) covers every countable J below some xi, and each step adds an unbounded real. Lemma B (as in Proposition K) applies. QED
  *Application (GUESS).* Creature products that are not omega^omega-bounding usually have coordinates "independent enough" for P'. Those that are omega^omega-bounding have d = aleph1 <= u, so Mp fails there trivially. So I expect all of them to fail Mp, but I have checked neither paper.
  *Stops:* in group B, what remains is a forcing whose unbounded reals are not tied to coordinates with complete sub-suborders: for example, a single large Mathias-type or Miller-type forcing with side conditions. I have no such candidate, and none appears in the literature I read.

* **R19. The GUESS of R13, examined in Sh:895 section 1.** 05:09:16-05:09:34 (planning), 05:09:34-05:10:06 (reading the discussion before Definition 1.2, Definition 1.2 and Observation 1.3, then the argument below).
  *Read.* Each approximation k is a ⋖-increasing continuous sequence p_alpha[k] (alpha in a club E_k of lambda) of ccc posets of size < lambda. Going from k to a larger k^+, one demands that p_alpha[k] <= p_alpha[k^+], with P[p_alpha[k]] ⋖ P[p_alpha[k^+]], for alpha in E_(k^+) ("increasing vertically" and horizontally).
  *A vertical chain exists (PROVED HERE, assuming that E_k shrinks as k grows along G_(P*): GUESS from his remark that the club may decrease).* Take an increasing sequence k_eps (eps < lambda^+) cofinal in G_(P*) (it is < lambda^+-directed of size lambda^+).
  A decreasing sequence of subsets of lambda can decrease strictly at most lambda times, so the clubs E_(k_eps) are constant, equal to a club E*, from some eps_0 on. For alpha in E* let Q*_alpha be the union over eps >= eps_0 of P[p_alpha[k_eps]].
  Each Q*_alpha is a complete suborder of Q*: it is the union of a ⋖-chain of length lambda^+ of complete suborders of a ccc poset. The Q*_alpha increase with alpha, and every real of the final model lies in some V[G n Q*_alpha].
  *What is missing for Lemma B / Theorem C'.* A real unbounded (or Cohen) over V[G n Q*_alpha] for cofinally many alpha. Each P[p_beta[k]] over P[p_alpha[k]] adds Cohen reals at limits of countable cofinality, but **for one k at a time**. Over the union Q*_alpha, which has lambda^+ reals, I could not show that one real is Cohen over all of them: the amalgamations ("first way" product, "second way" same definition) do not obviously make the Cohen real at a limit beta the same for all k.
  *Stops:* the chain half of R13's GUESS is now proved (modulo the shrinking of the clubs). The Cohen half is not. If the Cohen half holds, Sh:895 is excluded by Theorem C'.
  *Second pass (05:10:06-05:10:36).* The Cohen half does not need one Cohen real per k. For beta in E* of countable cofinality, the union of Q*_gamma (gamma in E* n beta) is a complete suborder of Q*_beta (continuity of each k, "a limit" in Definition 1.2 (6)). It is the direct limit of a countable ⋖-chain. If the steps Q*_(gamma')/Q*_gamma are nontrivial, this direct limit adds a real that is Cohen over V[G n Q*_gamma] (the standard fact that a finite-support limit of countable length adds a Cohen real, applied over V[G n Q*_gamma]).
  Theorem C' then gives u >= lambda and add(Menger) <= lambda. With MA_(<lambda), b >= lambda, so Mp (u < d = add) fails. **So Sh:895 is excluded, given two GUESSes:** [withdrawn in R25: GUESS (i) fails for the order <=_(K2) of Definition 1.17] (i) the clubs E_k shrink as k grows along G_(P*), and (ii) the vertical steps Q*_(gamma')/Q*_gamma are nontrivial. (ii) is natural, since MA_(<lambda) is forced at vertical stages, but I have not checked it in the paper.

* **R20. Side-condition iterations with large continuum (Asperó-Mota; Asperó-Golshani, arXiv 2209.01395).** 05:10:59-05:12:08 (search; abstract, introduction and Lemma 1.18 of 2209.01395).
  These are the proper (not ccc) methods that reach c >= aleph3 with fragments of PFA. That makes them a natural place to look for b > aleph1 and u < d, since PFA(omega1) gives MA_(aleph1) and so b >= aleph2.
  *Read.* Over GCH with kappa >= omega2 regular, their proper aleph2-c.c. forcing P_kappa gives PFA(omega1) and 2^aleph0 = kappa. The proof of Lemma 1.18 says that P_kappa forces FA({Cohen})_(<kappa), the forcing axiom for Cohen forcing and fewer than kappa dense sets.
  *Consequence (PROVED HERE from that statement).* FA({Cohen})_(<kappa) gives cov(M) >= kappa = c. Hence u = c and **Mp fails in the Asperó-Golshani models**.
  For Asperó-Mota (TAMS 367 (2015)) I read only the abstract; the same finite-support side-condition method presumably adds Cohen reals generically (GUESS), which would again give cov(M) = c.
  *Stops:* the side-condition methods force too much Cohen genericity (cov(M) = c), exactly what Mp forbids (cov(M) <= u < d).

* **R21. What realising each kind of group B row would answer.** 05:14:38-05:15:14.
  *18 rows with cov(M) > aleph1 = b (PROVED HERE).* Mp gives add = d >= aleph3 (R2), and Shelah's g <= b^+ = aleph2 gives g < add. So add(Menger) > max{b, g} = max{aleph1, g}. **Realising any of these rows proves the consistency of add(Menger) > max{b, g}**, which is the question of TBE-OP-0575.
    It would also give a strong P-point (E21 (2)) of character u >= aleph2 with d >= aleph3 and b = aleph1. I do not know whether such ultrafilters are known with these values.
  *31 Hu rows (b > aleph1).* By Theorem R, Mp gives u < g, which is a negative answer to Todorcevic's question (R6), or add > max{b, g}, which is TBE-OP-0575 again.
  *Methods excluded so far (all PROVED HERE, conditional where marked).*
    - finite-support and mixed-support iterations with Cohen reals at cofinally many stages (Theorem C'), matrix iterations (R3, via C');
    - countable-support iterations (Proposition S: c <= aleph2);
    - products with aleph1 unbounding factors (Propositions K, P), and forcings with such a support structure (P');
    - the ccc u < d model of Blass-Shelah (R7), the u < a models (R14), the side-condition models of Asperó-Golshani (R20), and Gilton-Neeman's Theorem 1.4 model (R15);
    - not Sh:895: R19's conditional exclusion was withdrawn in R25, so it remains a lead.
  *Stops:* every known method for c >= aleph3 that I examined is excluded, except Sh:895, which remains a lead (R25). A model of group B needs a P-point-preserving construction of length of cofinality >= d >= aleph3 that is none of these (R16). The two target questions (TBE-OP-0575, Todorcevic's question) are of the same difficulty in my judgement, and I have not done better than reduce to them.

* **R22. Which group B row would Blass-Shelah 257 land in, and could its Mathias steps be made non-chain?** 05:15:14-05:15:59 (rereading the main lemma of Sh:257, dl46), writing to 05:16:14.
  *Read.* The main lemma extends ultrafilters U to U' in larger models so that Q(U) is a complete suborder of Q(U') and no Q(U)-name dominates a given unbounded g (their (1)-(3)). This is how they keep the delta Cohen reals from being dominated by fewer than delta reals, so d = delta.
  They remark that Q(U) adds a real dominating the ground reals unless U is a P-point with an extra property. That fits Theorem 1.1 of 1401.2283: M_U adds a dominating real iff U is not Menger.
  The value of b in their model is not stated in what I read. So I do not place the model in a row (no value inferred).
  *Could the u-chain be avoided?* In 257 the ultrafilter of character nu = u is the union of the U_zeta along the nu-chain of Mathias steps. That chain is what Lemma B and Theorem C' exploit. Building the same ultrafilter along a chain of cofinality delta = d would need fewer than u generators to be added at cofinally many of delta stages. That is impossible, since there are only u generators and cf(delta) = delta > u: they would all appear below some stage, after which Cohen reals (finite supports) destroy generation.
  *Stops:* the Blass-Shelah scheme is tied to a chain of length u by its nature. Any variant must keep the generators' stage bounded and then preserve them through a tail, which is the R16 requirement again.

* **R23. Literature search: any model of aleph2 <= b <= u < d (or cov(M) > aleph1 = b with u < d), with or without Mp.** 05:17:20-05:18:04. Two searches ("b = u = aleph2, d = aleph3"; "ultrafilter number less than dominating number with large bounding number").
  Found: papers on u at singular cardinals (arXiv 2508.07456, 2611.17643), d = u = aleph1 < c (in the search summary), and random-real models with d = aleph1 < u = c. **No model with aleph2 <= b <= u < d was found.**
  Blass-Shelah 257 gives u < d with prescribed values, but b is not stated in what I read (R22). So even the cardinal pattern of the Hu rows of group B (b > aleph1, u < d) is not documented in what I found, apart from Mp.
  *Consequence.* A realisation of a Hu row of group B would first need a model of aleph2 <= b <= u < d. The most likely source is a careful reading of 257's value of b. This is a concrete next step, not a solution. For the cov(M) > aleph1 = b rows, the pattern cov(M) > aleph1 = b with u < d is likewise undocumented in what I found.

* **R24. The value of b in Blass-Shelah 257 (the step proposed in R23).** 05:18:04-05:18:31. Read: the paragraph after the proof that u = nu, the Main Lemma statement, and the lemma "no real in V(alpha, omega) dominates r_alpha" with its set-up.
  *Read.* The models are V(beta, xi) = V[r_gamma : gamma < beta][s_n : n < xi]: beta Cohen reals, then xi Mathias reals. The ultrafilters are chosen so that **no real of V(alpha, xi) dominates the Cohen real r_alpha**, and this gives d = delta.
  They recall Canjar's theorem: Mathias forcing with U adds a real dominating the ground reals unless U is a P-point with no rapid RK-predecessor. So the U_zeta are of that kind, that is, Canjar (Menger) ultrafilters in the intermediate models.
  *b, attempt.* A family of aleph1 reals lies in some V(beta, nu) with beta < delta (delta regular > aleph1). The lemma only protects r_alpha against reals of V(alpha, xi), that is, models that do not contain r_alpha. So it does not say whether {r_alpha : alpha < omega1} stays unbounded in the final model.
  The finite-support iteration of length nu adds Cohen reals cofinally, so non(M) <= nu and b <= nu = u. Whether b = aleph1 depends on preservation of unbounded families by Mathias forcing with these ultrafilters, which by 1401.2283 Theorem 1.4 relates to the Hurewicz property of the U_zeta. I did not settle it.
  *Stops:* b in 257 is between aleph1 and nu, undetermined by what I read. Mp fails there in any case (R7). So 257 cannot realise a group B row with Mp, whatever its b.

* **R25. GUESS (i) of R19 checked against Sh:895, Definitions 1.15 and 1.17: it fails as stated.** 05:19:53-05:20:55. Read: Definition 1.15 (the approximations k), Remark 1.16 (3), Definition 1.17 (2), (3) (the orders <=_(K2) and <=^dir), Remark 1.18.
  *Read.* k1 <= k2 requires only that E_(k2) minus E_(k1) is bounded, below a threshold alpha(k1, k2), and that p_alpha[k1] <= p_alpha[k2] **for alpha in E_(k2) above alpha(k1, k2)** (1.17 (2) (a), (b)). Only the direct order <=^dir requires E_(k2) to be a subset of E_(k1) with threshold min(E_(k2)).
  Remark 1.16 (1) says that a sequence of approximations of length < lambda^+ reflects to length < lambda on a club, which works for fewer than lambda approximations at a time.
  *Consequence (PROVED HERE).* Along a cofinal sequence k_eps (eps < lambda^+), each alpha < lambda lies above the thresholds alpha(k_eps, k_zeta) for only some pairs. The clubs shrink only modulo bounded sets, and a sequence of lambda^+ clubs decreasing modulo bounded sets need not stabilise.
  So the argument of R19 ("the clubs are constant from some eps_0 on") **is not valid** for <=_(K2). It is valid only if the final generic contains a cofinal <=^dir-chain, which I did not find in the paper.
  *Correction.* R19's vertical chain is not established; R19's conclusion ("Sh:895 is excluded, given two GUESSes") is withdrawn as unfounded in its first GUESS. **R9 is again a lead.**
  *Stops:* whether the final forcing of Sh:895 has a vertical chain of length lambda covering the reals is undecided here. It is the one point on which this lead now turns, and Theorem C' would exclude it if such a chain carried Cohen reals.

* **R26. Direct chains in Sh:895.** 05:20:55-05:21:35. Read: Claims 1.22 and 1.23 (statement and the start of the proof).
  *Read.* Claim 1.22: if k1 <= k2, then an almost equal k'_2 (E_(k'_2) = E_(k2) minus an initial segment) satisfies k1 <=^dir k'_2. Claim 1.23: increasing continuous sequences of length < lambda, and of length lambda, have limits, direct limits for direct sequences.
  *Lemma (PROVED HERE).* A <=^dir-increasing sequence of length lambda^+ has eventually constant clubs. The clubs form a subset-decreasing sequence of subsets of lambda, each of lambda points leaves at most once, and lambda^+ is regular.
  So if the generic G_(P*) contained a cofinal <=^dir-chain, R19's vertical chain would exist and the R19 argument would apply. But Claim 1.22 makes each step direct only by cutting an initial segment of the club. Doing this lambda^+ times would empty the club unless the cuts stop, and nothing in what I read makes them stop.
  *Stops:* the generic is directed under <=_(K2), not obviously under <=^dir, so the question of R25 stays open here. To settle it one would have to read section 4 (Definition 4.7 onwards), in particular whether P* is dense in conditions with a fixed club.

* **R27. The horizontal chain of Sh:895, and what Mp needs from it.** 05:21:35-05:21:56.
  The final model's reals are the union of V[G n P_(k_eps)], eps < lambda^+, and each P_(k_eps) has size lambda, so each of these models has lambda reals (lambda^(<lambda) = lambda).
  *(a) (PROVED HERE.)* If cofinally many V[G n P_(k_eps)] have a Cohen real over them, then Theorem C' (applied to this chain of cofinality lambda^+) gives u >= lambda^+ = c, and Mp fails. So **Mp needs the version of Sh:895 with cov(M) = lambda**, which Shelah says the method can give.
  *(b) (PROVED HERE.)* Conversely, if cov(M) = lambda, then a covering family of lambda meagre sets lies in one V[G n P_(k_eps)] (lambda < cf(lambda^+)). So from that stage on, no real is Cohen over the horizontal stages, and Theorem C' does not apply horizontally.
  Lemma B horizontally gives only add <= lambda^+, which is no obstruction.
  So in the cov(M) = lambda version, Mp would require: (i) no vertical chain of length lambda with unbounded reals over its members (R25, R26: undecided); (ii) an ultrafilter with a base of size lambda, all of whose members are in one horizontal stage and which the later stages preserve. The later stages add no Cohen reals over that stage, by (b). (iii) d = lambda^+ = add(Menger).
  *Stops:* (ii) needs a preservation theorem for ultrafilters in the oracle-ccc framework, which Sh:895 does not have (its iterands are random, Hechler and MA_(<lambda) posets). Building it is a research project; I record the requirements and stop.

* **R28. What Sh:895 produces, and whether its cardinal pattern fits a Hu row.** 05:23:26-05:24:36. Read: Definition/Claim 4.6, Theorem 2.5, Remark 2.6, Observation 2.7 (statement).
  *Read.* Theorem 2.5: for lambda = cf(lambda) = lambda^(<lambda) > aleph2 and regular aleph1 <= kappa < lambda (with the stated cardinal arithmetic), P* * Q* forces c = lambda^+, p = lambda, MA_(<lambda), and a peculiar (kappa, lambda)-cut. Definition/Claim 4.6 starts from k* with E_(k*) = lambda and fixed stationary S; the conditions of P* lie above k*.
  *Fit (PROVED HERE from these values).* p = lambda gives b >= lambda and u >= lambda. Mp would need u = lambda < d = lambda^+ = c and add(Menger) = lambda^+. Since b <= u = lambda < d, b = lambda. With lambda >= aleph3 here (lambda > aleph2), this would be a Hu row with b = u = lambda >= aleph3 and c = lambda^+ >= aleph4.
  The rows of group B also include b = aleph2. Shelah's Remark 2.6 (3) says that lambda = aleph2 is not covered by 2.5 as it stands, with a suggested change.
  *Stops:* the Sh:895 models as published do not mention ultrafilters, so u is not determined. Realising Mp there needs the preservation theorem of R27 (ii). The lead is now specific: a lambda-oracle-ccc construction with MA_(<lambda), cov(M) = lambda, and a lambda-generated P-point preserved from some horizontal stage on. Not attempted further.

* **R29. The preservation requirement R27 (ii), tested against the MA_(<lambda) steps.** 05:24:36-05:25:11.
  *Worry.* MA_(<lambda) needs, among others, Cohen forcing as an iterand. A Cohen real over a model containing the base of W splits every base member (Theorem C' proof), so W would stop generating an ultrafilter.
  *Check (from the structure read in R19, R25).* In Sh:895 an MA step is P[p_beta[k2]] = P[p_beta[k1]] * Q, with Q a name of a ccc poset of size < lambda. Its generic is generic over V[G n P[p_beta[k1]]], **a vertical piece of size < lambda**, and not over a horizontal stage V[G n P_(k_eps)], which has lambda reals.
    W's base has size lambda, so it is not inside a piece of size < lambda. So the worry does not apply directly. This agrees with R27 (b): with cov(M) = lambda, the later horizontal stages add no Cohen real over the earlier ones.
  *What is needed.* For eps beyond the stage containing W's base, the quotients P_(k_zeta)/P_(k_eps) must add no real that splits all of W's base modulo finite. A necessary condition (no Cohen real over the horizontal stage) holds by R27 (b). A sufficient condition would be a "P-point preservation for oracle-ccc quotients", which I do not have and did not find.
  *Stops:* no contradiction, and no construction. The lead of R9/R28 survives this test, which is evidence that it is a genuine lead and not an artefact.

* **R30. The 18 rows with cov(M) > aleph1 = b in the oracle framework.** 05:25:56-05:26:21.
  Sh:895 forces MA_(<lambda), so b >= lambda: it cannot give b = aleph1. Shelah's Question 0.6 asks what can be done with cov(M) < lambda or c > lambda^+, "with losses".
  *Specification (PROVED HERE, as necessary conditions from the results above).* A model of one of the 18 rows by an oracle-type ccc construction would need:
  - cov(M) = lambda = u >= aleph2 and d = add = c = lambda^+ (R2 and Mp);
  - steps that are "locally Cohen" (Cohen over pieces of size < lambda) to get cov(M) >= lambda, without MA for dominating-type posets, so that some omega1-unbounded family is preserved. Cohen-type steps do not add dominating reals, so this is not contradictory.
  - from some horizontal stage on, no Cohen real over the horizontal stages (R27 (b)), and preservation of a lambda-generated P-point (R27 (ii), R29);
  - no vertical chain of length lambda with Cohen reals over its members (Theorem C').
  *Check of consistency of the list.* cov(M) = lambda with lambda-sized horizontal stages lets the covering meagre sets sit in one stage. The local Cohen reals are generic over pieces of size < lambda only, and b = aleph1 is compatible with Cohen genericity. I see no clash among the requirements, but no construction either.
  *Stops:* this turns the 18 rows into a precise construction problem in the style of Sh:669/Sh:895, with an ultrafilter preservation theorem as its main missing piece. Not attempted further in this round.

* **R31. Oracle forcing as type omission: the P-point requirement fits its pattern.** 05:26:21-05:26:59 (search on oracle-c.c. and P-points, then rereading Sh:895 Remark 1.16 (7) and Claim 4.10 (a)).
  *Found (search summary of Shelah's abstracts, PUBLISHED, not read).* The oracle chain condition is a method for omitting types in iterations of length aleph2: one promises that no real satisfying aleph1 given conditions will be added later. *Read in Sh:895.* Remark 1.16 (7): "the omitting type argument here comes from using the strategies". Claim 4.10 (a) is an omitted type of size kappa + lambda: no real lies between the eta_i and the nu^alpha (the peculiar cut).
  *Observation (PROVED HERE).* "W n V_delta still generates an ultrafilter" says exactly that a type is omitted: the type p(x) = {x n B_alpha and B_alpha minus x are infinite : alpha < lambda}, with B_alpha a base of W. It has lambda conditions, like the cut type of Theorem 2.5.
  MA_(<lambda) does not realise it: a poset of size < lambda can only take account of fewer than lambda of the B_alpha, and MA for such posets adds reals generic over pieces of size < lambda.
  *Assessment (GUESS).* The machinery of Sh:895 omits a lambda-type of reals in Theorem 2.5. Omitting the splitting type of a lambda-generated P-point looks structurally parallel. If it works, the R27-R30 requirement list for Hu rows of group B (b = u = lambda, c = d = lambda^+) is in reach of that machinery, except for Mp itself, which would still need proof in the model.
  *Stops:* I have not checked that the strategies s_delta can be chosen for the splitting type. The peculiar cut uses specific properties of <=*, which an ultrafilter type need not share.

* **R32. Even given a model, how would Mp be proved there?** 05:29:19-05:29:38.
  *Known proofs of Mp (from earlier rounds: menger-alpha.md 7.6 (a1) on Zdomskyy 1806.10385; 1303.3597 Theorem 4.7 read in E16).* Zdomskyy's proof in the Miller model uses u < g in his Lemmas 3.5-3.7, and the model in his Lemma 2.4. MTZ prove productivity only for the class K_d, under u < g. 1903.03170 Problem 4.3 asks whether u < g alone gives Mp. I know of **no proof of Mp that does not use u < g.**
  *Consequence for the 18 rows (PROVED HERE).* There u < g fails: u < g gives b = u, but b = aleph1 < aleph2 <= cov(M) <= u. So a realisation of any of the 18 rows needs a **new method of proving Mp**, beyond the model's construction.
    The natural candidate is to prove Mp from u < add plus a model-specific property, in the way Zdomskyy combines u < g with his Lemma 2.4. Theorems A and B are the u < add parts that are available. The missing part is productivity for Menger sets that are not in K_d.
  *For the 31 Hu rows.* There u < g is possible, but it needs u = b > aleph1, which is Todorcevic's question (R6). Without u < g we are in the situation of the 18 rows.
  *Stops:* the realising side needs two new things: a construction (R16, R27-R31) and a proof of Mp in it that does not use u < g. I have neither.

* **R33. A proof method for Mp without u < g: MTZ's Theorem 4.7 under u < add.** 05:29:38-05:30:03 (rereading MTZ 4.6-4.7 from dl16 at 04:56, now checking each step under u < add).
  *Theorem K (PROVED HERE, adapting 1303.3597 Theorem 4.7).* Assume u < add. Then every member of the class K_d is productively Menger. (K_d is the least class containing singletons, closed under unions of fewer than d members, and containing C whenever C minus U is in K_d for every open U containing some fixed countable D.)
  *Proof, step by step.* Induction on the construction of K_d.
  - Singletons: trivial.
  - Unions of fewer than d members: by add = d (Theorem A (3)) in place of their Corollary 4.5. If each C_i x Y is Menger, then so is the union of these, since there are fewer than add of them.
  - Case (3). Let Y be Menger, K a metrizable compactum containing C, and U_n covers of C x Y open in K x Y. D x Y is Menger (D is countable), so finite F_n of U_n cover D x Y, with union U.
    The projection M of the closed set (K x Y) minus U to K is a continuous image of a closed subset of the Menger space K x Y, hence Menger. It lies in the G_delta set K minus D.
    Theorem A (2) (in place of their Theorem 4.4) gives compact K_alpha (alpha < u) with M inside their union inside K minus D. Each C n K_alpha equals C minus (K minus K_alpha), and K minus K_alpha is open and contains D. So C n K_alpha is in K_d at an earlier stage, and (C n K_alpha) x Y is Menger by induction.
    There are u < add of these, so their union, which contains (C minus U) x Y, is Menger. Finite F'_n then cover it, and F_n u F'_n cover C x Y. QED
  *Consequence.* **u < add, together with "every Menger set of reals is in K_d", implies Mp.** This is a route to Mp that avoids u < g. It is the u < add version of MTZ's reduction through their Problem 4.8. For the 18 rows one would need a model of u < add in which K_d exhausts the Menger sets.
  *Stops:* no such model is known to me. In models with Luzin- or Sierpinski-type sets K_d is not all of Menger, but those need cov(M) or non(N) large, and cov(M) <= u < d keeps cov(M)-Luzin sets out.

* **R34. When does K_d contain every Menger set (the hypothesis of Theorem K)?** 05:30:41-05:31:28.
  *(a) (PROVED HERE.)* Under u < add, every Menger X lies, for any compact metrizable K containing X, in a union of u compact K_alpha inside K (Theorem A (2) with G = K). Then X is the union of the u < d sets X n K_alpha, each closed in X and so Menger. Since K_d is closed under unions of fewer than d members, **X is in K_d if every Menger subset of every compactum lies in K_d.** This is circular as stated, since X itself is a subset of a compactum. So the useful form is a rank condition.
  *(b) A sufficient rank condition (PROVED HERE).* Call a Menger set *reducible* if there is a countable D in X such that, for every open U containing D, X minus U is a union of fewer than d Menger sets that are each "smaller" in some well-founded sense, for instance of smaller Cantor-Bendixson-type rank relative to a fixed compactification. If every Menger set is reducible, then by induction on the rank every Menger set is in K_d, and Mp follows from Theorem K.
    Concentrated sets (rank 1 over D) and sigma-compact sets are reducible. So are the W-scale sets of 1603.03361 Theorem 5.3, via d-concentration. (The sets of E10 are concentrated on a sigma-compact set, not on a countable one, and I have not checked them.)
  *(c)* A model in which every Menger set is reducible needs to exclude "Menger sets with a perfect kernel of non-reducibility". In the Miller model this is the question of MTZ Problem 4.8 (Zdomskyy proved Mp there by other means). I did not search whether Problem 4.8 has since been answered.
  *Stops:* this turns Theorem K into a structural target. It does not provide a model. For group B, it would need a model of u < add with this structure, which is the construction problem of R27-R31 again.

* **R35. Does the oracle lead cover b = aleph2 (c = aleph3)?** 05:32:30-05:33:15. Read: Context 1.1, Claim 3.2 (statement), Remark 2.6 (3).
  *Read.* Context 1.1 allows lambda = cf(lambda) > aleph1 (and with changes lambda >= aleph1), so the general iteration theorem covers lambda = aleph2. Remark 2.6 (3) locates the difficulty at lambda = aleph2 in Claim 3.2 (2), which needs cf(delta) > aleph1 for the ccc of the specific poset Q_eta that fills the peculiar cut.
  *Consequence (PROVED HERE from these statements).* The lambda = aleph2 restriction belongs to the cut application, not to the framework. So the lead of R9/R27-R31 applies with lambda = aleph2 as far as the framework goes. It would give the Hu rows of group B with b = u = aleph2 and d = c = aleph3, the smallest values that group B allows (R2).
  *Stops:* only the framework's range was checked. The ultrafilter-preservation step (R29, R31) is the open part of the lead at every lambda.

* **R36. Where the ultrafilter would enter Sh:895: COM's strategies.** 05:34:01-05:34:54. Read: Definition 1.11 (the games a_(delta, gamma)), Remark 1.12, Definition 1.13.
  *Read.* Every application of the framework is made by choosing winning strategies for the player COM in the games a_(delta, gamma) (Remark 1.12). The examples are the "lazy man" strategy (amalgamate as a product over the common part, P_(q_beta) = P_(q_0) x_(P_(p_0)) P_(p_beta)), "becoming lazy later", and "definable forcing" strategies. Remark 1.16 (5) adds that the strategies are what preserves the ccc at limits of cofinality aleph1.
  *What the ultrafilter needs (PROVED HERE as a reformulation).* To keep W n V_delta generating an ultrafilter, the amalgamations must not add a real splitting all base members. With the lazy strategy, P_(q_beta) is a product over P_(p_0). If both factors add reals, the product can add reals that are generic for the product, and those may split W's base.
    For instance, if one factor adds a real unbounded over the other's extension, then the arguments of Propositions P, P' apply locally. Whether a Cohen-like splitting real appears depends on the factors, and the lazy strategy alone gives no control.
  So the missing ingredient is concrete: **a winning strategy for COM whose amalgamations add no real splitting a fixed lambda-generated P-point**, at stationarily many delta. This is the analogue, for P-points, of the cut-preserving strategy of section 4 (via Claim 3.2 for Q_eta).
  *Stops:* I did not try to design such a strategy. This, together with a proof of Mp in the resulting model (R32-R34), is the realising programme for the Hu rows.

### 8.3 What is recorded (written 05:35:38)
- Recorded clock time, the union of the intervals in 8.1 and 8.2 taken from `date`: **excluding 31.0 min, realising 26.4 min. The 35 minutes per side was not reached on either side.** Section 8 runs from 04:26:33 to 05:35.
- Nothing here is called open on our own authority. T1, T2 and (I) hold in every known model of u < add (E33). Each excluding route stops at the character-d gap (E8-E32). Each realising route needs a new construction and a new proof of Mp without u < g (R16, R27-R36).
- PROVED HERE, with no second reader yet: Propositions E, I, N, O, T, W; Lemma D; Theorems C' and K; Propositions K, P, P', S; the reductions in E28 and E30-E31. Labelled GUESS: R31's assessment. Withdrawn: R4, R19 (i). Corrected in place: E18, E21, E28 (d), E32 (2).
- Theorems A and B are variants of Miller-Tsaban-Zdomskyy (1303.3597) Theorems 4.3-4.7. I found no version with u < add, and I claim no novelty.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
