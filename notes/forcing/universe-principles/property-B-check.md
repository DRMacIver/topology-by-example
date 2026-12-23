# Referee report on property-B-2.md and values-B.yaml

Labels: PROVED HERE (I reconstructed the proof in full), LEAN (declaration named; I read its statement), PUBLISHED (read / not read).
Paths are relative to `lean/TopologyByExample/`. No Lean was built. Times: 23 December, 00:18 to the time of writing.

## 0. Errors, in order of importance

1. **Lemma H, case (i): GAP, repaired (3.1).** The set R(t) = union over k of F(t^k) \ F(t) may be infinite only because F(t^k) is infinite for some k < φ(t). Those k are not allowed by φ, and after removing them nothing need be
   left. The text says that finitely many elements are removed, which assumes that all F(t^k) are finite. The case division has to be made with the tails of R(t).
2. **LS in the Hechler model: GAP, repaired (3.3).** The model M(z,t) contains the *sequence* (c_{t|b})_{b<|t|}. For it to lie in V[G_S] the sequence b -> a(t|b) must have a support that avoids a(t). An injective a with t in V[G_{a(t)}] does not give this.
   a must be chosen by recursion, with a(t) above the supports of t *and* of (a(t|b))_{b<|t|}.
3. **The step to `realised_hechler` uses an unjustified lemma, repaired (2.6, 3.4).** The "general lemma" of `property-B.md` (REPAIR 2: additive LS is preserved by every forcing that adds no countable sets) is not proved. The support of H|d need not
   lie in the union of the supports of H(e), e < d; `splitting-lean-notebook.md` says the same. For Souslin trees there is a short correct argument: V[G][s] = V[s][G], and V[s] is a model of CH. It also replaces 4.5.
4. **FG as stated is not one principle (1.1).** "The construction given by g|d" depends on choices (rates f_b, colourings, ladders, the h_i). FG must say that *some run* of the construction, choices included, guesses. Nothing else changes.
5. **values-B.yaml, definition of LS.** It fixes one countable set E_z for each z and asks E_{H|d} inside 2^{<d} for club many d. The proofs give this only when the set of exceptions may be chosen for each pair (H,d). State it with a relation "E is a set of exceptions
   for z", as `SupportedSplitting` does, or use `SplittingPrinciple`.
6. **4.2, "J holds in all four (K is countably tight)": not a valid inference.** J is a statement about all separable completely normal compacta. J holds in B1 and 13a because 2^aleph1 > c. For B and 13 no reason is given, and no J entry was made in the yaml, rightly.
7. **Smaller points in section 3.** "In the countable set of sequences of such pairs" should be: v is in W_1 and v(k) lies in the countable set of pairs of fans of index k. The antichain h_s should be maximal above s, or t|d must decide that no h_s(i) is in t.
   In the remark on MHD 6.6, f_d depends on v and on g|d, so the function f must code the run as well (2.5).

No value in the yaml is wrong, and no claim is FALSE. After the repairs every result in the task is proved.

## 1. Verdicts

| Result | Verdict |
|---|---|
| FG as a principle (2.1-2.6) | CORRECT AFTER REPAIR (statement only, 1.1) |
| 2.2, 2.4.1 | CORRECT |
| 2.5 successor lemma, step (4) included | CORRECT |
| 2.6 limit step | CORRECT |
| Diamond => FG | CORRECT |
| FG => not A, not B, s = aleph1; K hereditarily separable and completely normal | CORRECT |
| FG in B, B1, 13, 13a | CORRECT AFTER REPAIR (item 7); both facts on iterated Miller forcing are covered by the library (2.3) |
| FG in realised_miller, realised_miller_power | CORRECT; shorter proof in 2.6 |
| Lemma H | CORRECT AFTER REPAIR (3.1) |
| LS in realised_hechler_power | CORRECT AFTER REPAIR (3.3); complete suborders proved in 3.2 |
| LS in realised_hechler | CORRECT AFTER REPAIR (3.3, 3.4) |
| t > aleph1, J, KC => B | CORRECT |
| SPR fails if there is an uncountable Q-set | CORRECT |
| 7.3 obstruction | CORRECT |

