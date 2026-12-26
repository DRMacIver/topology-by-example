# Referee report on `perfect-normality-22.md`, section 5 (~L with SH in cells 1 and 5, power and plain)

23 December 2026. Read: 22, section 5 with 2.1; 16, sections 1-5; `perfect-normality-check-22.md`; 20, 1.2-1.5; 9, sections 2-5; `perfect-normality-check-24.md`, 2.3. Lean, statements: `ProperIteration/{Pic, ChainCondition}`, `HechlerQSet/Preserve`. No build, no literature search.

## 0. Errors first
1. **5.1/5.3, the aleph2-p.i.c.: FALSE for the poset 𝔾(P,𝓕). So the aleph2-chain condition of ℍ is not proved, and Theorem 5.8 is NOT PROVED in any of its four rows.** The size of the products is not the trouble. The trouble is the rule "at most one node above each branch at limit levels", with nodes which copy S at the limit. Details in section 1.
2. 5.7(b): the family which shows the failure of (PN), and E, are in U, not in U_β. So (Ṡ,E) is treated at a later stage B whose model contains E, not at "the next" one. Harmless.
3. 5.6: E must be a name mixed with the empty set outside p'. Harmless.

Everything else asked about is correct: 5.7(b), homogeneity, step (1) and all of 5.5, and 16, 3.2. **If "ℍ keeps aleph2, and each subset of w1 lies in some U_β" is proved for some preparation of this kind, the theorem follows.**

## 1. The aleph2-p.i.c.
**Why it fails.** Let N_i, N_j, h be as in the definition, δ=N_i∩w1=N_j∩w1, and let q be a condition as the p.i.c. asks: it is N_i-generic and forces h''(G∩N_i)⊆G. Let S∈𝓕∩N_i, S∉N_j, S'=h(S). By genericity S gets nodes S(c) for unboundedly many c<δ, given by conditions a∈G∩N_i. Since h fixes countable objects, h(a) has the same T_a, A_a, and y_{S'}^{h(a)}=y_S^a. So S and S' run along the same branch of T up to δ. There is at most one node above this branch at level δ. On its block the order A must copy level δ of S and also level δ of S'. So level δ of S and of S' must be the same (as orders over the levels c_S<=c<δ). Nothing gives this: h sees S and S' below δ only.
*Example.* Let S^ξ, ξ<w2, be read off from aleph2 Cohen subsets of w1, which U_β contains, so that level δ of S^ξ depends on the part of the ξ-th set above δ. For models N_i∋S^i, N_j∋S^j with isomorphic data below δ, the levels δ of S^i and S^j are independent, and some such pair has them different.
This is the situation which the text excludes inside one condition by injectivity ("otherwise S, S' equal below δ and different at δ would need two nodes above one branch"). The p.i.c. brings it back for S and h(S).
In 20, 1.2 this does not arise: a limit node there has an empty block, and several nodes above it are allowed.

**What remains true.** One poset 𝔾(P,𝓕), and a countable-support product of them in one model, has the aleph2-chain condition: Delta-system, aleph1 codes (T_a,A_a) by CH, amalgamation by one successor level. In the iteration this passes successor steps, and limits of cofinality >=w1 (bounded supports). **The exact failure is limits of cofinality w.** σ-closed posets with the aleph2-chain condition need not be iterable there without a uniform condition.

**Repairs which I tried; none works.**
- *(i) Greatest lower bounds, as in check 24, 2.3.* Two conditions with the same (T,A) whose S, S' lie on one top node have common extensions, but no greatest one, as S and S' must be separated and this can be done in many ways. If the conditions may leave S, S' together, the σ-closure fails, for the same reason at a limit.
- *(ii) Choose the models so that also the levels δ of S and h(S) agree.* For S in the ground model this is possible by CH. At a later coordinate β, level δ of S is an ℍ_β-name. To decide it one has to go up symmetrically at the earlier coordinates to a level larger than δ. For a support β_0<β_1<... one needs levels η_0>η_1>... : there is no such sequence.
- *(iii) Allow several nodes above a limit branch, as in 20, 1.2.* Then 5.5 fails. Let S', on the same branch as S below the limit δ, have at level δ a point whose predecessors form a branch of S|δ which is not continued in S. A condition of 𝒬 with such a point on S' excludes every point on S above δ. If S', w vary with uncountably many δ along one S, the conditions {(S'(δ),w_δ)} are pairwise incompatible: 𝒬 is not ccc. If one weakens the consistency at such δ, 𝒬 contains products of S with itself, and (PN) for ∏F says nothing on them.
- *(iv) A limit node which carries the points of all S on its branch:* the same antichain.
I do not claim that ℍ collapses aleph2, only that no proof is given and that the cited theorem does not apply.
*A way which might work for part of the statement (NOT CHECKED):* over an inaccessible κ, with ℍ of length κ and iterands of size <κ, ℍ has the κ-chain condition and all of 5.4-5.7 goes through; but then 2^{aleph1}=c at the end. This is not a power row, and "no Q-set" would need its own proof.

