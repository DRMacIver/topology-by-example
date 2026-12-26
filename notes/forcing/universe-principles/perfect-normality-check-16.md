# Sixteenth check: weak-diamond-more.md, section 6 (K and N in 2B and 6B, power S and plain S)

Second reader, 23 December 2026. First `date` 03:50:11 UTC; the last one is at the end. Labels: READ (where), PROVED (here), MEMORY, SEARCH (seen only in a search summary). HS, HL: hereditarily separable, hereditarily Lindelöf. "Part n" is `perfect-normality-n.md`. No Lean was built.

## 0. Errors and omissions first

No step is false, and no gap remains. Points to repair or add, in order of weight:

1. **6.5 does not say why Borel's conjecture and cov(M) = aleph1 survive.** It refers to part 3, 4.2, where this is said for posets which add no reals in general. Full argument in section 5.
2. **6.2 uses two theorems from memory.** They are true in the form needed. Elementary proofs of both are in section 1, so nothing depends on the memory.
3. **6.2 (q2), why the 𝒰_a can be chosen**, is only stated. Argument in section 3. A dominating or unsplit real does destroy 𝒰_a as an ultrafilter *base*, and this is harmless.
4. **6.3, step 4** must use a *basic* V, because (q3) speaks about basic open sets, and must pass to the infinite set of k with V∩*B^i_k nonempty, for all coordinates together. The text leaves both to "the argument of step 3".
5. **6.3, step 7** cites a proof written for the points y_ζ of part 4. Here y_z is any point of the product of the A^i_z. The proof is written out for this case in section 4.
6. *Wording of the request, not of the manuscript.* `UniverseProperty.K` (READ, `UniverseProperties/Definitions.lean`) is "every **hereditarily separable** compact Hausdorff space is perfectly normal". It is not a statement about all countably tight compacta; that one is false in ZFC (the one-point compactification of an uncountable discrete space is countably tight, and not perfectly normal). The manuscript proves the right statement. N is as quoted.

## 1. Search for a contradiction; the two cited theorems

*Against K.* What refutes K in ZFC is b = aleph1 (compact S-space, Todorcevic; a Lean rule here, `~Hu => ~K`) or a Souslin tree. Neither holds in the rows. Test of the obvious candidates in the four universes:
* a compact S-space all of whose points have uncountable character: excluded by 6.4 (a), which uses CH at the stage;
* spaces from cov(M) = aleph1 (aleph1 meagre sets covering the line, narrow sets, towers): the spaces built from them which I know are separable with an uncountable discrete subspace, so not HS. The proof meets cov(M) = aleph1 nowhere: a point of countable character is found by counting (Čech-Pospíšil at a stage with CH), not by a generic filter;
* Borel's conjecture gives no space of weight aleph1 which I know of; and X only helps the proof;
* the Ostaszewski spaces of part 4, 2.3 and 5.3, which survive Laver and Mathias forcing and give ~N, ~K in the same rows: P(𝒳) kills them. The universes differ, so there is no conflict.
*Against N.* The known obstructions are BN with ~O, X with ~O, and the diamond; all fail here (O holds, BN fails).
*Against the method.* If it proved too much it would prove K in a universe with b = aleph1. It does not: (q3) fails there, and (q3) is used in every promise. It would also prove K in cell 6 of the notes; those universes come from random reals added last, which are not iterations as in 6.4.
A search (SEARCH, two queries) for compact S-spaces in the Laver or Mathias model found nothing for or against.

**Malykhin.** SEARCH: t(X×Y) = t(X)·t(Y) for X compact and any Y (1972; seen quoted in arXiv math/0412558 and related pages). PROVED, for X, Y compact and countably tight. Call a set ω-closed if it contains the closures of its countable subsets; a space is countably tight iff ω-closed sets are closed. Let A ⊆ X×Y be ω-closed and (x,y) ∉ A. A∩(X×{y}) is ω-closed in a copy of X, so closed; hence x has an open neighbourhood W with (cl W×{y})∩A = ∅. Let A' = A∩(cl W×Y), which is ω-closed. Its projection π(A') to Y is ω-closed: for countable C ⊆ π(A') choose a countable C' ⊆ A' over C; cl C' ⊆ A' is compact, so its image contains cl C. So π(A') is closed, and y ∉ π(A'). Then W×(Y\π(A')) is a neighbourhood of (x,y) which misses A. QED

