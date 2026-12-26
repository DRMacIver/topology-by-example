# Referee report on `property-B-proof-side-8.md`, section 1 (cells 3 Q, 7 Q, 8 Q), and `property-B-proof-side-9.md`, 1.1-1.3 and 2.1 (the collapse; plain cells 1, 2B, 5, 6B)

Material: both manuscripts; `property-B-proof-side-7.md` (1.2, 2.3, 3.1, 4.1, 4.5); `property-B-check-10.md`; `property-B-check-13.md`; the list of results in `j-and-t.md`; `property-B-proof-side-6.md`, section 9 (read through for its statements, not checked); Lean, statements only: `UniverseProperties/Definitions` (E, J, B), `Translations` (`E_iff`), `SequentialBRules` (SA), `SequentialModels/FarRelation` (FP), `QSetExtent` (Q-sets), header of `BoundedQSet/Ground`. Citations are marked READ (where) or MEMORY. No paper was opened, no build was run.

**Result.**
* File 8: the three Q rows stand. Every step of section 1 which they use is right; 1.5 with 1.6 is CORRECT AFTER REPAIR, the others CORRECT. Three entries with `checked: true`.
* File 9: the collapse theorem 1.2 is CORRECT. The four plain rows follow **if** the power rows of file 6, 9.3 (d), are right. `property-B-check-16.md` did not exist when I looked last (time in section 8), so their four entries are *not* marked as checked.
* Section 2 of file 8 (coins for E) and sections 2.2 and 3 of file 9 are not judged here.

## 0. Points to correct, most serious first
1. **File 8, 1.5 and 1.6, the hypothesis of the limit theorem.** File 7, 1.2 wants iterands which keep a test for each N. K * M(U) is shown to keep (U), and only from (U). So the order of the argument has to be stated: by induction on c <= omega2, (U) holds in V[G_c]. Repair in section 3.
2. **File 8, 1.5, conventions.** X'_{t,n} is chosen only for t among the first n finite sets; for other t put X'_{t,n} empty. u = empty set is allowed, and pieces D_j may be empty. A is a K-name; first strengthen F so that it decides A. With this the proof is complete (section 3).
3. **File 8, 1.7, "S_Y adds Cohen reals (a finite F leaves infinitely many free places)".** True, but the reason is too short. Proof in section 5. Not used for the rows.

## 1. Search for a contradiction with known theorems: none found
* *b = aleph1 < s = cov(M) = aleph2* (3 Q): b < s is consistent (Shelah, MEMORY), Cohen reals can be added. s <= d, s <= non(M) and cov(M) <= d (MEMORY) are respected in all rows. 7 Q: s = b = aleph1, cov(M) = non(M) = d = aleph2. 8 Q: non(M) = aleph1, cov(M) = d = aleph2, as in the Cohen model.
* *A Q-set of size aleph1 with non(M) = aleph1, or b = aleph1.* If non(M) = aleph1, some set of size aleph1 is not a Q-set; nothing is said about one fixed set. The library has models of all three rows (`realised_qset_largeSplitting_noTree`, `realised_qset_narrow_noTree`, `realised_qset_noTree`, seen through the tool).
* *Steps of a tower which form a Q-set, against J.* This is the most dangerous point: the complements of the B_i are an increasing tower, and A_i is almost contained in the step B_i \ B_{i+1}. J fails if some tower has steps which can be *separated*: W almost contains those in one class and is almost disjoint from the others. S_Y gives a W with W n A_i finite for i in Y and only infinite for i not in Y. So no conflict; and by file 7, 3.1 (sigma-centred posets keep good pairs) S_Y cannot do more under CH. The analogue is known: a Luzin family is a Q-set under MA(aleph1), and its Psi-space is not normal (MEMORY).
* *Fedorchuk's compactum.* s = aleph1 and 2^aleph1 = c (7 Q, 8 Q) give an infinite compactum without convergent sequences (MEMORY). It need not be completely normal or countably tight, and SA is recorded with the same cardinals in the plain cells 7 and 8 (check 10, READ).
* *J is recorded as false* in other models of 7 Q and 8 Q (`nsv-qset-random-noTree`, `nsv-qset-cohen-noTree`). They start from c = aleph2 with a sigma-centred NSV tower (`j-and-t.md`, READ). Here V satisfies CH. So J is not decided by these rows.
* *The tool:* the three assignments are among the 101 rows; with C2, J, SA they are consistent at the levels lean, ordinary, checked and paper, and B is forced. Of the recorded models in the three rows none has a value of SA or B.

