# Check of perfect-normality-2.md (2.1, 2.3, 2.4, 3.1 to 3.3, 5.1, 5.2, 6.1), of the new yaml entries, and of the big-families proof in section 12

Every proof was reconstructed by hand, with the lemmas of section 1 on which they rest. Nothing was compiled. Library statements were read in the source;
their proofs were taken as compiled. I had read `perfect-normality.md`, `perfect-normality-check-3.md` and the forcing notes for the background.

## 1. Errors first

1. **2.1 and the definition in section 1: Q_Y is not shown to be proper in the intermediate models of cells 3 and 7.** (2.3 for these cells, 3.3, and 5.2 for Q S.)
   The text says that Q_Y is proper "in every extension in which δ escapes all suitable N". The iteration does not provide such extensions.
   What it provides is: for N∈V and a suitable generic condition, δ escapes N[G_α]. In V[G_α] with α≥ω1 the N which δ escapes need not contain a club (example in 2.1 below).
   So 2.1 gives generic conditions only for stationarily many N, and this is not properness. With the definition as written ("a proper poset P keeps the guess") Q_Y is not known to be a legitimate iterand.
   *Repair:* drop "proper" from the definition and prove the iteration theorem for the weaker notion. Full proof in 2.1 below. No value changes. Cells 11, 12, 11P and 12P are not affected:
   their models are bounding, and there Q_Y is proper (`BoundedQSet.codePoset_isProper`).
2. **Consequence for Lean, cells 3 and 7.** The library's coding poset cannot be used there. The last clause of `IsTower V I B A` asks that the gaps of the tower outgrow every function of the *current* model V, and
   if it fails, `codePoset` has one condition. It fails after an unbounded real. A new definition without this clause is needed, and also iteration theorems without `CSIterAllProper` for the iterands.
3. **2.4: the library's ground theorem does not cover the enlarged family; the preservation theorems do.** `exists_ground` and `exists_lines` give one particular family of pairwise disjoint sets. The sets E_{γ,K} are not disjoint, and
   depend on X, which depends on the lines. So `Ground`, `System`, `Stage` must be redone for the joint recursion, as the text does on paper. Also `covered_iterate` assumes `Line.Covers` for all points of 2^ω. This is false
   for the enlarged family, since points with first bit 1 are not covered. It is needed for points with first bit 0 only. The mathematics is right (section 3).
4. **3.1, ccc:** ζ must also be chosen with the levels of a_ζ above all nodes of T contained in a member of H_r. The text mentions only the z_i. A condition (a,H) has no relation between a and H, so this is not automatic. One line.
5. **3.2:** the functions Φ, c depend on the *number* of the remaining coordinates (new nodes and side conditions), not only on r. The root must be the pair (r,n). It is in N, so nothing else changes.
6. **6.1 rests on a paper known from memory.** This can be avoided: the space of `perfect-normality.md`, section 10, built under CH, has the property needed (proof in section 6). Also, "in a HL space an open set is σ-compact, so the second
   statement follows" needs one more step: an open null G is covered by countably many *open* sets with compact null closure in G.
7. **Section 12, item 4:** "beyond all numbers used" must include the numbers m(s,t) of the good pairs used in the step. Otherwise (Z_{i+1},S(s,s∪x)) need not be a condition by (i). One clause. The rest is correct.

No value in `values-perfect-normality.yaml` is wrong.

## 2. Verdicts

