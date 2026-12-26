# Property B, eighth manuscript: the 28 rows with s = aleph1 which fan guessing cannot reach

23 Dec 2026 (UTC). Labels: PROVED HERE (no second reader), OUTLINE (missing step named), PUBLISHED (read / abstract read / second hand), LEAN, GUESS. [5], [6], [7] = `property-B-5.md`, `-6.md`, `-7.md`; [D] = Dow, arXiv 2012.02758. T, S: there is, there is no Souslin tree. LS = splitting principle, TS = `TreeSplitting`.

## 0. Answer
1. **LS in the form in which all our models have it refutes uncountable Q-sets** (1.1). So LS is no candidate in the 16 Q rows of the list (14 of them have a model; the two of cell 6 have none).
2. **A last step of aleph1 or more Cohen reals gives no row of the list; a last step of aleph1 or more random reals can give exactly eight** (1.2, 1.3): 6B T and 6B S (power, plain), 11 T (power, plain), 11 S power, 11P S power.
3. Of these eight, **three are settled relative to published theorems: 6B T power, 6B T plain, 11P S power** (section 2). LS holds, so A and B fail. For the other five the missing statement about the model *before* the random reals is named.
4. **Cell 7 Q T: A, B and K fail** (section 3), relative to [5] and [D]. The new point is a stronger covering property (finite sets in place of points), which survives the posets with narrow sets by compactness.
5. The same property survives the posets which specialise a Souslin tree (4.1). This is the first half of what the S rows of cells 5, 7, 8 need; the other half is an outline (4.2).

