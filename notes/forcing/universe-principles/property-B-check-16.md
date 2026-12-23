# Property B, sixteenth check: property-B-proof-side-6.md, section 9 and 3.1

Second reader, not the author. "NB" = `colouring-kept-notebook.md`, second task. Labels: READ (where), PROVED (here), LEAN (statement read, nothing built), MEMORY.
Not judged: 7.3, that is A in the CH row.

## 0. Errors and omissions first
No step is false. To repair or add, in order of weight:
1. **3.1, towers.** The theorem supposes that each N_x contains the sequence of the earlier models. In a continuous tower this fails at limits x. There N_x is the union of the earlier ones, and a condition generic for all of them is generic for N_x. So apply 3.1 to the successor members. One sentence is needed.
2. **Lemma B, y\*.** That an ultrafilter of positive sets exists needs: the sets which are not positive form an ideal. It is true: if X u Y is positive, X or Y is in a member of M_m for infinitely many m, hence for all m, as the M_m decrease. O^c and finite sets are not positive, so O is in y\* and y\* is nonprincipal.
3. **9.2, "every isomorphism".** h must fix K_0 with its indexing, U and the sequence (R_i). So these have to be parameters of the poset, as NB says for one relation. With the relations left out, the isomorphism fixes only the order.
4. **Lemma 4 for all ultrafilters of V.** Used for y\*, which is not in K_0. The proof is unchanged, but H is then a name for a set of ultrafilters of V, and the recursion in Lemma 2 decides its members in V. Lemma 1 (a) likewise, by density for one given y in V.
5. **9.3 (d), cell 9.** This is the only cell whose cardinals are not a Lean theorem for the same iterands: the Lean row has a random model. It rests on file 3, 1.5, confirmed in check 4.
6. **9.3 (c)** is relative to the Main Theorem of the notes of Eisworth and Moore. I read its statement, Definition 8.3 and the proof (their section 8), and followed it; I am not a referee of it. The definition agrees with what 9.3 (b) proves; it does not ask that the sequence be in N_1.
7. Section 0, items 3 and 4, and 6.4 of the manuscript are out of date.

## 1. Search for a contradiction
* *The configuration of 2.5.* D = "a point of H' is added" is dense. If the constraints for f and h(f) excluded H', step (i) for D would give a point of H' in O_n. So by 9.2 the configuration does not occur. The reason is visible: the targets are points y below d, near which both sides agree, and only the choice among them is made on the sides.
* *Domination.* My own attempt (`far-relations-pic.md`) stopped because for a promise (W_a) the levels from which on W_a is kept are functions of j, and with b = aleph1 no uncountable set of such functions need be bounded. Here only the countably many sets M_1, M_2, ... occur, so "one m for uncountably many a" is a countable pigeonhole. A family like a scale would give, by the recursion of Lemma 3, a free sequence of R. So b is not used, correctly.
* *Where the hypothesis enters.* For a relation with a free sequence Lemma 3 fails, so nothing is claimed for all compacta.
* *Weak diamond.* X alone cannot refute SA or B: CH with A and B is consistent (Dow and Eisworth, as recorded in `ch-A-B`).
* *Parametrised diamonds.* The diamond for s refutes A (READ, `compact-convergence.md` as cited in the manuscript), and it holds in many models with s = aleph1 obtained by iterating definable posets. P depends on U and K_0 and is not definable, so these theorems do not apply. The entries claim SA and B, not A, so that rule gives no conflict in any case.
* *Tool.* I closed the 15 entries under the rules at the levels ordinary, checked and paper. No contradiction.

## 2. Theorem 9.2
**Correction 9.0.** Needed and harmless. R_J, J finite, is again a relation of V; it has no free sequence in V1 by 2.2.1, in which compactness of K_R is used in V1 with the reals of V1, which are those of V.
**Towers.** For fixed j only finitely many (E_e,r_e) and the finite set I_j are used, so the recursion of length omega^omega is in N; U n N is closed under the pseudointersections needed, by elementarity. b^j_{x+1} is almost contained in the b given by Lemma 5 for r_e|b^j_x. CORRECT.
**M^j_r(O).** y contains V and b^j_x, so O. Monotone in O and, with the same x, decreasing in r. omega is usable. CORRECT.
**Lemma A. CORRECT.** The point to attack was that a family found in N serves for R_{h(I_j)}.
 * "The countable family (O_k,K_k) has the property of Lemma 3 for all sets G" is a statement about the family, y, the sequence (b^j_z) and R_{I_j}. It is true in N for these parameters. h maps it to the same statement on R_{h(I_j)}, with the family, y and the sequence unchanged (countable sequences of reals; y = k_v with v < d; K_0 fixed). By elementarity of N' it is true, for *all* G, also G outside N'.
 * y << V is the same on both sides, as V and a witness F in y can be taken in N. y <<_J G gives y << G for R_{I_j}, or R_{h(I_j)}, as J is contained in the index set. So y << V n G there.
 * z < x + omega^r and z >= x give z + omega^r = x + omega^r. So the rank r is not lowered. y' is in D_0, since a pseudointersection of K_k and the b^j_z is found in N. O_k is in N. V n b^j_z is almost contained in V n b^j_x, so in O.
