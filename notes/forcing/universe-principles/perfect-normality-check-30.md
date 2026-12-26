# Referee report on `perfect-normality-24.md`, and on the corrections in `perfect-normality-21.md`; the open question

23 December 2026. Read: part 24 in full; part 21 in full, against `perfect-normality-check-28.md` ("check-28"), sections 1 to 7; part 11, section 1; the Lean statement of WB (`Theorems/BorelGuesses/Principle.lean`). Nothing compiled, no literature search: Miller's theorems were not looked up. "Part n" is `perfect-normality-n.md`. Section 5 is NEW HERE and has had no second reader.

## 0. Errors first
**No theorem of part 24 is wrong, and no gap matters.** Small repairs:
1. **Theorem C, step 3.** The text secures a pair in trouble only "if it is still in trouble" when its turn comes. A pair which an earlier flip has freed by chance must also be secured by a finite part, which is added to e; otherwise a later flip could undo it. The sets e_β minus R_i and all roots avoid B, so nothing else changes.
2. **Lemma 4, order of the steps.** p1 is first replaced by its union with the conditions q'. This union is a condition, as a common extension contains both. The sentences (2) which it adds are about points and stages in N and are justified inside q'. So one round is enough.
3. **Theorem B.** p̂' has to be extended once more, so that the finite set a of decided values g(i), i<ξ, forces σ⊂ẏ. This extension may add sentences at stage λ only. The text says so, but q must be chosen after it.
4. **Proposition 2.** With labels that need not be different, "the u_γ are pairwise different up to a countable set" needs a proof: otherwise uncountably many γ lie in fibres with at least two members, and a set A that splits all these fibres is coded by no F. Then the claim is right.
5. **3.4.** The proof does not use that c is generic: for every g, g(ξ)=1 iff K_ξ⊆F_n for some n. So one step codes every g of the model on the same set {K_ξ}.

| Item | Verdict |
|---|---|
| Lemma 4 | CORRECT (2) |
| Theorem A | CORRECT |
| Theorem B | CORRECT (3) |
| Theorem C, with step 3 | CORRECT AFTER REPAIR (1) |
| Propositions 1 and 2 | CORRECT; CORRECT (4) |
| 3.4, the Q-set from E†_g | CORRECT (5) |
| 3.3, "exact stop" | The stop is not final: section 5 removes this obstacle and meets another one |
| Part 21, Theorem 2 and Proposition 8 as corrected | CORRECT |
| Entry `miller-sigma3-tree` | stands, `checked: true` |

## 1. Lemma 4 and Theorem A
*The poset.* The only conflicts are (0)/(1) and (1)/(2). x∈W_n without a sentence (2) can be destroyed by (1) with a new m. So x_i∈W_n iff the sentence (2) is in the generic filter, and Y=X∩∪W_n. Each W_n is G_δ, so Y is relatively Σ⁰₃. Knaster: equal (0) parts, and disjoint points outside the root. CORRECT.
*Not WB.* A_γ, the set of codes b whose Σ⁰₃ set contains x_γ, is Borel, and each g:w1→2 is some Y_ν. This refutes the Lean statement of WB as it stands, for all γ. CORRECT.
*Lemma 4.* p⊆p̂, since sentences of p are about points and stages in N. A kept sentence (2) at a stage ν∈N, ν≠λ, is about some x_i, i<δ, and is justified by some q'∈N contained in p1; q' is finite, so it is contained in N and kept. In p1∪q a conflict (1)/(2) concerns a point and a stage that occur in q, so both in N, and there p̂ has kept everything. Conflicts (0)/(1) use no sentence (2), and p̂ has kept all (0) and (1) at stages in N. CORRECT.
*No Q-set.* "x_ξ∈W_0" is dropped, so "x_ξ∉U_{0,m}" with a new m can be added. The strings z_ξ|k are in N although z_ξ is not, so q∈N exists. CORRECT. It gives: no uncountable set of reals of W_λ has D coded on it up to countably many errors.
*Values.* E, ~O, ~WB as proved; cov(M)=c=aleph2 gives R, Me, ~BN, ~Pa; ~Co from the tree; 2^{aleph1}=aleph2 from GCH.

