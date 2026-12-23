# Check 17: `property-B-9.md`

Hostile second reading, 23 December 2026 (UTC). Notation of the manuscript; [5], [8] = `property-B-5.md`, `-8.md`; (o), (+) as in its 1.4. Labels: PROVED HERE = written out below, no further reader; READ (where); MEMORY.

## 0. Errors first
1. **1.4, stage P_T, case "uncountably many z_u|l0 are different": the step is wrong as written.** It applies (o) to conditions p'_v <= p_v chosen anew. (o) needs one common root for both families. The root of the p'_v may contain a node t with a colour c such that every p_u (u in J) has a node of colour c above t; then no p'_v is compatible with any p_u, and no uncountable chain arises. The two other uses of (o) are for one family and are right. **Repair R1, in full, below.** The theorem stands.
2. **1.4, cofinality omega1, Q, first case: "the nodes z_u|u are old" is false in general.** All z_u|m, m < u, can have stage below c while z_u|u is a new branch. **Repair R2** (it also shortens Q and B1 at every stage).
3. **1.4, l_u need not exist** (a branch z_u whose stages are all below b_u). Harmless, R3.
4. **1.4, old objects: the hypotheses of Q and B1 must be reflected as well,** not only the conclusion. One sentence, R4.
5. **4.4: nodes of T below the level d are not treated**, in both halves. Harmless for pruned trees, R5.
6. **5.4 quotes the wrong models.** The library's theorems for 12 T allow a last step (a Souslin tree or a collapse) after the iteration (`JointProfiles.LastStep`, READ). The property of 5.3 is proved for the iteration itself, and a last Souslin tree adds new omega1-sequences of closed sets. Take the iteration without a last step, R6.
7. The author is right about [8] 4.1: F_h = F for uncountably many h does not follow, as F_h may contain h. `property-B-check-14.md`, section 4, last part, accepted this step and is wrong there. No value depends on it.

| Item | Verdict |
|---|---|
| 1.1, 1.2, 1.3 | CORRECT |
| 1.4 | CORRECT AFTER REPAIR (R1-R4) |
| 1.5 (NC), all posets, all H in A^n at once | CORRECT |
| 1.6, 1.7: 8 S Q, 7 S Q | CORRECT, relative to [D] |
| 4.3 by Judah-Shelah-Woodin | CORRECT |
| 4.4 | CORRECT with R5 |
| 4.5, 4.6: 6B S power, plain | CORRECT, relative to Hirschorn |
| 5.2, 5.3 | CORRECT |
| 5.4: 11 T power, plain | CORRECT with R6 |
| 5.5: 11 S power | CORRECT, relative to Hirschorn |
| 1.8, 1.9, 2, 3, 4.1, 4.2 | not judged; no value uses them |

## 1. Section 1
**1.1.** If z_v is not in C_u for v < u and z_u is in C_u, the condition fails for (C_u); conversely, if C_v is in no finite union of later C_u, compactness gives such points. Correct.
**1.3.** Let uncountably many u be not good. Two of these, z_v and z_u, separate at a level D < l0, and z_v|D+1 is in U*; so D is not in O(z_u,F_u). This contradicts HS. If u is good by s, all later z_v through s are in N(z_u,F_u). Correct.

**R2. Q and B1 need only be proved when max F_u >= u** (PROVED HERE). Suppose max F_u < u for stationarily many u. Press down to m > max F_u, and, as {z_u|m} is countable, to one node z_u|m. Then all levels >= m are in O(z_u,F_u). *Q:* if no v < u had D(z_u,z_v) < v, all z_u|u would be on one branch; so there are v < u with m <= D < v. *B1:* L_v is contained in [v,omega1), so v >= m suffices. QED
So let max F_u >= u. Then a level of F_u lies in a block l >= u with e(z_u|l) < b, so z_u|u is a node of the tree of stage b and is an element of an earlier model.
*The same at cofinality omega1, with a_u for F_u.* If max a_u < u for stationarily many u, argue as above in V_b and then apply (+) (D < v < u, D in O(z_u,a_u)). If max a_u >= u, then z_u|u has only stages below c and is itself split below c or lies on a node which is; so it is old, and Q or B1 for V_c applies. This replaces both case distinctions of the text (stages of z_u|m, and of z\*, bounded or not).

