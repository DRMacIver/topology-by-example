# Check of perfect-normality.md, sections 7, 8, 9 (9.1 to 9.3) and 12

A sceptical reading of the four sections that had had no second reader. Every proof was reconstructed by hand. Nothing was
compiled, and no file other than this one was written. "Reconstructed" means that I redid each step, not that I agree with the statement.
Statements of the library were read in the source files; their proofs were taken as compiled.

## 1. Errors first

1. **Section 12, item 4 (big families, so cell 4, power T and plain T): the written proof has two gaps. The result is right; section 6
   below gives a full proof.**
   (a) The deciding conditions chosen for different nodes s and different sets z have different big families. Two big families below Z
   need not have a common big refinement: one may consist of subsets of a set A and the other of subsets of its complement. The compactness step
   takes finitely many z at once, each with its own family, so there need be no condition above which all of them are kept.
   (b) The new family is the union of the finite sets of z of all steps. If s was made at step i with one z and s<z' for another z' of the same
   step, nothing gives a nonempty x⊆z' with s∪x a node. So the limit need not be a condition.
2. **Section 12, cells 11 and 12, power T: the poset in the library is not the one in the text.** These rows are realised by the *promise* posets
   (T,F), F a point-countable family (`Forcing/PartitionPromise`), not by the partition posets of item 2. The argument of item 2
   does not mention the promise F. Repair: `supplies_promise_finitelyDecisive` and Lemma F of section 6.
3. **Section 12, definition of δ_n and K_n:** they are computed from b(0),…,b(n), but the proof of 12.1 needs F(b|n) to determine δ_i, i≤n, and
   K_n. So b|n must mean (b(0),…,b(n)). With b|n=(b(0),…,b(n-1)) the function F is not well defined.
4. **Section 7:** "if pred(t)⊆Y_η, then pred(t) is closed in Y_η" is false. Let t have level ω² and η=ω²+ω. Then t∈Y_η is a limit of pred(t). True,
   and all that is used: pred(t) is closed in Y_η for t of level η. For t of any level <η, pred(t)∪{t} is closed.
5. **Section 7:** "pred(t)∩pred(u) has a greatest element" fails if t and u split below level ω: the intersection contains no point. Then P_l\P_j=P_l,
   which is closed, so nothing changes. If they split higher, let v be the longest common initial segment, of height ρ. If ρ is a limit, v is the greatest
   common point. If ρ=ρ'+k with ρ' a limit, it is v|ρ'.
6. **Section 9.2, step 1:** the point y must avoid ℵ1 null sets *and* lie in the set representing w. The covering number gives only the
   first. Repair in section 5: use invariance under finite changes and the zero-one law.
7. **Library exports.** `realised_largeTowerNumber_noTree` and `realised_all_large_noTree` do not export the axiom which 8.2 and 9.1 use. The models have it
   (it is proved inside the existence proofs), so the values are right, but they do not follow from the *statements* of the library.

No value in `values-perfect-normality.yaml` is wrong (section 7).

## 2. Verdicts

| Result | Verdict |
|---|---|
| S(a): a Souslin tree gives a sub-Ostaszewski space, K fails | CORRECT (wording: items 4, 5) |
| S(b): CH and a Souslin tree refute N | CORRECT |
| 8.1: P_X is ccc, with the filling property | CORRECT |
| 8.2: L, N, K in the Lean model of the mixed iteration | CORRECT |
| 8.3 and consequences 1 to 3 | CORRECT |
| 8.4: L in cell 7 plain S; L in 3 plain S or 3 Q S | CORRECT, in new models |
| 9.1: MA_{ℵ1}(S)[S] implies L | CORRECT, for every coherent Souslin tree |
| 9.2: L after a measure algebra over MA(ℵ1) | CORRECT AFTER REPAIR (item 6, two lines) |
| 9.3: L in cell 9, plain S and power S | CORRECT, in new models; details in section 5 |
| 12.1, 12.2: the space and the preservation lemma | CORRECT AFTER REPAIR (item 3, an index) |
| 12: wide trees, Sacks, Miller, partition posets | CORRECT |
| 12: cells 11 and 12, plain T | CORRECT |
| 12: cells 11 and 12, power T | CORRECT AFTER REPAIR (item 2) |
| 12: cell 4, power T and plain T | CORRECT AFTER REPAIR (item 1) |