### 1.1 The statement of FG
A *run* is a sequence (X_b, e_b, f_b, c_b, g(b)), omega <= b < omega1, obeying 2.1 and 2.5, with (J) at every stage for every system announced so far. At limits (X_b) is the inverse limit, and e_b is any coherent finite-to-one function for which (J) holds.
**FG: there is a run such that for every f in 2^{omega1} the response g(d) meets the challenge coded by f|d for stationarily many limit d.** Sections 2.5 and 2.6 say that every partial run can be continued with any prescribed response, so runs exist.

## 2. FG

### 2.1 The construction (2.2-2.6 of the manuscript)
* *2.2.* L_d(N) is an initial segment of <_d, so "ε leaves t at x" is the first difference of any extensions. All but finitely many of the infinitely many leaving coordinates have e_d >= k. Compactness of D' finishes the proof. If D' is empty take H empty.
* *2.4.1.* For y in A cap d, e_d(y) < k <= e_d(x) gives y <_d x, so q and p agree at y. For y in A \ d, y is in L_b(N_k) \ d because N_k > k. Every ε in E_k extends to a point of X_b, so the condition in M is not vacuous.
* *2.5, step (1).* Let F be the finite set where e_d and e_b differ, and k > e_d, e_b on F. A coordinate y after x in <_d has e_d(y) >= k, so y is not in F and e_b(y) = e_d(y). In b \ d the differences have e_b >= N > e_b(x). So D_b(p,q) = x.
* *Step (2).* A cone C(z,x) is a minimal basic set that misses Z, so the cones are pairwise disjoint and partition X_b \ Z. In (c), points z_x in C(p,x) cap Z for different x differ at the smaller x, which is in L_b(N), so there are at most f_b(N) of them. Here L_b(N) cap d = L_d(N), again because N > k.
  In (d), z agrees with p before x*, hence up to and including x, so C(z,x) = C(p,x).
* *Step (3).* |M_b^k(p)| - 2r/8 - 1 >= r/2 when r >= 4.
* **Step (4), checked in both directions.** Let π = p|(L \ d).
  If x is of type (d), some ε leaves p|d at x. Each y <_d x satisfies y <_b x: if y is not in F the values agree; if y is in F then e_b(y) < k <= e_b(x). So z = p at all y <=_d x, and ε leaves z|d at x. Also C(z,x) = C(p,x) is a cone, and the extensions of ε agree with π. So x is in Q(z,π).
  Conversely, if x is in Q(z,π) and x <_b x*, the same equalities give that x is in M_b^k(p) and of type (d). So **type (d) = {x in Q(z,π) : x <_b x*}**, an initial part.
  Q(z,π) depends only on z|L and π, since x and all its <_b-predecessors lie in L. So there are at most f_b(N) 2^{s_b(k)} such sets, by (iii).
  Type (d) has at least r/2 members, so it contains the first m = ceil(r/2) members of Q(z,π). These x have pairwise disjoint cones, so their colours are independent. The mean number of one colour is m/2, and r/8 <= m/4, so Hoeffding gives probability at most exp(-2(m/4)^2/m) = exp(-m/8) <= exp(-r/16) for each colour.
  By (J), r_b(k) >= k^{1/2} and 2^{s_b(k)} <= k for large k, and the sum over k of (r/4) k exp(-r/16) converges. Borel-Cantelli and countably many systems finish the proof. The bound holds for fixed (z,π), so it does not matter that p is arbitrary.
* *2.6.* The h_i exist: the values which e_b takes below b_i depend only on h_l, l < i. If i(k) >= l then some y has h_i <= e_b(y) < N_k, so k >= m_i. Then L_b(N_k) is contained in L_{b_{i+1}}(N_k), so M_b^k(p) contains M_{b_{i+1}}^k(p|b_{i+1}), and the bounds with 2^{-i} follow.
  Given j, the k with i(k) >= max(j,l) satisfy the bounds with 2^{-j}, and the other k are governed for large k by the one stage b_{max(j,l+1)}. So (J) holds. For i = 0 the bound is r >= 1, which is harmless.

