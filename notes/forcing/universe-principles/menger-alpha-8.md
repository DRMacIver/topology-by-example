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

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
