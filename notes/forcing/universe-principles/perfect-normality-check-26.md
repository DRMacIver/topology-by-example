# Referee report on `perfect-normality-22.md` (~L without Souslin trees in cells 4 and 9 Q; the lemma 2.1)

23 December 2026. Read: 22 in full; 20, section 3; 9, sections 2-5; 12, section 2; 14, sections 3, 8; 16, sections 2, 3. Lean, statements and docstrings read: `CreatureQSet/{Params, Numbers, Creature, Class, Step, Thin, Decide, Fusion, Souslin, ClassIterate}`, `CreatureModel/LocalTests`. No build, no literature search.

## 0. Errors first
1. **Theorem 1.7 is NOT PROVED (4 plain, 4 power, 4 Q, 9 Q).** It takes K from 20, 3.2, which is wrong as written: along a scale the space does not exist, and in the other reading Miller forcing destroys HL. See `perfect-normality-check-25.md`, section 2. The original space with (Ψ) is no substitute: (Ψ) passes w^w-bounding posets, but not Miller forcing (20, 3.1), and for good families and limit steps with unbounded reals nothing is shown.
2. **1.7, cell 4, second gap:** that the posets with good families keep (O^<w) is asserted in 20, 3.3(a) without pure parts or an order.
3. **1.8, small gap:** deleting the bad nodes from a condition S∈N need not leave a condition, because countably many ξ below the new bound may be fixed at a wrong value infinitely often; "the first i points" does not cover this. The library has the tool (`IsCond.exists_thin`, `IsCond.exists_bad`).
4. **1.4, case "s itself is positive":** the k copies must not be put at the root.

**No row is entered.** Sections 1.1-1.6 and 1.8 are sound after small repairs and can be used if 3.2 of part 20 is replaced by a correct construction. This would give 9 Q; for cell 4 error 2 must be closed too.

## 1. Verdicts
**1.1 Numbers: CORRECT.** By `Num.k_eq`, log P_{j+1} is a double exponential of a power of tower_{j+1}(2^{log P_j}+j+3), so (K_j)^j is below every fixed root of P_{j+1}, and each b(j)<=tower_a(P_j) is below D_j for almost all j.

**1.2 The order: CORRECT.** index(π(t))<=index(t) is transitive; restrictions p^t and idle steps respect it.

**1.3 Rules, and the node count: CORRECT.** (a) is clear. (b) A chain meets dom ρ_i for at most one i, as the ρ_i are pairwise incomparable, so the new probability is at most 1/n+1/k. (c) as in 9, 5.3. *Count:* if conditions with roots of index l are put under the end nodes, there are at most 2(K_{l-1})^{l/4m} end nodes, K_{l-1} copies under each, and (K_{l-1})^{l/4m} nodes above each copy. The product, with a further factor (K_{l-1})^2 for filling, is at most (K_{l-1})^{l/m} for l>=8m. Idle steps change neither count nor norm. (d) as in 9, 5.4; the factor 2^{-(number of tasks)} of step i is absorbed by a late h_i.

**1.4 Pure decision inside N: CORRECT AFTER SMALL REPAIR.**
- *One c for all (w,j): correct.* For fixed (w,j) let "good" be the property of 9, 4.3 for the set E_{w,j} (one j at a time, not the union). For tuples of height >=δ it depends on r⃗|δ only, with witnesses in N. By elementarity there is a least c_{w,j}<w1 above which it depends on r⃗|c_{w,j} only. The map (w,j)↦c_{w,j} is defined from p and Ė, so it is in N, and its domain is countable; so c=sup c_{w,j}<δ. Pos is defined from p, Ė and t⃗|c∈N. So Pos and C are in N.
- *Repair, s positive.* The copies would be successors of the root s, whose norm must be about K_j with j=index(s), but there are only K_{j-1} of them. "Take first one step" does not help if the successors are not positive. Ignore whether s is positive: put s∈C iff the successors in C have probability >=1/2. For end nodes w≠s of index j the copies become successors of a node which still counts with the index j-1 of the previous level, where K_{j-1}·2^{-D_{j-1}/m} is required. In the case s∉C choose the node v of r with π(v)≠s; this is possible since π is unbounded on branches.
- *Case s∉C: correct.* p' loses half of each norm once. For r<=p' as excluded take v∈T^r, late, with π(v)≠s. Then r^v<=p^w, w=π(v). The index clause gives index(v)>=index(w), so (o,ρ,index(v)) is in E_w. "Respects δ" gives dom ρ∩S_{<δ}=∅, so 9, 4.3 gives the k=K_{index(v)-1} members in N, and w is positive. Contradiction.
- *Decision of τ:* the second case is impossible. Correct.