| Result | Verdict |
|---|---|
| 1.1 to 1.3 (used below) | CORRECT AFTER REPAIR (definition, item 1) |
| 2.1 Q_Y keeps the guess | the construction is CORRECT; "proper there" is a GAP, closed by the repair in 2.1 |
| 2.2 Souslin trees (used by 2.3) | CORRECT |
| 2.3, cells 11 and 12, Q T | CORRECT |
| 2.3, cells 3 and 7, Q T | CORRECT AFTER REPAIR (item 1) |
| 2.4, cells 11P and 12P, Q T | CORRECT; what is LEAN and what is not is in item 3 |
| 3.1, 3.2 | CORRECT AFTER REPAIR (items 4, 5) |
| 3.3, cells 3 and 7, Q S: L | CORRECT AFTER REPAIR (item 1) |
| 5.1 Ostaszewski space; N and K fail | CORRECT |
| 5.2, cell 7, Q S | CORRECT AFTER REPAIR (item 1) |
| 5.2, cell 7, plain S | CORRECT |
| 6.1 | CORRECT, given the citation; with the replacement in section 6 nothing unread is used |
| Section 12, big families | CORRECT AFTER REPAIR (item 7) |

## 3. Sections 1 and 2

### The guess
For F∈V the set of δ with F(s^δ|n)⊆H_{n+1} for almost all n contains a club of V. If N is a countable elementary submodel in an extension with the same ω1 and F∈N∩V, N contains such a club, so δ is in it. For N in V every F∈N is in V.
So for N in V, δ escapes, with parity, and in all classes A_l at once.
1.2: (a) apply it to f+1 to get f(n)<max(H_{n+1}∩ω) infinitely often. (b) If F(s^δ|n)⊆H_{n+1}, the least element of x above max(H_n∩ω) is in the n-th interval; the intervals are disjoint, so both a_δ and its complement meet x in an infinite set.
(c) E_δ=∪_n(H_{n+1}\K_n) replaces the set of §12, and it meets each K_m in a finite set. F(s|n) is one point of D outside K_n. The function is in N, so E_δ∩D is infinite.
1.3: finite sets of ordinals instead of integers change nothing in the arguments of §12: each step decides finitely many values, and their union Φ(s) is a finite set. For big families only one infinite set of n can be served, as the text says.