## 3. Section 7

### S(a), step by step
*The tree.* An arbitrary Souslin tree is reduced in three steps: delete the nodes with countable cone; restrict to a club of levels so that each node has
infinitely many extensions at each higher level; insert the branches which are extended as new limit nodes. No uncountable antichain
or chain appears. In the library this is unnecessary: a `BinarySouslinTree` consists of sequences, so a node of limit height is determined
by its predecessors, and `split` and `normal` give infinitely many extensions at each higher level.

*Compactness of pred(s)∪{s}.* Induction on the level γ of s. If γ=β+ω, the points below s are those of pred(u)∪{u}, u=s|β, so the set is compact
with one more point. If γ is a limit of limits, a neighbourhood of s contains all points of pred(s) from some level on, by 1, and the rest is in some
pred(u)∪{u}. Hence pred(t) is closed in Y_η for t of level η: a point of level β has the neighbourhood Y_{β+ω}, which meets pred(t) in a compact set.

*Successor step η=γ+ω.* Write Y_η as a disjoint union of compact open W_n. S_γ is closed discrete in Y_η, so the W_n may be taken with at most one point of S_γ
each. There are countably many blocks of level γ, each infinite, and countably many t_l of level η. Partition the indices n into sets
such that each Q_l contains infinitely many W_n for which the point is in the given block, for every block. The neighbourhoods of t_l are {t_l}∪Q_l minus finitely many W_n. Then
each t_l is in the closure of each block of level γ, so of each block of lower level (by 2 for γ, all points of level γ are in the closure of a block of level <γ). This is where infinite blocks are used. Property 1 says nothing here.

*Limit of limits.* With P_l=pred(t_l), the sets W_n∩(P_l\∪_{j<l}P_j), l≤n, are closed, disjoint and finitely many. So the clopen partition
G_{n,0},…,G_{n,n} of the compact zero-dimensional W_n exists. Q_l is clopen and not compact. P_l\Q_l lies in the finitely many W_n with n<l and in
the sets P_l∩P_j, j<l, which are initial parts of P_l with compact closure in Y_η. So a final part of P_l is in Q_l; for a neighbourhood remove finitely many W_n, which
again remove only an initial part. This is 1. For 2 let B be a block of level β<η. The points of P_l of level >β are in cl B, by 2 for smaller levels, and
converge to t_l by 1.

*The space.* Different t_l have disjoint neighbourhoods; t_l and x∈Y_η are separated by the W_n containing x. Second countability and
zero-dimensionality are immediate. At a limit of limits Y_η is the increasing union of open sets, so there is nothing to check.

*Uncountable Y.* D∪E is dense by definition. If the maximal antichain A⊆D∪E had no member in E, Y would be contained in countably many levels and countably many
countable sets. For u∈E and α<ω1 the points of Y above u of level >α are predense above u: each v≥u has Y∩cone(v) uncountable. A countable predense subset exists, as
antichains are countable. Let f(α) bound its levels and the level from which every node above u is above one of them. For γ closed under f, a limit
of limits, and t∈S_γ∩cone(u), Y∩pred(t) is cofinal in pred(t). By 1, t∈cl Y. S_γ∩cone(u) contains a block of level γ, so 2 gives all points of level >γ.
The complement of cl Y is contained in Y_{γ+ω}, which is countable.

No property of the tree beyond "Souslin" is used, and no choice depends on an enumeration of all uncountable sets. So this does not need ◊, CH, or
a special tree.

*K fails.* Every discrete subset is countable (split an uncountable one into two uncountable parts; the co-countable closure of one meets the other). The
smallest-new-point argument gives hereditary separability. X∪{∞} is compact, hereditarily separable, and {∞} is not a G_δ, as compact subsets of X are countable.

