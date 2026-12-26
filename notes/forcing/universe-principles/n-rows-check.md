# Check of `n-rows-proof.md`: one poset for all point families of a stage

Independent reading, begun 03:39 UTC, 23 December 2026 (`date`). Nothing here is in Lean, except where marked.
READ = read by me now, with the place; MEMORY = recalled, not looked up.

## 0. Verdict, errors first
1. **No lemma is false. Sections 3, 4, 5 are correct.** The two delicate places, Lemma 1 and the common coordinates, hold; I redid both (sections 2, 3 below).
2. **Section 6 does not prove the claim "26 rows".** PointFamiliesFree in the last model and its passage through the collapse are correct. That the five invariants keep the values of the row is not argued at all. The gap closes with lemmas that the library has (section 5 below). CORRECT AFTER REPAIR.
3. **For the Lean plan:** A = `limitMix` (new poset) (poset of the cell), as in risk 4 of `n-rows-lean-plan.md`, does *not* satisfy the hypotheses of `realised_souslinFree`. That theorem demands `Supplies A AddsReal`, at every even stage, and a totally proper poset adds no real. Repair in 5.2.
4. Small omissions in the text: section 4 below. None affects a result.
5. The objection of `weak-diamond-more.md` 2.4 and the stop of `property-B-proof-side-6.md` 2.5 do **not** hit this poset (section 3.3).

## 1. Search for a contradiction with known theorems: none found
* **CH, b = d = aleph1, and 2^aleph0 < 2^aleph1.** Eisworth and Nyikos (Trans. AMS 357 (2005)): consistently with CH, every first countable countably compact space is compact or contains a copy of w1. (MEMORY; also quoted from the abstract in `weak-diamond-more.md` 1.1, READ.) A perfectly normal countably compact space contains no copy of w1. So N holds there, with s = b = d = cov(M) = non(M) = aleph1 and 2^aleph0 < 2^aleph1. *So no set of equations "invariant = aleph1", with or without 2^aleph0 < 2^aleph1, refutes N.* A refutation in one of the 26 rows would have to use an invariant which is > aleph1.
* **First countable S-spaces from b = aleph1** (Todorcevic, *Partition Problems*; MEMORY: they refine a separable metric topology on a set of reals). They do not satisfy the hypotheses of N. *A countably compact space X with a coarser metrizable topology is compact:* a closed set of X is countably compact, so compact and closed in the metric topology; so the identity is a homeomorphism onto a countably compact metric space. The same excludes every S-space made by refining a topology of the reals, whether from CH, b = aleph1 or d = aleph1.
* **Countably compact noncompact spaces on w + w1** (from a tower of length w1, so from t = aleph1, which holds in all 26 rows; Franklin and Rajagopalan, MEMORY). They contain w1 as a closed subspace, hence an uncountable discrete set. They are not perfectly normal, and as point families they have uncountable free sets in ZFC.
* **Souslin trees.** In a stage model CH holds. If S is Souslin there, "CH and a Souslin tree refute N" gives a perfectly normal, countably compact, noncompact X(S). By the Lean principle a point family belongs to it, and it gets an uncountable free set. If S stayed Souslin, uncountable subsets of X(S) would still have co-countable closure, a contradiction. So the poset must destroy every Souslin tree of its stage. This agrees with the Lean rule, and with R being used as well. Cohen reals at a stage add Souslin trees (MEMORY), but these are treated later. No contradiction.
* **Random or Cohen reals added last** give failures of N (`perfect-normality.md` section 9, as quoted in `values-perfect-normality.yaml`, READ). The iterations here do not end in this way, and the reflection to stages of cofinality w1 excludes such a remainder.
* **The published theorem.** `perfect-normality-3.md` 4.1, 4.2 (READ; confirmed in `perfect-normality-check-5.md`, READ) already gives N in these 26 rows with the poset of Eisworth, Nyikos and Shelah. So the values are not in doubt; only the new poset is in question. I did not open the paper itself.
* **PointFamiliesFree is a little stronger than N.** Condition (s) does not make T regular or Hausdorff: the closure of V_n(t) is only inside the set of points near A. I therefore read the proof without using regularity or uniqueness of limits. It never uses them.