### 2.1. The construction
Let p_k∈N be undefined at z_l for all l>n_0. All steps were checked:
* *Extension.* For s with last index n, treat the 2^{|w(s)|} assignments one after the other: extend p∪assignment, then delete the values on w(s). A finite change of a condition is a condition. Φ(s)={i',m'}∪{decided values}, and Φ∈N.
* *n* with Φ(s^δ|n)⊆H_{n+1}: z_{n+1}>max(H_{n+1}∩ω)≥m', and i'∈H_{n+1}⊆H_l gives z_l∈B_{i'} for l>n. So p_{k+1}=p'(s^δ|n) is undefined at z_l for l>n, and for n_0<l≤n by construction. It is in N, since s^δ|n is.
* *Right values.* When j+1∈H_{n_k}, z_l∈B_{j+1} for l≥n_k, so only finitely many z_l are in A_j, and they are known in N. After defining the rest of A_j the domain is still almost disjoint from B_{max(i,j+1)}. Later steps add finitely many values on A_j.
* *Limit.* q is undefined on almost all of B_δ. For j≥δ, A_j⊆*B_δ, so q has finitely many values on A_j. For j<δ almost all values are right.
* *Genericity.* Any r≤q can be extended to be defined on w(s^δ|n_{k+1}). It is then below p_{k+1} with one of the assignments, which is in N and in the given dense set, or decides F(s^δ|n_{k+1})⊆H_{n_{k+1}+1}. The n may be taken in any prescribed infinite set of V.
Boundedness over V is not used. What is used is that δ escapes *this* N.

**Why "proper there" does not follow.** A countable support iteration of length ≥ω1 adds a generic function F:ω1→ω for countable conditions; code finite sequences s by countable ordinals such that s^δ|m has code ≥max H_m.
Claim: stationarily many δ satisfy F(s^δ|n)⊄H_{n+1} for almost all n. Take N∈V containing a condition and a name for a club, and enumerate the dense sets of N. Let p_k∈N have domain containing the codes of s^δ|m for m<n_k only.
For s of length n+1 let η(s) be the supremum of the domains of chosen extensions, meeting the k-th dense set, of p_k∪e, where e runs over the countably many functions from {s|m : m≤n} to ω compatible with p_k. This is a function in V, so for some n≥n_k we have
η(s^δ|n)∈H_{n+1}. Let e(s^δ|m)∈ω\H_{m+1} for n_k≤m≤n. The chosen extension has domain below the codes of all s^δ|m, m>n. In the limit F is bad at δ, and δ is in the club.
So the submodels that δ escapes do not contain a club in such a model.

**Repair (full proof).** *Definition.* A poset P, not assumed proper, keeps the guess if for all countable elementary N∋P such that δ=N∩ω1 escapes N, and p∈P∩N, some N-generic q≤p forces that δ escapes N[G].
*Lemma.* Let P_α (α≤ω2) be a countable support iteration over V such that each iterand is forced to keep the guess. Then for every countable elementary N∈V with P_α∈N, β<α in N, q an N-generic condition of P_β which forces that δ escapes N[G_β], and a P_β-name p in N
for a condition of P_α with p|β∈G_β, there is an N-generic r∈P_α, r|β=q, below p, which forces that δ escapes N[G_α].
Proof by induction on α. *Successor α=γ+1:* extend q to r_γ∈P_γ. In V[G_γ], r_γ∈G_γ, δ escapes N[G_γ], so the definition applies to the iterand and N[G_γ]. *Limit:* take γ_0=β<γ_1<… in N cofinal in sup(N∩α). At step k, in V[G_{γ_k}], the current tail condition p_k is in N[G_{γ_k}].
The task is a dense set of N, or a name F∈N, a number m and a class. Φ(s), a value of F(s) forced by some extension of p_k in the tail, is a function in N[G_{γ_k}], which δ escapes. So some n>m in the class has Φ(s^δ|n)⊆H_{n+1}, and the extension for s^δ|n is in N[G_{γ_k}]. Let it be p_{k+1}, and use the
hypothesis for γ_{k+1}. The union r is as required. QED
For β=0 the hypothesis holds for every N∈V. So each P_α *is proper over V*. This is what the standard facts need: ω1 is preserved; if CH holds at each stage and the iterands have size ℵ1, P_α has a dense subset of size ℵ1 for α<ω2 (in the proof, generic conditions of the initial stages give countable
sets of possible values); P_{ω2} has the ℵ2-chain condition; subsets of ω1, and objects coded by them, appear before stage ω2. None of this needs that an iterand is proper in V[G_α]. QED

### 2.2
Added functions: S_δ is countable, and for N∈V and a club of δ all b_x are generic over N, so F∈N[b_x] has a name coded by a subset of ω1. The guess treats the countably many evaluations. For p and s, {y : some p'≤p has (p',y) deciding F(s)} is dense in S and in N, so b_x meets it, and the least such pair defines a function in N[b_x].
For the fusions (wide trees, big families) apply the one-step lemmas in V[b_x]-like models: S adds no reals, the conditions are reals, so the poset, "pure decision" and Lemma A are the same there. At the end every x∈S_δ is above a member of a given maximal antichain D∈N, by genericity of b_x over N[G]. So D is countable.

### 2.3. The rows
* *Q-set.* For each j the conditions defined on almost all of A_j are dense, and all but finitely many values on A_j are right. So {A_i : i∈Y} and its complement are F_σ in {A_i : i<ω1}. Every Y⊆ω1 of the last model appears earlier and is treated. So there is an uncountable Q-set, 2^{ℵ1}=c=ℵ2; and t=ℵ1, as b=ℵ1.
* *Cells 11, 12.* Bounding iterands, so d=ℵ1. The tower satisfies the last clause of `IsTower`: with F(s|n)={f(z_n)} we get z_{n+1}>f(z_n) for almost all n, for δ in a club. No partition: partition posets for all point-countable families. non(M)>ℵ1 in cell 11 by the wide trees; non(M)=ℵ1 in cell 12
  by the slalom property (`supplies_task_slalom` holds for every `Ground`, so also for this tower). These are iterations of the library's form for a particular tower.
