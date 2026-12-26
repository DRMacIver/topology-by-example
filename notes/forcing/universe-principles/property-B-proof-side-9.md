# Property B, proof side, ninth file: E with FP in the plain rows with b > aleph1

Labels: PROVED HERE = my proof, no second reader; READ (where); LEAN = statement read; MEMORY; LEAD = not proved. "File n" = `property-B-proof-side-n.md`; "NB" = `colouring-kept-notebook.md`, second task. W denotes a universe, K the poset of 1.1.

## 0. Results, errors first
1. **Error in file 8, 2.3, first bullet.** I wrote that for one relation and its copy only the choice of the start is new and "the rest is as in Lemma 6". That is not so: Lemma 5 gives in N a condition whose new points lie in a set open for *one* of the two relations, and the set needed is an intersection of two sets, one for each. This is the "two topologies" problem. A correct proof is in file 6, 9.2, which was written at the same time (section 3 here).
2. **My LEAD (pairs by Malykhin's theorem) is not needed as a new result:** it is Lemma 2.2.1 of file 6 (READ; the product theorem is LEAN there, `product_countablyTight_of_compact_t2`). I found it again before I had read that file.
3. **FP, SA, E, J, B hold together in the four exact plain rows 1, 2B, 5, 6B without Souslin trees** (2.1). The step from the power rows to the plain rows is PROVED HERE (1.2). The power rows are file 6, 9.3 (d), **which has no second reader**; everything in 2.1 depends on it and on the pic theorem.
4. Coins, pairs (A,W), or a new preservation theorem for E are not necessary: E comes from 2^aleph1 > c and is kept when 2^aleph1 is collapsed.
5. **Not reached:** cell 6 (random over a model of Martin's axiom), and cell 2 (not Borel, s, b > aleph1 = cov(M)), which has no recorded model at all. Rows with a Souslin tree are not treated: FP is obtained here only together with the posets against such trees.
6. Borel's conjecture does *not* give E (section 2).

## 1. From the power row to the plain row
**1.1** Let W satisfy c = aleph2 < 2^aleph1. K is the poset of partial functions of size at most aleph1 from omega2 to 2^aleph1. Decreasing sequences of length at most aleph1 have lower bounds, so K adds no new sequence of length omega1 of members of W; aleph1, aleph2 and c = aleph2 stay, and 2^aleph1 = aleph2 = c afterwards.

**1.2 Theorem (PROVED HERE).** *If W satisfies c = aleph2, FP and E, then W[K] satisfies FP and E.*
*Proof. E:* a Q-set of size aleph1 of W[K], all its subsets, and codes for the F_sigma sets are in W. So it is a Q-set in W. (Same argument: `axioms-check-8.md`, Proposition C, READ.)
*FP:* suppose that k forces that R is a splitting far relation without a free sequence. List in W the pairs of reals in type omega2. Build in W a decreasing sequence k_x, x < omega2, k_0 = k. At a step x+1 decide R for the x-th pair (A,B). If the answer is R(A,B), decide also a set C with R(A,C) and R(omega \ C,B). If A is infinite, decide also a pair which splits A. This is possible since K adds no reals. At limits x < omega2, of cofinality at most omega1, take lower bounds. *No lower bound is needed at omega2.* Let R* be the set of the pairs which some k_x puts into R. It is in W.
R* is a splitting far relation: each axiom concerns finitely many reals and is decided by one k_x. So by FP it has a free sequence (A_v,B_v), v < omega1, in W. The aleph1 many statements R*(A_v,B_v) are decided by one k_x, x < omega2. The finite intersection property is absolute. So k_x forces that R has a free sequence. Contradiction. QED
*Remark.* The proof uses only that a counterexample is a set of pairs of reals, and that a free sequence is an object of size aleph1. No reflection to a stage and no diamond is used.

**1.3** The other letters: K adds no reals and no sequences of length omega1. So s, b, d, cov(M), non(M), t, Pa, Z, MA(aleph1), and "there is a Souslin tree" keep their values (sets of size aleph1 and their witnesses are in W); X becomes false. Borel's conjecture: if it holds in W, a strong measure zero set of W[K] which is uncountable has a subset of size aleph1 in W; the witnesses are sequences of reals, so it would have strong measure zero in W.

## 2. The rows
**2.1 Theorem (PROVED HERE, relative to file 6, 9.2 and 9.3 (d), and to the pic theorem).** *FP, SA, E, J, B hold together in the exact plain rows of cells 1, 2B, 5 and 6B without Souslin trees.*
File 6, 9.3 (d) (READ) gives FP and SA in the power rows, c = aleph2, 2^aleph1 = aleph3: Mathias and Cohen (1), Mathias (2B), Hechler (5), Laver (6B), each with the joint poset for all far relations of a stage and the poset against all Souslin trees. X => E. Apply 1.2, 1.3. FP => SA, E => J, and SA, J => B are LEAN rules. QED
The same argument gives FP again in the ten plain rows with b = aleph1 of `property-B-check-10.md`, without diamond on S and without the pair (A,W); the ground model has 2^aleph1 = aleph3.
**Count:** 14 plain and 6 Q rows (1, 3, 5, 7, 8, and t > aleph1 without MA(aleph1)), **20 exact rows with ~BN, ~X, O and FP, SA, J, B**.

**2.2 What E needs in the plain rows with b > aleph1.** The clauses of `tools/universe_rows.py` (level paper) force E in none of them. The rules with conclusion E are X => E, F => E, SR => E and four with two or three premises. By X the 12 power rows with b > aleph1 and E have E for free.

| Plain rows (S and T) | Other values | Cheapest proof of E | FP, SA with it |
|---|---|---|---|
| 1 | s, cov(M) > aleph1 | power row, then K | S: yes, 2.1 |
| 2B | s > aleph1 = cov(M), Borel | the same | S: yes, 2.1 |
| 5 | s = aleph1 < cov(M) | the same | S: yes, 2.1 |
| 6B | s = cov(M) = aleph1, Borel | the same | S: yes, 2.1 |
| 6 | s = cov(M) = aleph1, not Borel | the same (a power model is recorded in Lean) | open; SA is *false* in some recorded models |
| 2 | s > aleph1 = cov(M), not Borel | no recorded model | open |

*Why the other cheap ways fail.*
* **Borel's conjecture:** the rows 2B Q and 6B Q have models with Z and an uncountable Q-set, in Lean (`realised_qSet_borel`, `realised_qSet_measured`, with and without Souslin trees). So Z does not give E.
* **Weak diamond:** the full one is equivalent to 2^aleph0 < 2^aleph1 (Devlin and Shelah, MEMORY), so it is false in every plain row. As the K-extension has the same sequences of length omega1 as W, what remains of it is exactly E and similar statements about objects of size aleph1.
* **Counting in the plain row itself:** 2^aleph1 = c allows a Q-set as far as cardinals go; the Q rows differ from the plain rows in nothing else.
* **F => E:** F holds in recorded models of ten of these rows, but it is a stronger statement, proved there by other means.

**Checked with the tool:** SA is consistent with all six S rows of the table, and J and B follow in each.

## 3. The pair lemma and two topologies (first part of the question)
**3.1 What I found before reading file 6 (PROVED HERE, a variant).** Force with *separate* generic ultrafilters U_i on omega, one for each relation R_i (countable supports). For finite v and a joint promise y_a, W_a (a in an uncountable set) there are b^i in U_i such that each y in the product of the K_0 with b^i in y^i is in uncountably many of the products of the W^i_a.
*Proof.* Let T be the set of the y for which this fails and suppose that it meets each product of members of the U_i. Then the point z = (lim along U_i) of the product X of the compacta is in the closure of T. X is countably tight (Malykhin), so z is in cl T' for a countable T' in T; T' is in V. By density there are b^i in U_i with the product of the cl b^i contained in cl T': otherwise a smaller choice of the b^i, *one for each coordinate*, forces z out of cl T'. For large a the point y_a is in this product, so the product of the W_a^i meets T'. So one member of T' is in uncountably many. Contradiction. QED
With one common U and one common sequence of points, as in file 6, the diagonal makes even this unnecessary, and the lower bound is simpler. So file 6 is the version to use.

**3.2 The trick of `weak-diamond-more.md` 6.3, step 3 (READ, with items 3-5 of `perfect-normality-check-16.md`).** Relatively open sets from N are shrunk in turn for the two topologies. The bound for the points which may still be used, "one b'_k for uncountably many promised sets", comes there from (q3), that is from b > aleph1 in the last model by reflection, *for a base of size aleph1 which is fixed beforehand*. A far relation on the reals of the last model needs up to aleph2 sets W; those of stage a are all in V_a, and a function which bounds the aleph1 functions belonging to them need not be in V_a. **Exact stop:** (q3) is not available for far relations. So this trick gives the common lower bound only for relations generated by aleph1 fixed pairs.

**3.3 File 6, 9.2 removes the obstacle in another way.** It builds inside N towers of length omega^omega, closed under the function of Lemma 5, and uses up one rank for each dense set. I read Lemmas A and B and step (i) of the construction with care, not the rest:
* *Lemma A:* the witness F of "y <<_{I_j} V" can be taken in N, as y (by its index) and V are in N; so the relation passes to the other side. z + omega^r = x + omega^r holds for x <= z < x + omega^r. Correct.
* *Lemma B:* the sets which are not positive form an ideal, since the M_m decrease; so y* exists. It contains S, as the points in M_m contain b^j_0, hence d_j, for j >= m. Correct.
* *Step (i):* y contains b^j_{z+1}, which is almost contained in the set of Lemma 5 for r_e|b^j_z; new points contain b^j_z and V', so they are in M^j_r(O_n). Correct.
**I found no error in these places. This is not a second reading of file 6;** Lemma C, the lower bound and 9.3 were only read through.

**3.4 By-product (LEAD).** Since one sequence serves for countably many families which agree on N, the symmetric form of the coins (file 8, 2.3) should also work: the joint poset for *all* relations of a stage does not change when one coin is changed. This would give E without 2^aleph1 > c. It is more expensive than section 1, and I did not write it out.

## 4. What to check first
1. File 6, 9.2 and 9.3 (d), by a full second reading: everything in 2.1 depends on it. 2. 1.2: that K decides all pairs in omega2 steps without a bound at omega2. 3. 1.3 for Z.
No values file was changed, no build was run.

## 5. Log (`date`, 23 December 2026, UTC)
| Work | Times |
|---|---|
| reading `weak-diamond-more.md` 6, check 16, check 13; list of the rules for E and of the rows | 03:58:33 - 03:59:00 |
| pairs by Malykhin (3.1), two topologies (3.2), coins again | 03:59:00 - 04:03:03 |
| table of the rows, F, Z | 04:03:03 - 04:03:19 |
| reading file 6, sections 2.2 and 9; 3.3; the collapse, 1.2 | 04:03:27 - 04:04:08 |
| check with the tool | 04:04:08 - 04:04:13 |
| writing | 04:04:57 - 04:04:57 |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