## 2. File 8: the tower, the tests, the coding
**1.1: CORRECT.** Under CH list the h_i; choose B_{i+1} in B_i so thin that next(B_{i+1},k) > h_i(k) for infinitely many k and B_i \ B_{i+1} is infinite, A_i = B_i \ B_{i+1}; pseudointersections at limits. If B_j is almost contained in B_i, then next(B_j,k) >= next(B_i,k) for all large k; so a good i may be replaced by a later one.
**1.2: CORRECT.** "There is a good k >= m" depends on the values of h (and s) at one k, so it is open; the sets of the h and of the pairs (h,s) are closed. B_d and x are not in N, and need not be (file 7, 1.2). T0 for N follows from (U) by elementarity, as i in N means i < d. Conversely, for a name h and p take N with both in it and the generic q: T0 for N[G] gives the good index d. Start of T1: for h, s in N the set of the finite sequences which extend s(t), t of length k >= m, k good for h, is dense, and it lies in the countable model over which x is Cohen. Start of T2: clear.
**1.3 (a): CORRECT.** Conditions with the same s are compatible, any finite number of them. For l not in Y, A_l minus finitely many A_i is infinite, so W n A_l is infinite by density. That W n A_i is finite is an F_sigma condition on A_i.
**1.3 (b): CORRECT.** The attack was: conditions (t,F) outside N, and which points the extension taken in N may use.
* F_0 = F n N is a finite subset of N, so it is in N; t is in N. The functions k -> (z_k u_k, F_k), H, s* can be chosen in N. H is one function in N, not one for each F_1.
* z_k adds only zeros to t, so (z_k,F_0) <= (t,F_0). Below it u_k is 0 at the points of A_i, i in F_0.
* A member i of F_1 is a countable ordinal outside N, so i >= d. Then A_i is contained in B_i, and B_i is almost contained in B_d (also for i = d). F_1 is finite, so one m' serves. next(B_d,k) > H(k) says that B_d has no point in [k,H(k)), and u_k is defined inside this interval. So no A_i, i in F_1, meets it, and (z_k u_k, F_k u F) is below (t,F) and below (z_k u_k,F_k).
* So it forces the decided values, h(k) < H(k) < next(B_d,k), and x extends s*(x|k) = s(x|k). In T2, [k,h(k)) lies in [k,H(k)).
* (t,F) and m were arbitrary, so every generic filter has infinitely many such k. S_Y is ccc and Y is in N, so each condition is N-generic. At a stage c the same is done with N[G_c] and Y in V[G_c]; N[G_c] has the same d.
* T1 treats x and B_d with the *same* k, which is what "jointly" needs.

*Pairs for J:* the sets of conditions with fixed s are linked, so file 7, 3.1 applies (READ, checked in check 13): the pairs stay good for N[G], for every N.
**1.4: CORRECT.** Q, P, R: an N-generic condition gives N[G] n V = N, and there are no new reals. Cohen: the poset is countable, so t is in N, and the extensions t_k decide h(k) and s on 2^k. Random: the conditions which bound a given name by a function are dense (MEMORY), so each h in N[G] is below some H in N everywhere; T0 and T2 for H give those for h. T1 is not claimed for random forcing, rightly.