* *Cell 7.* Cohen reals cofinally: cov(M)>ℵ1, so d>ℵ1 and there is no partition. Wide trees: non(M)>ℵ1. s=b=ℵ1 by 1.2, with parity. All iterands keep parity.
* *Cell 3.* Big families add a set not split by old sets: s>ℵ1, so non(M)>ℵ1. Cohen reals: cov(M)>ℵ1. b=ℵ1 by 1.2(a), without parity.
* S is Souslin in the last model by 2.2, uncountable sets have co-countable closure by §7, and countable compactness is 1.2(c); it needs one class only. So N, and by the tree L and K, fail. Borel's conjecture fails as b=ℵ1. MA(ℵ1) fails.
These are new iterations for cells 3 and 7, not the library's models of these rows. The yaml enters them as variants, correctly.

### 2.4. What the Lean statements cover
Read: `Labels.lean` (`Good`, `Line`, `On`, `Positive`, `Meets`, `Fast`, `Steep`), `OneStep.lean`, `Row.lean`, `Ground.lean`, `Cover.lean`, `Iterate.lean`, `TotallyProper.lean`, `Wide.lean`, `Sacks.lean` (statements), `PartitionQSet/{Preserve,Codes,Partition,Realised,Uniformity}.lean`.
* `PreservesLines V Q C Ω B X` quantifies over all lines with `IsLine V C Ω B N ℓ` and has no hypothesis on C. `preservesLines_codePoset`, `preservesLines_sacksPoset`, `preservesLines_of_totallyProper`, `supplies_wide_preservesLines`, `supplies_codes_preservesLines`, `supplies_tree_preservesLines` and
  `preservesLines_iterate` hold for arbitrary C, Ω. **Disjointness occurs only in `IsDisjoint`, used by `closedPartitionIn_of_covered`.** So the claim of the text is right: families with the sets E_{γ,K} are covered.
* `IsLine` needs: indices in Ω, `Steep`, "On C ℓ is arithmetical in reals V", increasing marks, bound<next mark, marks=row of B at N∩ω1. `Built.steep`, `Built.meets` give the first and `Fast` for any sequence c of sets of strings with `Built C ℓ c t`; only `idx j∈Ω` is used, so later members of Ω do no harm. The line is in V, hence arithmetical there.
* `positive_nodesOf` holds for every x outside all C_b. With `Fast` for N[G] and the proof of `Meets.covered` one gets (E): for almost all j there is k with `encode (seg x k) ≤ ℓ.bd j` and `seg x k ∉ sec C (ℓ.idx j)`, that is `EarlyAt`.
* `supplies_task_preservesSouslin` holds for every `Ground`, `supplies_wide_preservesSouslin` does not mention the tower.
*The mathematics.* E_{γ,K} is closed: a⊆e_γ[K∩Y_γ] is a closed condition. The point y=(1,c_γ,e_γ[D]) is in E_{γ,K} only if D⊆K, which is impossible as D is infinite, closed and discrete. An initial segment of y which leaves E_{γ,K_n} contains a digit e_γ(x) with x∈D\K_n, and its length is at most its code (`length_le_encode`), so e_γ(x)≤h(n).
So x∈E_δ. This holds for almost all n, D∩K_m is finite, so E_δ∩D is infinite, and §12 gives an accumulation point (the levels δ_l increase to δ).
Different n give different indices if the K_n increase strictly, so "almost all j" gives "almost all n" for the fixed i; neither repeated indices nor different places j(n,i) are needed. For an index<δ of every E_{γ,K}, γ<δ, K⊆Y_δ compact open, let stage α list the K⊆Y_α and γ<α.
The new pieces are restricted to first bit 0. A point x with first bit 0 outside all pieces is outside all C_b, and (E) puts it into a piece at δ. So the partition survives. CH and a Souslin tree suffice for V; ◇* is not used.
*Rows.* As in `realised_qSet_partition` and `realised_qSet_partition_uniformity`: d=ℵ1, partition, Q-set, non(M)=ℵ1 by slaloms, or >ℵ1 by wide trees, and S survives.
*2.5* is correct for the same reason. It gives no value without a tree.