## 2. Theorem B
The label ẏ=y_{g|ξ} is a Borel function, coded in W_λ, of g|ξ. The set D, read from the sentences with n=0 at stage λ, is Cohen generic, and a condition decides exactly the g(i) for which it contains "x_i∈W_0" or some "x_i∉U_{0,k}".
r=p1∪q∪a': conflicts between a' and p1 could be (1) of a' with (2) of p1 about x_i, i<ξ. These sentences (2) are kept in p̂, for i<δ by the general rule and for δ<=i<ξ by the exception. The others are (2) or (1) of a' against (1) or (0) of p1 at λ, all kept. a' needs no justification, as Y_λ=X. So r is a condition, and it forces contradictory facts. CORRECT.
N and T give BC\*\_B (part 21, Proposition 1, confirmed in check-28 after repair), so N fails.

## 3. Theorem C
*Two readings.* c^B is Cohen over W, W[c^B]=W[c], and Q is defined from W[c]. For names in N, c^B|δ=c|δ gives the same strings, the same promised reals and the same equalities g_i=g_j. Names F[n] use only coordinates g_i named in N, so the rest of p1 may be dropped.
*Step 1, 2.* g_i(γ) is decided by a finite part of c. So below a fixed ζ_i only countably many single flips matter. The Δ-system and J_i are taken in W[c]; J_i can avoid all roots since only countably many roots are concerned. c(ξ)=1 holds for uncountably many ξ. CORRECT.
*Step 3.* If (i,s) is in trouble after the flip of ξ, then ξ∈V_i; so V_i is not countable by the choice of ξ, and g_i has not changed below ζ_i, so γ>=ζ_i. Every later flip is at a β∈J_i with γ_β<ζ_i<=γ, and c^B agrees with c on e_β. So g_i^{c^B}(γ_β) has the value forced by c|e_β, and the flip changes it. This breaks the equality with s below γ. All flips are at places >=δ. CORRECT with repair 1.
*Step 4.* The conflicts are only between strings and promised reals at the same coordinate and n, and these data are the same in both readings. Each promised real is allowed at its coordinate in each reading. CORRECT. *Test:* the argument uses that a label determines s, so it does not refute Q-sets.

## 4. Part 21 as corrected
All changes asked for in section 7 of check-28 are made: BC\* and BC\*\_B are separated; the consequence for N is withdrawn; "this plan defeats itself" is in 1.2(a) and 1.16; Propositions 5 and 8 and item 1.10 have the repaired statements and proofs. Theorem 2 (BC\*, T, no uncountable Q-set; WB holds, N fails) and Proposition 8 for (p_ξ)∈V are CORRECT as they stand now.
Left over, harmless: in the proof of Theorem 2 old labels still get strings, though with λ as in 1.15 they are reals of W_λ.

## 5. The open question: N, T and no uncountable Q-set   (NEW HERE, no second reader)
**Not settled.** What I have is on the refuting side, for BC\*\_B only: the obstacle of 3.3 (a promise that is a name) can be removed, and a different one remains.

**The labels.** Here y is fixed in W, in N, one-to-one, and *continuous* on each 2^γ (for example a code of γ together with s copied to ω along an enumeration of γ). This is needed: Lemma H shows "y_s avoids a string" by a finite part of s, which fails for labels that are only Borel. So Theorem D is for continuous labels; a consistency proof of BC\*\_B may choose them.

**The iteration.** E\*\*_g is E\*_g with promises for labels only: conditions (t,H), H a finite set of (s,n), s∈2^γ, with s≠g|γ or g(γ)=1, and no σ with (σ,n)∈t is an initial segment of y_s. It codes g along its labels and is σ-centred. The level γ of each promise is part of the condition.
P is the finite support iteration of C (adding c∈2^{w1}) and of posets E\*\*_{h_ν}, h_ν a P_ν-name for a colouring. (Further Cohen steps cause no difficulty.) N is countable and elementary, δ=N∩w1, and contains P, p, a name of F=∪F[n], and the reals z_ξ∈W are given in W. G1 is generic, p∈G1.

