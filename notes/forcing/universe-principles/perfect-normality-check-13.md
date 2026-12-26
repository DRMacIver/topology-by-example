# Perfect normality, check 13: independent reading of `perfect-normality-12.md`

23 December 2026; second reading of part 12 begun 03:35:01 UTC, finished about 03:41 (`date -u`). Nothing was compiled.
Marks: READ, MEMORY (not looked up), MINE (my own argument, no second reader). "9, x.y" and "12, x.y" are numbers of parts 9 and 12.
L was read in `Definitions.lean`: every perfectly normal compact Hausdorff space `X : Type` is separable.

## 1. Errors first

No statement of the results is false, and every gap found is closed below. Five places need a repair.

1. **2.1: the empty sequence must be excluded from Γ.** As written, (α,∅,{∅}) is a condition: no member of A=∅ extends ∅. Below it A_G is empty, and the density argument of 2.3 fails. Repair in 4.1.
2. **5.3: the choice of c is circular.** c is chosen for "these countably many families" E_{f,g}, but the states f come from the strategy, which depends on t⃗|c. Repair in 6.2: close the set of states first.
3. **5.4: "every f is outgrown by some B_i" is too weak.** 5.3 needs the set B_δ with δ=N∩w1 itself. If only a later B_i outgrows the functions of N, the values on A_j, δ<=j<i, cannot be made right. Repair in 6.3: make B_δ outgrow the first δ functions of an enumeration.
4. **3.1, 3.4: details.** The localised condition is not literally below (T'',F''), and the sets [u_j] must be disjoint. Repairs in 5.
5. **2.6: A_G has uncountably many minimal elements**, so "level" in part 9 must be read as length. Written out in 4.2.

| Step | Verdict |
|---|---|
| 1.2 dichotomy | CORRECT |
| 1.3 case (M) | CORRECT (absoluteness written out in 3.2) |
| 1.4 Q_K, Claim, proper, bounding, effect | CORRECT |
| 1.5, Theorem B | CORRECT, given the standard theorems on countable supports |
| 2.1 | CORRECT AFTER REPAIR (4.1) |
| 2.2, 2.4, 2.5, 2.8 | CORRECT |
| 2.3 | CORRECT with the repaired 2.1 |
| 2.6 | CORRECT AFTER REPAIR (4.2) |
| 2.7, Theorem C | CORRECT |
| 3.1, 3.4 | CORRECT AFTER REPAIR (5) |
| 3.2, 3.3, 3.5, 3.6 | CORRECT (3.6: density in the iteration, not in one iterand) |
| 4.1, 4.2 | CORRECT |
| 4.3 successors and limits | CORRECT; the limit step is written out in 6.1 |
| 5.1, 5.2 | CORRECT |
| 5.3 | CORRECT AFTER REPAIR (6.2) |
| 5.4 | CORRECT AFTER REPAIR (6.3) |
| 5.5 | CORRECT |
| Section 6 (open rows) | not a claim of proof; not checked |

So L fails in the six rows without a Souslin tree of cells 11 and 11P, and holds in 11 Q S and 11P Q S.

## 2. Search for contradictions

*Is L impossible with d=aleph1?* The rules and theorems of the project which refute L are BN, ~O, ~M and CN (cof(N)=aleph1). CN implies ~M, and Theorem B has non(M)=aleph2, so none applies. Plebanek, *Musing on Kunen's compact L-space* (arXiv 2012.01849), has a compact L-space from the same hypothesis (abstract and search summary only; the paper was not read). Kunen's space carries a strictly positive nonseparable measure: it falls under case (M), and a measure algebra destroys it. Two web queries showed no construction from d, b or cov(M)=aleph1 alone. This is a short search, not evidence that none is published.
The values file already has L with b=aleph1 (cells 3 and 7) and with cov(M)=aleph1 (cell 9), so only d is at stake.
*Must L hold in these cells?* No: Theorem A of part 9 (checked in check 12) has d=aleph1<non(M), SH and ~L.
*Does 1.4 prove too much?* Three tests.
(a) Moore's L-space exists in ZFC and is defined from data which survive, so no extension with the same w1 destroys it. In a compactification K of it, K is not ∪E_d. A point mass outside ∪E_d gives case (M), and 1.3 then says nothing. So the hypothesis K=∪E_d is what excludes this space, and it is used exactly there. No conflict.
(b) A Souslin line: case (Q), and the poset destroys it, as the specialising poset of part 9 does. No conflict.
(c) The space of part 9: it is destroyed, but in Theorem A it was never treated; (O^m) fails after Q_K. No conflict.