**Lemma B. CORRECT**, with item 2 above. *Lemma 3 with "positive"* (PROVED, checked line by line). Good pair: R(O^c,K), K positive. (a) If K' << O' << O, O' contains a positive set, so (O,O') is good. (b) If the countable family of the pairs used so far fails for some W with y\* << W, then O' \ W is in a member of M_m for each m and each such O', so it is positive. As W^c is far from V'_a, (O_{s,t} \ V'_a, O' \ W) is good. (c) For t empty the K is an intersection of members of y\*. (d) So all finite intersections are positive, hence infinite, and (V'_a^c, F'_a) is a free sequence. The property of S used in the old proof was only (b), and there one set b in S was enough to fail; here one m. 
 Countably many pairs (k,m) serve uncountably many a, so one pair does. K_k positive gives for each r infinitely many j with a point of M^j_r(O) containing K_k. Then Lemma A, for j with J in I_j. The bound of Lemma 4 is in U n N = U n N', and y\* contains S.
**Lemma C. CORRECT.** R(W,C') gives G with R(W,G^c), R(G,C'); W in y\* is the witness for y\* << G.
**(i). CORRECT.** The list (E_e,r_e) is fixed before the construction; p_n is given when j is chosen, and there are infinitely many j with M^j_{r+1}(O_n) not empty. So j can be above the index of (E,p_n) and above m_n. y contains b^j_{z+1} because z + 1 < x + omega^{r+1}. T is countable and in N, so q is in N, and new points have index below d. They contain b^j_z because the condition extended is p_n|b^j_z. By the same x and V they lie in M^j_r(O_n): the rank drops by one inside this step only. It is not accumulated: O_{n+1} is usable for every rank.
**(ii), (iii), lower bound. CORRECT.** Later points lie in M^j_r(O_l), l > n, j,r >= m_{n+1}, so in M^j_r(O_n), and contain G. So the same uncountable set of a serves all later points. For a promise of h(p_m) the restriction to the a good for h(p_{n+1}) is in N'. Supports: l_{h(i)} = l_i; a common index is fixed by h. All constraints from Lemma C are on points only, so C_n need not be in N.
**Simpler by my method?** No. The frame is the same as in `weak-diamond-more.md` 6.3; the rank omega^r, the same for all j, replaces the domination which I needed and which is not available here.

## 3. 9.3 (b) and 3.1
**9.3 (b). CORRECT.** Everything about points and reals of N_0[G\*] is decided by G\*. O_n is a real of N_1. On side l the statement "there are G and m such that ..." has parameters in N_1[G_l] and is true in V[G] for G containing G_l, so there are such G, m in N_1[G_l], and G is a real of N_1. So O_{n+1} is in N_1 and the next side can be treated. For countably many sides, by bookkeeping. The whole sequence need not be in N_1. The lower bound is formed in V[G], where the sequence (O_n) is available, because P_a adds no reals. For Q: one pseudointersection serves all sides.
**3.1. CORRECT**, with item 1. *A => B:* the new parts are listed by CH; the promise of the y_a, W_a, thinned to E = {a : y << W_a}, contradicts A(e). y contains S, as required, and the bound b. *B => A at limits:* p_n in M_j is extended in M_{j+1} by B for the shorter chain between, with O_n in the new points; y_n contains U n M_{j+1}, and O_n need not be in M_{j+1}. When the bound b' lies in a later M_k, the condition is first moved into M_k by the consequence of B for the sets O_n n W_a; so the points added before b' is respected also lie in W_a, for uncountably many a. This is the delicate point, and it is treated. *Joint poset:* only finite J occur at each step. So P is < omega1-proper.

