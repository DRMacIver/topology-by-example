# N in the rows without a Souslin tree: one poset for all spaces of a stage

Written for the Lean files in `lean/TopologyByExample/Wip/CompactRows/`. Sections 1 and 2 are LEAN (`Principle.lean`, `Rule.lean`, `Internal.lean`).
Sections 3 to 6 are PROVED HERE and have been checked by an independent reader (`n-rows-check.md`): 3 to 5 correct; for section 6 see the repair there.
Aim: the theorem 4.2 of `perfect-normality-3.md` (Eisworth, Nyikos, Shelah) with a simpler poset. No safe families, no choice of points y_ζ, no separability.

## 1. The principle (LEAN)
A *point* is t ⊆ w×w with decreasing nonempty rows t(n). *t is near A* (A ⊆ w) if some t(n) ⊆ A. V_n(t) = {s : s near t(n)}. A *point family* is (T,𝒜), T≠∅ a set of points, 𝒜 ⊆ P(w), with
(c) every sequence in T has a cluster point in T; (s) for t∈T there are n and A∈𝒜 such that each s∈T is near A or has a row disjoint from t(n); (n) for A_i∈𝒜, i<w, some t∈T is near no A_i.
D ⊆ T is *free* if each t∈D has an n with V_n(t)∩D={t}. **PointFamiliesFree: every point family has an uncountable free D ⊆ T.**
The sets V_n(t) are open: if s(m) ⊆ t(n), then V_m(s) ⊆ V_n(t). So T is first countable.

## 2. PointFamiliesFree implies N (LEAN)
If X is countably compact, perfectly normal and not compact, some sequence d has a noncompact closure K, covered by open V_a without a countable subcover. Take the traces on d of bases at the points of K, and for 𝒜 the traces of open O with cl(O) in some V_a.
A free set gives a discrete subspace, which is countable.