*The count of rows.* K was undecided by the older rules in rows with a Souslin tree and b>ℵ1: six cells (1, 2, 2B, 5, 6, 6B) with three rows each and
the row (t>ℵ1, T). This is 19. Four of them (the three rows of cell 2, and 6 Q) are not known to occur, so "settles 19 rows" should say this.

### S(b)
List the infinite countable subsets of X as D_ζ, ζ<ω1. At a stage η=γ+ω, a closed discrete infinite D_ζ⊆Y_η meets infinitely many W_n, and only countably many ζ<η matter. So
Q_0 can contain infinitely many points of each, together with the choices for 2. If D_ζ⊆Y_η is not closed discrete in Y_η it already has an
accumulation point. Every D_ζ is treated at the first suitable η>ζ. So X is countably compact. A closed set is countable, hence countably compact and Lindelöf, hence compact, hence a G_δ, since
it lies in an open metrizable Y_γ; or co-countable, hence a G_δ. Normality follows since of two disjoint closed
sets one is compact. X is not compact, since the initial segments cover it.

### Lean
1. `BinarySouslinTree` (`Axioms/BinarySouslinTree.lean`): infinite levels above a node; countable levels; a predense set above u has a countable predense subset (from `antichains`).
2. Points: nodes of limit height. Order them by level, then by an enumeration of the level in type ω. This gives a `LinearOrder` with countable `Iio`.
3. A row lemma for a limit of limits (finite clopen partition of a compact zero-dimensional countable space). Phrase it with `piece` as in
   `Wip/SubOstaszewski/Stage.lean`, but with the Q_l not unions of whole pieces. For the successor step `splitRow` with countably many sets to split is enough; only the pieces for different t_l
   must be disjoint, for `IsRow.disjoint`.
4. Recursion over levels, with invariants 1 and 2 and `IsRow` for all points so far; result `NeighbourhoodSystem.IsSystem`.
5. The uncountable-set argument gives the second half of `IsDenseSystem`.
6. `IsDenseSystem.isSubOstaszewski`, then `ExistsSubOstaszewskiSpace`, then `op4997_of_exists`. For (b) add the list D_ζ to step 4, then `ExistsCountablyCompactSubOstaszewskiSpace`, `op4864_of_exists`.
The compactness of pred(s)∪{s} is best proved after 4, by well-founded induction on s; the invariants to carry in the recursion are 1, 2 and this compactness.

## 4. Section 8

### 8.1
*L-space.* All limits z^v_j lie in F_γ for one γ<ω1, since each limit is a point of the compact set Z=∪F_α and there are finitely many. For α>γ, U_α∩F_α=∅ gives
z^v_j∉U_α⊇cl V_α. So the choice ξ_0<ξ_1<… works; for β<α nothing is needed, since x_β∈F_α.
*S-space.* z^v_j∉U_α for each α, since x_β∉U_α for β>α. The descending choice of the A_v and the ascending choice of ξ_v fit: when ξ_v is chosen, each later A_w, w>v, lies above it, and the
condition on D'_w for α∈a_{ξ_v} concerns the limits only. Correct. Malykhin's theorem is in the library: `product_countablyTight_of_compact_t2`
(`Theorems/CompactHausdorffOperatorTransfers.lean`); finite powers are used in `Theorems/CompactHausdorffBatch7LitTheorems.lean`. A compact hereditarily separable space is countably tight, trivially. So nothing unread
remains in this lemma. The degenerate case a_ξ=∅ is trivial. Different E_v may overlap; the ξ_v are different by construction.

### 8.2
Lemma 8.1 is exactly the relation `FillsRel` for P_X, not only a preservation statement: given uncountably many indexed conditions, first remove the
countably many ξ which lie in some countable E^n_v, and apply 8.1 with E_v=E^n_v. So the forcing paragraph can be dropped. P_X has size ℵ1.
The axiom needed (posets of size ≤ℵ1 with `FillsRel`, ℵ1 dense sets) is the statement `hMA` inside the proof of `exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom`.
It holds for *all* such posets of the final model, by `Filling.exists_filter`. So the point which the text leaves to be checked is settled: the model satisfies the axiom in the form used.
Work below a condition which forces an uncountable generic free set, or use the ccc in the usual way: if every p had only countably many ξ with p∪{ξ} compatible, one gets an uncountable antichain. N holds since t>ℵ1.

