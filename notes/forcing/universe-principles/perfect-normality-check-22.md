# Referee report on `perfect-normality-16.md`: ~L without Souslin trees for t > aleph1, cell 1 Q, cell 5 Q

Read for this: 16 in full; part 9, sections 2-5; part 14, sections 1, 7, 8; `perfect-normality-check-12.md`, `-20.md`; `-13.md`, 4.2. Lean, statements: `TowerQSet/Narrow` (`narrow_of_countableTraces`, `narrow_iteration`), `HechlerQSet/Preserve` (`eventuallySplits_mixed`), `HechlerSouslin/Traces` (`CountableTraces`), `TowerQSet/Model`, `HechlerQSet/Model`; the other headers of the two folders. MEMORY marks facts not looked up. No build.

## 0. Errors and omissions first
No step is false. All three rows stand. To add:
1. **2.2 (a).** "This was noted in 12, 2.6 and checked in check 13, 4.2" covers the case only because (Y,<_W) satisfies the same three hypotheses. They should be named; see section 3. The proof of 9, 4.1 needs the version of check 13, not the original one.
2. **5, traces of Sp(E).** "Determined by their predecessors in N" is false for a node of dom g outside N which lies below a node of N. Take N closed downwards in S; then this does not occur. Every countable set of conditions lies in such an N, so nothing is lost.
3. **2.1, 3.1.** S should be a *pruned* Souslin tree (each node has successors on every level); otherwise forcing with S need not add a cofinal branch. Every Souslin tree has such a subtree, and to destroy that is enough.
4. **3.2, 3.4.** If S is forced to be a Souslin tree only by some conditions, work below a maximal antichain and use the trivial poset elsewhere. (PN) passes to P|p, and to such a mixture by the argument of 3.4.
5. **2.2 (b).** Say why x_i(m) exists and why pressing down applies; see section 3.

## 1. Search for a contradiction
* *t > aleph1, SH and ~L.* L follows from MA(aleph1) (rule `Co => L`), and MA(aleph1) fails here because of K itself. sigma-centred posets keep every compact L-space (14, 1.2 and 1.5), so MA(sigma-centred) alone gives nothing. K is a Corson compactum, ccc and not separable; that is known to need the failure of MA(aleph1), not of SH.
* *Can (PN) be too strong a property?* It implies ccc. A ccc poset which destroys K has not (PN), by 1.2; so no class of all ccc posets is claimed. For P trivial and S a Souslin tree of V' the theorem says: S has (PN), or some Sp(E) has. Part 9, 5.5 gives directly that Sp(S) has (PN) there (Q_S makes S special; then use 2.2). Consistent.
* *The tree T of K.* It may be Souslin in V'. As a poset it destroys K, so case (A) must fail for it: by 1.2 it does, and case (B) kills it. K does not need a Souslin tree. No conflict.
* *Cohen reals.* They add Souslin trees which are not in V'. The proof never needs V'' to contain a generic filter for P; only finite sets of conditions are compared. This is where a hidden circle would have to be, and there is none.
* *Rigid trees (14, 7.3, 8.7).* See section 5.
* *The rules:* the three rows with ~L are consistent at the levels lean, checked and paper. None of the recorded models in these rows has a value of L.

## 2. Section 1: CORRECT
*Nice extensions.* (M) and (O^<w) give K HL (9, 2.6). A box inside a finite union of boxes is an absolute statement, so "K is HL in V''" may be applied to a family from V' restricted to J in V''.
*1.2.* If a is in J and B is a finite part of J below a with [σ_a] covered, then {q_b : b in B or b = a} has a lower bound: against the choice of the family. By 14, 7.0 this is exactly "P keeps K HL".
*1.3.* Cofinality w1: root of the supports below a, disjoint beyond a; a lower bound in P_a of finitely many restrictions, with the tails added, is a condition below all of them. CORRECT. *1.4:* a lower bound p of p'_i, i in F, forces the r_i into one centred R_n, so some name r is forced to be below them. CORRECT. The decomposition is a P-name; it need not be in V'.

## 3. Section 2: CORRECT AFTER REPAIR (points 1, 3, 5)
**2.1.** W is only an ultrafilter on the algebra RO(P) of V', seen in V''. Values and finite meets are computed in V'. Transitivity: the meet of the values of x < y and y < z is below that of x < z. Two <_W-predecessors of y are comparable because a finite join in W has a member in W. The value of x <_S y is 0 unless level(x) < level(y). CORRECT.
 *So (Y,<_W) is in fact a tree:* the predecessors of a point are a chain in which the level increases strictly, so they are well ordered and countable. Only the set-theoretic levels may be uncountable.