## 4. 9.3 (c), CH without Souslin trees
Q, P, Q_T are totally proper, < omega1-proper and aleph1-iterable (Q_T: notes, 7.4 and 7.15, as read by the author), with the pic (7.2 there: h fixes the nodes below d; correct as written, given Lemma 7.17 of the notes). CH and 2^aleph1 = aleph2 give the list of all trees. FP by 2.4: names r_x for the reals of V_a, antichains of size at most aleph1, a club of a, cofinality omega1; no diamond is used, since all relations are treated at each stage. So **SA, E, J, B hold with CH and no Souslin tree.** A is not covered by this proof.

## 5. 9.3 (d), the fourteen rows
*General.* |I| <= 2^aleph1 = aleph3 and aleph3^aleph1 = aleph3, so 2^aleph1 = aleph3 stays, by the aleph2-c.c. Reals appear cofinally, so c = aleph2. X holds. No Souslin tree: a tree of the last model is in some V_a, and R kills all trees of a stage. X => E (LEAN `X_imp_E`), E => J (LEAN `E_imp_J`), FP => SA (LEAN `SA_of_splittingFarHasFreeSequence`), SA and J => B (LEAN `SA_and_J_imp_B`). **So J holds in each of the fourteen rows, through X alone.** ~C, ~Co follow from X.
*Cardinals.* Q is countably closed and P totally proper, so each one step condition for reals holds with the lemma which the library uses for R:

| Cell | Values to be kept | Why |
|---|---|---|
| 3, 7, 8 | b (and s, or non(M)) = aleph1 | `TotallyProper.rowPreserving` |
| 4 | b, cov(M) = aleph1 | `TotallyProper.preservesPPoints` |
| 9 | s, b, cov(M) = aleph1 | intervals: rowPreserving; cov(M): file 3, 1.5 (b), (c), trivial for no new reals |
| 10 | s, b, cov(M), non(M) = aleph1 | `hasLaverProperty_of_totallyProper`, rowPreserving |
| 11, 12 | d = aleph1; in 12 non(M) = aleph1 | `givesBounding_of_totallyProper`, rowPreserving; all partitions of a stage by `promisePoset` (`promisePoset_isPicIn`) |
| 11P, 12P | d = aleph1, the partition; in 12P non(M) = aleph1 | `preservesLines_of_totallyProper`, rowPreserving |
| 1 | none at aleph1 which X does not give | b, s, cov(M) > aleph1 by Mathias and Cohen reals |
| 2B | cov(M) = aleph1, Borel | Laver property of the whole iteration; Borel's conjecture as written out in `perfect-normality-check-16.md`, section 5 |
| 5 | s = aleph1 | `TotallyProper.rowPreserving`; Hechler step as in the library (`supplies_hechler_rowPreservingFor`) |
| 6B | s, cov(M) = aleph1, Borel | as 5 and 2B |

Lower bounds (values > aleph1) come from the reals added cofinally, and need only the aleph2-c.c. ~Z: in cells with b = aleph1, and with cov(M) > aleph1 (LEAN lemmas used in `ProperModels/`). ~Pa: from d > aleph1, except 11 and 12.
*List of rows.* By the code of `tools/universe_rows.py` each of the 15 entries fixes all thirteen exact values, each is one of the 101 rows, and it is the row of the library's model of that cell (`realised_*_noTree_power`, for cell 8 `realised_noSouslin_cohen_power`, for cell 9 `realised_random_keeping_power`, for CH `realised_continuumHypothesis_souslinHypothesis`). The fourteen are cells 1, 2B, 3, 4, 5, 6B, 7, 8, 9, 10, 11, 11P, 12, 12P. Cell 6 is not covered. A has no value in the fourteen.

## 6. Verdict
9.0, Lemmas A, B, C, 9.2, 9.3 (a)-(d) and 3.1 stand, relative to the pic theorem (Shelah), and (c) also to the Main Theorem of the notes. In `values-B-proof.yaml` I set `checked: true` for the 14 entries `*-power-noTree-B` and for `ch-noTree-A-B`. **From the last I removed the value A**, with a comment above it, because an entry can only be marked as a whole and A (7.3) has no second reader. Its id still says A. Nothing else was changed there.

Times (`date`, 23 December 2026, UTC): 04:02:23 to Wed Dec 23 04:08:48 UTC 2026. No Lean was built.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