### 8.3, consequences, 8.4
P*_X is ccc by the same argument, using also that each point of H_ξ is in some F_c. In 8.3, compatibility of p_ζ and q_z has these cases: new points of a_ζ against H, H_r and dom a (they lie in F_c, c=min dom a_ζ, once c is
large); the points of dom a\dom r against y_ζ (choice of O_z); values and points of r (both extend r). All hold.
1. Correct. The family is <*-increasing, so an uncountable subfamily bounded by one k bounds it all.
2. Correct. The sets J_l need min J_l≥l to make the L_l finite sets which can be thinned out.
3. Correct with this detail: for (u,z)∉C* there is one q≤p_z which forces C to miss a neighbourhood of u, so one condition, not an antichain, gives that C* is closed. The countable antichains are needed to pass from p_ξ to p_{y_ξ}, one for each basic
   open set [s] deciding whether C∩[s]=∅.
Limits: at cofinality ω uncountably many p_ζ have the same support bound, and the tail decides over V[G_k]. Correct. The reduction to weight ℵ1 is correct; X'⊆[0,1]^{ω1} is determined by its finite projections, so by ℵ1 reals.
*Rows.* Cell 7, plain S: s=b=ℵ1, cov(M), non(M)>ℵ1, no uncountable Q-set, SH. This is a **new** iteration. The library's model of the row (narrow sets and trees) does not contain P*_X, and the text gives no value for it.
Cell 3: the disjunction as stated is correct. It is a value of one of two rows, so it must not be entered for either.

### Lean
8.1 as `FillsRel` for P_X (both cases) → restate `exists_ctm_martinAxiomSigmaCentred_noSouslin_notMartinAxiom` with `hMA` in the conclusion → uncountable free set → L, K for the model → `realised_largeTowerNumber_noTree` rederived with
the axiom kept. This is the shortest of the positive results. For 8.4: 8.3 as a statement on finite predense sets; consequences 1 to 3 as three corollaries; then a book with one more iterand in the pattern of `Forcing/RandomTreeIteration`.

## 5. Section 9