**Hats.** Let p1, p̂ be conditions of P_ν with
(\*) *every q∈N∩P_ν compatible with p̂ is compatible with p1.*
(\*) stays true if p̂ is extended. Let s_1,…,s_k be the names of the promises of p1 at step ν∈N, of levels γ_1,…,γ_k. For q∈N compatible with p1 let K(q) be the closed set of all x∈∏2^{γ_j} such that each finite part of x is forced to be part of (s_1,…,s_k) by some common extension of p1 and q. K(q) is not empty, and it decreases with q.
If G∋p̂ is generic, G∩N is directed; so K=∩{K(q) : q∈G∩N} is not empty, by compactness.
**Lemma H.** *Let p̂ force that x=(ŝ_1,…,ŝ_k)∈K and that each ŝ_j is allowed at h_ν (ŝ_j≠h_ν|γ_j or h_ν(γ_j)=1). Then p1 with its data (t,{s_j}) at ν, and p̂ with (t,{ŝ_j}) at ν, satisfy (\*) for P_{ν+1}. This remains so if p̂ gets further promises at ν.*
Proof. We may assume that p1 decides finite parts of the s_j which show that they avoid t; then the ŝ_j avoid t. Let q∈N be compatible with the new p̂, and G a generic set for this. The strings t_q of q avoid all ŝ_j, by a finite part x0 of x. Some q''∈G∩N below q|ν decides finite parts of the labels of q which show that they avoid t. As x∈K(q''), some common extension of p1 and q'' forces x0 to be part of (s_j). It is a common extension of p1 and q|ν below which the union of the data at ν is a condition. QED
So a promise may be transferred although it is a name. What remains is that the hats be *allowed*.

**Types.** For u∈P_ν and ζ<w1 say that u *N-decides h_ν|ζ* if for each β<ζ the set of the q∈N∩P_ν such that q and u together decide h_ν(β) is predense below u. This passes to extensions of u. For ν∈N one of these holds for G1:
(I) some u∈G1 N-decides h_ν|ζ for all ζ; (II) for some ζ_ν no u∈G1 N-decides h_ν|ζ_ν; (III) neither: each ζ has its u∈G1, but no u serves all ζ.

**Theorem D.** *If type III does not occur for any ν∈N, then p does not force "z_ξ∈F iff c(ξ)=1" for all but countably many ξ.*
Proof. Suppose it does, for ξ>=θ. Let 𝒰⊆G1 be countable, closed under common extensions (in G1), containing p, a u as in (I) for each ν of type I, a condition forcing (II) with its ζ_ν for each ν of type II, conditions deciding h_ν(β), β<=ζ_ν, for these ν, and for each promise of a member of 𝒰 conditions deciding each of its digits.
Take ξ>=δ,θ outside the finite domains in C of all members of 𝒰, with c(ξ)=1, and p1∈G1 below p forcing c(ξ)=1 and z_ξ∈F[n].
*Normal form,* going down through the finitely many steps ν∈N of the support. p1|ν decides the data at ν and finite parts showing that the strings avoid the labels. For each promise (s_j,γ_j) p1|ν decides h_ν(γ_j)=1, or a place β<γ_j with s_j(β)≠h_ν(β). For type II and γ_j<ζ_ν the value of h_ν used here is decided by a member of 𝒰; for type I by u together with some q∈N, which is added to p1.
p1 is below one m∈𝒰, which contains all members of 𝒰 used and decides that the labels of m at ν avoid the strings of p1 at ν. All additions are at steps below ν, so this ends.
*Construction of p̂,* going up. On C let p̂ be p1 with the value 0 at ξ. This gives (\*) on C, and p̂<=m there, as ξ is not in the domain of m. At ν∉N let p̂(ν)=m(ν). At ν∈N let p̂(ν) have the strings of p1, the promises of m, and hats for all promises of p1. For promises whose names are in N (those of p, and of the added q) the hat is the promise itself, as G∩N decides all its digits; so p̂ stays below p and below the added q.
*Hats can be allowed, after an extension of p̂|ν.* For type I, and for type II with γ_j<ζ_ν, the witness is still true below p̂: h_ν has the same value, and ŝ_j has the digit which p1 forces for s_j. Let ν be of type II and consider the j with γ_j>=ζ_ν. Go through them one by one and try to extend p̂|ν and a finite part x0 so that x0 is part of a member of K and shows ŝ_j≠h_ν|γ_j.
If this fails for j, then p̂|ν, extended, forces: all x∈K containing the present x0 have x_j=h_ν|γ_j. By compactness, for each β<γ_j some q∈G∩N is such that all x∈K(q) containing x0 have the same x_j(β). This digit is computed from q, and equals h_ν(β). So p̂|ν N-decides h_ν|γ_j, against (II), as p̂|ν<=m.
So p̂ exists, with (\*) for P, p̂<=p, and p̂ forces c(ξ)=0. So p̂ forces z_ξ∉F[n]. Some p̂'<=p̂ forces [z_ξ|k]∩F[n]=∅ for some k, and so does some q∈N compatible with p̂'. By (\*) q is compatible with p1, which forces z_ξ∈F[n]. Contradiction. QED