## 4. Section 3

**3.1.** Write p_ζ=(r∪a_ζ,H_r∪H_ζ). For z the condition p_z=(r,H_r∪{z_i}) has a common extension (a,H) with some q_z∈𝒜. O_z={y : no t∈a\r is an initial segment of some y_i} is open, as {f : t⊂f} is closed. If y_ζ∈O_z and the levels of a_ζ are above those of a and above all nodes of T contained in members of H, then (a∪a_ζ,H∪H_ζ)
is a condition below (a,H) and below p_ζ:
* antichain: t∈a\r is not below u∈a_ζ, since u is an initial segment of some y_i; u is not below t by the levels; r∪a_ζ and a are antichains;
* order: t∈a\r is no initial segment of a member of H_r (as (a,H)≤p_z) or of H_ζ (O_z); u∈a_ζ is none of a member of H (levels).
Every f has countably many initial segments in T, as T has no uncountable branch. So the bound c exists. Compactness gives Φ.
*ccc:* z is the limit of the y_ζ; choose ζ with the levels of a_ζ above all nodes of T contained in a z_i **or in a member of H_r**; then for ultrafilter-many large ζ' no t∈a_ζ is an initial segment of a y_{ζ',i}, and the levels of a_ζ' are above the nodes contained in members of H_r∪H_ζ. Then the union is a common extension.
An uncountable antichain: the conditions ({t},∅) are uncountably many, and by the ccc one forces that uncountably many are in G.
"Without a new branch" is true: if p_ζ forces t_ζ in a new branch, the finite sets Φ for the antichains deciding the branch at level α leave finitely many t_ζ|α for almost all ζ, for each α. The nodes below uncountably many t_ζ form a tree of height ω1 with finite levels, which has an uncountable branch in V.

**3.2.** With root (r,n) the points z, including H_r, run over a compact space, so Φ_s and c(s) exist and may be chosen by functions in N. For any p let r be the part of a below δ, which is a finite subset of N. s^δ|n∈N gives c(s^δ|n)<δ≤ the levels of the rest. For P*_X the same holds with r=a|δ, by 8.3: the points of H and of dom a lie in some F_c.
So every condition forces that δ escapes N[G], in every class.

**3.3.** The iterands are Q_Y, Cohen forcing, P*_T, P*_X, and wide trees (cell 7) or big families (cell 3); all keep the guess in the repaired sense, with parity in cell 7. Cardinals and the Q-set are as in 2.3.
SH: a Souslin tree of the last model is Souslin at a stage where CH holds, is a subset of 2^{<ω1} up to isomorphism, and gets an uncountable antichain, which persists. L: as in 8.4, a compact L-space gives one of weight ℵ1, coded by ℵ1 reals, so by a stage below ω2; it is HL there, as an uncountable right-separated family of basic open sets
persists; |Z|≤c=ℵ1; P*_X makes an uncountable discrete subspace, which persists. Contradiction. QED

## 5. Section 5