## 3. File 8, 1.5: CORRECT AFTER REPAIR (points 1 and 2 above)
*K* is countably closed: the union of an increasing sequence of F_sigma filters is one. A filter generated by an F_sigma filter and one more set is F_sigma, so U is an ultrafilter. K adds no reals; under CH |K| = aleph1.
*The proof, checked line by line.*
1. If (U) fails after K * M(U), a condition forces for a name h that next(B_i,k) <= h(k) for all i and almost all k. F decides A, the sets X_{t,n} and the values. This is possible as K adds no countable sets. Two conditions (t u u,B), (t u u,B') are compatible, so the value for u is unique.
2. A set C which is positive for F contains a member of each X_{t,n}: F with C forces C into U, and (t, C without the points up to max t) has an extension deciding h(n); its new part u is a subset of C and is in X_{t,n}.
3. For C in F and pieces D_1,...,D_n some C n D_j is positive for F: otherwise the complements of all C n D_j are in F, and so is their intersection with C, which is empty. So C n D_j contains a member of X_{t,n} for each of the first n sets t. This is an open condition on (C,(D_j)), and C_n times the space of partitions is compact. So finitely many u suffice.
4. Z(t,m) is closed in 2^omega. The upward closed set generated by the intersections of members of finitely many compact families is compact. There are countably many pairs (t,m). So F'' is F_sigma.
5. *F'' is proper.* If not, a set C in F is covered by A_1,...,A_r, A_j in Z(t_j,m_j) (F is closed under finite changes; for r = 0 there is nothing to show). I is infinite, so some n in I is as large as needed: n >= r, all m_j; C in C_n; all t_j among the first n. Take the partition so that C n D_j is contained in A_j for j <= r and is empty for j > r; the points outside C go into D_1. The j given by 3 has, for every i <= r, a member of X'_{t_i,n} inside C n D_j. If j <= r take i = j. If j > r these members are the empty set, which lies in A_1 too; take i = 1. In both cases A_i contains a member of X'_{t_i,n}, n in I, n >= m_i. Contradiction.
6. For (t,A') in M(U), A' in U is not in Z(t,m). So some u in X'_{t,n} is contained in A', n in I, n >= m; then t is among the first n. With B in U for u, (t u u, A' n B without the points up to max u) is below (t,A') and forces h(n) <= g(n) < next(B_i,n). i was chosen in V, for one g. So h fails for this i.

*From (U) to the limit theorem (repair).* Claim: for c <= omega2, (U) holds in V[G_c]. Induction on c. *Successor:* (U) in V[G_c] is kept by the c-th iterand: S_Y, Cohen and random by 1.3, 1.4 and the equivalence in 1.2; K * M(U) by the above; the others add no reals. As N[G_c][G] is elementary, *each* N[G_c]-generic condition then gives T0 for the next model; so the iterand keeps T0 in the sense of file 7, for the tests B_d. *Limit:* file 7, 1.2 for the stages below c gives an N-generic condition below any given one which forces T0; then (U) holds in V[G_c] by the equivalence. QED
*M(U) adds a set not split by the old ones:* U is an ultrafilter on the sets of V[G_c], and the generic set is almost contained in each member of U. So s = aleph2.
*Agreement with the literature:* F_sigma filters give almost omega^omega-bounding Mathias-Prikry posets, and the ultrafilter generic for K is Canjar (Laflamme, Brendle, Guzman, Hrusak and others; MEMORY).
*Pairs for J:* K adds no reals; M(U) is sigma-centred by the stems. CORRECT.

## 4. File 8, the iteration: CORRECT
* *Chain condition.* All stages c < omega2 satisfy CH and 2^aleph1 = aleph2. S_Y, Cohen, random, K * M(U) have a dense subset of size aleph1; for K * M(U) use conditions of K which decide the pair (s,A). A poset of size aleph1 has the pic: the isomorphism is the identity on countable ordinals, so on the members of the poset in the two models, if a listing is in both (MEMORY: Shelah, Proper and Improper Forcing, VIII 2). P has size aleph2 and needs its own proof of the pic (check 10, 2.1 and 3.6, READ). R: tree poset of the library (accepted from checks 10 and 13). By the iteration theorem (MEMORY) CH holds below omega2 and P_{omega2} has the aleph2-chain condition. It has a dense set of size aleph2; nice names give 2^aleph1 = aleph2 at the end, as aleph2^aleph1 = aleph2. Cohen reals give c = aleph2.
* *Bookkeeping.* omega2 minus S has aleph2 stages. Each stage model has aleph2 subsets Y of omega1 and aleph2 Souslin trees, so all are treated.
* *The Q-set.* omega1 is kept, and the A_i are different, so X = {A_i} is uncountable. Each Y in the last model is in an earlier one, and S_Y, defined from Y and the A_i only, is used later. "W n A_i is finite exactly for i in Y" is absolute. So every subset of X is a relative F_sigma. E fails, by `E_iff` (READ, statement).
* *FP and SA:* check 10, 2.5 needs of the other iterands only properness, the pic and CH at the stages. SA by check 10, 3.7. *J:* file 7, 2.3; the pairs are kept by every iterand (sections 2, 3). J uses other tests than T0-T2; the applications of file 7, 1.2 are separate, and nothing asks for one condition which serves both. *B* from SA and J.

## 5. File 8, the rows one by one: CORRECT
Common values. ~BN, ~X: c = 2^aleph1 = aleph2. ~Hu: the aleph1 functions next(B_i,.) are unbounded, by (U) at the end. ~C: t <= b. R: a Cohen real over a stage avoids the meagre sets coded there, and aleph1 codes lie in one stage. Me: cov(M) <= d. ~Z: rule R => ~Z (READ). ~Co: MA(aleph1) would give t > aleph1. ~Pa: rule Pa => ~Me (READ). O: R at cofinally many stages. ~E: above. The remaining two values:

| Row | D (s = aleph1) | M (non(M) > aleph1) | Verdict |
|---|---|---|---|
| 8 Q: Cohen, S_Y | holds, s <= non(M) (MEMORY) | fails. T1 applied to a code in N[G]: x extends s(x|k) for infinitely many k, and [s(r)] is in U_n for n <= length of r, so x is in every U_n. N varies, x is always in V. So the aleph1 reals of V are not meagre | CORRECT |
| 7 Q: also random | holds. h(k) = next(W,k)+1; the two halves of T2 give infinitely many members of W inside and outside a. N varies, a is always in V | holds: a random real makes the earlier reals meagre (MEMORY) | CORRECT |
| 3 Q: also K * M(U) | fails, section 3 | holds, s <= non(M) | CORRECT |

T2 is not kept in 3 Q and T1 is not kept in 7 Q and 3 Q; the manuscript does not claim it. In each row the tests used are kept by *all* its iterands: 8 Q T0, T1; 7 Q T0, T2; 3 Q T0.
So the exact rows are, with ~BN ~X ~C ~Hu Me R ~E ~Z ~Co O ~Pa: 3 Q with ~D M, 7 Q with D M, 8 Q with D ~M. The count of 16 rows (ten in check 10, three in check 13, three here) is right.
**The remark in 1.7.** Choose a countably infinite set L of indices and e : omega -> 2 which takes both values infinitely often on A_l, for each l in L. Let w_n be the n-th member of W. The sequence e(w_n) is Cohen over V: given (t,F), take l in L \ F; outside the A_i, i in F, both values of e occur infinitely often on A_l, so the next members of W can be chosen with any given values of e. QED

## 6. File 9: the collapse
**1.1: CORRECT.** K has lower bounds for decreasing sequences of length at most aleph1, so it adds no sequence of length omega1 of members of W. So aleph1, aleph2, the reals and P(omega1) are those of W, c = aleph2, and K adds a map of omega2 onto the old 2^aleph1. So 2^aleph1 = aleph2 = c.
**1.2, E: CORRECT.** An uncountable Q-set has a subset of size aleph1, again a Q-set (`IsQSubset.mono`, READ). It is in W, W has all its subsets, and a code of an F_sigma set is a real. So it is a Q-set in W.
**1.2, FP: CORRECT.** Attacked at these places:
* *No bound at omega2.* The sequence k_x, x < omega2, is built in W by recursion; limits below omega2 have cofinality at most aleph1. There are c = aleph2 pairs, so each has a step. R* is a set of pairs of reals of W, defined in W. It is not claimed that one condition forces R = R*, and this may be false.
* *R* is far and splitting.* The definition (READ, `IsFar`, `IsSplittingFar`) has the axioms symmetry, disjointness, subsets, unions, and interpolation. Each speaks of at most three pairs. All premises and the pair in the conclusion are decided by one k_x, as the k_x are decreasing; k_x forces the axioms, so the decision is the right one. The witness C of interpolation and the pair which splits A are reals, so they are in W and can be decided; k_{x+1} puts the pairs concerned into R*.
* *The free sequence* (A_v,B_v) of R* in W: for each v some k_{x(v)} forces R(A_v,B_v). The supremum of the x(v) is below omega2, so one k_x forces all of them. The other clause of `IsFreeSequenceOfPairs` speaks of finite intersections only and is absolute. omega1 is the same. So k_x, which is below k, forces a free sequence for R. Contradiction.
* *Hypotheses used:* c = aleph2 in W is needed (aleph2-many steps and closure under sequences of length aleph1); 2^aleph1 > c is not.

**1.3: CORRECT.** A witness of size aleph1 for the value aleph1 of s, b, d, cov(M), non(M), t, a partition of [0,1] into aleph1 closed sets, a Souslin tree and its uncountable antichains, a poset of size aleph1 with aleph1 dense sets and a filter: all are coded by sequences of length omega1 of reals or ordinals, so W and W[K] have the same ones. *Borel's conjecture:* an uncountable strong measure zero set of W[K] has a subset of size aleph1 in W; the sequences of numbers and of intervals are reals of W; so it has strong measure zero in W and is countable there. In rows 1 and 5, ~Z follows from R.
**Proving too much?** 1.2 applies to each W with c = aleph2, FP and E. It gives nothing for Q rows, and FP itself does not decide any of the 13 letters here. With W a power row of cells 3-12P it gives the ten plain rows of check 10 again: agreement. No recorded model of the four plain rows has ~SA or ~B (tool, level paper). *Weak diamond* holds in W and fails in W[K], where the same colourings of countable sequences by reals exist: no conflict, because in W[K] there are only more maps from 2^{<omega1} (a set of size aleph2) to 2.
**2.1: CORRECT, conditional on file 6, 9.3 (d).** FP => SA, E => J and SA, J => B are rules (READ, statements; the tool forces J and B from the rows with SA at the level lean). A power row with X has t = aleph1, since t > aleph1 gives 2^aleph1 = c; so ~C and ~Co, and they stay. The rows after the collapse:

| Row | D | R | Z | Common |
|---|---|---|---|---|
| 1 | ~D | R | ~Z | ~BN ~X ~C Hu Me M E ~Co O ~Pa |
| 2B | ~D | ~R | Z | the same |
| 5 | D | R | ~Z | the same |
| 6B | D | ~R | Z | the same |

All four are among the 101 rows. The count of 20 rows in file 9 (ten and four plain, six Q) is right under the same condition.
*What the condition contains:* the joint poset has the pic (file 6, 9.2, 9.3 (a)), FP holds at the end (2.4 there), and the cardinals of each cell and Borel's conjecture survive the added totally proper posets (9.3 (d)). I have not checked any of it.

## 7. Entries in `values-B-proof.yaml`
* `checked: true`: `almost-disjoint-canjar-Q-noTree-B` (3 Q), `almost-disjoint-random-Q-noTree-B` (7 Q), `almost-disjoint-cohen-Q-noTree-B` (8 Q).
* Without `checked`: `collapsed-mathias-cohen-noTree-B` (1), `collapsed-mathias-noTree-B` (2B), `collapsed-hechler-noTree-B` (5), `collapsed-laver-noTree-B` (6B). To be marked only when `property-B-check-16.md` confirms file 6, 9.2, 9.3 (d) for these four cells. At 04:08 the power entries for these cells had just been given `checked: true` by another hand, with no report present; I did not rely on the mark alone.

Values: the exact row with C2, J, SA, B. A is left open. The copy under `notes/forcing/universe-principles/` was not touched.
*Relative to:* the iteration theorem for the pic (MEMORY); FP in the Q rows by check 10; file 7 by check 13; the library's poset against Souslin trees. I did not check these again beyond the hypotheses named above.

## 8. Times (`date`, UTC, 23 December 2026)
Start 03:58:29; rules and recorded models for file 8 04:00:23 - 04:01:11; its entries 04:03:23; file 9 opened 04:05:48; definitions and tool for file 9 04:06:13; report and last look for check 16 04:08:02.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
