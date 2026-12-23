# Referee report on `perfect-normality-25.md`: L fails in 1 and 5, power and plain, without Souslin trees

23 December 2026. Independent of the author. Read: 25 in full; 16, sections 1-5; 9, sections 2-6; 12, section 2; `property-B-10.md`, section 2 ([B10]); 14, section 7; checks 22, 27, 32 and the parts of check 19 on 2.1-2.5. No build, no literature search.

## 0. Errors first
1. **Section 3, "cl(A_g) has countable levels": WRONG.** Only the closures cl(A) of the *conditions* have countable levels. A_g contains c^S for c with a new first value, again and again, so by density A_g has uncountably many first values: level 1 of cl(A_g) is uncountable. (`perfect-normality-check-13.md`, 4.2, noted the same for the older poset.) So 2.2 cannot be applied with S=cl(A_g), and 2.1 uses countable levels at every step. **Repaired in section 3**: A_g is isomorphic to a subset of another tree, which has countable levels. The repair needs the countable traces of [B10] 2.1.
2. 2.1 (b): the tree to be killed must be pruned; R_i(J) is. 3.2 of part 16 is applied to P\*Q over U, and the case (A)/(B) is chosen by a maximal antichain (16, 3.4). Only wording.

Nothing else is false. **Theorem A is CORRECT; I also give a second proof, shorter and without the maximality arguments (section 2). Theorem B is CORRECT AFTER REPAIR, in all four rows.**

| Item | Verdict |
|---|---|
| 2.1 (a), (b), (c), (d), (e) | CORRECT |
| 2.2 | CORRECT |
| Theorem A | CORRECT (two proofs) |
| 3, U = V[H] is nice; part 16 over U | CORRECT |
| 3, (PN) for Sp(A_g) | CORRECT AFTER REPAIR (section 3) |
| 3, SH, values, plain rows | CORRECT |
| 5, "an observation on the way" | not checked; nothing uses it |

## 1. The proof of the author, in the order of risk
**2.1 (c)-(d).** I(e,s⃗) is defined from J, the family, e and finitely many nodes, all in W'. Only the *choice* of e, s⃗, c⃗ is made in W''. A={ξ∈I(e_ζ,s⃗_ζ) : x^l_ξ>=c(θ)} uses the one node c(θ), so A is in W' too, and (a) applies to it there. "Uncountable" means the same in W' and W'', as P\*Q\*Kill(R) is ccc.
*The choice at ζ:* for each of the countably many θ<=ζ and l∈T\r the ξ whose restriction to θ is taken only countably often are countably many. So ξ_ζ exists.
*Coordinates in r:* x^l at η is above c^l(θ_η), and θ_η exceeds the height of the earlier node; an earlier node below it would be on c^l, but it is above s^l∉c^l. CORRECT.
*Coordinates in T\r:* let c∈W'' contain x^l_{ξ_ζ} for uncountably many ζ. For ζ>=θ the height is >=ζ, so x^l_{ξ_ζ}|θ=c(θ), and A is uncountable by (3). R_l(A) is Souslin in W', so it has two incomparable nodes above c(θ), and one, t, is off c. {ξ∈A : x^l_ξ>=t} is uncountable. The e_ζ are different, so G(r∪{l},c⃗⌢c) holds, for these uncountably many e_ζ and for every θ. This contradicts the maximality of r, which ranges over all c⃗ of W''. That c may be a new branch does not matter. CORRECT.
*Coordinates in a* stay antichains because J'⊆J. So (W'',J') has the set a∪{i}∪r.
**2.1 (a).** The pair is chosen as a condition (p,q) and names with |a| largest; the maximality then holds in every W' below (p,q), for all uncountable A⊆J in W' (the trivial further extension). Clauses (1) for a and (2) for the others pass to A. If R_l(A) had an uncountable antichain or a cofinal branch, l could be added, as the text says. CORRECT.
**2.1 (e).** After thinning each η has at most k² earlier ξ with ρ_ξ, ρ_η not free; Fodor. CORRECT.
**2.2.** (p,q̇)⊩φ, with φ a statement on G_P, implies p⊩φ, since each generic G_P∋p extends to one containing (p,q̇). So r_F gives q∈P below all q_ξ, ξ∈F, which forces the ρ_ξ to be pairwise free. Two comparable points of the union lie in one dom g_ξ (both in the root; root and ρ_ξ; both in ρ_ξ). CORRECT.