### 2.2 FG => not A, not B, s = aleph1; Diamond => FG
All steps of 2.7 hold. Points needing care:
* *No convergent sequence.* The point (x|d, 1 - x(d)) is in X_{d+1} because x|d is in Z_d, and all restriction maps are onto, so it extends to a point of K.
* *Hereditary separability.* The club exists because each A lives below some d_0 < d and infinitely many points of a left-separated sequence have infinitely many restrictions to some countable ordinal. FG is applied to the whole sequence y; only here is an uncountable f needed.
* *Complete normality.* cl(B|d) = cl(E|d) by compactness. In the case a|d = e|d, the point e|d lies in A|d, which is contained in cl(C|d); each of the two subcases contradicts cl A cap B = empty or the choice of d. X_d is metrizable, so separated sets have disjoint neighbourhoods.
* *s.* K has weight at most aleph1 and is not sequentially compact, so s <= aleph1 (LEAN: `seqCompactSpace_of_basis_lt_splittingNumber`). So the rule FG => D is right.
* *Diamond => FG.* The singleton Z = {x} satisfies (iii) as f >= 1; v(k) exists for all k by 2.2.

### 2.3 The two facts on Miller forcing
**(a) Laver property.** The library has all of it.
* `ProperPreservation/Model.lean`: `hasLaverProperty_miller`, `supplies_miller_hasLaverProperty`. For Sacks: `hasLaverProperty_sacks`, `supplies_sacks_hasLaverProperty` in `BoundedLocalization/Models.lean`.
* `ProperPreservation/Iterate.lean`: `laver_iteration` gives the property between *any two stages* of a proper countable-support iteration. With stages omega1 and omega2 this is the pair (W_1, W_2); no theorem about tails is needed.
* `Localizes M V W` takes the width c from M. We need a width f in W_1. PROVED HERE: choose n_0 = 0 < n_1 < ... in W_1 with f(N) >= j+1 for N >= n_j. Apply the library property to j -> y|[n_j, n_{j+1}) with width j+1 (values in HF, finite slices in W_1). Reading off coordinates gives |S(N)| <= f(N) for all N.

*One step on paper (PROVED HERE).* Let T be a Miller tree and y a name bounded by h. By pure thinning at a splitting node s, compactness of the product of the h(n) gives a real y_s and an infinite set of successors i such that the cone at s^i decides an initial part of y equal to that of y_s, of length tending to infinity with i.
A fusion gives T' in which the pairs (s,i) of splitting node and successor have distinct labels n(s,i) in a prescribed infinite set A, labels increase along branches, and the cone at s^i forces y and y_s to agree below n(s,i). Then T' forces y(n) to be some y_s(n), where s is the root or is entered through a label <= n. So there are at most |A cap (n+1)| + 1 values.
PUBLISHED (not read): Bartoszynski-Judah, sections 6.3.E and 7.3.E. It is no longer needed.

**(b) Nonmeagre reals.** Enough: omega^omega cap V is nonmeagre in W_2, since W_1 contains V. The library proves this inside
`miller_meagreUniformityEqAleph1In` (`Miller/Uniformity.lean`; the witness in the proof is `cantorRealsIn M.carrier`), over any CTM of CH, so for 13 and 13a. A second route is `RowHitting.rowPreserving_miller` with `csIter_meagreUniformityEqAleph1In` (`SouslinFree/Countable/Meagre.lean`; the witness is a Luzin set of the ground).
For Sacks: `sacksIter_preserves_luzinSet`. For Lean the witness must be put into the statement. The transfer from 2^omega to the product of the countable sets of fans is a homeomorphism off a countable set, coded in W_1.

### 2.4 The iteration theorem of section 3
I read MHD, Theorem 6.6 and Lemmas 6.8-6.12, with proofs. The use of them is correct.
* *Hypothesis on Q.* The two cones above the root of a Sacks tree are copies of the forcing. For Miller forcing divide the cones at the successors of a first splitting node into two infinite classes. So Q is equivalent to P(2)^+ x Q in both cases.
* *T.* T is the set of t in 2^{<omega1} of W^0 with t|γ in V[G cap P^0_γ] for all γ <= |t|. It lies in W^0 and is nowhere ccc. It adds no countable sequences (6.11), nor over V_1: the names for reals over P' are hereditarily countable, and T adds none (6.9).
  So W_1 and W^0 have the same reals, and W_2 = V_1[t] has the same countable sequences of ordinals as V_1.