**Šapirovskiĭ.** SEARCH: "for compact K the tightness is equal to the hereditary pi-character" (seen quoted, not opened). PROVED, in the form needed: *in a compact countably tight T every subspace Y has countable pi-character.* First let Y = T, and suppose that p has no countable local pi-base. By recursion on α<w1 choose open V_α, W_α with p ∈ V_α, cl V_α ⊆ W_α, such that no nonempty finite intersection G of the earlier sets V_β, T\cl W_β is contained in cl W_α (possible: these G are countably many, so some neighbourhood of p contains none; shrink it). So G\cl W_α is nonempty and open for all such G, and also for G = T. By induction all finite intersections V_{β1}∩…∩V_{βm} ∩ (T\cl W_{γ1})∩…∩(T\cl W_{γn}), β_i ≤ α < γ_1 < … < γ_n, are nonempty (the first part contains p). By compactness there is x_α in all cl V_β, β ≤ α, and in all T\W_γ, γ > α. For each γ the closure of {x_α : α<γ} is in T\W_γ and that of {x_α : α≥γ} in cl V_γ ⊆ W_γ, so they are disjoint. Let z be in the intersection over γ of the closures of {x_α : α≥γ}. By countable tightness z is in the closure of {x_α : α<γ} for some γ. Contradiction. For arbitrary Y and y ∈ Y take a countable local pi-base of y in the compact space cl Y; its traces on the dense set Y are nonempty, and a local pi-base. QED
So L of step 3, and the closed sets A^i_z, have countable pi-character. A separable space with countable pi-character has a countable pi-base (join the local ones at a countable dense set).

## 2. Verdicts

| Step | Verdict |
|---|---|
| 6.2 relevance, data, largeness, promises, {i} safe, maximal safe family | CORRECT |
| 6.2 "all subspaces of finite products have countable pi-character" | CORRECT (proofs in section 1) |
| 6.3 step 1 | CORRECT |
| 6.3 step 2 | CORRECT |
| **6.3 step 3** | **CORRECT** (section 4) |
| 6.3 step 4 | CORRECT AFTER REPAIR (item 4) |
| 6.3 steps 5, 6 | CORRECT |
| 6.3 step 7 | CORRECT AFTER REPAIR (item 5; written out in section 4) |
| (q2), choice of the 𝒰_a, and all iterands | CORRECT AFTER REPAIR (argument added, section 3) |
| (q1), (q3) for E_a | CORRECT |
| 6.4 E_a compact, points of countable character | CORRECT |
| 6.4 K from part 4, 7.2-7.4 without cov(M) > aleph1 | CORRECT |
| 6.4 N and no Souslin tree | CORRECT, given part 3, 4.1 (checked earlier) |
| 6.5 power rows: values, Borel's conjecture, cov(M) = aleph1 | CORRECT AFTER REPAIR (section 5) |
| 6.5 plain rows, collapse | CORRECT |

**Theorems 6.3 and 6.4 stand, and with them K and N in the four rows.**

## 3. The ultrafilters, and the reflection