## 3. Section 1

**3.1 (1.2).** If (Q) fails for n and E, each finite sequence from E has a point in at least k/n of its sets. So the value of the finite game is >=1/n for each finite subfamily (rational weights are dense, and only finitely many types of points matter). For closed W the weak* limit has μ(W)>=limsup. ∅∈E is harmless: (Q) is then trivial. Fewer than k/n sets for each of n points leaves an index over.

**3.2 (1.3).** μ(E_c) is increasing in c, hence constant from some c0. K is HL, so K\E_c is a union of countably many basic open sets O_i∩K. This is absolute: a basic closed box which misses E_c is covered, within K, by finitely many O_i. As ν(E_c)=0 the generic point lies in some O_i, so in no E_c. In a later extension in which K is HL, K is first countable, so ∪E_c is closed; it contains the dense set {x_d}, so it is K, a contradiction.

**3.3 (1.4).** I rebuilt the proof with traces.
*Edges.* R(x_d)⊆d+1, so an edge {e,d}, e<d, is decided by the trace of x_d. A new point d>=α_p is therefore forbidden only the values of y∈R(x_d): one trace and one number per filled point. So 9, 5.3 carries over, with cost at most j+1.
*E has members above every c.* The ρ of w lies above δ, so for each c∈N the universe has a member of E above c; N has one by elementarity, and hence "for all c" holds in N and is true. If ρ=∅, (Q) is trivial.
*Glueing.* The rank of s in C is well-founded, all successors in C are kept at the inner nodes, and p_j has the same functions as q there. The roots η_w∪ρ_i are allowed because ρ_i∩α_{p_j}=∅ in the definition of E. 5.1(b) needs that M traces together miss some ρ_i: this is (Q) for n=M. The result is a finite tree and finitely many members of N, so it is in N.
*Contradiction.* In q° only nodes above s are dropped. At w∉C the dropped successors have norm <M, so >=2M-M>=1 is left. The node v of r has root function η_w∪ρ with ρ∩δ=∅ because α_{q°}=δ. Correct.
*Fusion.* p_i with norms >=2M_{i+1} from level h_i, the Claim with M=M_{i+1}, then h_{i+1}. This gives finitely many values, in N, for each name in N. Conditions are countable objects over w1, so there are aleph1 under CH.
*Effect.* For e<d in one colour class x_d∉cl U_e, and x_e∈E_d misses U_d. So U_d isolates x_d. Correct in each later model with the same w1.
**Unlike 9, 5.5, this uses no invariant and not even that K is HL.**

**3.4 (1.5).** The passage to K' is absolute: coordinate d is 1 at x'_d and 0 on E'_d. The sequence (x'_d) is aleph1 reals. In the stage model K' is the closure of the same points; z∈K' lies in some E'_d in the last model, hence in the stage model. A right-separated family of the stage model stays one, so K' is HL there and at each later stage where it is listed. There are aleph2 triples in all. non(M)>=cov(N)=aleph2 by the random reals. QED

## 4. Section 2

**4.1 Repair of 2.1.** *Require that the members of Γ are nonempty sequences.* In 2.2 take γ>=1 in "add b|γ to Γ"; the rest is unchanged. In 2.3 an ordinal which is the first value of no member of A or Γ exists, since cl(A) has a countable first level. Then no member of c⌢S extends a member of Γ, and density holds.

**2.2, rebuilt.** If no stronger condition in N forces ḃ|γ≠t|γ for any γ<δ, then a_m forces ḃ|γ=t|γ for each γ<δ (t|γ∈N, as levels of cl(A_n) are countable), so by elementarity it decides ḃ. The countably many t∈cl(A_n)_δ, n<w, are all avoided, so ḃ|δ∉cl(A_w), and it may be promised. Correct.
**2.5.** A_n and h(A_n) agree below δ, not only below α_n, so the union is an extension of all a_n and h(a_n). Correct.