## 1. Exclusions
**1.1 Theorem (PROVED HERE).** Let LS+ be LS with these two clauses, which hold in every model where we proved LS: exceptional sets are additive (E_{(z,z')} = E_z u E_{z'}), and c_t splits every infinite set constructible from z and t, for t not in E_z. *LS+ implies that there is no uncountable Q-set.*
*Proof.* Let X = {x_u : u < omega1} be a Q-set, the x_u different. Choose different nodes t_u not in E_{x_u}. For each n the set {x_u : c_{t_u}(n) = 1} is a relative F_sigma; let one real F code these F_sigma sets for all n. As E_F is countable, some t_u is not in E_F, so not in E_{(F,x_u)}. But c_{t_u} is computed from F and x_u, and it does not split itself. QED
*For the Lean form* (`SupportedSplitting`, which reads only first differences) I did not get this: the F_sigma code gives each value of c only after a search, and the bound of the search is a new real whose support may contain t_u. All known proofs of the Lean form go through LS+.
*Check:* the library models with LS all have E.

**1.2 (PROVED HERE).** *After adding aleph1 Cohen, or aleph1 random, reals to any model there is no uncountable Q-set.* Let X = {x_u} be given; each x_u has countable support, so there are different coordinates i_u outside the support of x_u. Let Y be the set of x_u with first bit of the i_u-th real equal to 1. A code F for Y has countable support; for i_u outside it, the bit is computed in a model over which it is generic. QED

**1.3 Last steps, compared with the profiles.**
* *Cohen reals (aleph1 or more, at the end):* E, non(M) = aleph1 if exactly aleph1 are added, and a Souslin tree (one Cohen real adds one). With aleph2 or more: non(M) = aleph1 as well, by the first aleph1 of them. So ~M, E, ~O. The list has no such row. A and B do fail after this step over any model ([5] 5.3), but all rows it gives have a value.
* *Random reals (aleph2 or more, measure algebra):* E; s = cov(M) = aleph1; non(M) > aleph1; b, d as before; ground Souslin trees stay. So D, E, ~R, M. In the list these are exactly the eight rows of 0.2. LS+ holds after this step whenever the number k of reals satisfies k^omega = k >= c (`property-B.md` section 2; LEAN for k = aleph2 = c: `randomPoset_aleph2_supportedSplittingIn`).
* *A Souslin tree at the end* adds no countable sets, so it keeps LS in the additive form.
So for each of the eight rows the question is only: **is there a model W with the right b, d, and with Z, Pa, O right after the random reals?**

## 2. The eight rows with random reals at the end
**2.1 Cell 6B T, power and plain: LS holds, not A, not B (PROVED HERE, relative to Judah-Shelah-Woodin).** Let W be the library's Laver model (`realised_laver_power`): Z, b = c = aleph2, 2^aleph1 > aleph2, a Souslin tree. Add aleph2 random reals. Then c = aleph2 < 2^aleph1, b > aleph1, and D, ~R, M, E, LS by 1.3, the tree stays. *Borel's conjecture stays:* Judah, Shelah, Woodin, *The Borel conjecture*, Ann. Pure Appl. Logic 50 (1990) 255-269. I have not read that paper. I read the statement "adding any number of random reals by measure algebra to the model of Borel conjecture preserves Borel conjecture", used for the Laver model, in Cieslak, arXiv 2609.28669, section 2. *Plain row:* start from `realised_laver` with 2^aleph1 = aleph2; E holds by 1.2.
*Attack first:* the exact hypothesis of the 1990 theorem (which model, how many random reals).
*Note.* The library's Laver model itself is not touched by this; the row has a different model.

**2.2 Cell 11P S, power: LS holds, not A, not B (PROVED HERE, relative to Hirschorn).** Hirschorn, *Random trees under CH*, Israel J. Math. 157 (2007) 123-153 (abstract read, paper not read): it is consistent with CH that Souslin's hypothesis holds in every forcing extension by a measure algebra. Let W be such a model, k = beth_{omega1}, and add k random reals. Then k^omega = k, so c = k; cf(k) = omega1, so 2^aleph1 > k = c by König's theorem. d = aleph1, D, ~R, M, E, O. Z fails as b = aleph1. Pa holds since W satisfies CH (LEAN for any number of random reals over a model of CH: `randomPoset_closedPartitionIn`). LS by 1.3. *Plain row:* k with k^aleph1 = k; that row is not in the list.
*The use of a singular k avoids a poset which kills all trees at once;* the library does the same for cells 6 and 9.

**2.3 Cell 6B S, power and plain: one statement is missing.** W must satisfy Z, and Souslin's hypothesis after every measure algebra. *Exact missing lemma:* Hirschorn's iteration can be alternated with Laver forcing (countable supports, aleph2-chain condition), and the theorem of 2.1 holds for the mixed iteration. The added iterands add no reals, so I expect it (GUESS). Laver's theorem on MA(aleph1) does not help, since MA(aleph1) refutes Z.

**2.4 Cell 11 T, power and plain: a partition poset for random names is missing.** W must have d = aleph1, and after the random reals there must be no partition of 2^omega into aleph1 closed sets. *Attempt 1: W without such a partition.* Let C_u be names of disjoint closed sets which cover. The sets {x : mu[x in C_u] >= 1/n} are closed in W, and each x lies in at most n of them. So they form a point-countable cover, and in the model of the poset with promises such a family omits a point *if* its members are nowhere dense in one perfect set of W. **This step fails:** the perfect set in which the C_u are nowhere dense is itself a random name, and for a random translate of a closed nowhere dense set of large measure the sets above are everything. *Attempt 2:* put into W a poset which adds a function h with h(r) outside C_u(r) for almost all r: conditions are measurable families of perfect sets p(r); the fusion splits by finitely many clopen pieces of the r-space and loses measure 2^-n at step n; the points z_s of [7] 3.1 become functions z_s(r), each in positive measure of only countably many C_u. *Exact missing lemma:* this poset is proper and bounding, and keeps Souslin trees. I expect this (GUESS).
**2.5 Cell 11 S, power:** both 2.4 and the trees of 2.2; with k singular the promises are not needed.

## 3. Cell 7 Q T
**3.1 The property SC\*(A).** A is a set of reals of V. For each uncountable branch x, each stationary S, each m and r: S -> A^m there are d in S and a finite F such that *for all i and all finite L outside hat a_F there are uncountably many g in S with r(g)|i = r(d)|i and L contained in hat a_g.* ([6] 3.2 has points in place of finite sets L.) It implies ScP.
**3.2 Lemma (PROVED HERE). SC\*(A) is kept by Cohen forcing, permutation posets, R(Y) for Y in A, and limits.** The proofs of [6] 3.2 work with L for the point: in each case one uses the ground property once and then a compatibility which does not mention the point. At limits with a new branch, [D] Lemma 30: with y, psi as there, each member xi of L has a least j(xi) with xi in hat a_{e(j)}, and j(xi) is not in dom psi because L is outside hat a_F. There are finitely many j(xi); lengthen the injection psi so that it sends all of them into the prescribed block. One condition then puts all of L into hat a_g.
**3.3 Lemma (PROVED HERE). SC\*(A) is kept by the poset with narrow sets.** Conditions (s,Y), Y narrow of width k; new terms of s are not in Y. *Proof.* Let p force the hypotheses. For stationarily many g take p_g = (s,Y_g) <= p forcing g in S and deciding r(g), with one s and one width k. The set K of narrow sets of width at most k is a compact metric space. Apply SC\*(A) in the ground to g -> r(g); get d, F. For i and finite L outside hat a_F let T_{i,L} be the set of Y in K each of whose neighbourhoods contains Y_g for uncountably many g with r(g)|i = r(d)|i and L in hat a_g. It is closed, and not empty because K is compact metric and there are uncountably many such g. T_{i',L'} is contained in T_{i,L} for i <= i', L contained in L'. **So the sets have the finite intersection property** (here finite sets L are needed), and there is Y* in all of them.
Let q = (s, Y* u Y_d) <= p_d. It forces d in S. Given (s',Y') <= q, i, L and a countable bound, the terms of s' after s are not in Y*. So this holds for all Y near Y*, and there is g beyond the bound with these terms not in Y_g, r(g)|i = r(d)|i and L in hat a_g. Then (s', Y' u Y_g) extends (s',Y') and p_g. So q forces that d, F are as required. QED
*Points alone do not suffice.* Divide omega into blocks B_j of size j, and let Y_g contain, for l in a_g cap B_j, the l-th of j different sequences of length j. If all a_g meet each block in at most k points, Y_g is narrow, and the poset can force that uncountably many a_g omit infinitely many points outside all finite unions. SC\* excludes such a_g, the property for points does not visibly do so.
**3.4 Theorem (PROVED HERE, relative to [5], [D]). A, B and K fail in a universe of cell 7 Q T.** *Proof.* Over GCH let A be a set of aleph1 reals of V. Iterate in length omega2 with finite supports: Cohen forcing (first omega1 times), permutation posets at E, R(Y) for all Y in A, and posets with narrow sets cofinally. This is an iteration of the kind of `Forcing/RandomTreeIteration/QSet.lean`: posets of size aleph1 with a linked colouring, and narrow posets, after aleph1 Cohen reals. That file proves b = s = aleph1, cov(M), non(M) > aleph1, c = 2^aleph1 = aleph2, an uncountable Q-set and, without tree posets, a Souslin tree. All iterands are sigma-centred (narrow posets: same s). By 3.2, 3.3 the ScP holds at all stages; apply [5] 5.3. K fails since b = aleph1. QED

## 4. Souslin's hypothesis in cells 5, 7, 8
**4.1 Lemma (PROVED HERE). SC\*(A) is kept by the specialising poset P_T of an Aronszajn tree T with countable levels** (finite colourings, comparable nodes get different colours). *Proof.* Let p force the hypotheses; for stationarily many g let p_g <= p force g in S and decide r(g), with nodes t_g^1, ..., t_g^k (beyond a root) and colours c_1, ..., c_k independent of g, heights at least g. For each h < omega1 there are countably many traces (t_g^1|h, ..., t_g^k|h), so one trace w_h occurs on a stationary set S_h. Apply SC\*(A) to S_h: get d_h in S_h and F_h; let F_h = F for uncountably many h. As P_T is ccc, some condition forces p_{d_h} into the generic filter for uncountably many of these h; and some q below it fixes one h0 such that r(d_{h0}) is a condensation point of the r(d_h) with p_{d_h} in the filter, and forces d_{h0} in S. Given q' <= q, i, L, take h above the heights in q', with p_{d_h} compatible with q' and r(d_h)|i = r(d_{h0})|i. Compatibility with nodes of height below h depends only on the trace at h. So *every* p_g with g in S_h is compatible with q', and uncountably many of these g have r(g)|i = r(d_h)|i and L in hat a_g. QED
So the obstacle "P_T has no property K" of [6] 4.1 does not concern the covering property.
**4.2 The spaces (OUTLINE).** Needed: if z_u, F_u, w_u are as in [5] 4.3 in V_a and p_u in P_T, there are v < u with p_u, p_v compatible and w_v in N(z_u,F_u). *When uncountably many z_u|l0 are different* (l0 countable): outside z_u|l0 the set N(z_u,F_u) depends on restrictions to l0 only, which lie on one countable tree, so it is an open set O_u of a space with a countable base. By the induction hypothesis in V_a uncountably many O_u contain a condensation point of the w_v|l0, so uncountably many contain one basic set B with uncountably many w_v. If no such v < u had p_u, p_v compatible, the usual ultrafilter argument would give an uncountable chain of T. *Tree and one-branch cases:* the same with uncountable sets of w_v above one node, and with 4.1 for one branch (sketched only).
**The step to be replaced:** [5] 4.3 is proved once for the whole iteration, by a Delta-system with p_u u p_v. With posets P_T in the root this union need not be a condition. One needs [5] 4.3 as a statement kept at every stage, with limits: beyond the root the supports are disjoint, below it the induction hypothesis applies to the part of z_u split before that stage. This is attempted in 4.2'. If it holds, the first consequence is **8 S Q** (Cohen, R(Y), P_T), then **7 S Q** by 3.3, and 5 S Q if the avoiding posets of [6] 2 also keep SC\*. For 5 S plain one must also show that there is no uncountable Q-set.

**4.2' The limits (OUTLINE, second attempt).** Let ML(b) say: in V_b, for every uncountable family as in [5] 4.3 whose sets F_u lie in blocks l with e(z_u|l) < b, there are v < u with w_v in N(z_u,F_u). Induct on b.
* *Old objects at limits.* An uncountable subset without related pairs, of a set of objects of an earlier stage, is reflected to an earlier stage: for cofinality omega uncountably many conditions lie in one stage; for cofinality omega1 take a Delta-system with root below c < b, and in V_c any two of the remaining conditions have disjoint supports, so are compatible. *No posets P_T of the root matter, since they lie below c.*
* *New objects at limits of cofinality omega1.* Close F_u as in [5] 4.1 at the blocks l with e(z_u|l) >= c. These coordinates are not in the root, so they are free. The levels in F_u below these blocks belong to V_c; apply ML(c) to the truncated family, after the closure (so nothing is fed back), and then [5] 4.2 for the closed blocks. If uncountably many truncated points are equal, (1.a) of [5] does this step.
* *Permutation stages.* The poset is countable, so one psi serves uncountably many u; add the levels e_l(j), j in dom psi, to F_u, use ML below, and lengthen psi.
* *Sigma-centred stages:* property K. *Stages P_T:* 4.2.
**Not done:** (a) an exact definition of the objects when w_v leaves z_u above the last level of F_v (its restriction may be new at b); (b) the one-branch case at a stage P_T, which needs the covering property for the sets {D < u : points leaving z at D are not in N(z_u,F_u)} in place of hat a_g; the proof of 4.1 applies to any such system, but the property has to be shown at the other stages too. Until (a), (b) are written the S rows have no value.

**4.3 LS in cell 5 S plain (library: Hechler forcing, posets with countable traces, coherent tree).** *Attempt.* Let c^a be the parity real of the a-th Hechler real. A poset P_T projects, for each h, onto a countable poset Q^h determined by T|h and the set of traces at h. So if M contains these two and c splits all infinite sets of M, then c splits those of M[generic for Q^h]. With Lemma H of `property-B-2.md` this handles all successor steps. *The exceptional set must contain the support of the traces:* if a branch at level omega of T is computed from c^a, a colour on it can force an infinite set, read from T|omega in V, to be almost contained in c^a. *Stops here:* at a limit, infinitely many later trees need traces whose supports use ever larger heights at the earlier trees, and no countable closed system of heights exists by the obvious recursion. This is a missing lemma, not a refutation.

## 5. Where nothing applies
* **9 Q, 6B Q, 11 Q, 11P Q (T and S), eight rows:** ~R, M and a Q-set. FG is false (M), LS+ is false (1.1), and the only construction of TS known to me adds Cohen reals cofinally, which gives R when M holds ([6] 4.2). Whether TS itself fails there I do not know. *Next:* a tree algebra along a countable-support iteration, with the splitting of a new branch taken from the wide tree or creature added at that stage; the first test is 3.1 for one such step.
* **6 Q (T, S):** no model is known.
* **5 S, 7 S, 8 S power (countable supports with R):** Souslin's hypothesis excludes a last step of Cohen reals, R in V[G_a] depends on all trees of that model, so no countable supports are visible. For the plain row of cell 8 there is a model with A and B (`cohen-noTree-A-B`), so the profile alone does not refute B there.

## 6. Table
| row | iterands | LS | TS or covering property | A, B |
|---|---|---|---|---|
| 6B T power, plain | Laver, then random reals | **yes**, 2.1 | - | **fail** (relative to published) |
| 11P S power | Hirschorn's model, then random | **yes**, 2.2 | - | **fail** (relative to published) |
| 7 Q T | Cohen, R(Y), narrow, permutations | no (LS+), 1.1 | **covering property kept**, 3.3 | **fail**, 3.4 |
| 5 Q T, 8 Q T | see [6] | no (LS+) | kept, [6] 2.5, 3.3 | fail, [6] |
| 6B S power, plain | random at the end | yes, if W exists | - | 2.3 |
| 11 T power, plain; 11 S power | random at the end | yes, if W exists | - | 2.4, 2.5 |
| 8 S Q, 7 S Q, 5 S Q | the T rows with P_T | no (LS+) | covering kept (4.1; for 5 the avoiding posets are to be checked), space: outline | 4.2 |
| 5 S plain | Hechler, P_T, tree | stops at limits, 4.3 | as above, and E | 4.2, 4.3 |
| 5 S, 7 S, 8 S power | with R | no supports visible | not applicable | section 5 |
| 9 Q, 6B Q, 11 Q, 11P Q (T, S) | Q-set codings, countable supports | no (LS+) | Cohen construction impossible | section 5 |
| 6 Q (T, S) | no model | no (LS+) | - | section 5 |

## 7. For Lean
1.2 and 1.3 (short; most of 1.3 is there). 2.2 and 2.1 need published theorems which are not in the library. 3.3 is short once the covering property exists; it belongs to the `EfimovTree` development, and the property should be stated there with finite sets L from the start.

## 8. What a referee should attack first
2.1 (the 1990 theorem); 3.2, limits (that Dow's extension treats all of L with one g); 3.3 (the choice of Y*, and d); 4.1 (F constant, and that S_h is stationary for each h); 2.2 (that Hirschorn's theorem covers k = beth_{omega1}).

## 9. Log (UTC, 23 Dec 2026, `date` readings)
| start | end | work | stop |
|---|---|---|---|
| 03:30:39 | 03:33:54 | definitions of LS and TS; the library's models of the rows; [6] | - |
| 03:33:54 | 03:37:25 | LS along Hechler forcing and P_T; LS against Q-sets | 1.1; 4.3 stops at limits |
| 03:37:25 | 03:38:52 | search and reading: Borel's conjecture and random reals; Hirschorn; last steps; partition and random names | 2.1, 2.2; 2.3, 2.4 name missing lemmas |
| 03:38:52 | 03:40:16 | narrow posets and the covering property; [D] Lemma 30 read again | 3.3 |
| 03:40:16 | 03:44:41 | specialising posets, covering property and spaces; writing; checks against the list and Lean (not separated) | 4.1; 4.2 outline |
| 03:44:41 | 03:45:45 | limits for 4.2; repair of this log | 4.2', points (a), (b) |

Less than 30 minutes in all. So no row left without a value here may be listed as open on the strength of this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