## 2. Section 3 of the proof
**Topology, (F1), (F2): CORRECT.** Each T_ξ is first countable and every sequence has a cluster point, so it is sequentially compact; so are countable products (diagonal sequence). A maximal 𝓕 exists: finitely many sets {t not near A} have a common point by (n), coordinate by coordinate.
(F1): take z^l in the first l members and a subsequence converging in every coordinate; closed sets contain *every* limit. (F2): if the complement K of W is not in 𝓕, finitely many members have no common point with K; their intersection E on the union v of the supports is in 𝓕 by maximality, and y|u∈W for y∈E.

*A simplification.* The projection to Π_u of a closed E ⊆ Π_v, u ⊆ v, is closed (lift a convergent sequence, take a convergent subsequence in the coordinates v\u). So it is in 𝓕. **Hence W ⊆ Π_u is large iff it contains some C with (u,C)∈𝓕**, and countable intersections of large sets on the same u are large. This removes the larger supports v from all proofs, which should help in Lean.

**Lemma 1: CORRECT.** By the simplification take E ⊆ Π_u.
*Closed.* z_n→z, z_n∈ban, and suppose W_z ⊇ E∈𝓕. W_{z_n} is open and not large, so K_n = Π_u\W_{z_n} is in 𝓕 by (F2). By (F1) there is y∈E∩⋂K_n. As y∈W_z, one box O∈𝒪 contains y and z. It is open, so z_n∈O for some n, so y∈O ⊆ W_{z_n}. Contradiction.
*Not in 𝓕.* Suppose ban∈𝓕, E ⊆ ∪𝒪, E∈𝓕. Given z_m, m<n, in ban, the sets ban, E, K_0,…,K_{n-1} are in 𝓕, so they have a common point z_n. Let y∈E be the limit of a subsequence, y∈O∈𝒪. Then z_m,z_n∈O for some m<n, so z_n∈W_{z_m}, against z_n∈K_m. So ban is closed and not in 𝓕, and by (F2) its complement contains a member of 𝓕. The proof needs that ban is closed *before* (F2) is applied; the order in the text is right.

**The poset: CORRECT.** The order is transitive: restricting 𝒪 by the points of q\p and then by those of r\q is restricting by those of r\p.

**Lemma 2: CORRECT.** The common point z must be taken on a support which contains ξ. If z∈O then z_ξ is near O(ξ), so each restricted family still covers W_{z|u}. {t} is small by (s): a point near s(m) and near t(n) has a row inside both (rows decrease), and rows are not empty. A union of two small sets is small.

**Lemma 3: CORRECT.** Bad is a union of boxes, so open. If its complement is not in 𝓕, Bad is large and is the union of the promise 𝒪. (a_p,Φ_p∪{(u,𝒪)})≤p, as no points are new. The boxes of 𝒪 that contain q form a promise, so there is one, against the definition of 𝒪. New points of q in coordinates outside u are not controlled, and need not be.

## 3. Section 4: total properness and the isomorphism condition: CORRECT
I checked against the Lean definition (`Forcing/ProperIteration/Pic.lean`, READ). There h is *only* assumed to fix the set of conditions and the order. It is not assumed to be the identity on K_1∩K_2.

**3.1 What h fixes.** The promises are the members of the second coordinates of conditions, so h fixes the set of promises. For a set 𝒪 of boxes on u, ∪𝒪 is large iff (u,𝒪) is a promise. For closed C, (u,C)∈𝓕 iff the boxes disjoint from C do not form a promise. So 𝓕 is definable from the poset, 𝓕∈K_1 and h(𝓕)=𝓕. h fixes all hereditarily countable sets of K_1 (`IsoPair.fix`, READ), and K_1, K_2 have the same reals.

**3.2 Common coordinates.** Let ξ∈K_1∩K_2. For a real x of the models, x∈T_ξ iff h(x)=x∈T_{h(ξ)}. So T_ξ and T_{h(ξ)}, both in K_2, have the same members in K_2, and are equal by elementarity; the same for 𝒜. So h(ξ)=ξ.
*One more case, not in the text:* a coordinate η∈K_1 may be h(ξ) for another ξ∈K_1. Then η∈K_1∩K_2, so h(η)=η=h(ξ), and ξ=η as h is injective. **So each coordinate gets its points from one side only, or is fixed by h.** In a fixed coordinate a_{p_n,ξ} is a countable set of reals, so h(p_n) has the same one there.