## 2. The other points
**5.7(b), extending h: CORRECT.** h has countable support, so h∈ℍ_β for a stage A, β<w2, and h is trivial at β. In a generic extension by ℍ_β containing h: P, 𝓕∈U_β; the statement "for this finite F and this p' there is E∈U with (\*)" is about U with parameters in U_β, so it is decided there. The condition of 𝔾(P,𝓕) with domain F, one level, and different roots y_S extends h at the coordinate (P,𝓕) and is not in conflict with anything. It keeps the branches of F disjoint for ever. So h has an extension which forces "Ṡ is killed below p'"; as h, Ṡ, r were arbitrary, density gives the claim.
- The bad family: strengthen the first coordinates to be below r or incompatible with r. A bad family stays bad on uncountable subfamilies; the part outside r would be good by 16, 1.4. So almost all members are below r, and p'<=r.
- 16, 3.2 is used for P\*∏F and a tree Ṡ which need not be Souslin after ∏F. Its proof does not use that Ṡ is Souslin, only levels, (PN) of the first poset and the failure for the product. CORRECT.
- P\*∏F below p' is completely embedded in P\*𝒬: close D under meets with the branches S_a; the values at the highest nodes of D on S_a give a projection. Since the roots are different, the values on them are independent, and each (p,s⃗) with levels >=c_S occurs.
- (\*) passes to larger posets by restriction of W to the complete subalgebra; to later stages in the same way.

**Homogeneity, 5.1 and 5.3: CORRECT.** Conditions with equal height, equal domain, and infinitely many top nodes outside {y_S} are dense in pairs. The part of an extension above the top level, together with the order A on levels from the top level on, does not depend on what is below, since each point has exactly one predecessor in the top block. So the cones are isomorphic, with the same generic extensions. *Products:* coordinate by coordinate. *Iterations* (to be added): build b<=a, b'<=a' and the isomorphism of the cones by recursion on β. Each iterand is defined in U_β without parameters, so the isomorphism of the first β steps maps it to itself. Outside supp(a)∪supp(a') take the identity; countable supports are kept and limits are unions. (PN) and (\*) are first-order statements on U with parameters in U_β; RO(P) is the same in U_β and U, as P is ccc and ℍ adds no countable sets. For 5.6 and stages B the same holds.

**5.2: CORRECT.** For (ii) one needs that nice extensions are taken by proper posets over U; ℍ over U_{β+1} is proper.

**5.4: CORRECT.** Meets exist by uniqueness at limits. If r=y∧S and r'=y'∧S with r<r', then r=y∧y', so the values prescribed at r and r' are consistent.

**5.5: CORRECT.** Step (1): let N≺H(χ)^U contain the family, with trace on H(χ)^{U_{β+1}} as in 5.2(i). For all but countably many i, D_i\R is above δ. For y∈D_i\R the node of level δ below y is S(δ), S∈𝓕∩N with c_S<δ, or a root; or the root of y is above δ. For each γ<δ above all c_{S_a} the index i is a witness for the statement (1), whose parameters γ, R, S_1,...,S_k and the pattern of groups are in N. So it holds for all γ<w1. The statement must also say that D_i\R has only levels >=γ. The four cases were checked:
- *same group:* the levels of D_γ are below η, so y∧y'=y∧S_a, which was added to D_γ; w_γ(r)<=v_γ(a)<w_η(y'∧S_a) in S_a.
- *different groups:* the meet is that of S_a and S_b, below γ, is a meet of two members of D_γ, so it is in R.
- *late roots:* the meet and both nodes have one root; contradiction in each case.
- *R:* trivial.
(PN) of P\*∏S_a gives finite lower bounds (q,s⃗), so the v_γ(a) are a chain. One V'' serves all, as the S_a are fixed. This is a correct and good idea; it removes the point of failure of 2.2.

**5.6: CORRECT** (with 2.1 as in check 26). Uniqueness at limits is not needed here; so for case (B) one can use the forest of 20, 1.2, which has the p.i.c. **The gap concerns case (A) trees only.**

**16, 3.2: CORRECT.** Read again independently of check 22; I agree with its section 4. The bad family has different s_i; (\*) uses only that finite meets in W are not 0; in case (B) q_k<=p_i in RO(P), so {s : [s∈E]∈W} is without uncountable chains, 2.2 applies in V'', and the finite meet with the values "incomparable" gives the lower bound.

**5.8, values: CORRECT if ℍ keeps aleph2.** c=aleph2<2^{aleph1} gives X, ~BN, E, t=aleph1, ~Co; Hechler and Cohen give Hu, Me, R, M, so ~Z, ~Pa. 1 power: Mathias-Prikry gives ~D. 5 power: 𝒬 and Sp(E^A) have countable traces (a condition is seen from below level δ through its part below δ and finitely many points of the countable level δ), so `eventuallySplits_mixed` applies over U. The plain rows by the collapse of 2^{aleph1}.

## 3. Summary
| item | verdict |
|---|---|
| 5.1, σ-closed, homogeneous; chain condition of one step | CORRECT |
| 5.1, aleph2-p.i.c.; 5.3, chain condition of ℍ | **WRONG / GAP** (limits of cofinality w) |
| 5.2, 5.4, 5.5 | CORRECT |
| 5.6 | CORRECT AFTER SMALL REPAIR |
| 5.7 (a), (b) | CORRECT AFTER SMALL REPAIR, given 5.3 |
| 5.8: 1 power S, 5 power S, 1 plain S, 5 plain S | **NOT PROVED** |
| 16, 3.2 | CORRECT |

No entry was made in `values-perfect-normality.yaml`. The point of failure for ~L in these rows is now one line: *a preparation which adds, for aleph2 many P in turn, a forest with branches for all case (A) trees, and keeps aleph2.* Section 4 of part 22 (the open question) should not be withdrawn on the strength of section 5.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
