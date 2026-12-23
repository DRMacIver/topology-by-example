# Check 19: `property-B-10.md`, sections 1 and 2

Hostile second reading, 23 December 2026 (UTC). [5], [6], [9] = `property-B-5.md`, `-6.md`, `-9.md`; [D] = Dow, arXiv 2012.02758. R1-R6 of `property-B-check-17.md` are taken as part of [9]. Labels: PROVED HERE = written out below, no further reader; READ (where); MEMORY.

## 0. Errors and omissions first
No step is false, and all eight rows stand. Seven places need a repair, in order of weight.
1. **1.5, the order on the pairs.** With arbitrary pairs (s,t), "s forces t in the tree", the order is *not* a tree order: for (s1,t1), (s2,t2) below (s',t') one can have t1 below t2 and s2 below s1. The pairs of the library must be taken (s *minimal* among the nodes which decide the tree up to t). Repair S1.
2. **1.5, "no uncountable chain".** The reason given is too short. A chain gives a branch b' of S which need not be the generic one, and the tree is Souslin only in the extension by b'. Coherence is needed here. S1.
3. **1.5 and 2.5, the ultrafilters of [6] 2.4.** U is built in one model (V_a, or V[H_g]^{P_g}) and used in a larger one (V_a[S], or V[H]^{P_a}), which can have new uncountable branches x. The text says only that h' depends on a countable part of x. S2.
4. **2.3 (b), the walk through the antichain.** After the first step the two sides are extensions of *different* conditions, and the splitting from (a) is for extensions of one. S3.
5. **2.2 (ii).** That cl(A_n) and cl(h(A_n)) agree up to level a_n does not say that A_n and h(A_n) have the same members of length < a_n; this is needed for "new members have length >= a_n". S4.
6. **2.1.** The empty sequence must be excluded from D; otherwise some conditions force A_G to be empty, and 2.1 "all trees" fails. S4.
7. **1.3.** The neighbourhoods of l+n also use the generators at l+m, m < n. S5.
Also: 1.5 needs a ground with a coherent Souslin tree (L, for example); GCH alone does not give one.

| Step | Verdict |
|---|---|
| 2.3 (a), (c) | CORRECT |
| 2.3 (b) | CORRECT AFTER REPAIR (S3) |
| 2.2 (i) | CORRECT |
| 2.2 (ii) | CORRECT AFTER REPAIR (S4) |
| 2.1 | CORRECT AFTER REPAIR (S4: D without the empty sequence) |
| 1.5 | CORRECT AFTER REPAIR (S1, S2) |
| 1.3 | CORRECT AFTER REPAIR (S5) |
| 1.1, 1.2 | CORRECT |
| 1.4: 5 S Q, 1 S Q | CORRECT, relative to [5], [6], [9], [D] |
| 2.4 | CORRECT |
| 2.5: 5, 7, 8, 1 S power | CORRECT AFTER REPAIR (S2 for cell 1) |
| 1.0, 1.6, section 3 | not judged; no value uses them |

## 1. Section 2
**2.3 (c), attacked first. CORRECT.** The product is right: P_g is in V[H_g], so V[H_{g+1}]^{P_g} is the extension of V[H_g] by T_g x P_g.
* *The list of nodes.* A node of level d of the closure of the union for a branch c is a restriction of a member of some A_{t_{c|n}}, so it is in level d of cl(A_{t_{c|n}}). By ccc each of these levels has a countable list of names in V[H_g], and there are countably many s. So one countable list serves all c, though there are 2^omega limits. This is the point of the argument, and it holds.
* *z_y.* Let S_y be the set of the s for which t_s decides no b|x, x < d, differently from y|x. It is closed under initial segments. If r0 and r1 were both in it: t_{r0} and t_{r1} decide b|x differently, with 1 forcing this, for one x in N, so x < d; y|x can agree with one of them only. So S_y is a chain; z_y is its union, finite or infinite.
* *Choice of c.* If p forces c = z_y and p' forces c' = z_y, c different from c', then p and p' are incompatible. So each y excludes countably many c of V[H_g], and there are countably many y. For the remaining c, 1 forces for every y that some c|n is not in S_y.
* *The end.* The branch c decides b|x for each x < d, since "t gives a name for b|x" is dense and in N. So t* = (d, union of A, union of D with the name b|d added) is a condition: 1 forces that b|d is not in cl(A_{t*}), so no member of A_{t*} extends it. It is below all t_{c|n}. It forces that no member of A_g extends b|d. But b is the union of an uncountable chain of members. Contradiction.
* t* needs only names in V[H_g], and the t_s are there. Nothing is asked of b beyond d.