**4.2 Repair of 2.6.** Let S_{<c} be the set of members of A_G of length <c. It is countable, a longer element is never below a shorter one, and there is no uncountable chain. With "level" replaced by "length":
- 9, 4.2: if s_ξ(i) is comparable with s_η(j) for almost all η (in an ultrafilter), then it is below it for almost all η. So any two s_ξ(i), s_ξ'(i) are below one element, and one gets an uncountable chain.
- 9, 4.1: V¹,V² can be shrunk to force incomparable elements into ḃ. Otherwise each element possible below V¹ is comparable with each element possible below V². Two elements possible below V¹ are then below one longer element possible below V², so they are comparable; they form an uncountable chain of the ground model.
- 9, 5.3 and 5.5 use only that S_{<c}, c∈N, is contained in N. QED

**2.7, 2.8.** The iterands have the aleph2-pic, so CH holds at the stages and the iteration has the aleph2-chain condition (MEMORY: Shelah). 2^{aleph1}=aleph3>c excludes an uncountable Q-set. In 2.8 there are no new w1-sequences. Correct.

## 5. Section 3

**3.1 Repair.** Let (T*,F*) come from (T,F) by replacing T^t by T'' and adding {C∩[t] : C∈F''}. If (T_1,F_1) is stronger than (T*^t,F*), then (T_1,F_1∪F'') is a condition, since C and C∩[t] have the same trace on [T_1]⊆[t]. So (T*^t,F*) *forces* (T'',F'') into the generic filter. This is all that is used.
**3.2, 3.3.** For x_t∈C∈F_m, C is in N as a member of a countable set in N; the task (t,C) is met at infinitely many later splittings. A branch of the limit which is not an x_t passes nodes t° formed arbitrarily late. The alternative for (Ė,t⃗) at t° is final. Correct.
**3.4 Repair.** Thin out the sequence (Q_j,F_j) so that t_{j+1} is longer than the place where u_j leaves x. Then the [u_j] are disjoint and converge to x. C∈F with x∈C is missed by almost all [u_j]; C∩[u_j], C∈F_j, does not contain x and misses the other [u_i]. So F' consists of sets nowhere dense in [T']. In the final fusion f(i) has one value on the parts which leave x_t beyond some k, so finitely many values by compactness. QED
**3.5.** Members of h(F_m) through x_t belong to a countable set of coded closed sets, which h fixes. Correct.
**3.6.** In a single poset 𝒫 it is not dense to contain all pieces: a condition T may lie inside one piece. In the iteration it is dense: given p, take a stage outside the support of p, and put (T, all pieces) there. This is how the notes state it. A partition of [0,1] pulls back to 2^w, so there is none of [0,1] either.

## 6. Sections 4 and 5

**4.2.** Each real x of the last model lies in a good N[G], and ξ→e_ξ(x) is in it if x is in no piece; goodness at s_δ|(n+1) puts x into a piece added at δ. To get a partition of [0,1], let the points C_n be the sequences which are eventually constant; then the images of the pieces are disjoint.