* *Absoluteness.* (J), (iii), the sets M_b^k(p) and the cones speak only of the finite restrictions of points of X_b. So they mean the same in W_1 and W_2 for the closed set coded by X_b, and the run made in W_1 is a run in W_2.
* *Meeting a challenge.* v comes from (b), then f_d is computed in W_1, then S and Z from (a). The order of these choices is right.
* *Guessing.* For s_0 in T take the generic t through s_0. The f|e are in V_1, so t|e' decides f|e for some e', and similarly for the next member of the club. At a closure point d, s = t|d decides f|d and g|d and forces d in the club. The answer r_i lies in W^0, and h_s(i) forces g(d) = r_i. This is a density argument in V_1, so FG holds in W_2.

**Models.** B is `exists_ctm_modelB_sacks` (Sacks over L), B1 `exists_ctm_sacks_large_power`, 13 `exists_ctm_model13_miller` with `exists_ctm_miller_souslin`, 13a `exists_ctm_miller_large_power`. All are countable-support iterations of length omega2 over a model of CH, so each value is claimed for the right model.
`realised_sacks` and `realised_sacks_power` come from a short ccc iteration (`exists_ctm_closedPartition_souslinPair`, `exists_ctm_closedPartition_large_power`), and are rightly left out.

### 2.5 The remark on MHD 6.6
It is correct in this form. Let f code the two sequences, the point *and a run*; let F(f|d) be the challenge with the initial run R; let (D^0,D^1,x,R) be met by (v,Z) if (i), (ii) hold and Z obeys the rate computed from R and v. With cof(N) = aleph1 this Borel invariant is at most aleph1. The diamond sequence g is fixed first, then the run is built from g, then f codes that run. So there is no circle.

### 2.6 Adding a Souslin tree afterwards
Let S be a Souslin tree in the ground model V that is still Souslin in V[G], and s generic over V[G]. Then V[G][s] = V[s][G]. S adds no countable sequences over V or over any V[G_β], so the Sacks, Miller or Hechler poset of V[s][G_β] is that of V[G_β], and G is generic over V[s] for the same iteration (MHD 6.9 for countable support; for finite support by induction on names). V[s] satisfies CH.
**So V[G][s] is itself a Miller (Hechler, Sacks) extension of a model of CH, and the main theorem applies to it.** If S is not in V it is in some V[G_α], and the same holds over V[G_α].
`realised_miller` is of this form: `exists_ctm_miller_souslinPair`, then `realised_of_pair`; the two trees of `diamondIn_exists_souslinPair_code` are in the ground model. `realised_miller_power` is the extension of 13a without further forcing. Both values are right.

## 3. LS in the Hechler models