**3.3 The other worker's configuration** (relations i and h(i), the same points, no common lower bound). *It cannot occur here.* Let ξ≠h(ξ). The two coordinates do receive the same new points t, which must be near z_ξ in T_ξ and near z_{h(ξ)} in T_{h(ξ)}. Four facts make this possible.
 (a) *A point carries its own neighbourhoods, and they are the same in both topologies.* "s is near A" depends on s and A only. The points z^l_ξ∈K_1 lie in both T_ξ and T_{h(ξ)}, since h fixes them. One sequence l has a subsequence that converges to z_ξ in T_ξ and to z_{h(ξ)} in T_{h(ξ)}. So for large l one row z^l_ξ(m) is contained in z_ξ(k)∩z_{h(ξ)}(k), and every point near this row is near both.
 (b) *Dense sets are met at z^l and not at the limit.* Lemma 3 is used in K_1, for u_n and not for u_n∪h(u_n), at a point z^l∈K_1 with a box from K_1. So q is found in K_1 by elementarity. In 2.5 of `property-B-proof-side-6.md` the neighbourhood of the limit for the joint relation is not in N_0, and the set T of the lemma for J∪h(J) need not be in N_0. That is the step that fails there. In terms of the sets H, H' there: if points of H can always be added, some z^l is such that its small boxes contain them, and these boxes are good for both sides at once.
 (c) *A promise speaks of one u.* No largeness on u∪h(u) is needed. For a promise 𝒪∈K_1, z|u is outside ban(𝒪), because a member of 𝓕∩K_1 misses it. For h(𝒪): z^l|u∈E for large l gives h(z^l|u)∈h(E), and its limit z|h(u) is in h(E), which misses ban(h(𝒪)).
 (d) *First countability* gives the countable sequence 𝒪_k, one of which is large.
 **The objection in `weak-diamond-more.md` 2.4** ("the same new points must lie in open sets of two different topologies") concerns spaces without points of countable character. There neighbourhoods are not coded by the points, convergent sequences need not exist, and its 2.2(2) gives sets of new points near a limit point in one topology only. That note itself says that ENS avoid the obstacle by sets that converge in both topologies, using countable character. In a point family every point has countable character by definition, so the objection does not apply. It remains valid for K in the power rows, and this poset does not help there.

**3.4 The construction, in the order in which it must be done.** At step n: (i) take the next promise of p_0,…,p_n in the form it has in Φ_{p_n}, with u ⊆ u_n, and choose k_n for it and for its image; (ii) *then* choose l and q=p_{n+1} for D_n,u_n,k_n. All points added from step n on in the coordinates of u are then near z_ξ(k_n) and z_{h(ξ)}(k_n), so near O(ξ) for all O∈𝒪_k, and near h(O)(h(ξ)) for all h(O) in the corresponding part of h(𝒪). So the restriction to a of each promise contains some 𝒪_k with ∪𝒪_k large.
𝒪_k: W_{z|u}=∪_k∪𝒪_k, as u is finite and rows decrease. If no ∪𝒪_k is large, all complements are in 𝓕, and (F1) contradicts that W_{z|u} is large. Neither z nor 𝒪_k is in K_1, and this is not needed.
Smallness: with n, A from (s) for z_ξ in T_ξ, all but finitely many steps add points near z_ξ(n); the rest is one a_{p_N,ξ}. The same for h(ξ) with z_{h(ξ)}.
The lower bound q satisfies `Moves`: each a∈K_1 is decided by some p_n, and if v≤q, v≤a, then p_n≤a, so v≤q≤h(p_n)≤h(a). Total properness is the case h = identity.

## 4. Section 5: CORRECT. Omissions in sections 3 to 5
Section 5: the 𝒜_ζ are countable, also at limits. t_ζ is near no member of the witness for {t_η : η<ζ}, so some row of t_ζ has no earlier point near it. t_ζ is near some A∈𝒜_{ζ+1}, and no later t_η is near A. The t_ζ are different. Freeness is absolute. H is countably directed, because its countable subsets are in V.
To be added to the text: (1) the subsequence of (z^l) is chosen in V, not in K_1; (2) z^l is defined on each ξ∈K_1 for large l, because ({ξ},T_ξ)∈𝓕; (3) the case η=h(ξ)∈K_1 of 3.2; (4) the order (i), (ii) of 3.4, and k_n→∞; (5) z_ξ is *a* limit, since T_ξ need not be Hausdorff.

