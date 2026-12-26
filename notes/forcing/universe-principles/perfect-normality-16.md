# Perfect normality 16: L false with t > aleph1 and SH, and in cells 1 and 5 with a Q-set
23 December 2026. Continues part 14, section 7, and the lead at the end of `perfect-normality-check-17.md`. PROVED HERE = mine, **no second reader**. Notation: 9, 12, 14 = the parts of this series. K, T are those of 9, 3.1 (the *old* space; the redesign of 14, 8.1 is not needed).

## 0. Result
**Theorem (PROVED HERE, from 9, sections 3-5).** *Con(ZFC) implies the consistency of each of:*
1. *t > aleph1, SH, not MA(aleph1), c = 2^aleph1 = aleph2, and L fails;*
2. *cell 1 with a Q-set, without Souslin trees: t = aleph1 < s, b, cov(M), c = 2^aleph1 = aleph2, and L fails;*
3. *cell 5 with a Q-set, without Souslin trees: s = aleph1 < b, cov(M), c = 2^aleph1 = aleph2, and L fails.*

So SH + t > aleph1 + 2^aleph1 = c does not give L: the K-independent obstruction asked for does not exist (section 6).
**What was not done:** (NR), "no tree is rigid", is *not* proved for Hechler forcing. It is avoided. A tree S need not be specialised: it is enough to add a branch to S, or to specialise one uncountable subset of it. Section 3 shows that one of the two is always possible with K alive.
*Weakest points, for a reader:* 3.2 (case B), and the use of 9, 5.5 for orders that are not trees with full levels (2.2).