*Tests.* (a) For a Q-set poset the label does not depend on s, there is no other label to pass to, and the proof stops, as it must. (b) It does not give WB: it uses that "z∈F[n]" for a closed F[n] is refuted by a string. (c) No symmetry of the iteration is used. So the bookkeeping may treat the colourings one at a time.

**Type III does not occur for C-names h.** Proof. Let a_ζ∈C, ζ<w1, N-decide h|ζ, a_ζ∈G1. Pass to an uncountable Δ-system with root a and equal values on a, the a_ζ minus a disjoint from δ and from each other. Then a N-decides h|ζ for all ζ: let w<=a and β<w1. Take ζ>β with a_ζ compatible with w, and q∈N compatible with both such that q and a_ζ decide h(β)=v. If q∪a does not force h(β)=v, some w2<=q∪a forces 1-v.
Take ζ'>β with a_ζ' disjoint from w2 outside a, and q'<=q in N, compatible with w2, such that q' and a_ζ' decide h(β), so with the value 1-v. But q'∪a_ζ∪a_ζ' is a condition. Contradiction. QED
So Theorem D gives the conclusion of Theorem C for iterations of E\*\*_h with C-names h and continuous labels. It does not contain Theorem C, which allows Borel labels and promises of other reals.

**Exact stop.** Exclude type III for h∈W[c][G_1], G_1 generic for one E\*\*_g. The proof just given needs that q', a_ζ, a_ζ' are compatible together. In E\*\*_g the strings of q'<=q may hit the promises of the condition with number ζ, although q did not. I also tried to use, for uncountably many ξ, the pairs (p1^ξ,p̂^ξ) against each other, as the flips at J_i are used in Theorem C. This needs a common extension of p̂^ξ and p1^{ξ'}, and the strings which p̂^ξ has got in the construction may hit the promises of p1^{ξ'}.
*If type III is excluded (or can be avoided by the choice of N or of the bookkeeping):* BC\*\_B, T and no uncountable Q-set are consistent. **This would not settle the question for N,** for which the posets must also destroy all counterexamples to N. Their parameters beyond δ are not labels, and there is no other label to pass to (part 21, 1.6 and 1.16).
*Proof side.* I found nothing beyond part 24, 1.1 to 1.3, and gave it almost no time.

**Time.** The whole job, reading and refereeing included, ran from 05:30:50 to 05:42:11 UTC, with a first version of this file at 05:41:13; section 5 was then reread once by me, which added the condition that y is continuous. **There was no separate clock for section 5, and the 15 minutes asked for were not reached.** This does not count as a concerted effort on either side. No obstacle here is shown to be final.

## 6. Entry
`miller-sigma3-tree` in `values-perfect-normality.yaml`: `checked: true`, values unchanged. `universe_rows` gives no contradiction at the levels checked and paper, and derives among others J, ~L, ~K, ~C, ~Z. M, Hu and D (that is non(M), b, s) are not determined, as the author says.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