**1.5 Q'_S proper, bounding, keeps (O^<w): CORRECT.** All p_i are in N and α_q=δ, so each r<=q respects δ. Properness and bounding follow from the finite fronts. (O^m) follows from 9, 2.2. The size is aleph1 by CH.

**1.6 Localisation: CORRECT.** The colour of a node of level l for f(j), j<=l, is kept with probability at least 1/b(j). So the loss at level l is at most ∏_{j<=l}b(j)<=2^{D_l/m} for almost all l, for each m; the step for j does not change levels below j, so the limit exists. The slalom has at most (K_{j-1})^j members at j. This is below each width c in the class, since `Wide c` means P_j<=c(j)^i for some fixed i and almost all j. The finitely many exceptional j are handled by the front. So the statement `LocalizesIn` holds, and `localizesIn_iteration` applies with class bounds from the ground model.

**1.7 Theorem: NOT PROVED,** errors 1 and 2. The rest of its proof was read: SH by specialising the generic tree 𝔸 (12, section 2), cov(M)=aleph1 by localisation, s=aleph1 in 9 Q by `localTests_intervals`, which needs a bounding poset only, and the aleph2-p.i.c. (for 𝔸 as in check 25, 1.2, with the clause on branches) are correct. The statement "(f_e) stays unbounded" is correct but no longer gives ~L.

**1.8 Q_Y keeps (O^<w): CORRECT AFTER REPAIR.**
*Match with `exists_fusion_param`.* It wants for each n, S∈N and finite a∈N a description c'∈N with (n,c')∈𝒞, and l_0 such that for **all** l>=l_0 there is a step S' with (c',(l,S'))∈Γ. 𝒞 may be outside N, Γ and the set of descriptions must be in V and not depend on t⃗. Take c'=(Ė,t⃗|c), 𝒞 the set of pairs (n, code of the n-th task cut at c), and let Γ say: "S' is as in one of the two cases for (Ė,t⃗|c)".
*Repair of the step.* For S, a, n first take r with `IsCond.exists_step`, exponent n+1, right at a; this works for all l>=l_0. For w∈r let Good(w) mean: some r'<=r^w with stem w, exponents >=n above w, and a front whose members force some o\*∈Ė∩N, o\*→t⃗. By 9, 2.2 this depends on t⃗|c only, one c for all w and n; so the set of good nodes is in N.
- *Good nodes of level l:* glue the conditions r'_w∈N (`exists_decide_of_good` does this for a level all of whose nodes are good; `glue_fronted` for a part of them).
- *Nodes w of level l which are not good:* the deletion of the good nodes above w is `IsCond.exists_bad`. It uses `Big.colour` for the partition into good and not good nodes, and `exists_thin` to keep right labels for **all** ξ<w1 by mixing assignments for more and more ξ. This is what the text omits.
Both have exponent n and keep the values at a, by `Step.trans`. S' can be chosen in N, as Good is there.
*Second case at the end:* if r<=q forces o∈Ė, ht(o)>=δ, r⃗_o|δ=t⃗, take a late node v of r above which the exponents are >=n. Then r^v shows (o) in the set, belonging to N, of objects forced by conditions with stem v below r_n^v, r_n the condition of that step; 9, 2.2 gives o\* in N, so v is good. Contradiction. Here one witness suffices, not k of them, as Q_Y has no functions on S. QED

**2.1 Case (B) trees together: CORRECT AFTER SMALL ADDITIONS.** To be added:
- the clause "every node lies on a branch x^S" in the definition of 𝔽 (check 25, 1.2); without it S is not a regressive choice;
- in the version for pairs (S,E): the conditions carry countable nice names for E^A, and on a common part of two branches the relations E agree;
- "nice" must be read with proper extensions throughout, also in (\*) and in 16, 2.2; the posets used there are proper;
- the stationary set must consist of M⊆X∪w1 as in check 25, 1.3; stationarity in [X∪w1]^w is preserved by proper forcing. 𝔽 followed by a proper poset is proper over U, so V'' is nice over U, and RO(P) is not changed by 𝔽.
Then the proof is right. It settles no row.

**2.2 and section 3** are declared unsettled. The points of failure named there are real; the statements marked as known in 3 were not checked further.

**Section 4:** the text for a question should not cite ~L in further cells on the basis of 1.7.

## 2. Values
None added to `values-perfect-normality.yaml` from part 22. ~L with SH stays open in 4 plain, 4 power, 4 Q and 9 Q as far as parts 20 and 22 go.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