## 2. Theorem A, second proof (PROVED HERE)
As in 25, 2.2, it is enough to prove 2.1. Let P have (PN) over U, W=U^P, S a tree of height w1 with countable levels, (ρ_ξ), ξ∈I, disjoint k-sets of nodes in W, no cofinal branch of S *in W* containing x^i_ξ for uncountably many ξ.
**One extension serves for everything.** Let κ=κ^{aleph1} be regular, larger than |P| and aleph1. Continue P by a finite-support iteration of length κ with the iterands Kill(S') of 16, 3.4, by bookkeeping for all (pruned) Souslin trees S' of all stages. By 16, 1.3 and 3.4 all stages have (PN) over U. So P\*Q has (PN), and W\*=U^{P\*Q} satisfies SH.
**(i) Dichotomy in W\*.** *Each uncountable set X of nodes of S contains an uncountable antichain or an uncountable chain.* Let R be the set of the t∈S with uncountably many members of X above them; it is pruned. If X has no uncountable antichain, neither has R; by SH R is not Souslin, so it has a cofinal branch c. If for every θ uncountably many x∈X\c are above c(θ), choose such x one after the other with θ above the heights of the earlier ones: an uncountable antichain. So for some θ all but countably many of the x∈X above c(θ) are on c: an uncountable chain.
**(ii)** For s⃗=(s^1,...,s^k) let I(s⃗)={ξ∈I : x^i_ξ>=s^i for all i}∈W. For each θ<w1 choose σ⃗_θ of level θ with I(σ⃗_θ) uncountable. By (i), used k times, there are an uncountable D⊆w1 in W\* and r⊆{1..k} such that {σ^i_θ : θ∈D} is an antichain for i∉r and a chain for i∈r. For i∈r let c^i be its branch.
**(iii)** *For θ∈D the set I'_θ of the ξ∈I(σ⃗_θ) with x^i_ξ∉c^i for all i∈r is uncountable.* Treat the i∈r one after the other, keeping an uncountable A⊆I(σ⃗_θ) with A∈W. Let R_i(A) be the set of the nodes below uncountably many x^i_ξ, ξ∈A. If it has a member t∉c^i, replace A by {ξ∈A : x^i_ξ>=t}. If not, R_i(A)⊆c^i; as it is pruned and closed downwards, R_i(A)=c^i. So c^i∈W, and by hypothesis only countably many ξ∈I have x^i_ξ∈c^i; leave them out.
**(iv)** By recursion on ζ<w1 choose θ_ζ∈D, larger than all heights of the nodes chosen before, and a new ξ_ζ∈I'_{θ_ζ}. For i∉r the x^i_{ξ_ζ} are above different members of an antichain. For i∈r each is off c^i, and the later ones are above c^i(θ), θ larger than the height of the earlier ones. So in each coordinate they form an antichain. Now 2.1 (e) gives an uncountable set with pairwise free ρ_ξ. QED
*What is used:* 16, 1.3 and 3.2-3.4, and nothing else. No arithmetic of U is needed. Pairs (W',J), the sets a, and G(r,c⃗) are not needed.
**Search for a counterexample.** S special in an extension with the same w1 gives free subfamilies (14, 7.1), so Theorem A says no more than that S can be made special with K alive; it does not give (PN) to all ccc posets. The tree T of K falls under case (B). A poset adding a tree with a rigid family does not have (PN), by Theorem A and 16, 1.2. The branches of W\* which contain uncountably many of the original x^i_ξ are the only danger, and (iii) avoids them. I found no conflict.

## 3. Repair of section 3: (PN) for Sp(A_g) (PROVED HERE)
Work in U^{P_g}, A=A_g; len(x) is the length of x∈A. Known: (1) for each θ<w1 only countably many x∈A have len(x)<θ; (2) for each θ the sets tr_θ(x)={y∈A : y⊆x, len(y)<θ}, x∈A, are countably many ([B10] 2.1 with check 19, which also says that this holds in U^{P_g}); (3) A has no uncountable chain in U^{P_g} (check 19, "the sentence after 2.3": P_{g+1} is ccc in V[H_{g+1}], hence in V[H]).
Let S\* be the set of the pairs (θ,tr_θ(x)), x∈A, θ<=len(x)+1, with (θ,B)<=(θ',B') iff θ<=θ' and B={y∈B' : len(y)<θ}. Then S\* is a tree; a node of level θ' has exactly one predecessor at each θ<θ'. **Level θ is countable:** by (2) for the x with len(x)>=θ, by (1) for the others. For x∈A let x\*=(len(x)+1, tr_{len(x)+1}(x)), whose second part has x as largest member. If x⊊y, the y'⊆y in A of length <=len(x) are the y'⊆x, so x\*<y\*. If x\*<=y\*, then x∈tr(y), so x⊆y. So x->x\* is an isomorphism of (A,⊆) onto a subset Y of S\*, and Y has no uncountable chain.
So 25, 2.2 applies with S\* and Y, and P_g\*Sp(A_g) has (PN) over U. QED
(1), (2), (3) are exactly what [B10] provides. With the poset of 12, 2.1, which lacks the new clause on first values, (2) fails, and this repair is not available.

## 4. The rest of section 3
* *U is nice.* The Cohen subsets of w1 and H are σ-closed over L: no new reals, no new countable objects, so (M), (T5), (T7) stay. For (O^m): let a condition force Ė⊆Ob(u⃗) to be uncountable. A descending w1-sequence decides different members o_ξ∈Ė; (O^m) of L gives o_ξ->o_η, and the later of the two conditions forces both into Ė. CORRECT.
* *Part 16 over U.* 1.2-1.4, 2.1, 2.2, 3.2-3.4 use of V' only that it is nice; 9, 4.1-4.3 and 5.5 are stated for any extension with (O^<w), (T5), (T7), and do not use CH for properness, bounding or (O^<w). A nice extension of U by forcing is nice over L. I went through 16, 3.2 again: CORRECT, in agreement with checks 22 and 27.
* *(PN) of all P_g,* by induction: limits 16, 1.3; Cohen, Hechler, L_U σ-centred, 16, 1.4; Sp(A_g) section 3. P_g∈V[H_g]⊆U, and (PN) is asked for families of U. The posets are the same in V[H_g]^{P_g} and U^{P_g}, which have the same reals. CORRECT.
* *~L.* K is HL in U^P by 16, 1.2; the left-separated sequence is witnessed by basic open sets, so it stays. CORRECT.
* *SH.* The P-name of a Souslin tree is a P_g-name in some V[H_g]; A_g contains a copy of the tree, and Sp(A_g) makes it special. CORRECT.
* *Values.* CH in V[H] and at each stage; c=aleph2<aleph3=2^{aleph1}: ~BN, X, E, t=aleph1, ~C, ~Co. Hechler and Cohen reals: Hu, Me, R, M, ~Z, ~Pa. Row 1: L_U cofinally, so s=aleph2 (any nonprincipal ultrafilter will do here, as no tower has to be kept). Row 5: Hechler, Cohen and posets with countable traces, so s=aleph1; this is what check 19 accepted for [B10] 2.5, for the same iterands.
* *Plain rows.* The partial functions of size <=aleph1 from w2 to P(w1) are closed under w1-sequences and make 2^{aleph1}=aleph2. No new subsets of w1 and no new reals: K, ~L, SH, b, s, cov(M), t stay. An uncountable Q-set would contain one of size aleph1, in U^P, with all its subsets and their F_σ codes there; but U^P has 2^{aleph1}>c. This does not use (G) of 23, so the error found in check 32 does not return. CORRECT.

## 5. Entries
Added to `values-perfect-normality.yaml`, `checked: true`, before `principles:`: `specialised-hechler-laver-notree-power` (1 power S), `specialised-hechler-notree-power` (5 power S), `specialised-hechler-laver-notree` (1 plain S), `specialised-hechler-notree` (5 plain S). Each has ~L; K and N are not given.
*Test on a scratch copy,* before the change, with `tools/universe_rows.py` at the levels lean, ordinary, checked, paper: each entry matches exactly one of the 101 rows; ~L does not contradict the rules; the models grow from 1407 to 1411 (checked) and from 1437 to 1441 (paper). In all four rows there is also a recorded universe with L, so **L is undecided in all four.**
*For the owner of the file:* sections 2 and 3 of this report are mine and have no further reader. The entries depend on section 3 (short), not on section 2.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