## 3. The poset
V is a model of ZFC. Coordinates ξ=(T_ξ,𝒜_ξ) are **all** point families of V. For finite u let Π_u be the product of the T_ξ, ξ∈u. Finite and countable products are sequentially compact.
**𝓕** is a maximal family of pairs (u,C), C ⊆ Π_u closed, such that finitely many of them have a common point (in the product over the union of the u's), containing all ({ξ},{t : t is not near A}), A∈𝒜_ξ. By (n) it exists.
W ⊆ Π_u is *large* if some (v,E)∈𝓕 with u ⊆ v has y|u∈W for all y∈E.
(F1) Countably many members of 𝓕 have a common point in the product over the union of their supports (diagonal sequence).
(F2) For open W ⊆ Π_u, W is large or its complement is in 𝓕 (maximality), not both.
*Boxes*: O:u→P(w); z∈O means z_ξ near O(ξ) for all ξ∈u. A *promise* is (u,𝒪), 𝒪 a set of boxes on u with ∪𝒪 large.

**Lemma 1.** Let (u,𝒪) be a promise, W_z=∪{O∈𝒪 : z∈O}, ban={z∈Π_u : W_z not large}. Then ban is closed, and some member of 𝓕 misses it.
Proof. *Closed.* Let z_n→z, z_n∈ban, W_z large, by E. The complements K_n of W_{z_n} are in 𝓕, so by (F1) (applied to E∩K_0∩…∩K_n and a cluster point) there is y∈E with y|u∈K_n for all n. y|u∈O∋z for some O∈𝒪. For large n z_n∈O, so y|u∈W_{z_n}. Contradiction.
*Not in 𝓕.* Suppose ban∈𝓕, and let E witness that ∪𝒪 is large. Choose z_n∈E, z_n|u∈ban, z_n|u∉W_{z_m|u} for m<n. A cluster point y∈E has y|u∈O∈𝒪, and O contains z_m|u and z_n|u for some m<n. So z_n|u∈W_{z_m|u}. Contradiction. QED

*Conditions* p=(a,Φ): a a countable set of pairs (ξ,t), t∈T_ξ, a_ξ={t : (ξ,t)∈a}, such that each a_ξ is *small*: for some finite 𝒜' ⊆ 𝒜_ξ every s∈T_ξ is near a member of 𝒜' or has an m such that no t∈a_ξ is near s(m); Φ a countable set of promises.
*Order* q≤p: a_q ⊇ a_p, and for (u,𝒪)∈Φ_p the pair (u,{O∈𝒪 : t is near O(ξ) for all ξ∈u and t∈a_{q,ξ}\a_{p,ξ}}) is in Φ_q (so it is a promise). This is transitive.

**Lemma 2 (points).** For p, ξ and countable 𝒜' ⊆ 𝒜_ξ there is q≤p with a new t∈a_{q,ξ} which is near no member of 𝒜'.
Proof. By Lemma 1 and (F1) there is z in no ban(u,𝒪), (u,𝒪)∈Φ_p, with z_ξ near no member of 𝒜'. Add t=z_ξ. For (u,𝒪)∈Φ_p with ξ∈u, W_{z|u} is contained in the union of the O with t near O(ξ). By (s) for t the set a_ξ∪{t} is small. (If t∈a_p already, p itself serves.) QED

**Lemma 3 (dense sets).** Let D be dense, p a condition, u finite. Bad={z∈Π_u : some box O∋z contains no q≤p in D}, where O contains q if all t∈a_{q,ξ}\a_{p,ξ}, ξ∈u, are near O(ξ). The complement of Bad is in 𝓕.
Proof. Otherwise Bad is large, so (u,𝒪) is a promise, 𝒪 the set of boxes which contain no q≤p in D. Let q∈D, q≤(a_p,Φ_p∪{(u,𝒪)}). The members of 𝒪 which contain q form a promise, but there are none. QED

## 4. Total properness and the isomorphism condition
Let h:K_1≅K_2 be an isomorphism of countable elementary submodels which fixes the set of conditions and the order. Then it fixes the set of promises, hence "large" and 𝓕 as far as they are used. It fixes points, sets of numbers, and countable sets of these.
**If ξ∈K_1∩K_2, then h(ξ)=ξ**: h fixes the reals of K_1, so ξ and h(ξ), both in K_2, have the same members in K_2. (This is why the coordinates must be the sets (T,𝒜) themselves and not indices. The same argument is `tree_inj` in `TreePoset/Properness.lean`.)

**Theorem.** Below p∈K_1 there is q which is below all members of a filter of K_1 meeting all dense sets in K_1, and below their images under h. So the poset is totally proper and has the isomorphism condition.
Proof. Enumerate the (u_l,E_l)∈𝓕∩K_1. Choose z^l∈K_1, a point in E_0∩…∩E_l on a finite support ⊇u_0∪…∪u_l. Pass to a subsequence such that z^l_ξ converges for each ξ∈K_1 in T_ξ, to z_ξ, and in T_{h(ξ)}, to z_{h(ξ)} (one value if h(ξ)=ξ). For E∈𝓕∩K_1 on u we get z|u∈E and z|h(u)∈h(E). By Lemma 1, z is in no ban of a promise in K_1 or K_2.
Build p=p_0≥p_1≥… in K_1, p_{n+1}∈D_n, with finite u_n increasing to the coordinates of K_1 and numbers k_n increasing, such that **the points added at step n in a coordinate ξ∈u_n are near z_ξ(k_n) and near z_{h(ξ)}(k_n)**. This is possible: the complement of Bad(p_n,D_n,u_n) is some E_j; take l≥j so large that z^l_ξ is near z_ξ(k_n) and z_{h(ξ)}(k_n) for ξ∈u_n, say by its row m. The box (z^l_ξ(m))_ξ is in K_1 and contains z^l, so it contains some q∈K_1, q≤p_n, q∈D_n.
*Promises.* At step n treat one promise (u,𝒪)∈Φ_{p_n}∩K_1, u ⊆ u_n. As z|u is not in ban, the union over k of 𝒪_k={O∈𝒪 : z_ξ(k) ⊆ O(ξ) for ξ∈u} has large union; by (F1), (F2) ∪𝒪_k is large for some k. Let k_n≥k. Then all points added later in the coordinates of u are near O(ξ), for all O∈𝒪_k. Treat h(u,𝒪) likewise, with z|h(u).
Let a be the union of the a_{p_n} and h(a_{p_n}). In a common coordinate they agree. Each a_ξ is small: use (s) for z_ξ, since almost all steps add only points near z_ξ(n) with the n of (s), and such a point is not near a set disjoint from z_ξ(n) (its rows are decreasing and not empty). Let Φ consist of the restrictions to a of the promises of p_n and h(p_n), n<w. They are promises, as was shown. (a,Φ) is as required. QED

**Common lower bounds (why the obstacle of `property-B-proof-side-6.md` 2.5 does not occur).** There q must be found whose new points lie in a neighbourhood O of a limit for two relations at once, and O is not in the submodel. Here a point carries its own basic neighbourhoods (its rows), the same in T_ξ and in T_{h(ξ)}. The points z^l_ξ∈K_1 converge in both, so one row of z^l_ξ, a set of numbers in K_1, lies in both target neighbourhoods, and Lemma 3 finds q in this box.
The second reading (`n-rows-check.md`, section 3) confirms this. Its additions: the subsequence of (z^l) is chosen in V; z_ξ is *a* limit; first treat the promise and choose k_n, then choose l and q; a coordinate of K_1 which is h(ξ) for some ξ∈K_1 is fixed by h.

## 5. What the poset does
Let H be generic and A_ξ the union of the a_{p,ξ}, p∈H. There are no new countable sequences. So by Lemma 2 no countable part of 𝒜_ξ covers A_ξ. A countable subset of A_ξ is in V and is contained in some a_{p,ξ}, p∈H, so it is small.
Choose by recursion countable 𝒜_ζ ⊆ 𝒜_ξ, increasing, and t_ζ∈A_ξ, ζ<w1: 𝒜_ζ contains finite sets which witness that {t_η : η<ζ'} is small, for every ζ'≤ζ, and t_ζ is near no member of 𝒜_ζ.
*Earlier points*: t_ζ is near no member of the witness for {t_η : η<ζ}, so it has a neighbourhood without these points.
*Later points*: no neighbourhood of t_ζ misses {t_η : η≤ζ}, so t_ζ is near some A∈𝒜_{ζ+1}. The points near A form a neighbourhood of t_ζ, and t_η is not near A for η>ζ.
Some V_n(t_ζ) is contained in both neighbourhoods. **So {t_ζ : ζ<w1} is an uncountable free subset of T_ξ**, and it stays one as long as w1 is preserved.

## 6. Iterations
Let P be a CS iteration of length w2 over a model of CH, all iterands with the isomorphism condition, the poset of section 3 used at all stages of cofinality w1 (or at stationary many of them). **Then PointFamiliesFree holds in the last model.**
Proof. Let (T,𝒜) be a point family there. There is α<w2, cf α=w1, such that T_α=T∩V[G_α] and 𝒜_α are in V[G_α] and V[G_α] is closed under witnesses for (c), (s), (n): these are of the form "for each real there is a real". (T_α,𝒜_α) is a point family in V[G_α]: in (s) the statement on all s∈T passes to T_α. These α contain the points of cofinality w1 of a closed unbounded set, so the poset is used at one of them. It has to be used at α itself: after a new real T_α may no longer satisfy (c). An uncountable free subset of T_α is one of T. QED
If the ground model has 2^{aleph1}>aleph2 the poset still treats all families at once. So this gives the power rows.
*Collapse.* Let C be the collapse of 2^{aleph1} to aleph2 by conditions of size aleph1. PointFamiliesFree passes from W (c=aleph2) to W[C]: given a name of a point family without an uncountable free set, build a descending sequence of length w2 which decides for the ξ-th real whether it is in T or in 𝒜, and witnesses for (c), (s), (n). This gives a point family T* in W. An uncountable free D ⊆ T*, |D|=aleph1, is contained in T by one condition. Contradiction.
*Souslin trees.* I use the poset R of the library besides this one; then nothing has to be shown about trees.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