## 1. Nice extensions and property (PN)
V' = the ground model of 9, 3.1. An extension of V' is *nice* if it has the same omega1 and satisfies (M) and (O^<w); (T5), (T7) are absolute. In nice extensions K is HL (9, 2.6). A nice extension of a nice extension is nice. V'[Q_Y], for Y as in 2.2, is nice (9, 5.5: Q_Y is proper, bounding, preserves (O^<w)).
**(PN)** *A poset P in V' has (PN) if for each uncountable family (p_i), i in I, in V' there is a nice extension V'' (by forcing over V') with an uncountable J in I such that every finite subset of {p_i : i in J} has a lower bound in P.*
This is about the P of V'. V'' is not an extension of V'[G], and need not contain a generic filter for P. So P may add dominating reals.
**1.1** (PN) implies ccc, as omega1 is the same.
**1.2** *(PN) implies that P keeps K HL.* A bad family (q_i,σ_i) as in 14, 7.0 lies in V'. Take J in V''. K is HL there, so for some a in J a finite B in J n a has [σ_a] inside the union of the [σ_b], b in B. All q_b, q_a have a lower bound. Contradiction.
**1.3 Limits.** *If all proper initial stages of a finite-support iteration in V' have (PN), so has the limit.* Cofinality w: uncountably many conditions are in one stage. Cofinality omega1: thin to a Delta-system of supports with root below a, supports disjoint beyond a; apply (PN) of P_a to the restrictions to a. A lower bound of finitely many restrictions, continued by the disjoint tails, is a lower bound. Larger cofinality: trivial.
**1.4 sigma-centred iterands.** *If P has (PN) and forces R to be the union of centred R_n, then P*R has (PN).* Given (p_i,r_i), choose p'_i <= p_i deciding n with r_i in R_n; one n for uncountably many i. Apply (PN) to the p'_i: a lower bound of finitely many p'_i forces the r_i to have a lower bound.

## 2. Tree orders decided by an ultrafilter
**2.1** Let P have (PN), and let S be a P-name for a tree on omega1 with countable levels; we may suppose that the levels are the intervals [w·a, w·a+w). Let V'' be nice and W in V'' an ultrafilter on RO(P)^{V'}. Put x <_W y iff the Boolean value of "x <_S y" is in W. *This is a partial order in which x <_W y implies that the level of x is smaller, and the predecessors of each element form a chain.* (If x, x' <_W y, both values and hence their meet are in W, and it is below the value of "x, x' comparable".) There may be no predecessor on some levels, and there may be uncountable chains.
**2.2 Lemma.** *Let Y in V'' be a set of nodes without an uncountable <_W-chain, and (ρ_i), i in I, an uncountable family of disjoint finite subsets of Y. In a nice extension of V'' there is an uncountable J in I such that for i ≠ j in J no member of ρ_i is <_W-comparable with a member of ρ_j.*
Proof. *(a) Q_Y.* 9, sections 4 and 5, use of the tree only: countably many elements of height < a for each a, all of them in N for a in N; predecessors form a chain; no uncountable chain. This was noted in 12, 2.6 and checked in check 13, 4.2 (for an order on sequences). It holds for (Y,<_W): 9, 4.2 is the ultrafilter argument (if x_i(m) is comparable with x_j(n) for almost all j, it is below it; two such x_i(m), x_i'(m) are below one element, so comparable; an uncountable chain results). 9, 4.1: an uncountable chain ḃ added by a box poset, with members of any height; if two parts of a box could not force incomparable members, V'' would have an uncountable chain. The same applies to filling and norms, which speak of chains only. So V''[Q_Y] is nice and has f : Y -> w injective on chains.
*(b) Thinning.* Let all ρ_i have n elements ρ_i(m), with f(ρ_i(m)) = f_m; let F be larger than all f_m. Index so that ρ_i has nodes of level >= i only. For limit i, the sum of 2^{-f(u)} over the predecessors u of ρ_i(m) of level < i is at most 2. So there is x_i(m), one of these predecessors or "none", such that the sum over those above x_i(m) (over all of them, if "none") is < 2^{-F}. By pressing down, x_i(m) = x(m) for i in a stationary set; thin so that nodes of ρ_i have level < j for i < j. Suppose i < j and ρ_i(m), ρ_j(l) are comparable. Then ρ_i(m) <_W ρ_j(l). If x(l) is a node, both are below ρ_j(l), so they are comparable, and x(l) has level < i; so x(l) <_W ρ_i(m). In all cases ρ_i(m) occurs in the sum for ρ_j(l), which is then at least 2^{-f_m} > 2^{-F}. Contradiction. QED
(This also proves 14, 7.1 without assumptions on limit levels.)

## 3. Every Souslin tree can be killed with (PN) kept
**3.1 Two posets.** Let P have (PN) and force S to be a Souslin tree. For p in P let P|p be the part below p.
**3.2 Theorem (PROVED HERE).** *For each p in P there is p' <= p such that one of the following holds.*
*(A) (P|p') * S has (PN).*
*(B) There is a name E for an uncountable subset of S such that (P|p') * Sp(E) has (PN).*
*Here Sp(E) is the set of finite functions from E to w which are injective on chains.*
Proof. If (P|p) * S has (PN), take p' = p. Otherwise there is an uncountable family (p_i,s_i), i in I, in V', p_i <= p, such that no nice extension has an uncountable J in I for which {(p_i,s_i) : i in J} has lower bounds for finite subsets. We may strengthen p_i so that s_i is a definite node (an ordinal). For each node s only countably many i have s_i = s: otherwise (PN) of P for these p_i gives a J as excluded. So we may suppose that the s_i are different. By ccc some p' <= p forces that uncountably many p_i are in G. Let E = {s_i : p_i in G}.
**(*)** *If V'' is nice, W in V'' an ultrafilter on RO(P)^{V'} and I_W = {i : p_i in W}, then {s_i : i in I_W} has no uncountable <_W-chain.* Suppose {s_i : i in J} is one. For finite F in J the meet of the p_i, i in F, and of the values of "s_i, s_j comparable" is in W, so not 0. A condition q below it forces the s_i, i in F, to be a chain; with its largest element q is a lower bound of the (p_i,s_i). So J is as excluded.
*(PN) for (P|p') * Sp(E).* Let (q_k,g_k), k in L, be an uncountable family. Strengthen q_k so that g_k is a definite finite function, with domain {s_i : i in v_k}; q_k forces p_i in G for i in v_k, and P may be taken separative, so q_k <= p_i. Thin to a Delta-system of domains with the same function on the root. Let ρ_k be the rest of the domain.
By (PN) of P there are a nice V'' and an uncountable L' in V'' such that {q_k : k in L'} has lower bounds for finite subsets. Extend it to an ultrafilter W on RO(P)^{V'}. Then p_i is in W for all i in v_k, k in L'. By (*) the union Y of the ρ_k, k in L', has no uncountable <_W-chain. If uncountably many ρ_k are empty, these k are as wanted. Otherwise 2.2 gives a nice extension V''' and an uncountable J in L' with the ρ_k, k in J, pairwise free for <_W.
Let F in J be finite. The meet of the q_k, k in F, and of the values "s, t incomparable", s in ρ_k, t in ρ_l, k ≠ l in F, is in W, so not 0. Let q be below it. q forces that the union g of the g_k is in Sp(E): two nodes of one domain are treated by q_k (a root node and a node of ρ_k are both in the domain of g_k), and nodes of different ρ_k are incomparable. So (q,g) is a lower bound. QED
**3.3** In both cases S is not Souslin after the iterand: in (A) it has a cofinal branch. In (B) the generic function is defined on E (density), and one of its values is taken on an uncountable subset of E, an antichain. Both iterands are ccc: S as a Souslin tree, Sp(E) since E has no uncountable chain (standard).
**3.4 The iterand as a name.** The p' of 3.2 are dense. Take a maximal antichain of them. The iterand Kill(S) is S or Sp(E) according to the member of the antichain in G. For an uncountable family in P * Kill(S), uncountably many first coordinates may be taken below one member. So P * Kill(S) has (PN).

## 4. The first model
In V' (GCH) let P be a finite-support iteration of length w2. Iterands, all of size at most aleph1, by bookkeeping: every sigma-centred poset of size aleph1; Kill(S) for every Souslin tree S of an intermediate model. By 1.3, 1.4, 3.4 and induction all stages and P have (PN) *over V'*.
* c = 2^aleph1 = aleph2, ccc. MA(aleph1) for sigma-centred posets, so t > aleph1.
* SH: a Souslin tree of the last model is one at a stage which contains it, and it is destroyed later.
* K is HL by 1.2. It was not separable in V', so it has a left-separated sequence of type omega1; this persists, and the union of the closures of its initial parts is a compact perfectly normal non-separable subspace (9, 2.6). L fails. By `Co => L`, MA(aleph1) fails. **This is the exact row ~BN ~X ~D C Hu Me R M ~E ~Z ~Co O ~Pa, with ~L.** QED

## 5. Cells 1 and 5 with a Q-set
Take the iterations of the library, `Forcing/TowerQSet` (1) and `Forcing/HechlerQSet` (5), over V', and use Kill(S) in place of the slim orders against Souslin trees.
* *(PN):* Hechler, avoiding and Laver-Prikry posets are sigma-centred.
* *Countable traces.* For a countable set N of nodes closed downwards, the members of N compatible with s in S are determined by the predecessors of s in N: countably many possibilities. The conditions of Sp(E) in N compatible with g are determined by g|N and, for the finitely many x in dom g outside N, by their predecessors in N and their values. So both kinds of Kill(S) are ccc with countable traces, of size aleph1.
* These are the hypotheses under which the library keeps the narrow sequence (`narrow_of_countableTraces`, `narrow_iteration`; statements READ), so t = aleph1 in (1), and the splitting sequence (`HechlerQSet/Preserve.lean`; header READ; that all these iterands are sigma-centred is stated in the headers of the two `Model.lean`), so s = aleph1 in (5). The other values come from the same iterands as in the library.
So L fails in 1 Q S and 5 Q S. The Lean statements with a fixed book do not apply literally; the lemmas on steps and limits do.

## 6. The opposite side
*Is there an obstruction which does not depend on K, SH + t > aleph1 + 2^aleph1 = c => L?* **No, by section 4.** Where such an argument must fail: the poset of Szentmiklossy's theorem is ccc and does not keep K, so by 1.2 it has not (PN).
*Compatibility with 14, 8.7.* The poset of finite trees there is ccc and gives a rigid tree. If it keeps K, then MA(K) and SH are incompatible. That does not touch section 4: the model there satisfies MA for sigma-centred posets, not MA(K). It does give a limit: *no Souslin tree S in an extension by a poset with (PN) has a rigid family E' of single nodes.* Let S' be the set of nodes of S below members of E', without the nodes that have only countably many members of E' above them. By 3.2, applied to S', Kill(S') keeps K. In case (A) this contradicts 14, 7.3(a). In case (B) S' gets an uncountable antichain, which gives one inside E', against 14, 7.3(b). So the poset of 8.7, whose rigid family is one of single nodes, does not have (PN) if its generic tree is Souslin.
*Does the method prove too much?* It would give MA(aleph1) with ~L if every ccc poset had (PN). It does not: 3.2 uses that a failure of (PN) for P * S produces the set E, whose finite antichains are controlled by a *tree order*, and that Q_Y exists for tree orders only.

## 7. Approaches, and what remains
* *Sequential covers (not needed now).* For P = Cohen one can choose N_e such that it is covered by balls B(u_k, Φ(u_1,...,u_k)) for each strategy Φ of a list. This gives (NR) for countable P. Part 14, section 8, has a better invariant for this case, found independently. *Failure for Hechler:* Φ would have to know the function part of a condition of the late index.
* *Pure decision for L(U).* Conditions with one stem generate an ultrafilter W_t. This proves that no family of *single* nodes is rigid. *Failure* for families of sets with two or more nodes: the coordinate which has long chains may change with the stem. Section 3 came from the remark that single nodes are enough for SH.
* *Generic ultrafilters W with <_W Aronszajn.* Need not exist: one name can code all reals c of V' and give <_c a branch for each of them. In 3.2 only sets of nodes without long chains are used.
* **Open:** plain rows (no uncountable Q-set) and power rows of cells 1 and 5; cell 3; 7 Q S and 8 Q S (1.4 applies if the coding posets are sigma-centred; not checked).
* No entry was made in a values file: there is no second reader.

## 8. Times (`date`, UTC)
| what | start | end |
|---|---|---|
| all approaches of section 7, the opposite side, sections 1-3 | 03:59:01 | 04:08:30 |
| reading 14, section 8, which appeared at 04:08; rules for the three rows; statements in the library; writing | 04:08:30 | 04:09:37 |
| rereading sections 1-3 and 5 against the library's module texts; correcting section 6 | 04:09:37 | 04:10:32 |

Part 14 had no section 8 when I began. I did not run `date` between the approaches, although it was asked for; their single times are not known.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