**R4. Reflection of the hypotheses** (PROVED HERE). Let p_u decide the old objects, and work in V_{c'} with S' = {u : p_u|c' in G}. If uncountably many z_u|m, u in S', were different, or stationarily many z_u|u, u in S', were on one branch, the ccc of the tail would put uncountably (stationarily) many of these p_u into G, against the hypotheses in V_b. So they hold for S' minus a nonstationary set. ML(c') gives v < u, or finitely many indices, and the tails of these conditions have disjoint supports, or are centred, so they are compatible. This also puts z\* into V_{c'} in B1.

**Permutation stage.** Correct. Each z_u has at most one block split at stage c, and it is the last one used. Two points y_u, y_v of the same stage are not proper initial segments of each other, so different ones separate below both. "D in O(y_u,F'_u)" says exactly that the piece of D has its index outside dom psi. Finitely many D: finitely many pieces, one longer psi.

**Cofinality omega1, (+).** This was the point to attack. Correct:
* D < l_u: if z_v and z_u agreed up to l_u <= D < u, the stage of this node would be below b_u (club) and at least b_u. For B1, where only a level D in L_v is given, use z\*|l_u for z_v|l_u.
* z_v|D+1 and z_u|l_u are in V_e, e = e(z_u|l_u), and so is the truth of "D in O(z_u,a_u)" (stages below b_u <= e). So one s in G|e below p_v and p_u|e decides them. The coordinates of p_v are below b_u <= e. So r = s followed by p_u|[e,omega2) is a condition below p_u and p_v, *also when posets P_T occur in the common part*: compatibility there is taken from G, not from a union.
* All blocks of F_u outside a_u have l >= l_u > D, and r has exactly psi_l there. So [5] 4.2 applies. It is used here also for levels of a_u above D; for these "D in O(z_u,a_u)" is given, and this is what its proof needs for the smaller levels. An extension below e(z_u|l) only decides the index of the piece, which lies outside dom psi_l.
* HS: N(z_u,a_u) is in B_c, and B_c keeps 1.1(1) in V_b. If z_v is in N(z_u,a_u) and D(z_u,z_v) < u, (+) applies. The two cases which give D(z_u,z_v) < u are right.
* **R3.** If no l has e(z_u|l) >= b_u, then all levels of F_u are in a_u, and z_v in N(z_u,a_u) is the contradiction at once. No (+) is needed.

**Stage P_T.** W is the model before it. (o) for one family with one root: if all pairs v in I, u in J, v < u are incompatible, one pair (i,j) occurs for uncountably many v and almost all u; two such v have a common u, so their i-th nodes are below one node. They form an uncountable chain. Correct.

**R1. HS at stage P_T, uncountably many z_u|l0 different** (PROVED HERE).
Let p force that z_v is not in N(z_u,F_u) for v < u, and that l0 is least with uncountably many different z_u|l0; thin out so that all are different. In W[G] let U\* be the set of nodes of height below l0 on uncountably many z_u. Drop countably many u so that all nodes of the z_u of height below l0 are in U\*. Call s *good for u* if every point through s is in N(z_u,F_u). If uncountably many u had a good s in U\*, one s would serve uncountably many u; choose z_v through s and a later such u: z_v is in N(z_u,F_u), a contradiction. So drop countably many u more: **no s in U\* is good for any u.** Let p force all this.
There is a countable set U in W which contains U\* (ccc). For s in U the statement "s in U\*" is decided by a countable maximal antichain. So there is h < omega1 such that for all s in U it is decided by conditions whose nodes have height below h.
Choose p_u <= p which decide C_u = N(z_u,F_u), and z_u|l0 if max F_u >= l0. On an uncountable set J all p_u have the same root, the same colours, their other nodes at heights >= h, and *the same trace at level h*; and either all max F_u >= l0 or all max F_u < l0. A condition a with all nodes below h is compatible with p_u iff it is compatible with p_v, for u, v in J.
If max F_u >= l0, conditions which decide the same z_u|l0 are incompatible, so each node is decided by countably many of them, and we may assume that the decided nodes are different.
In W let z'_v be a point which lies in every clopen set that p_v forces to contain z_v. It lies in C_v. HS in W gives v < u in J with z'_v in C_u. So p_v does not force z_v outside C_u, and some p' <= p_v forces z_v in C_u. Extend p' so that it decides a node s of z_v of height below l0 which is good for u: if z_v leaves z_u at D <= max F_u, D < l0, take s = z_v|D+1; otherwise max F_u < l0 by the last paragraph, and s = z_u|(max F_u + 1).
p' forces s in U\*. So p' is compatible with some a, with nodes below h, which forces s in U\*. Then a is compatible with p_v, hence with p_u. A common extension of a and p_u forces that s is in U\* and good for u. Contradiction. QED
*HS when all levels are countable.* If max F_u < u stationarily, press down as in R2: two z_u agree on all levels used. So all z_u|u are decided. Now the text is right: U\* is defined in W from the decided nodes, and (o) is used for the p_v and p_u themselves. By ccc the hypotheses of Q hold in W (as in R4).
*One branch.* Correct. If no branch of W contained stationarily many z_u|u, the case before would give compatible p_v, p_u which decide D(z_u,z_v) < v, against one branch in W[G]. The indices v_i exist by ccc. Thin out so that all v_i, and the heights of A_{v_i}, are below u for v < u. With k^2 + 1 indices two have the same pair of nodes; these two nodes are different, have the same colour, and lie below one node, so A_{v_i}, A_{v_i'} are not compatible.

**1.5 (NC).** Correct.
* *At the stage of x|l.* The pieces excluded by psi have their union in I_x. For each single H in A^n (A is in V) the generic permutation meets a dense set; so all H are served by each late f. No uniformity in H is claimed at one condition, and none is needed.
* *x is present at the limit of its stages:* no iterand adds a branch. For P_T a direct proof is in check 14, section 4 (it is not affected by point 7 above); so Unger's theorem is not needed.
* *R(Y).* A condition (s,K) leaves countably many s. K is moved into the variable: (K,H) in A^{n'}. "(s',K') forces L in M(H), s' allowed for K" uses finitely many bits of (K,H), and (s',K u K') is a condition below both. This is the place where NC for *one* H would fail. The induction hypothesis speaks of the map M_s of the model before, for all points of A^{n'}, so nothing is used at once for uncountably many conditions.
* *Narrow posets.* M_s(Y u Y',H) is contained in M_s(Y',H), so the latter is large for each Y' of width k. L in M_s(Y',H) is an open condition on (Y',H), so finitely many L suffice for all Y', and Lambda in M^k(H) is open in H. Correct.
* *P_T, countable posets, limits.* Correct; at cofinality omega "some extension of the generic filter forces L in M(H)" defines one map in the earlier stage.

**1.6.** [5] 4.3 (i) and (ii): z_v and w_v leave z_u at the same level, below l0, or below v; correct. 4.4 is B1 with one level. [5] 5.1 needs of the covering property only that there is no convergent sequence (`property-B-check-7.md`, section 5, READ). So the covering property of [8] is not needed.
**1.7.** Correct. The proof of (NC) for Cohen reals c_x and their complements gives s = b = aleph1 as stated. For non(M) = aleph1 use dense sets W(H) of strings in place of large families: (s,K) allows for each string a longer one which some extension puts outside a given nowhere dense set; this is open in (K,H). All posets are ccc of size aleph1 or narrow. The other values are as in the library's rows.
*Against the other side.* `almost-disjoint-cohen-Q-noTree-B` and `almost-disjoint-random-Q-noTree-B` have B in the same two rows, in models with countable supports and P(U,K_0). No theorem of ZFC used on that side (E => J, SA and J => B) applies here: a Q-set refutes E.

## 2. Section 4
**4.3.** For each name of an omega1-sequence of reals there is a stage, followed by a Laver stage; the rest has the Laver property, since posets without new reals have it trivially and countable supports keep it. This is the hypothesis of Theorem 3.9 of Judah, Shelah and Woodin as reported in check 14 (READ there), and it allows every measure algebra. So 4.1 and 4.2 are not needed; I did not check them.

**4.4, with R5.** *Replace T by a pruned tree* (each node has successors on all higher levels, almost surely). A Souslin tree contains such a subtree with infinite levels, which can be renumbered; for 4.6 this is enough.
* *Directed.* Then infinitely many members below a node of level < d would lie below some node of level d. The Borel-Cantelli argument on level d is right; higher nodes have one of countably many predecessors there.
* *Orthogonal sets.* The sequence (s_n) is good for each b(d,j), as the sum over n > j of mu[s_n < b(d,j)] is finite; so an infinite subset of S is in I. m, e, F can be fixed: for a club of d the finite set F_d is bounded below, press down.
  g_s is a weak limit, and "indicators of incomparable s add up to at most 1" is kept on the event of incomparability. mu(g_s >= e'/2) >= e'/2 for each s in S', so with positive probability this holds for uncountably many s; an antichain of n of them gives n e'/2 <= 1. Dilworth's theorem for infinite sets of finite width gives an uncountable chain. Correct.
* *Last claim.* For each b the set of the members of X below b is almost surely finite; so in the extension this holds for all b in omega1. The number of predecessors splits X into countably many antichains. Correct, and absolute.
**4.5.** READ: arXiv 0806.4220, Definition 62 to Lemma 70. For a family H directed mod finite for countable subfamilies: R(H) is alpha-proper, D-complete, has the properness isomorphism condition, X is locally in the closure of H under subsets, and X is uncountable if the underlying set is not a countable union of orthogonal pieces. The proofs are referred to the 2007 paper; not read.
**4.6.** Correct. If T is Souslin below a condition b only, change T outside b. T then has aleph1 coordinates, is a B(omega1)-name in some V_a, and is Aronszajn there, since an uncountable branch would stay. The set X keeps its property in W, as "almost surely finite" is absolute. c = k, k^omega = k and 2^aleph1 > k for k = beth_{omega1}; for k = aleph2 2^aleph1 = aleph2. b > aleph1 stays, as random reals are bounding.

## 3. Section 5
**5.2.** Correct, also for u outside N.
* D_{u,n} is closed: along a subsequence convergence is almost everywhere, and C_u(r) is closed.
* *Scheme.* The centre of a ball must again be the centre of one of its successors; then the centres are in P, and they are dense there. For u in N: below each ball there is a ball which misses D_{u,n}.
* *u outside N.* For a centre h the set {u : h in D_{u,n} for some n} is countable and in N, hence a subset of N. So D_{u,n} contains no centre. It is closed and misses a dense subset of P, so it is nowhere dense in P. Nothing about C_u in N is needed.
* The perfect set in which all C_u are nowhere dense: remove all basic open sets which are covered by countably many C_u. What is left is not empty, has no isolated point, and no relatively open part of it lies in one C_u. This is ZFC.
**5.3.** Correct. `Avoiding` (`PartitionForcing/Avoid.lean`, READ) is for point-countable families of aleph1 closed sets which are nowhere dense in some perfect set. `PromiseStages.avoiding` asks for CH in the ground, the isomorphism condition for all iterands, and the poset with promises at a cofinal set of stages of the ground.
**R6. 5.4.** Let W be the countable support iteration of the poset with promises, of length omega2, over a model of CH with a Souslin tree S; 2^aleph1 > aleph2 there for the power row, GCH for the plain row. Take no last step. S stays Souslin (`souslin_iteration`), d = aleph1, c = aleph2, and `Avoiding` holds in W. The last step served in the library to exclude Q-sets; here [8] 1.2 does this after the random reals. Then add aleph2 random reals. QED
**5.5.** Correct. R(I) adds no reals, so it is bounding and has the isomorphism condition; d = aleph1 in W. After k = beth_{omega1} random reals: non(M) > aleph1, s = cov(M) = aleph1, no partition by 5.3, no Souslin tree by 4.4.

## 4. Search for a conflict
* The five random models have E, X or C2, J, and LS. By SA and J => B they have ~SA. The rows 6B S power, 11 S power with B (`property-B-check-16.md`) are obtained from posets without new reals which force SA; random reals at the end destroy it. No conflict.
* With R1-R4, X exists together with specialising posets for all trees. Under MA(aleph1) it cannot exist; there (NC) must fail, and the proof stops at posets which are neither centred, nor with countable traces, nor with parameters in A.
* *Tool.* I closed the seven entries under the rules at the levels ordinary, checked and paper (`tools/universe_rows.py`, on a copy of the values files): no contradiction. Each entry fixes the thirteen exact values and gives one of the allowed rows.

## 5. Entries and times
`checked: true` in `values-B.yaml`: the seven entries from `qset-specialised-8-S-Q` to `random-over-promises-noTree-power`.
Nothing was compiled. Not read: the 2007 paper of Hirschorn; [D] again. Times (`date`): 04:15:32 until the time at the end of this file.

End: Wed Dec 23 04:22:30 UTC 2026.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