### 9.1
Checked: S adds no countable sets, so the levels γ_α exist; P has size ℵ1; P×S ccc suffices, since the generic branch meets uncountably many H(α) below some condition. In the proof of ccc:
* V[g] contains uncountably many of the t_ξ, so the corresponding p_ξ are pairwise incompatible (two compatible p with t's in g would give compatible pairs).
* p_ξ∪p_η with common part removed fails only through a pair s_{ξ,i}<s_{η,j}: the levels are increasing, and pairs with the common part are fine, after fixing the values on the common part and thinning out.
* g_i is g with finitely many values changed. Its initial segments are in S for uncountably many levels, hence for all. It is an uncountable branch of a Souslin tree of V, so generic over V (`IsBranch.isGeneric`), and V[g_i]=V[g].
  **So closure of S under finite modification is not needed**, and the reservation in `perfect-normality-check-2.md` (its first item and its Repair A) does not concern this proof.
* The last contradiction takes place in V[g_j], where X^{g_j} is a compact L-space with its own points. γ and δ are chosen there, and Γ∈V[g_j]. Correct.
The remark on first countable compact S-spaces is correct if one sequence ξ_k is chosen for all the finitely many g_i at once, in the finite product of the spaces X^{g_i}.
*Row.* The Lean model of cell 1, plain S, is of this form. L there is correct.

*Lean.* (i) `thinIn_of_prod_hasCCC`/`prod_hasCCC_of_thinIn` for the passage between P×S and branches; (ii) the lemma on g_i from `Coherent`, `IsBranch`, `IsBranch.isGeneric`; (iii) the ultrafilter argument in V[g]; (iv) `MartinAxiomFor` for P;
(v) a version of `exists_ctm_noSouslin_noQSet` which keeps the ground model, S, `MartinAxiomFor` and the branch (now in the proof only); (vi) L in the extension.

### 9.2
*Repair of item 6.* Let the relevant subalgebra be embedded in the measure algebra of 2^{ω1} (Maharam). The null ideal of 2^{ω1} is invariant under translation, and also under changing finitely many coordinates. Replace each of the
ℵ1 null sets by the union of its translates by the elements of finite support in the countable set of coordinates on which it depends. These are still null Baire sets. Take y outside all of them and outside the null set
2^{ω1}\(W+finite support), W the Baire set for w, which is null by the zero-one law. Some translate y+e with finite e lies in W, and y+e avoids all the original null sets (a finite e outside the coordinates of a null set does not matter). QED

Everything else checks. Fubini gives the persistence of the covering number for ℵ1 names. The joins of {k_α : α≥γ} are eventually constant by the countable chain condition. If {α : y∈k_α} were bounded by γ, y would be in the difference of w and the join above γ.
Step 2: R_β is separable, so values at the common part can be made close; the product of two such values has measure >1/2; the replacement of p_η by smaller values fails only if some e(a_ξ(i),a_η(j)) has measure ≥ε/n. The map E↦h_E is well defined by
Radon–Nikodym and is finitely additive in the extension, for countably many E at a time, which suffices as λ is defined from the values on continuous functions of the extension. λ(cl V_α)≥m(E_ξ) as closed sets, and cl V_α∩F_α=∅. MA(ℵ1) applies to P of any size.
*Rows.* `realised_random_martin` and `realised_random_martin_power` are random reals over MA(ℵ1). L is correct in both.

*Lean.* Step 1 as a lemma on the final model (cover number, `coinMeasure`, `MeasureRep`), step 2 in the pattern of `Forcing/RandomSouslin/Destroy.lean`, whose poset `acceptPoset` and `false_of_martinAxiom` have the same shape; then `exists_ctm_random_over_martin`.

### 9.3
Details that the text leaves out, all of which I checked:
* "Concentrated on the name Z" means: for each finite set F of coordinates, ν is concentrated on {(r,z) : z|F∈π_F Z(r)}, a set closed in z and measurable in r. There are ℵ1 many F and the family is directed, so it is forced that ν_G(Z)=ν_G(1), though no single null set need work for all F. In this form
  𝕄 is closed in the weak* topology, since each of the conditions is preserved by limits (upper semicontinuity for integrands measurable in r and upper semicontinuous in z, with marginal ≤μ).
* (†) uses step 1 of 9.2 in V'. The covering number of the null ideal of 2^{ω1} is >ℵ1 in V' because the measure algebra of 2^{ω1} is used at cofinally many stages. Measure algebras are bounding, so they keep B.
* The infimum φ_β of an uncountable family is the essential infimum, attained by a countable subfamily; "x_β is in no V_γ" then holds with the exceptional null set depending on γ, which is harmless for names.
* One may take X⊆[0,1]^{ω1} with coordinate y_β=1 at x_β and 0 outside U_β, V_β={y_β>1/2}. Then g_β=min(1,2y_β) is a fixed function on the cube and no name is needed.
* ccc: compatibility needs three groups of inequalities (those of p_ζ, those of p_ζ', and those for the new measures ν_β). The first two are in the text. The third is included, since the measures ν_β with β∈r∪a_ζ are coded among the y_{ζ,i}.
* P**∩M: it is ccc and keeps B by the lemma, which holds for it since M is closed under countable sequences. So it is allowed in the iteration.
*Rows.* The witnesses are new iterations, as "variants" in the yaml file says. For the Lean model `exists_ctm_random_over_keeping` itself no value of L is proved: P** is defined in an intermediate model of CH, and `KeepingMartinAxiomIn` speaks of posets of the final ground model. L must not be recorded for `realised_random_keeping(_power)`, and
it is not. N and K fail there: ℵ1 random reals come last, and K also fails by b=ℵ1.

*Lean.* 𝕄 and (†); ccc; 8.3 for P**; `KeepsFamily` for P**∩M from consequence 1; then a book which also lists these posets, in the pattern of `Forcing/RandomSouslin/Bounding/Models.lean`.

## 6. Section 12

### The space and 12.1
E_δ∩K_m is finite: x∈K_m\K_n needs n<m, and then the numbers are ≤h_δ(n) under finitely many e_{δ_i}. The changed sets are still closed and disjoint in W_n: finitely many points outside the other closed sets are added to the one for l=0. A tail of P_l is in Q_l since
P_l∩Y_{δ_l} has compact closure. Points of E_δ∩Q_l, l>0, lie in P_l\Y_{δ_l}, so have level ≥δ_l. As D⊆Y_γ, only finitely many l occur, and the rest of the argument is right. In 12.1, F∈N since D, γ, the e's and the rule are in N. F(b|n)≤h_δ(n) with δ_n≥γ and i≤n gives a point of D\K_n in E_δ. As the K_n exhaust Y_δ, there are infinitely many. The
guess exists: under ◊ code countably many functions on [δ]^{<ω} for δ∈ω1 and let h_δ dominate them.
W and V have the same ω1 and S is Souslin in W, so section 7 applies in W: the argument for uncountable Y uses only 1, 2 and the tree.

### 12.2
Correct. Intersperse the dense sets of N[G_n] with the tasks (F,m). The tail has a condition in N[G_n] and Φ∈N[G_n].

### Lemma F. Posets with finite decisions
Let P be `FinitelyDecisive` (`Forcing/PartitionForcing/Poset.lean`): for a countable N and a sequence of sets D_j⊆N∩P in V, each dense in N, every p∈N∩P has q≤p with finite A_j⊆D_j predense below q. *Then P has the one-step property.* List the dense sets of N and the pairs (F,m), F∈N a name, m<ω. For a pair (F,m) put
D={a∈N∩P : for some n>m, a forces F(b|n)≤h_δ(n)}. For r∈N∩P let Φ_r(s) be a value of F(s) forced by some extension of r; Φ_r∈N. As δ escapes N, some n>m has Φ_r(b|n)≤h_δ(n), and by elementarity the extension can be taken in N. So D is dense in N; it is in V though not in N. The q for all these sets is N-generic and forces that δ escapes N[G]. QED
This covers Sacks forcing, the partition posets (`supplies_thin_finitelyDecisive`) and the promise posets (`supplies_promise_finitelyDecisive`). So it covers cell 12, plain and power, and with wide trees cell 11, plain and power. The Miller argument of the text (a different n for each part) is correct. The argument for
wide trees is correct: `FinitelyDecisive` is not available there, and the finite bound Φ∈N on a front must be taken before n is chosen, as the text does.

### Big families: a complete proof
Conditions are pairs p=(Z,S) with a stem o: Z is a big family of finite sets, S a set of end extensions of o, o∈S, and for s∈S, z∈Z with s<z there is a nonempty x⊆z with s∪x∈S. q≤p means that every member of Z_q contains a member of Z_p, and S_q⊆S_p.

**Lemma A.** Let Z be big, T a finite set, and for each s∈T let (Z,S(s)) be a condition with stem s. Let ν be a name for an integer and D a dense open set. Then there are a big family Z* such that each member contains a member of Z, a set 𝒢 of pairs (s,t), s∈T, s≠t∈S(s) ("good" pairs), and for each good pair a set S(s,t)⊆S(s) and a number m(s,t) such that
(i) ({z∈Z* : min z>m(s,t)}, S(s,t)) is a condition with stem t, below (Z,S(s)), in D, and decides ν;
(ii) for all k, m there is a finite set 𝒵 of finite subsets of (m,ω) such that every k-colouring of ω is constant on a member of 𝒵, and each z∈𝒵 contains a member of Z and, for each s∈T, a nonempty x with (s,s∪x) good.

*Proof.* List all pairs (s,t), s∈T, s≠t∈S(s), as e_0,e_1,…. Put Z_0=Z. Given Z_n and e_n=(s,t): if some condition with stem t below (Z_n, {u∈S(s) : u end-extends t}) is in D and decides ν, choose one, let Z_{n+1} be its family and S(s,t) its set of nodes, and call e_n good. Otherwise Z_{n+1}=Z_n. All Z_n are big and refine the earlier ones.
By `exists_ultrafilter` there is an ultrafilter U such that the members of Z_n inside A form a big family for all A∈U and all n.
For A∈U and m<ω choose, by `Big.finite`, finite sets 𝒲_n of members of Z_n inside A∩(m+n,ω) which handle all n-colourings, and put Z^A=∪𝒲_n. Z^A is big, and for each n all but finitely many of its members contain a member of Z_n. Let Z*=Z^ω with m=0. This gives (i): the step property for S(s,t) holds for Z_{n+1}, hence for sets containing its members.
*Claim: for A∈U, m<ω and s∈T there is a nonempty x⊆A∩(m,ω) with (s,s∪x) good.* Put S'={u∈S(s) : u\s⊆A∩(m,ω)}. Then (Z^A,S') is a condition with stem s: members of Z^A contain members of Z, and are inside A∩(m,ω). It has an extension d in D which decides ν, and by extending further (`Cond.exists_longer`) the stem t of d is not s. Let (s,t)=e_n. All but finitely many members of the family of d
contain members of Z_n. Removing the others from d gives a condition with stem t, below (Z_n,{u∈S(s) : u end-extends t}), in D and deciding ν. So e_n is good. As t∈S', x=t\s is as claimed.
(ii): a k-colouring has a class A∈U. For each s∈T take x_s as in the claim, and a member y of Z inside A∩(m,ω). The union of y and all x_s is a z as required, inside A. So the family of all z∈[(m,ω)]^{<ω} containing a member of Z and an x for each s∈T handles all k-colourings; by `Big.finite` finitely many are enough. QED

**One-step property.** Let δ escape N, let N contain P and p=(Z_0,S(o)) with stem o. List the names F_0,F_1,… for functions [ω1]^{<ω}→ω in N and the dense open sets D_0,D_1,… in N. We construct in ω steps, each in N, big families Z_i, finite sets T_i of nodes, T_0={o}, sets S_i(s), s∈T_i, such that (Z_i,S_i(s)) is a condition with stem s, and finite sets 𝒵_i.
*Step i.* For a∈[ω1]^{<ω} apply Lemma A to Z_i, T_i, the name ν_a=max_{j≤i}F_j(a) and D_0∩…∩D_i. Take 𝒵_i^a from (ii) for k=i and m above all numbers used so far. For s∈T_i, z∈𝒵_i^a choose one x=x(s,z)⊆z with (s,s∪x) good. Let Φ(a) be the largest of the finitely many values of ν_a decided by these good pairs. All this is chosen by a function in N, so Φ∈N. As δ escapes N, there is
n_i>n_{i-1} with Φ(b|n_i)≤h_δ(n_i). Fix a=b|n_i∈N. Put 𝒵_i=𝒵_i^a, T_{i+1}=T_i∪{s∪x(s,z) : s∈T_i, z∈𝒵_i}, S_{i+1}(s)=S_i(s) for s∈T_i, and S_{i+1}(s∪x)=S(s,s∪x) for the new nodes. Let Z_{i+1} be the family of members of Z* beyond all numbers used so far. All (Z_{i+1},S_{i+1}(s)) are conditions with stem s.
The sets of step i lie in an interval I_i, and I_0<I_1<…. (Different s give different new nodes, as s=t\I_i. If two z give the same x, keep one pair.)

*The limit.* Let S_q=∪T_i and **Z_q={z∪z' : z∈𝒵_i, z'∈𝒵_j, i<j}**. q=(Z_q,S_q).
* Z_q is big: given a k-colouring and m, take k+1 steps beyond k and m. In each some member of 𝒵_i is monochromatic, and two of the k+1 have the same colour. Their union is in Z_q.
* The step property: let s∈S_q and s<z∪z', z∈𝒵_i, z'∈𝒵_j, i<j. As s lies below a member of I_i, s∈T_{i+1}⊆T_j. So x(s,z')⊆z' gives a node. (With single sets z in Z_q this fails for nodes made at the same step. This is error 1(b).)
* q≤p: each member of 𝒵_i contains a member of Z_i, so one of Z_0; and S_q⊆S(o), as a node t=s∪x is in S_i(s).
* *Every r≤q and every i have an extension r' below one of the conditions chosen at step i or later*, that is, below ({z∈Z_{j+1}},S_{j+1}(t)), with t new at step j≥i. Extend r such that its stem w meets I_l for some l>j≥i, with w∩I_j≠∅, and l the last; this is possible, as nodes of r go beyond every bound. By construction w is reached through the nodes w∩(I_0∪…∪I_{j'}), since the part of a node in
  I_{j'} is the set x added at step j'. So t=w∩(I_0∪…∪I_j) is new at step j. A node of r above w has the same part in I_0∪…∪I_j, as it end-extends w and w goes beyond I_j. So it is reached from t, and lies in S_{j+1}(t), because each later new node is taken from S(·,·)⊆S_{j'}(·). The members of the family of r beyond I_j
  contain members of Z_{j+1}. Remove the others.
So q is N-generic, since the condition for t is in N∩D_0∩…∩D_j. For each name F_j and each i≥j it is dense below q to pass some step l≥i, where F_j(b|n_l)≤Φ(b|n_l)≤h_δ(n_l) is forced. So q forces that δ escapes N[G]. QED

### The rows
* *Ground.* Cells 4, 11, 12, power T, start from `exists_ctm_ch_large_power`, which exports CH, a Souslin tree and the large power, but **not ◊**. The model is that of `exists_ctm_model5a_full`, whose statement has `DiamondIn`. So ◊ holds; for Lean the first statement should also export it. The pair models start from the constructible model of `exists_ctm_constructible`, which has ◊.
* *Cell 4.* The iteration of the library has big families as its only iterand, with countable supports (`FilterMiller.iterPoset`), and `iter_souslin` keeps every Souslin tree of the ground. So N fails in power T. Plain T is a collapse of it without new ω1-sequences, so X, its countable compactness and the tree are unchanged.
* *Cells 11 and 12, plain T.* X is built from one tree of the pair, and the other is forced last. It adds no countable sets, so X stays countably compact, and the first tree is still Souslin by the ccc of the product, so uncountable sets keep co-countable closures. Correct.
* The section's list "Not finished" claims nothing, and I did not examine it.

### Lean
(1) S(a) with the changed limit step and h_δ from `DiamondIn`; (2) "δ escapes N" and 12.1; (3) Lemma F from `FinitelyDecisive`; (4) 12.2, in the pattern of `Forcing/ProperPreservation` (`FixedSuccessor`, `FixedLimit`); (5) wide trees; (6) Lemma A and the limit above, from `Forcing/FilterMiller/Finite.lean` and `Skeleton.lean`.
In (6) the skeleton theorem behind `fmPoset_isProper` cannot be used as it stands: it needs the dense sets to be met below conditions which are not in N, and for the sets depending on h_δ this is false or at least not given by the escape of δ.
Cell 12 needs (1) to (4) only, so it should come first.

## 7. The yaml file
Checked entry by entry against the text, `notes/forcing/universe-combinations.yaml` and the `realised_…` theorems.
* `~O => ~K` and `BN, ~O => ~N`: match S(a), S(b). The proposed `~O => SO` is right as well.
* 8.2: L and K for `realised_largeTowerNumber_noTree`: right; N comes from `C => N`.
* 9.1: L for `realised_all_large_noTree`: right. 9.2: L for `realised_random_martin(_power)`: right. N, K there: from Moore, as cited; not part of this check.
* Section 12: N fails for the six models of cells 4, 11, 12: right, after the repairs.
* Variants from 8.4 and 9.3: the codes agree with cells 7 and 9, and `X` marks the power row. N is rightly absent for the variant of cell 7. The statement for "3 plain S or 3 Q S" is rightly not entered.
* The header says that sections 7, 8, 9 and 12 have had no second reader. This report is one; the source of the entries for cells 4, 11 (power) and 12 (power) should cite the repairs here.
* Section 13 of the text: the entries for these sections agree with the yaml file.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