**2.2 (a): part 9, 5.5 for (Y,<_W).** What 4.1-4.3 and 5.1-5.5 use of S, read line by line with Y_{<c} = the nodes of Y of level < c in S:
 (i) Y_{<c} is countable, and contained in N for c in N; (ii) predecessors form a chain, and x <_W y implies level(x) < level(y); (iii) there is no uncountable chain, in the model V''.
* *4.2:* if x_i(m) is comparable with x_j(l) for almost all j (uniform ultrafilter), then by (ii) it is below, since the level of x_j(l) is larger for almost all j. For one pair (m,l) this happens for uncountably many i. Any two of these points are below a common one, so by (ii) comparable: an uncountable chain. CORRECT.
* *4.1:* let a box force an uncountable chain b'. If boxes V¹, V² could not be shrunk to force incomparable members, each point possible below V¹ would be comparable with each point possible below V². Possible points have arbitrarily high levels, so two points possible below V¹ are below one possible below V², hence comparable. They would be an uncountable chain in V''. The rest uses y_c, a member of b' of level >= c. A common part of V¹_c and V¹_{c'} forces ŷ¹_c and y_{c'} into b', and level(ŷ¹_c) < c' <= level(y_{c'}). So ŷ¹_c, ŷ²_c are both below y_{c'}. CORRECT.
* *4.3:* uses 2.2 of part 9, 4.1, 4.2, (T7). CORRECT.
* *5.1:* a chain meets at most one of pairwise incomparable sets. *5.3:* a new x has level >= alpha_p, all points treated before have smaller level, so conflicts come only from predecessors, which lie in j+1 chains. The new points are countably many by (i). *5.5:* the copies ρ_k avoid Y_{<alpha}; success, the claim and thinning speak of norms only. CORRECT.
* The generic function is defined on all of Y, as the domains on a branch exhaust Y_{<alpha}. Q_Y is proper and bounding and keeps (O^<w); (M) stays in bounding extensions with the same w1. So V''[Q_Y] is nice. "Levels which are not full" play no part.

**2.2 (b).** f is injective on chains, so the sum of 2^{-f(u)} over a chain is at most 2. The predecessors of ρ_i(m) of level < i form a countable well-ordered chain. If it has a last point take this; if not, the sums over the final parts tend to 0; if it is empty, "none". So x_i(m) exists. As ordinals the nodes of level < i are the ordinals < w·i, and w·i = i for i in a club; so i -> x_i(m) is regressive there, and there are finitely many m. CORRECT. The comparison of ρ_i(m) with x(l) is right: level(x(l)) < i <= level(ρ_i(m)), and both are <_W ρ_j(l). ρ_i(m) is in Y and has level < j, so it occurs in the sum. CORRECT.

## 4. Theorem 3.2: CORRECT. This was the main point of the attack
*The bad family.* Strengthening the p_i keeps it bad, since a lower bound of stronger conditions is one of the weaker ones. For one node s, (PN) of P for {p_i : s_i = s} gives J in a nice V'', and (q,s) is a lower bound. So s_i = s for countably many i only.
**(\*)** Let J in V'' be uncountable, p_i in W for i in J, and {s_i : i in J} a <_W-chain. For finite F in J the finite meet of the p_i and the values "s_i <_S s_j", as given by <_W, is in W, so it is not 0. This meet is a member of RO(P)^{V'}, and P is dense there; so there is q in P below it. q forces the s_i, i in F, to be a chain; s* being its largest member, (q,s*) is below all (p_i,s_i) (in S a larger node is a stronger condition). So V'', J contradict the choice of the family. "No nice extension" is used for the particular V'' which the next step produces; it is an extension of V' by forcing. No genericity of W is used. CORRECT.
**Case B.** Checked in this order.
1. q_k forces g_k to be a finite function on E, so it forces p_i into G for each s_i in its domain. The s_i are different, so i is determined by s_i. Hence q_k <= p_i in RO(P).
2. The Delta-system and the function on the root are found in V'. (PN) of P *for the family (q_k)* gives V'' and L'. {q_k : k in L'} has the finite intersection property, so W exists in V''. All p_i, i in v_k, k in L', are in W.
3. By (\*) Y, the union of the ρ_k, has no uncountable <_W-chain: hypothesis (iii) of section 3. The ρ_k are disjoint. So 2.2 applies in V'' and gives J in V''', nice over V''. V''' is a forcing extension of V'.
4. For s in ρ_k, t in ρ_l, k, l in J different: s, t are different nodes, neither s <_W t nor t <_W s, so the value of "incomparable in S" is in W. With the q_k, k in F, this gives a non-zero finite meet and q in P below it.
5. The union g of the g_k is a function. Two comparable points of its domain are in one dom g_k (two points of the root, a root point and a point of ρ_k, two points of ρ_k), where q_k forces different values, or in ρ_k and ρ_l, which q excludes. So q forces g in Sp(E), and (q,g) is below all (q_k,g_k).
6. If uncountably many ρ_k are empty, (PN) for the q_k is enough.

*The dichotomy is not circular:* E is defined from a family which witnesses the failure of (A); in case (B) nothing is said about antichains of S outside E, and nothing is needed.
**3.3. CORRECT:** in (B) a colour class which is uncountable is an antichain, as E is uncountable. In (A) S pruned gets a cofinal branch. Neither can be undone while w1 stays. **3.4. CORRECT** (with point 4): the antichain is countable, so uncountably many conditions are below one member.

## 5. Section 4 and section 6
**The first model: CORRECT.** Induction over the stages: 1.3, 1.4, 3.4 always speak of (PN) over V'. Every Souslin tree of the last model has size aleph1, is in a stage and is Souslin there; if it still is at its turn it is destroyed. c = 2^aleph1 = aleph2 by ccc, size of the iterands and GCH in V'. MA for sigma-centred posets of size aleph1 gives t > aleph1 (MEMORY; an arbitrary sigma-centred poset reduces to size aleph1).
*~L:* K stays HL (1.2). A left-separated sequence is witnessed by basic open sets, so it persists. Points of K are G_delta, so the increasing union of the closures of its initial parts is closed; it is not separable; it is perfectly normal as a closed subspace of a compact HL space.
*The row:* C gives ~D, Hu, Me, M, ~E; Cohen reals give R, so ~Z; ~Pa by Me; ~Co by `Co => L`; O. ~BN, ~X by the cardinals. CORRECT.
**Section 6: CORRECT.** E' with single nodes: S' is pruned, and two incomparable points of S' extend to incomparable points of E'. In case (A) K stays HL although S' was used as a poset, against 14, 7.3 (a); in case (B) E' has an uncountable antichain, against 14, 7.3 (b). Apply this below a condition which decides the case. This is not used for the rows.

## 6. Section 5, cells 1 Q and 5 Q: CORRECT AFTER REPAIR (point 2)
*(PN):* Hechler, avoiding and Laver-Prikry posets are sigma-centred: conditions with one stem, and finitely many assignments of small sets (sets outside the ultrafilter) have a common one. 1.4.
*Countable traces, written out.* Let D be a countable set of nodes closed downwards, delta a bound of its levels. For s of level >= delta a node of D is comparable with s iff it is below s; so its trace is given by the predecessor of s of level delta. The nodes of level <= delta are countably many. For S: done. For Sp(E): r with domain in D is compatible with g iff r and g agree on common points and no x in dom g \ dom r, y in dom r \ dom g are comparable with g(x) = r(y). For x in D there are countably many cases. For x outside D only the trace of x on D and the value g(x) matter. So there are countably many traces. This is `CountableTraces` for a copy on w1. Both posets are ccc, of size aleph1.
*The library theorems.* The author is too careful: `narrow_iteration` and `eventuallySplits_mixed` (READ) are stated for an *arbitrary* book whose iterands are, stage by stage, robust, or copies of Hechler or avoiding posets, or have countable traces. So they apply to the new book as they stand. What does not apply literally is `exists_stems_extension`, which constructs its own book. Needed again for the new book, all by the same bookkeeping:
| Value | Reason |
|---|---|
| 1 Q: t = aleph1 | the narrow sequence of V' stays narrow; its complements are a tower |
| 1 Q: s > aleph1 | Laver-Prikry posets cofinally often; CH holds at the stages and the sequence is narrow there, so the good ultrafilter exists |
| 5 Q: s = aleph1, so t = aleph1 | `eventuallySplits_mixed`; no Laver-Prikry posets are used |
| b, cov(M) > aleph1 | Hechler reals cofinally; they add Cohen reals (MEMORY) |
| ~E | the avoiding poset for each subset of the fixed set of reals, at a stage which contains the subset |
| O | Kill(S) for all Souslin trees, as in section 5 |
| ~Co | t = aleph1 |
| ~Z, ~Pa, M, Me | cov(M) > aleph1; non(M) >= b |
| ~BN, ~X | c = 2^aleph1 = aleph2 |

The slim orders of the library are not used, rightly: MA for all of them could destroy K. *~L* as in section 5. CORRECT.

*By-product:* the open remark in section 7 can be answered: the coding poset used for 7 Q S in part 14, 9.2 is sigma-centred (check 21, the item "(O^<w)"), so 1.4 applies to it; cell 8 Q was not looked at. Section 7 itself was not checked.

## 7. Entries
In `values-perfect-normality.yaml`, `checked: true`: `tree-by-tree-sigma-centred-notree` (t > aleph1, S, not MA), `tree-by-tree-tower-qset-notree` (1 Q S), `tree-by-tree-hechler-qset-notree` (5 Q S), each with ~L. K and N are not given.

Times (`date`, UTC, 23 December 2026): 04:15:30 - 04:19:42.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