### 3.1 Lemma H, repaired (PROVED HERE)
F(t) is as in the manuscript. Two facts are correct as given. *Transfer:* if x is in F(t) and φ is in M', some (u,ψ) with ψ in M forces x in X, with u above (t,φ) ("no φ avoids W" is Pi^1_1). *Note:* if x is in F(t^k) for infinitely many k then x is in F(t).
Put R_m(t) = union over k >= m of F(t^k) \ F(t). **Call t *good* if F(t) is infinite, or F(t) is finite and R_m(t) is infinite for every m.** The set of good t is in M.
* *(i) For every φ' in M some good t is above (s,φ').* By absoluteness this holds for φ in M'. If F(t) is infinite, c splits it; take u = t. Otherwise R_{φ(t)}(t) is an infinite set of M, so c splits it. Take x > n of the right colour in it, x in F(t^k) with k >= φ(t), and u = t^k, which is above (s,φ). No assumption on the size of F(t^k) is needed.
* *(ii) Otherwise* some φ' in M has no good t above (s,φ'). For t above (s,φ'), F(t) is finite and some R_m(t) is finite. Raise φ'(t) to m. Each member of R_m(t) is in finitely many F(t^k), so raise φ'(t) again to get F(t^k) contained in F(t) for k >= φ'(t). Raising φ' leaves fewer t above (s,φ'), so this is consistent.
  By induction on length F(t) is contained in F(s). An extension (t,ψ) of (s,φ') forces some x > max F(s) into X; then x is in F(t), a contradiction. QED

### 3.2 Complete suborders (PROVED HERE; replaces the citation of Judah-Shelah)
**P_{S cap b} is a complete suborder of P_b, for S in V.** Induction on b.
Successor, b in S: "the countable set {(s_i,φ_i)} is predense in Hechler forcing" is Pi^1_1, as compatibility is arithmetical. By ccc a maximal antichain of the poset of V[G_{S cap b}] stays maximal in that of V[G_b]. Successor, b not in S: clear.
Limit: p in P_b lies in P_{b'}, b' < b; let p_0 be a reduction of p to P_{S cap b'}. If q in P_{S cap b} extends p_0, then q|b' is compatible with p in P_{b'}, by r say, and r together with q|[b',b) is a condition below p and q. So p_0 is a reduction of p in P_{S cap b}. QED
The library uses a coded copy of the poset at each stage (`IsCopy`). An isomorphic iterand gives the same extensions; in Lean the induction must be done with the copies, or with uncoded iterands.

### 3.3 LS in the extension (repaired)
*Claim: if a is not in S, c^a splits every infinite set of V[G_S].* The induction in the manuscript is correct. In the limit step r_m|b' is in G_{b'}, so p and r_m are compatible there and the tails are put together as in 3.2.
*Choice of a.* Every real, node and countable sequence of ordinals of V[G] lies in V[G_α] for some α < omega2. Enumerate the nodes in type omega2 with restrictions first. Choose a(t), different from all earlier values, larger than all a(t|b), and such that **t and the sequence (a(t|b))_{b<|t|} have a support S' in V contained in a(t)**.
Cover {a(t|b) : b < |t|} by a countable A in V contained in a(t) (ccc). For z with countable support S_z in V let E_z = {t : a(t) in S_z}; it is countable as a is injective. If t is not in E_z, put S = S_z u S' u A. Then a(t) is not in S, and M(z,t) is contained in V[G_S], sequence of reals included. By the claim c_t splits its infinite sets.
*The clause for H: omega1 -> HC.* Take a name for H and a continuous chain of countable elementary submodels N in V containing names for H and a. For d = N cap omega1 the sequence H|d has a name with support N cap omega2. If a(t) is in N then t is in N[G], so |t| < d. This holds for club many d, with this choice of support for H|d (error 5). QED

### 3.4 The models
`realised_hechler_power` is `exists_ctm_hechler_large_power`, the iteration over a model of CH with large 2^aleph1; 3.3 applies directly. `realised_hechler` is `exists_ctm_hechler_souslinPair` followed by a ground-model tree. By 2.6 it is a Hechler extension of V[s], and 3.3 applies over V[s]. So **A and B fail in both**, and the yaml entries are right.

## 4. The remaining results
* **C, J, KC => B: CORRECT.** R is closed, nonempty and a G_delta of K, as omega is a countable set of isolated points. In a compact space pseudocharacter equals character, so x has character at most aleph1 in K. The traces have the strong finite intersection property as x is not isolated and omega is dense. t > aleph1 gives p > aleph1.
  The reduction to a compactification of omega is `property-B.md` 4.1, whose proof I also checked. The argument works for every x in R, so the statement about points of character at least aleph2 is right.
* **SPR fails if there is an uncountable Q-set: CORRECT.** Y = 2^{<omega} u A is separable, Moore and locally compact, normal because A is a Q-set, and therefore perfectly normal and hereditarily normal. If ∞ is in neither of the separated sets H, L, separate them in the open subspace Y.
  If ∞ is in H then cl L is a compact subset of Y; take a compact open C containing it, separate H cap C and L in C by U and V, and use U u (complement of C) and V. A is discrete and uncountable. So ~E => ~SR.
  LEAN nearby: `NiemytzkiOver.perfectlyNormalSpace` (`Spaces/NiemytzkiOver.lean`) is the same step for the tangent-disc space.
  Consequence: the plan of `property-B.md` 5.4 for 4, 6, 6b, 7a, 8, 8a, 10 cannot work. The rule SR, SZ => B stays true. t > aleph1 gives such a Q-set.
* **7.3 obstruction: CORRECT** for both kinds of space. Take d so large that p|d is not in A_0|d u B_0|d; capture puts the whole fibre over p|d into both closures, and the fibre has a second point as p|e is split for some e >= d.

## 5. values-B.yaml
| Entry | Result |
|---|---|
| Dia => FG; FG => ~A; FG => ~B; FG => D | correct, `checked: true` justified with the definition of FG in 1.1 |
| C, J, KC => B; ~E => ~SR | correct, `checked: true` justified |
| B fails in 13, 13a, B, B1, realised_miller, realised_miller_power; A in the last two | correct, `checked: true` justified |
| A, B fail in realised_hechler, realised_hechler_power | correct, `checked: true` justified; cite 3.1-3.4 of this report |
| principle LS | change the last clause (error 5) |
| principle FG | replace by 1.1 |
| Co => SZ | not checked (published, not read) |

## 6. One construction for both spaces?
**One topological theorem serves both; the two constructions stay separate.** LS needs c many reals and splits every node. FG gives a metrizable X_d and splits a thin closed set. LS is false in the Sacks and Miller models, because a P-point of the ground generates an ultrafilter and each c_t or its complement contains a member of it, so FG cannot be replaced by LS there. I did not find a common guessing principle.

**Theorem (PROVED HERE).** Let K be a compact Hausdorff space, the limit of an inverse system (X_d), d < omega1, of compact spaces with onto maps, continuous at limits. Let every X_d be hereditarily separable with closed sets G_delta. Write D|d for the image of D. Say that d *captures* D if p|d in (D|d)' implies p in D', for all p in K. Suppose
(K1) for countable D^0, D^1 and x in K there are unboundedly many d which capture D^0 and D^1, with more than one point of K over x|d;
(K2) for y: omega1 -> K, stationarily many d capture {y_w : w < d}.
Then K is hereditarily separable and completely normal, and has no nontrivial convergent sequence.
*Proof.*
*Sequences and normality:* as in 2.7. X_d is perfectly normal, so separated sets in it have disjoint open neighbourhoods. For normality K1 is used with d so large that the countable dense sets have disjoint images.
*Separability.* Let y be left separated. X_g is first countable (points are G_delta) and hereditarily Lindelof (open sets are sigma-compact). For g < omega1 choose countable D_g in the range of y with D_g|g dense in (range y)|g. For club many d: D_g is contained in Y_d = {y_w : w < d} for g < d, and for w, g < d and V in a fixed countable base at y_w|g,
if uncountably many ξ have y_ξ|g in V, then {y_ξ|d : ξ < d, y_ξ|g in V} is infinite. Take such a d which captures Y_d. By density at g < d every y_x|d is in cl(Y_d|d). If for some x >= d it is in (Y_d|d)', then y_x is in cl Y_d, a contradiction.
Otherwise every y_x|d, x >= d, is an isolated member of Y_d|d. As X_d is hereditarily Lindelof, some x >= d has uncountably many ξ with y_ξ|d in U, for each neighbourhood U of y_x|d. Let y_x|d = y_w|d with w < d. Every such U contains the preimage of some V as above at some g < d, so U contains infinitely many members of Y_d|d. So y_x|d is not isolated in it, a contradiction. QED

*Both satisfy the hypotheses.* FG: X_d is metrizable; K1 and K2 are (*) of 2.7. LS: X_d is the space of nodes of length d, with the two properties of X_g in `property-B.md` section 2 (d); every node is split; K1 is step (c), for all large d; K2 is the clause on H. In Lean K1 follows from the field `countable` of `IsSplitting`, and K2 from `stationary`.

## 7. Order of lemmas for Lean

**Part A, topology (new file under `Theorems/`).**
1. `CapturedSystem`: the system of section 6 with K1, K2, preferably as closed subsets of `OmegaOne -> Bool` with `AgreeBelow` (`Theorems/SplittingCompacta/Space.lean`).
2. The theorem of section 6. Models for the proofs: `disjoint_closure_proj_of_separated`, `completelyNormalSpace_XSet`, `hereditarilySeparableSpace_XSet` (`Spaces/CompactHausdorffFedorchuk.lean`, private) and `Theorems/SplittingCompacta/{Limits,Separable,Normal}.lean`. Mathlib: `PerfectlyNormalSpace.toCompletelyNormalSpace`.
   The LS side is already done (`SplittingPrinciple.exists_compactum`); refactoring it onto step 2 is optional.
3. Conclusion for A and B: copy `op1340_of_splittingPrinciple`, `op1343_of_splittingPrinciple` (`OpenProblems/Resolved/SplittingCompacta.lean`). For s: `seqCompactSpace_of_basis_lt_splittingNumber`.

**Part B, runs of FG.** Work with finite restrictions only; X_b is given by its finite restrictions.
4. Coherent e_b, the order <_b, L_b(N) finite and an initial segment. 5. Fans and 2.2. 6. M, r, s, (J), and 2.4.1.
7. The cones of a closed set: partition, and the four types (a)-(d) for fixed p.
8. The identity type (d) = initial part of Q(z,π), and the count f_b(N) 2^{s_b(k)}. This is pure combinatorics and should be a separate lemma.
9. The colouring: product measure on colourings, `measure_sum_ge_le_of_iIndepFun` (Mathlib, `Probability/Moments/SubGaussian.lean`), `measure_limsup_atTop_eq_zero`.
10. Successor, limit (2.6), existence of runs with prescribed responses. 11. `FanGuessing`: a run which guesses. 12. K1, K2 from `FanGuessing`; so not A, not B. 13. `Diamond` implies `FanGuessing`; `exists_stage_decode_pair` shows how to guess two sequences on a club.

**Part C, FG in models.**
14. Internal form of `FanGuessing`, sentence and faithfulness, as in `Forcing/SplittingCompacta/{Internal,Bridge}.lean`.
15. Laver property for the pair of stages: `laver_iteration`, the supplies lemmas of 2.3, and the change of width. 16. Nonmeagre ground reals with the witness in the statement (2.3 (b)). 17. Meeting a challenge.
18. Guessing. To realise the rows it is enough to take a ground model of the form M[t], with t generic for binary sequences of countable length over a model of CH, and to iterate over M[t]. Then the factorisation with trivial first coordinates (MHD 6.8, 6.11) is not needed, only the commutation of T with P (MHD 6.9). For models 13 and B exactly as listed, over L, the factorisation is needed.
19. The Souslin tree by 2.6, or `souslinTree_sequence_mem`, `souslinTree_countable_mem` (`SouslinExtension/Sequences.lean`) if FG is transferred directly.

**Part D, LS in the Hechler models.**
20. Lemma H, repaired, for two transitive models; `Forcing/HechlerIteration/Poset.lean` (`HLe`). The Pi^1_1 step is the well-foundedness of a tree on omega in M.
21. Complete suborders (3.2), hereditary countable supports for finite-support iterations. 22. The claim of 3.3; the shape of the induction is that of `Hechler.eventuallySplits_iteration` (`HechlerIteration/Preserve.lean`).
23. `Supports.supportedSplittingIn` (`Forcing/SplittingCompacta/Extension.lean`): its hypothesis `hsplit` is exactly the claim of 22, with N = V[G_W]. `Supports.names` is the ccc name argument. Models: `cohenPoset_supportedSplittingIn`, `UniverseModels.lean`.
24. `SupportedSplitting.splittingPrinciple` does the recursion on nodes, so the gap of error 2 does not arise in Lean, and the support is a relation, so neither does error 5.
25. For `realised_hechler` apply 23 over V[s] (2.6).

Parts A and D are the shorter ones. In Part B the steps with the most detail are 8 and 10, in Part C step 18.

## 8. Items for the authors of the manuscripts
Correct errors 1-7. Remove REPAIR 2 ("general lemma") from `property-B.md` and use 2.6 for 9b and 9d as well: a Souslin tree of the model to which the random reals are added commutes with the measure algebra computed there, because S adds no reals. The proof of LS for these models needs only k^omega = k in the ground, and this still holds in V[s].

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