**(a). CORRECT.** b' is a name from V[H_g], and there 1 forces that cl(A_{t'}) has no uncountable branch. The name added to D is mixed: b'|x below p', nothing elsewhere.

**S3. (b)** (PROVED HERE). *First, names.* T_g adds no omega-sequence to the extension by P_g, so (t,p) can be strengthened to decide b|x to be a P-name of V[H_g]; go through a maximal antichain of P (ccc, countably many steps, lower bounds in T_g). So each t has an extension which gives a P-name for b|x with 1 on the side of P.
*Splitting of one condition below p'.* If all extensions of t' which decide b|x gave names forced by p' to be equal, for each x, their union would be a name b' in V[H_g], and (t',p') would force b = b', against (a).
*Splitting of two conditions r, r' below p'.* Take extensions q0, q1 of r and p'' <= p' which forces the names of b|x for q0, q1 to be different. Extend r' to q' which decides b|x. Some p''' <= p'' decides which of the two names differs from that of q'; at least one does. So r' and one of q0, q1 are split below p'''.
Now go through an antichain (p_n), extending the two sides by the last paragraph at each step, with lower bounds at limits. It is maximal after countably many steps. Take x above all levels used and extend both sides once more so that they decide b|x. QED

**2.2 (i). CORRECT** (Easton's lemma, MEMORY; the short proof in the text is the usual one). The tail of H over V[H_g] is countably closed, so P_g stays ccc, and V[H]^{P_g} has the reals and the countable sequences of ordinals of V[H_g]^{P_g}. So Cohen, Hechler and narrow posets are the same in both models, and an ultrafilter stays one.

**S4. 2.2 (ii) and 2.1** (PROVED HERE). *Order.* Let D have only nonempty members. The order is transitive with the new clause: if t is new at the second step with t|a' in cl(A'), then t|a is a restriction of a member of A', which is old or satisfies the clause itself. If t(0) is new for A' it is new for A.
*What h fixes.* Take T_g and P_g, the latter on omega1, as parameters of the structure; h fixes them. h fixes each ordinal below d. Let x be a name in N of a countable subset of omega1^{<=a}, a in N countable. It is given by a name of an enumeration, a function from omega x a to omega1; by ccc this is a countable set of triples of countable ordinals, so a countable subset of N, and h(x) = x.
Apply this to three objects: D_n; the levels <= a_n of cl(A_n); **and the set of the members of A_n of length < a_n.** a_n may be taken an ordinal: by ccc the name has a countable bound, and raising a is allowed.
*The lower bound.* Let t be in h(A_m) but not in A_n. (1) If t is in h(A_n), its length is >= a_n by the third object, and t|a_n is in level a_n of cl(h(A_n)), which is that of cl(A_n). (2) If t is not in h(A_n), it is new for h(A_n); so the length is >= a_n and either t|a_n is in level a_n of cl(h(A_n)), the same as before, or t(0) is not on level 1 of cl(h(A_n)), the same as level 1 of cl(A_n). For t in A_m the clause is that of the generic sequence. A_m and h(A_m) miss D_n = h(D_n). An uncountable branch of the closure of the union would lie in one cl(A_n) or cl(h(A_n)). So (d, ...) is a condition below all members of both sequences, hence generic for both models, with the generic filters matched by h. QED
*The iteration.* Countable supports, length omega2, CH: aleph2-chain condition and CH at all earlier stages (Shelah, Proper and Improper Forcing, VIII 2, MEMORY; the project uses it throughout). |T_g| = aleph3 does no harm. H has a dense set of size aleph3, so 2^aleph1 = aleph3 stays.

**2.1, countable traces. CORRECT.** Given d take a condition with a >= d. Members of length < d are then fixed for ever, countably many. A member of A gives a set determined by its restriction to d (countably many) or is itself one of the short ones. A later member t of length >= a either has t|a in cl(A), and gives a set already counted, or has no nonempty predecessor in A. *Without the new clause this would fail, so the change to `perfect-normality-12.md` 2.1 is needed.* The traces of conditions of P_{A_g} on a countable set of conditions depend on finitely many such sets, colours and short nodes. This is a statement on a set of size aleph1 and countable sets in it, so it holds in V[H]^{P_g} also.
*All trees.* The tree need not have different nodes with the same predecessors excluded: map a node of height h to the sequence of length h+1 of the numbers of its predecessors and itself in their levels. Comparability is kept in both directions. c must begin with an ordinal which begins no member of A or D.
A_g is generic for A(M), M = V[H_g]^{P_g} (names forced to be conditions, the usual argument), so 2.1 applies to trees of M. The absence of chains in the *larger* model V[H_{g+1}]^{P_g} does not follow from this; it is what 2.3 is for.

**2.4. CORRECT.** A name of size aleph1 lies in some V[H_g] and is a P_g-name; the special tree has an uncountable antichain, and omega1 is kept.
**The sentence after 2.3. CORRECT.** A tree order without uncountable chains has a ccc poset of finite colourings (Baumgartner, Malitz, Reinhardt, MEMORY; LEAN `CoherentTree/Antichains`, header read). P_{g+1} is ccc in V[H_{g+1}], so in V[H]; hence A_g has no uncountable chain in V[H]^{P_g} either. This is the form in which 2.5 needs it.

**2.5.** Over V[H], P is a finite-support iteration of ccc posets. I went through [9] 1.4 with R1-R4 for the order A_g. It uses of T only: predecessors form chains; no uncountable chain; countably many nodes below each countable height; countably many traces below h (R1). It uses no cardinal arithmetic; the GCH of [9] 1.0 is used in [9] 1.7 for bookkeeping, which is absent here. 1.1-1.3 use none. For cell 7 [9] 1.5 is used with A empty (there is no Q-set to code); its step P_T needs countable traces only, and "no new branch" needs that the sum of two copies of A_g has no uncountable chain. With no convergent sequences and ML, [5] 5.1 applies (`property-B-check-17.md`, 1.6).

## 2. Section 1
**1.1. CORRECT.** D_p contains D when p is in G, so its closure is not compact; there are countably many D_p; "p <= p0 forces K to miss D" gives that K misses D_p.
**1.2. CORRECT.** The common extension exists: p lies in P_{b_n}, q|b_n and p are in G|b_n, and a common extension of these followed by the rest of q is below both. D is contained in D^n, so the closure of D^n is not compact in V_{b_n}.
**S5. 1.3** (PROVED HERE). A neighbourhood of l+n contains a set {points of the block neighbourhood of t} minus finitely many hat a_f, f < l, where t is the string x|[l,l+n) followed by the other value at l+n. A piece c_j(x|l) is put into the block neighbourhood of t if its index is sent to a member of [t]. So lengthen psi by a value in [t], not only by "a set for hat a_{l+n}". D is a countable set of levels in V_{b_x}, cf(b_x) = omega1, so D is a subset of l and in V_e for all late l; the permutation is generic over V_e; each piece is covered by finitely many hat a_f, f < l, so a point of D remains outside the pieces used. So all late points are in cl D.
*b_x exists and x is in V_{b_x}:* stages increase strictly along x and are bounded below omega2 by ccc. New branches at limits: at cofinality omega uncountably many conditions lie in one stage; at cofinality omega1 use a Delta-system. For iterands: Q x Q ccc suffices (MEMORY; accepted in check 17). For the sigma-centred iterands Q x Q is sigma-centred.
*(CC0) implies no convergent sequence:* if points converge to an uncountable branch x, their levels of departure form an infinite set D which meets each compact subset of Y_x in a finite set. So D is closed, countable and not compact, and contains no club.
**Hechler, avoiding posets, L_U:** [6] 2.2-2.4 were confirmed in `property-B-check-11.md`, section 4 (READ). They need (CC) at the stage and HS of the Y_x; HS now comes from ML(b), as Y_x is an open part of an image of X_b. Trees in the iteration do not enter. Y_x is countably compact by the remark just made.
**1.4. CORRECT.** Avoiding posets for all subsets of A, and P_T for the Souslin trees of all stages: aleph2 tasks, as 2^aleph1 = aleph2. No uncountable branch of a Souslin tree exists, so P_T is ccc.

**S1. 1.5, the order** (PROVED HERE; it is the construction of `CoherentTree/Specialise.lean`, header, definitions and statements READ). Let the name be of a tree order R on omega1 with one node chosen on each level of the Souslin tree, contained in the usual order, below some s0 which forces that R has neither uncountable chains nor uncountable antichains. E' is the set of the (s,β) with s extending s0 and s *minimal* among the nodes which have height at least β and decide R up to and including β. Put (s,β) below (s',β') if s is a restriction of s' and s' forces β R β'.
* *Tree order.* Let (s1,β1), (s2,β2) be below (s',β'), β1 < β2. R is a tree order, so s' forces β1 R β2, and s2 decides this. s2 decides R up to β1, so s1 is a restriction of s2 by minimality.
* *Countably many nodes with β < h:* for each β the minimal nodes form an antichain of S.
* *Countable traces.* The set {β < h : β R β'} is one of countably many sets in V_b[S], since R comes from a tree with countable levels. S is ccc and adds no countable sets, so there is one countable list in V_b for all generic branches. The trace of (s',β') is determined by such a set and by the minimal restriction of s' which has height at least h and decides R up to h; these are countably many.
* *No uncountable chain in V_b[S].* Its first coordinates generate a cofinal branch b' of S: each β occurs at most once in a chain, and (s,β) has s of height at least β, so the heights are unbounded. b' is generic over V_b, as maximal antichains of S are countable. So R[b'] has no uncountable chain in V_b[b']. *By coherence b' and the generic branch differ at finitely many places:* if they differed at infinitely many, they would at infinitely many below a countable level. So V_b[b'] = V_b[S]. The second coordinates form an uncountable chain of R[b']; contradiction.
* *Effect.* For a generic branch through s0 every β has exactly one (s,β) with s on the branch; one colour has uncountably many of them, pairwise incomparable for R. So R has an uncountable antichain, and the tree was not Souslin.
* P' is ccc in V_b[S] by the theorem on finite colourings, so S x P' is ccc over V_b, and S stays Souslin. The sigma-centred iterands keep it.
*Q-sets:* LEAN `souslinTree_not_existsQSetIn` (`Forcing/SouslinExtension/QSet.lean`, statement READ): for every countable transitive model, every binary Souslin tree of it and every generic branch, the extension has no uncountable Q-set. The model is V_{omega2}, where S is Souslin. It applies.

**[9] 1.4 and (CC0) over V[S]. CORRECT.** P is in V and S x P is ccc, so P is the finite-support iteration over V[S] of the evaluated iterands, and V_b[S] = V[S]^{P_b}. S is omega-distributive in V_b: same reals, same countable nodes, same permutations and same bijections e_l. So the algebra of X is the same, the permutation at e is generic over V_e[S], and sigma-centred posets stay so. X has more points in V_{omega2}[S] (new uncountable branches); the theorem is proved for the space of V_{omega2}[S], with all its points, because V[S] is the ground. Points which are new by S have stages like all others: 1.3 speaks only of the countable parts.

**S2. The ultrafilters in a larger model** (PROVED HERE). Let W be the model in which U was built by [6] 2.4 and W' a larger model with the same countable sequences of ordinals and the same tree of countable nodes (V_a and V_a[S]; V[H_g]^{P_g} and V[H]^{P_g}). W satisfies CH, and (CC0) holds in W, since 1.4 (or 2.5) applies to the ground V (or V[H_g]) as well; there the same orders have no uncountable chains, because they have none in the larger model. (Independent of this, (CC0) for x in W passes down from W' for S, as clubs of a ccc extension contain clubs.) Let x be an uncountable branch in W' and B not in the dual ideal, h: B -> Y_x. h' takes the values g(x|h(n)+1), where g is a function of W on countable nodes; so h' is a countable sequence and is in W. It was treated: h' converges along U in W to z, and z is a countable branch or a value g(u). Neither is x. The neighbourhoods of z are given by the algebra, which is the same, so h' converges to z in W', and h converges along U to the level at which z leaves x. So (*) holds in W' for all x of W'. The Cohen real c before U is generic over V'[S] as well. QED

## 3. The values
All eight: c = aleph2 and Cohen reals cofinally, so ~BN, R, Me, ~Z, ~Pa. O: 1.4, S1, 2.4. ~C, ~Co: t = aleph1, because X is infinite, without convergent sequences and of character aleph1 (READ in the text; t = p MEMORY); in the power rows also 2^aleph1 > c. ~A: X is HS, so countably tight, and not sequential. ~B: X is T5. ~K: an uncountable branch is not a G_delta point.

| Entry | X (2^aleph1 > c) | D (s = aleph1) | Hu (b > aleph1) | M (non(M) > aleph1) | E (no Q-set) |
|---|---|---|---|---|---|
| cc-5-S-Q | no | yes: countable traces, Hechler and avoiding posets | yes | yes, >= b | no: A |
| cc-1-S-Q | no | no: L_U | yes | yes | no: A |
| cc-coherent-5-S | no | yes; S adds no reals | yes | yes | yes, LEAN |
| cc-coherent-1-S | no | no: L_U | yes | yes | yes, LEAN |
| universal-tree-5-S-power | yes | yes | yes | yes | yes, by X |
| universal-tree-7-S-power | yes | yes, [9] 1.7 | no, [9] 1.7 | yes, narrow posets | yes, by X |
| universal-tree-8-S-power | yes | yes | no | no, [9] 1.7 | yes, by X |
| universal-tree-1-S-power | yes | no: L_U | yes | yes | yes, by X |

s = aleph1 in cell 5: `notes/forcing/universe-combinations.md`, "With Hechler forcing" and "A Hechler real which avoids some branches" (READ); LEAN `eventuallySplits_mixed` (docstring read) for Hechler and countable traces, `realised_hechler_qset_noTree` (statement read) for the row with avoiding posets. The permutation and Cohen posets are countable, so they have countable traces.
*Tool.* I closed the eight entries under the rules at the levels lean, ordinary, checked and paper. No contradiction; each entry gives exactly one of the 101 rows, the one of `realised_hechler_qset_noTree`, `realised_tower_qset_noTree`, `realised_hechler_noTree`, `realised_all_large_noTree`, `realised_hechler_noTree_power`, `realised_narrow_noTree_power`, `realised_noSouslin_cohen_power`, `realised_mathias_cohen_noTree_power`.

## 4. Search for a contradiction
* *B true in the same rows.* For all eight there is an entry with B (`hechler-Q-noTree-B`, `tower-Q-noTree-B`, `collapsed-hechler-noTree-B`, `collapsed-mathias-cohen-noTree-B`, and `hechler-`, `narrow-`, `cohen-`, `mathias-cohen-power-noTree-B`). These are countable-support iterations with posets which force SA (check 15, check 16, READ). In the plain and power rows E gives J, and SA with J gives B (rules proved in Lean), so **the new universes must have ~SA**, and they do: X is an infinite countably tight compactum which is not sequentially compact. So the universes differ, though the exact rows are the same. In the Q rows J has no value.
* *`coherent-tree-B` is the nearest danger:* cell 1 plain S, B true, also with a coherent tree S forced at the end. There S is forced over a model of t > aleph1 and Martin's axiom at aleph1 for all ccc posets whose product with S is ccc (`property-B-proof-side.md` 6.2, statement READ). In 1.5 only sigma-centred posets and the P' are used. Under that axiom X cannot exist, and the proof does fail there: a poset with uncountably many traces which is not sigma-centred is not covered by [9] 1.4 or 1.1.
* *Martin's axiom for sigma-centred posets* would give t > aleph1. It fails here: the poset which adds a pseudointersection of the neighbourhoods of a point of X is not among the iterands.
* *X => countable spread; countable spread and SZ => B.* X is HS, so of countable spread, and not HL; so SZ fails. No conflict with ~SZ, which the tool also derives.
* *Second derivation of the two plain rows* (PROVED HERE). Collapse aleph3 to aleph2 over the power models of 2.5 by the poset closed under omega1-sequences. By [6] 1.1, 1.2 and the collapse theorem (check 15, READ) the space, SH, the cardinals and "no Q-set" stay, and 2^aleph1 = c. So 5 S plain and 1 S plain follow from 2.5 without 1.5. The same gives models of 7 S plain and 8 S plain without A, B, K; I made no entries for these.

## 5. What was not checked
[D] was not opened again; its Lemmas 8, 23 and Proposition 10 are used as in checks 7 and 11. [9] 1.4, 1.5 are taken from check 17; I read them only for what they use of T and of the ground. Nothing was compiled.

`checked: true` in `values-B.yaml` for the eight entries `cc-5-S-Q` to `universal-tree-1-S-power`.

Times (`date`): 04:25:06 to Wed Dec 23 04:34:35 UTC 2026.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