*Choice.* By recursion on a, with names chosen by a fixed well-order: 𝒰_0 is a nonprincipal ultrafilter; 𝒰_{a+1} is any ultrafilter of V[G_{a+1}] containing 𝒰_a, which has the finite intersection property there with all members infinite; at limits extend the union. If cf(a) = w1, or a = w2, every real of V[G_a] is in an earlier model, so the union is already an ultrafilter. "Increasing" means only 𝒰_b ⊆ 𝒰_a for b<a. *Nothing has to be preserved.* An iterand which adds a real not measured by 𝒰_a forces us to choose more sets, and that is all. In 6B one could take a P-point which is preserved, but this is not needed; in 2B, s > aleph1 excludes it. P(𝒵) depends on 𝒰_a, which has a name, so the iteration is well defined. Totally proper posets add no reals, so 𝒰_a is an ultrafilter in V1 too.
*(q2) for E_a.* Let s be a sequence in E_a, s ∈ V1. It is coded by a countable set of ordinals, so s ∈ V[G_a], and s ∈ M_a. Its 𝒰*-limit x in the compact E is unique, so x ∈ M_a∩E = E_a. For O basic {n : s_n ∈ O} is in V[G_a]; as 𝒰_a is an ultrafilter there and 𝒰_a ⊆ 𝒰*, it is in 𝒰_a iff in 𝒰*. So x is the 𝒰_a-limit in E_a. The limit in finite products is taken in each coordinate with the *same* ultrafilter; this is what 𝒰 is for.
*E_a ∈ V[G_a].* The coordinates of the first a points of E∩M are given by a name in which every antichain has size ≤ aleph1; for a in a club all of it is a P_a-name. |E| may be 2^aleph1, but only aleph2 points are listed, and nothing is guessed, since P(𝒵) treats all relevant spaces.
*(q1).* An uncountable left-separated sequence in the closure taken in V1, with its basic neighbourhoods, would remain one in W, inside E.
*(q3).* In W put g_O(k) = the least i with cl_E D_{k,i} ⊆ O if ∩_i cl_E D_{k,i} ⊆ O (it exists by compactness, the closures in E decrease too), and 0 otherwise. There are aleph1 basic O, so b > aleph1 gives one r ≥ g_O almost everywhere, for all O. (D_{k,i}) and E are in M_a, so some r is in M_a, hence in V[G_a]. The hypothesis of (q3) in E_a implies the same inclusion in E by elementarity, as cl_{E_a}D = E_a∩cl_E D. Then cl_E D_{k,r(k)} ⊆ O for almost all k. Any larger r serves as well.
*E_a compact ⇒ E has a point of countable character.* In V1 (CH, 2^aleph1 > aleph1) a compact space without such points has at least 2^aleph1 points, but |E_a| ≤ aleph1. The countable set of indices is in M_a, and "their closures meet E only in z" passes from M_a to W. Applied to closed G_delta sets this gives a dense set of such points, which is 7.1(a) of part 4 for all compact HS spaces of weight ≤ aleph1.
*Part 4, 7.1-7.4* (READ again, with `perfect-normality-check-7.md`): cov(M) > aleph1 occurs only in the proof of 7.1(a). 7.1(b) uses (a) only; (c) uses (a) and compactness; (d), 7.3, (r4) use b > aleph1; (r2) uses (b); (r3) uses (a), (c). The order of posets in a stage is right: V1 of 7.3 has the countable sets of V[G_a].

## 4. Theorem 6.3, the critical steps

*Step 3, the check in detail.* Let v ⊆ h(u_n), and J' the set of z in J with all new points so far in O_z; J' is uncountable and in N_1.
(1) L ≠ ∅ (choose a point in each product, take a 𝒰-limit), and L ⊆ ∏A^i_z for z<d, since z_k > z for almost all k and the products are closed. L need not be in N_1, and this is not used.
(2) The ban of the restricted promise is in N_1 and not large (𝒵 is safe, a restriction is a promise). So it misses ∏A^i_z for some z<d, hence misses L. So x ∈ L is in O_z for uncountably many z ∈ J'.
(3) *First pigeonhole.* Let (P_m) be a countable local pi-base of x in the space L. Each of these O_z contains some P_m; one m serves uncountably many z. A box V with ∅ ≠ V∩L ⊆ P_m, then V' with cl V' ⊆ V, V'∩L ≠ ∅. K is infinite, as V' meets L.
(4) For k ∈ K, V'_i is not in N_1, but A^i_{z_k} is (z_k<d), and so is a countable pi-base of it. A member of this pi-base inside V'_i∩*B^i_k and regularity give Q^i_k ∈ N_1, basic, Q^i_k ⊆ O^i_k, ∅ ≠ cl Q^i_k∩A^i_{z_k} ⊆ V'_i∩O^i_k. Only single values Q^i_k have to be in N_1, never the sequence, since p_{n+1} uses one k.
(5) *Second pigeonhole.* Cluster points of (∏R^i_k)_{k∈K} are in L∩cl V' ⊆ O_z. If ∏R^i_k ⊄ O_z for infinitely many k, a 𝒰-limit along these k would be a cluster point outside O_z. So there is j(z), and one j serves uncountably many z. The products are not empty, so the inclusion holds in each coordinate.
(6) *Third pigeonhole.* A^i_{z_k} is the intersection of the A^i_b, b<z_k, because z_k is a limit; so (q3) applies with O = O_z(i), which is basic, and gives b'_k<z_k and again one bound. Now cl Q^i_k∩A^i_{b'_k} ⊆ O_z(i) for all remaining k and uncountably many z.
(7) *Return by h^{-1}.* h^{-1}(Q^i_k) is open for the topology of the coordinate h^{-1}(i), contained in h^{-1}(O^i_k), and meets A_{z_k} there, by elementarity. b'_k, z_k<d are fixed. For a countable ordinal y<d: y ∈ h^{-1}(Q) iff h(y) = y ∈ Q. New points of conditions in N_0 are <d, so the *same* points lie in the sets for i and for h^{-1}(i). The earlier demands remain, because sets only shrink. So an N_0-step and an N_1-step may alternate: this is the point which was missing in 2.4, and it is sound.
(8) Common coordinates: if v contains i ∈ N_0∩N_1, then h(i) = i, and both sides add the same points in it. A coordinate in N_1\N_0 gets points only from the h(p_n). So the union in step 6 adds nothing not controlled.