**5.1.** Let points of level γ be the ordinals in [γ,γ+ω), so that Y_δ=δ for limits of limits.
* s^δ and X are constructed in one recursion. Adding points to H_{n+1} does not harm the guess.
* The point of S_β\K_n exists: K_n is compact, so contained in some Y_{δ'}, δ'<δ. If S_β⊆K_n then cl S_β⊆K_n, but points of level >β and ≥δ' are in cl S_β.
* Q_l is clopen, since a compact set is in some K_m and meets finitely many K_{n+1}\K_n; the Q_l partition Y_δ. For β<δ, β∈H_n for almost all n, so Q_l contains points of S_β outside each K_m. So t_l∈cl S_β, and Q_l is not compact. {t_l}∪Q_l is the one-point compactification of Q_l. X is Hausdorff.
* In W: a compact subset of X is covered by finitely many U_x, so "contained in no compact set" gives F(s)≠∅ for all s, and F∈N. For each l, F(s^δ|n)⊆H_{n+1}⊆K_{n+1} for infinitely many n∈A_l, and F(s^δ|n) is outside K_n. So D meets Q_l outside each K_m, and t_l∈cl D. So cl D contains S_δ and every point of level >δ.
  "Every point of level >β is in cl S_β" is a statement on a base from V, so it holds in W.
* An infinite closed discrete countable D would be contained in no compact set, but cl D=D is not co-countable. So X is countably compact. Perfect normality: compact sets lie in an open countable metrizable Y_γ; a co-countable closed set is a G_δ as its complement is countable; of two disjoint closed sets one is compact.
  X∪{∞} is a compact S-space, not perfectly normal at ∞. QED
Remark: with 3.2 this X survives P*_T for every Souslin tree T of an intermediate model. So the pairs (T,X) of attempt B in section 4 do not occur for this X. Attempt B's failure point concerns the space of §7.

**5.2, Q S.** The iteration of 3.3 for cell 7 with "all classes": Q_Y, Cohen, wide trees, P*_T, P*_X all allow n in a prescribed infinite set of V. So N, K fail and L holds. The row is as in 3.3.
**5.2, plain S.** Finite supports, all iterands ccc, so the repair of 2.1 is not needed.
* *Narrow sets:* for root (stem, width) the conditions form a compact space, so finitely many conditions deciding F(s) meet every condition with this root. So every condition forces that δ escapes.
* *Limits:* p∈P_α arbitrary, α∈N. The support of p has no element in [β,sup(N∩α)) for some β∈N∩α. In V[G_β], p|β∈G_β, let r_s∈N[G_β] be tail conditions deciding F(s). Their supports are finite subsets of N∩[β,α), so disjoint from the rest of the support of p. So r_s and p are compatible for s=s^δ|n, for infinitely many n in each class. Successor steps are immediate.
* *No uncountable Q-set:* property 3 of §8 for P*_T. C*={(u,z) : p_z forces u∈C} is closed: a condition (a,H)≤p_z forcing C to miss a neighbourhood of u is compatible with p_{z'} for z' near z, by openness of O_z. For the p_ξ with large ξ: let 𝒜 be the countable union, over σ, of antichains deciding C∩[σ]=∅. For q=(a_q,H_q)∈𝒜, p_y is
  compatible with q if and only if r∪a_q is an antichain, no member of a_q\r is an initial segment of a member of H_r∪y, and none of r\a_q of a member of H_q. So the witness is a_q∪r, whose levels are bounded over 𝒜, and compatibility of q with p_{y_ξ} gives compatibility with p_ξ. So (u_ξ,y_ξ)∈C*, and the end of the argument in §8 applies.
* cov(M), non(M)>ℵ1 by Cohen forcing and narrow sets; s=b=ℵ1 by 1.2; SH by P*_T; L as in 8.4; 2^{ℵ1}=c=ℵ2 as V satisfies GCH. QED

## 6. Theorem 6.1

*HL.* If K (computed in the extension from its projections) is not HL, there are basic clopen U_α, α<ω1, with U_α∩K not contained in O_α=∪_{β<α}U_β. Countable sequences of finite objects on ω1 are coded by reals and a countable ordinal, so O_α∈V. ν(O_α) is constant from some δ on. For α≥δ, U_α∩F, F=K\O_δ, is a compact null set, so it misses the support M
of ν|F, and is a compact open subset of F\M. This is open and null in F, so second countable, and has countably many compact open subsets in V. The sets U_α∩F, α≥δ, are pairwise different, as U_α∩F⊄O_α and inclusions of this kind are absolute. The injection from ω1\δ into a countable set of V is a contradiction. QED
*Not separable.* Given HL, the text is right: a point d is the only point of K with a certain restriction to a countable A⊆ω1; A and d|A are in V, so d∈V. A sequence of points is coded by a real, so it is in V.
*Replacement for the citation.* Under CH take the space K of `perfect-normality.md`, section 10, with c_δ∈V Cohen over the δ-th countable submodel (the remark on models of CH there; Repair C of `perfect-normality-check-2.md`). It was shown that K is HL, and that for a closed null x⊆K_ε, x_δ∩N_δ=∅ for all but countably many δ. K is HL, so a closed null set of K is the
preimage of such an x. Its projection to some K_δ is injective, so it is metrizable. An open null subset G of a closed set F is locally compact and Lindelöf, so it is covered by countably many open sets with compact null closure in G. So it is second countable. The proof of HL above applies; it does not use that ν is strictly positive.
Let q_δ have last coordinate 1 at stage δ, Z=cl{q_δ : δ<ω1} and F_α=cl{q_β : β<α}. In the extension Z is HL, so countably tight, so Z=∪F_α. A countable dense set would be in one F_α, but q_α∉F_α. So Z is a compact L-space there, without the argument on new points. QED
So 6.1 uses only results proved in these files.

## 7. The yaml entries not marked checked

Codes compared with `universe-properties.yaml` and the cells and rows of `universe-combinations.yaml`.

| Entry | Row | Result |
|---|---|---|
| guess-qset-large-splitting-tree | 3 Q T | right (2.3 with repair) |
| guess-qset-narrow-tree | 7 Q T | right (2.3 with repair) |
| guess-qset-no-partition-uniformity-tree | 11 Q T | right |
| guess-qset-no-partition-tree | 12 Q T | right |
| lines-qset-partition-uniformity-tree | 11P Q T | right |
| lines-qset-partition-tree | 12P Q T | right |
| guess-qset-narrow-no-compact-l-space | 7 Q S | right (3.3, 5.2 with repair) |
| guess-narrow-no-compact-l-space | 7 plain S | right; Me, ~Z, ~Pa are left out and hold |
| guess-qset-large-splitting-no-compact-l-space | 3 Q S | right; it rightly gives no value of N |

They can be marked checked once the repair of item 1 is in the text. The commented rules OZ => SO and OZ => ~N are right: compact subsets are countable, and an infinite closed discrete set would contain a countable one that is neither compact nor co-countable.
In section 8 of the manuscript the values agree with these entries.

## 8. The big-families proof in section 12

The new text was compared with section 6 of `perfect-normality-check-3.md` and reconstructed again.
* *Lemma A* is complete. Z*=Z^ω with m=0; the members of W_k, k≥n, contain members of Z_n, so all but finitely many members of Z^A do. In the proof of the existence of x, keeping only the far members of the family of d is what makes e_n good. (ii) by `Big.finite`.
* *One step.* Φ∈N as all choices are made by functions in N of the finite sequence a. For the new nodes (Z_{i+1},S(s,s∪x)) is a condition by (i) if min z>m(s,s∪x) for z∈Z_{i+1}: **say that the numbers used include these m(s,t)**. For old nodes it is a condition as members of Z* contain members of Z_i. Different s give different new nodes.
* *Limit.* Z_q is big (given k colours, two of k+1 late steps have members of the same colour). If s<z∪z', s was made at step i or earlier, so s∈T_{i+1}⊆T_j, and x(s,z') works. Each member of Z_q contains one of Z_0.
* *Genericity.* With w meeting I_j and a later I_l, t=w∩(I_0∪…∪I_j) is new at step j; nodes of r above w have the same part up to I_j, and lie in S_{j+1}(t) by induction on later steps; members of the family of r beyond I_j contain some z∈𝒵_{i'}, i'>j, so a member of Z_{j+1}. So r is compatible with the chosen condition, which is in N∩D_0∩…∩D_j.
The version for names of finite subsets of ω1, used in 1.3, is the same with unions in place of maxima. So cell 4, power T and plain T, stays confirmed.

## 9. Order of lemmas for Lean

**A. 5.1 (shortest; no tree).** 1. `SubOstaszewski/System.lean`, `Stage.lean`: a row at a limit of limits with countably many t_l and Q_l=∪_{n∈A_l}K_{n+1}\K_n; the successor row is `splitRow`. 2. Guess: `DiamondStarIn` from `exists_ctm_constructible` and `diamondStarIn_of_satisfies_axL`; joint recursion for s^δ and X; output a system in M with
the invariant on levels. 3. "δ escapes N in all classes" and the closure theorem; then `IsSubOstaszewski`, `CountablyCompactSpace`, `ExistsCountablyCompactSubOstaszewskiSpace`, `op4864_of_exists`, `op4997_of_exists`.

**B. 5.2, plain S.** 1. 8.3 and 3.1 as one lemma: finite predense sets for all conditions with given root and size and late rest. 2. 3.2; narrow sets from `RandomTreeIteration/Narrow.lean`. 3. Escape along finite supports: successor and limit, over `fsIter_hasCCC`, in the pattern of `SubOstaszewski/Iteration.lean`. 4. Property 3 for P*_T and P*_X.
5. A book with Cohen, narrow, P*_T, P*_X, in the pattern of `Forcing/RandomTreeIteration`. 6. L by reflection of a weight-ℵ1 L-space. 7. With A: L, not N, not K.

**C. 2.4.** 1. S(a) with the changed limit step (E_δ into Q_0), from `SubOstaszewski/Tree.lean`. 2. `PartitionTight/Stage`, `System`, `Ground` for a family with first bit: pieces, singletons and E_{γ,K}, jointly with 1 and the tower; output `Setting` and for each suitable N a line with `IsLine`, `Fast` and `Covers` for points with first bit 0.
3. (E) from `positive_nodesOf` and the proof of `Meets.covered`; `length_le_encode`. 4. A form of `covered_iterate` for points with first bit 0, from `preservesLines_iterate`; then `closedPartitionIn_of_covered` for the subfamily. 5. `withCodes_preservesLines`, `supplies_codes_preservesLines`, `supplies_wide_preservesLines`,
`souslin_iteration_of_step`, `withCodes_last_model`: as in `exists_ctm_souslinTree` and `exists_ctm_souslinTree_uniformity`. 6. Accumulation points for countable D; `op4864_of_exists`.

**D. 2.3, cells 12 and 11.** 1. Escape and preservation in the pattern of `ProperPreservation/{FixedSuccessor,FixedLimit}.lean`. 2. Lemma F from `FinitelyDecisive` (`supplies_thin_finitelyDecisive`). 3. 2.1 for `codePoset` (here `codePoset_isProper` applies). 4. The guessed tower satisfies `IsTower`; `Setting`. 5. C1 with E_δ from the guess.
6. Rows from `withCodes_last_model`; wide trees for cell 11. The tree is preserved by `supplies_task_preservesSouslin`, `supplies_wide_preservesSouslin`, so 2.2 is not needed.

**E. 2.3 and 3.3, 5.2 Q S, cells 7 and 3.** 1. The coding poset without the gap clause. 2. The lemma of 2.1 above for iterands that are not assumed proper, with the ℵ2-chain condition and ω1; the present theorems assume `CSIterAllProper`. 3. 2.2. 4. For cell 3 Lemma A and the limit (`FilterMiller/Finite.lean`: `exists_ultrafilter`, `Big.finite`;
`Skeleton.lean`: `Cond.exists_longer`). 5. Cardinals by 1.2. 6. For S rows B1, B2, B6.

**F. 6.1.** 1. Section 10's space under CH, with "x_δ∩N_δ=∅ for late δ" for closed null x. 2. Closed null sets are metrizable, open null subsets of closed sets second countable. 3. HL in an extension with the same reals and ω1. 4. Z is not separable.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