**6.1 (4.3 at limits), written out.** Induction on b: (*) holds for P_b/G_a, all a<b. Let N[G_a] be good and let (p_σ), Θ_i, k_i be as in (*). Take a=a_0<a_1<..., cofinal in b (for a successor stage a_1=b-1, a_2=b).
In V[G_{a_1}] define p¹_σ=p_σ as long as p_σ|a_1∈G_{a_1}, and then any decreasing deciding continuation with restrictions in G_{a_1}. Its value function Θ¹ has a P_{a_1}-name in N[G_a], and p_σ|a_1 decides Θ¹_i(σ|j)=Θ_i(σ|j), j<=|σ|. Apply (*) for P_{a_1}/G_a to the system (p_σ|a_1) and these names: for all large n' there is a generic q_1<=p_{s_δ|n'}|a_1 which forces N[G_{a_1}] good and Θ¹_i(s_δ|m)<=z_δ(m), m>=k_i. Put p_1=p_{s_δ|n'}.
To add a name Ψ̇ and a dense set, take in N[G_{a_1}] for each switch time m and each σ, |σ|=m, a system below p¹_σ which first enters the dense set and then decides all names, the new one included. The maximum over the switch times of the values is a function in N[G_{a_1}], so it is below z_δ from some n* on. Switch at n*: the old values up to n* are those of Θ¹, the later ones are below z_δ, and the new name gets k=n*+1. Repeat. The union of the q_n is below all p_n, and p_n decides the names at s_δ|m for m up to a bound which tends to infinity. QED The same proof works for finite sets of ordinals.
*Random forcing.* After a switch at m only the steps after m cost measure, at most 2^{-m-1} of the condition at the switch. The switch times increase strictly, so the product of the remaining fractions is positive.

**5.2.** Before the starting time finitely many z_δ(i) may be in the domain. This does no harm: the limit is undefined on almost all of B_δ. A_{b_δ(i)}∩B_δ is finite, so the values there are right almost everywhere.

**6.2 Repair of 5.3.** *(1)* For E∈N, E⊆Ob(u⃗), there is c_E∈N such that: if r⃗ has height >=c_E and r⃗⊆r⃗_o for some o∈E, then some o*∈E of height <c_E has o*→r⃗. (Take c_E=N'∩w1, E∈N', and use 9, 2.2 for o: the set a_{o*} is contained in N'.)
*(2)* In N let Φ be a countable set of states which contains the states at which the strategy may start, and is closed under all operations of the strategy: for f∈Φ, each assignment g and each task Ė, for *every* o*∈E_{f,g} of height <c_{E_{f,g}} (countably many) one extension of f∪g which forces o*∈Ė; the decisions of names; the filling on the finitely many A_b fixed at the switch.
*(3)* Now let c∈N, c<δ, be above all c_{E_{f,g}}, f∈Φ, and v⃗=t⃗|c∈N. Whether o*→t⃗ holds for o* of height <c depends on v⃗ only. So "extend by the first o*∈E_{f,g} of height <c_{E_{f,g}} with o*→v⃗, if there is one" is a strategy in N which stays in Φ. If there is none, by (1) no extension of f∪g forces an o∈Ė with r⃗_o|δ=t⃗. The rest is as in the paper. QED

**6.3 Repair of 5.4.** Let {g_ξ : ξ<w1} be all functions w→w of L. *For limit δ choose B_δ such that its increasing enumeration z_δ satisfies z_δ(n+1)>=g_ξ(z_δ(n)) for almost all n, for each ξ<δ, and B_δ⊆*B_j for j<δ.* In each stage model let N be a countable elementary submodel which contains (g_ξ) and (B_i). A function m'∈N on finite sets of numbers is below g(max) for some nondecreasing g∈N. As the iteration is bounding, g is dominated by some g_ξ, with ξ∈N∩w1=δ by elementarity. So z_δ outgrows m' for the same δ. 5.3 uses nothing more, as its indices are handled by i*. So the coding posets are proper, bounding and preserve (O^m) at every stage. In the ground model of 5.5 one can ask for this and for 4.1 together. QED

**5.4, 5.5.** 2^{aleph1}=aleph2, so all Y⊆w1, all trees and all triples (K,(x_d),(U_d)) are listed. In (b) the posets of 1.3 (ccc measure algebras) and 1.4 satisfy (*), so the partition survives together with L. SH in (b) follows from L.

## 7. What is used from part 9
- 2.1, 2.2: Theorem C, 3.3, 5.3. 2.3: limits, and 2.4 of part 12. 2.4: random forcing. 2.6: the space.
- 3.1: the ground model of "L fails"; (T5), (T7) are absolute. 4.1-4.3 and 5.5: Q_S and Q_{A_G}, with 4.2 above.
- 5.1-5.4: norms, filling, fusion, also in 1.4; I rechecked these with traces. 9, 2.5 is not used.
**Theorem B, and L in 11 Q S and 11P Q S, use only the pattern of 5.1-5.4**, so they do not depend on Theorem A. "L fails" depends on part 9, which check 12 finds correct after a small repair. I took part 9 as given.

## 8. Entries and limits
Eight entries in `values-perfect-normality.yaml`, `checked: true`. N is not claimed in any of them; ~K follows from b=aleph1 (Lean).
Tested with the clauses of `tools/universe_rows.py` at the level `paper`, reading the values files from `work/`: each entry is satisfiable and fixes all 13 exact values, namely those of the row named in it.
From MEMORY: the theorems on countable supports (properness, bounding, aleph2-pic), minimax, cov(N)<=non(M), Judah and Shelah's poset. The sources were not opened. READ: parts 9 and 12, check 12, the notes on partitions, Q-sets and lowering the power, the L entries of the values file. Not read: the Lean of `PartitionPromise` and `BoundedQSet`; parts 13 and 14 beyond their first page. The repairs in 4-6 are MINE and have no second reader.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