*Step 1.* The witnesses y_z may be any points of ∏A^i_z, which is exactly what a promise allows; p^b ≤ p, since no point is added. *Step 5.* The z_k are in N_0, so p_n, D, O^i_k, b_k are in N_0 and p_{n+1} exists in N_0. Coordinates outside u_n are not controlled, but every promise and every coordinate is treated only once its coordinates are in u_n, and points added before are taken care of by restricting J, or are finitely many small sets. *Step 6.* For i ∈ dom b_{p_n} the inclusion of new points in A^i_{b_{p_n}(i)} follows from p_m ≤ p_n; b = d does not harm it. The lower bound is below each p_n and h(p_n), so it is generic and forces h[G∩N_0] = G∩N_1. The size of 𝒵 plays no role.

*Step 4, repaired.* Let x be a cluster point of (A^i_{z_k})_{k∈K_n}. As the intersection of F^i is empty, x has a basic neighbourhood V with cl V ∉ F^i. K_{n+1} is the infinite set of k ∈ K_n with V∩A^i_{z_k} ≠ ∅ (the other coordinates keep their sets for these k). Choose Q^i_k as in (4) with closure trace in V, and b^i_k by (q3) for O = V. Then do the same in N_1 for h(i) inside the image sets, starting from a cluster point of the sets Q^i_k∩A_{z_k} in the topology of h(i). Later points of both coordinates are in sets with small closure.

*Step 7, written out.* (i) *Points can be added.* For p and finite u take z such that A^i_z misses the countable set of points decided in coordinate i, z ≥ b_p(i), and such that ∏_{i∈v}A^i_z misses the ban of each of the countably many promises (v,f) in Phi_p. For x ∈ ∏_{i∈u}A^i_z add x_i to coordinate i. For a promise with v∩u ≠ ∅ complete x|(v∩u) by any points of the A^i_z; the tuple is not in the ban, so uncountably many O_z contain the new points. (ii) *Z_i, i ∈ 𝒵.* The generic set meets all members of F^i. No countable sets are added, and a countable subset of the generic set is contained in some [p]_i, so its closure is not in F^i and misses a member of F^i. The recursion of 2.2 (5) gives an uncountable discrete set. (iii) *Z relevant, not in 𝒵.* By maximality some w = v∪{Z}, v ⊆ 𝒵, and a promise f = (O_z,y_z)_{z∈J} on w have a large ban; v ≠ ∅ because {Z} is safe. By density some p ∈ G contains (v,f|v). Choose x^η ∈ ban(f)∩∏_{i∈w}A^i_η. By (i), uncountably many η have x^η_i ∈ [G]_i\[p]_i for all i ∈ v. Let I_0 be a countable set of such η, and suppose that the closure of {x^η_Z : η∈I_0} is in F^Z. It contains A^Z_z for large z, so y_z(Z), so O_z(Z) contains some x^η_Z, η∈I_0. Some q ∈ G has all x^η_i (η∈I_0, i∈v) as new points, so for uncountably many z ∈ J all of them are in O_z(i). So for uncountably many z some η∈I_0 has x^η ∈ O_z, and one η serves uncountably many z. This contradicts x^η ∈ ban(f). So closures of countable parts of the x^η_Z are not in F^Z, while x^η_Z ∈ A^Z_η, and we finish as in (ii). QED

## 5. The rows