## 5. Section 6
**5.1 PointFamiliesFree in the last model: CORRECT.** With CH at the stages and the aleph2-c.c. (`csIter_hasAleph2CC`, statement READ), each question "is this real in T, in 𝒜" and each witness for a real of V[G_β] is decided at a stage below w2. So a club of α, at cofinality w1, has T_α,𝒜_α∈V[G_α] and is closed under witnesses. A sequence in T_α, or in 𝒜_α, is a real, so it appears before α. (c), (s), (n) pass down, as (s) is universal in s∈T. The free set persists. The poset must be used at α itself, as the text says; stationarily many α suffice. R may be used at other stages, since a Souslin tree of the last model is Souslin in every intermediate model that contains it.
**The collapse: CORRECT.** C is closed under descending sequences of length <w2 (`PowerCollapse/Collapse.lean`, `exists_bound`, READ), W has c=aleph2, and c^w=aleph2 tasks suffice. No lower bound of the whole sequence is needed: a free D ⊆ T* of size aleph1 (take a subset if it is larger) is forced into T by one condition, as w2 is regular.

**5.2 The rows: GAP as written; closed as follows.** All iterands of the 13 cells satisfy `IsPicIn`, in countable-support iterations that alternate with R (`JointProfiles/SouslinFree.lean`, `ProperModels/Assembly.lean`, READ; cell 12P in `PartitionTight/SouslinFree.lean`, READ; for cells 2B, 6B, 10 I read only the description in `universe-combinations.md`). Values of two kinds occur.
* *Large invariants* come from a real added at cofinally many stages (`not_bounding`, `not_splitting`, `not_meagreCovering`, `not_meagreUniformity` with `cofinally_…`). Another iterand at the limits does no harm if the poset of the cell stays cofinal. Cell 1 needs only this.
* *Small invariants* come from a property which every iterand must keep. Totally proper posets keep each of them:

| Cells | property | for totally proper posets |
|---|---|---|
| 2B, 6B, 10 (cov(M)) | Laver property | `hasLaverProperty_of_totallyProper` |
| 3, 8, 10, 12, 12P (b, non(M)) | row preserving, also on a set of rows | `TotallyProper.rowPreserving` |
| 5, 6B, 7 (s; b in cell 7) | row preserving for special rows | `TotallyProper.rowPreserving` or its proof: names of reals are decided in the submodel |
| 4 | P-points | `TotallyProper.preservesPPoints` |
| 11, 12 (d; no partition) | bounding; promise forcing at cofinally many stages | `givesBounding_of_totallyProper`; `PromiseStages` asks only for a cofinal set of stages |
| 11P, 12P | lines of the partition | `preservesLines_of_totallyProper` |

c=aleph2, 2^aleph1 and "no Q-set": |poset| ≤ 2^aleph1, and the aleph2-c.c. holds. So the 13 power rows follow, and the 13 plain rows by the collapse.
*Lean.* `alternate_spec` uses `AddsReal` only to find a stage above each α. Replace `Supplies A AddsReal` by "at cofinally many stages", here at the even successors. In cells 1, 3, 11 the library already uses `limitMix` with an iterand at the limits; that iterand must move to cofinally many successors. `hechler_treePoset_…` and `narrow_treePoset_…` are stated for one alternation only and must be restated.
*Risk 1 of the plan is real.* The proof in 3.1, 3.2 needs that the coordinates are the families themselves and that 𝓕 can be read off the conditions. A copy of the poset on an arbitrary set does not do.

**5.3 Two more rows.** `weak-diamond-more.md` 1.2 puts the ENS poset into an iteration of random and Miller forcing for cell 9, power S and plain S. The poset here can take its place, as only total properness and the isomorphism condition are used. I did not check the values of cell 9.

## 6. Table
| Item | Verdict |
|---|---|
| Section 3: (F1), (F2), order | CORRECT (simplification in 2) |
| Lemma 1 | CORRECT |
| Lemmas 2, 3 | CORRECT |
| Section 4: h(ξ)=ξ on common coordinates | CORRECT; one case to be added (3.2) |
| Section 4: Theorem | CORRECT; order of choices to be stated (3.4) |
| Section 5 | CORRECT |
| Section 6: last model; collapse | CORRECT |
| Section 6: "26 rows" | GAP as written; CORRECT AFTER REPAIR (5.2) |

Not checked: the proofs of the library lemmas named in 5.2 (names and statements only; for the special rows of cells 5 and 7 I did not find a ready lemma for all totally proper posets), the paper of Eisworth, Nyikos and Shelah, and sections 1 and 2 beyond reading the Lean files (I did not build).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