*General.* CH holds at the start, all iterands are proper with the aleph2-p.i.c. (Laver and Mathias forcing have size aleph1 at their stages; the others are totally proper, 6.3 and part 3, 4.1, part 4, 7.4). So CH holds below w2, P has the aleph2-c.c., c = aleph2, and 2^aleph1 > aleph2 remains (MEMORY: Shelah, Proper and Improper Forcing, VIII.2). b = aleph2 by the dominating reals.
*Laver property.* It holds for Laver and Mathias forcing and passes to countable-support iterations of proper posets (MEMORY, standard; the notes state it, READ `universe-combinations.md`, "Mathias forcing alone gives cell 2B"). It is trivial for a totally proper poset: such a poset adds no real. So it holds between any two stages.
*cov(M) = aleph1.* By the Laver property no Cohen real over V is added, so the meagre sets coded in V, aleph1 many by CH, cover the line.
*Borel's conjecture (PROVED, from the Laver property and pure decision).* Let Y be a set of reals of size aleph1 of strong measure zero in W. By the aleph2-c.c. Y ∈ V[G_b] for some stage b at which Laver or Mathias forcing is used; let l be its generic function, increasing. In W there are I_n ∈ 2^{l(n)} such that each y ∈ Y has y|l(n) = I_n for infinitely many n (split w into infinitely many infinite parts). (I_n) is bounded by a function of V[G_{b+1}], so there is S ∈ V[G_{b+1}] with S(n) ⊆ 2^{l(n)}, |S(n)| ≤ n+1 and I_n ∈ S(n). Work in V[G_b] with a name for S.
 *Laver.* By pure decision and fusion every condition has an extension T with the same stem such that for each node s ⊇ stem of length n and each successor s⌢m the subtree above s⌢m decides S(n), as S_{s,m} ⊆ 2^m. Thin the successors of s such that the S_{s,m} converge, for m → ∞, to a finite set F_s of reals. Let F be the countable union of the F_s. If y ∈ Y\F, then for each s only finitely many m have y|m ∈ S_{s,m}. In any T' ≤ T remove these successors at all nodes above the stem of T'; the result forces y|l(n) ∉ S(n) for all n ≥ the length of its stem. So by density no y ∈ Y\F is caught infinitely often, and Y ⊆ F is countable.
 *Mathias.* The same with a set A such that for finite s ⊆ A and m ∈ A above s the condition (s∪{m}, A\(m+1)) decides S(|s|), and a diagonal intersection, first for the convergence, then, given y, to avoid the finitely many bad m for each s.
 The totally proper iterands occur only in the tail and before b, where only the Laver property and the aleph2-c.c. were used. QED
*s.* 2B: Mathias reals are not split, so s = aleph2. 6B: aleph1 sets of V whose late members split any given infinite set keep this property under Laver forcing, trivially under posets which add no reals, and at limits (READ, `universe-combinations.md`; proved in Lean there for R in place of our totally proper posets). The generic condition of a totally proper poset decides all reals of N[G], with values in N, so the same limit theorem applies.
*Other values.* c < 2^aleph1 gives t = aleph1 and no uncountable Q-set. No Souslin tree: part 3, 4.1. So the values are those of `gently-mathias-notree-power` and `gently-laver-notree-power`.
*Plain rows.* The collapse is closed under descending sequences of length ≤ w1, so it adds no reals, no subsets of w1 and no sets of aleph1 reals. All five cardinals, Borel's conjecture, "no Souslin tree" and "no uncountable Q-set" are unchanged; 2^aleph1 = c = aleph2. *K:* a counterexample has a continuous image X ⊆ [0,1]^{w1} which is compact, HS, not HL. The cube has the same points as before; X is the closure of a countable set, so X is old. Its right-separated sequence is old, and an uncountable left-separated one in the old model would persist. So K fails before the collapse, contradiction. *N:* part 3, 4.2 (a new counterexample is reflected to an old one); its proof uses only the stages with P(𝒳), which are present here.

## 6. Values

The four profiles are consistent with all rules at the levels `checked` and `paper` (tested with the functions of `tools/universe_rows.py`).
Four entries added to `values-perfect-normality.yaml`, `checked: true`: `ultrafilter-mathias-notree-power`, `ultrafilter-mathias-notree`, `ultrafilter-laver-notree-power`, `ultrafilter-laver-notree`. L is not decided in these universes.

Second reading: 03:50:11 to 03:55:34 UTC (`date`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
