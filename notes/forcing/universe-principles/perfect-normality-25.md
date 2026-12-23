# Perfect normality 25: L fails in 1 and 5, power and plain, without Souslin trees
23 December 2026. PROVED HERE = mine, **no second reader**. 9, 12, 14, 16, 22, 23 = parts of this series; [B10] = `property-B-10.md`, section 2, with the repairs of `property-B-check-19.md`. Nothing here uses 23, section 6 (withdrawn: `perfect-normality-check-32.md`).

## 0. Limits first, then the result
* **No second reader.** Everything rests on Theorem A (section 2), and through it on 16, 1.2-1.4 and 3.2-3.4 (read in checks 22 and 27), on 9, 5.5, and on [B10] (read in check 19).
* The time asked for (30 minutes on each side) was not used: the realising side gave a proof first. The refuting side was not worked on, and has no recorded minutes. If Theorem A falls, the question is *not* ready for a list of open questions.
**Theorem A (PROVED HERE).** *If P has (PN) (16, section 1) and S is a P-name of an Aronszajn tree, then P\*Sp(S) has (PN).* So in such extensions no Aronszajn tree is rigid: (NR) of 14, 7.4 holds there. The division into cases (A) and (B) of 16, 3.2 is needed inside the proof only; afterwards one specialises every tree.
**Theorem B (PROVED HERE, relative to the sources above).** *Con(ZFC) implies the consistency of each of the rows 1 power S, 5 power S, 1 plain S, 5 plain S (no Souslin tree) together with ~L.* So L does not follow in any of them.

## 1. Why the earlier attempts stopped
16 kills a tree S by a branch (case A) or by an antichain (case B). With 2^{aleph1}>c one poset of size aleph1 must treat 2^{aleph1} trees at once. For case (B) this can be done; for case (A) the forests of 22 and 23 fail at limit levels. Theorem A shows that case (A) trees may be specialised as well. Then the single tree order of [B10] treats all trees, and no forest is needed.
The obstacle to Theorem A had been families of finite sets with two or more nodes (14, 7.7 and 9.7; 16, section 7): one ultrafilter W can make one coordinate free and another a chain. The way out: do not look for one W. **Make the coordinates into antichains one after the other, in further extensions with (PN), and use only that these extensions exist.**

## 2. Theorem A
**Setting.** U is a nice extension of V' (16, section 1), or V' itself, and (PN), "nice" are read over U. S is a tree of height w1 with countable levels; x|θ is the predecessor of x at level θ. k is finite, and (ρ_ξ), ξ∈I, is an uncountable family of disjoint sets ρ_ξ={x^1_ξ,...,x^k_ξ}⊂S.
**2.1 Lemma.** *Let P have (PN), W=U^P, and let S and (ρ_ξ) in W be as above, such that every cofinal branch of S in W contains x^i_ξ for only countably many ξ, for each i. Then there is Q such that P\*Q, below some condition, has (PN) and forces an uncountable J⊆I with the ρ_ξ, ξ∈J, pairwise free.*
(The hypothesis on branches holds if S is Aronszajn, and also if all x^i_ξ lie in a subset of S without uncountable chains.)
Proof. Consider pairs (W',J): W' an extension of W by some Q with P\*Q in (PN) (below a condition), J⊆I uncountable in W', and a set a⊆{1..k} such that
 (1) for i∈a the x^i_ξ, ξ∈J, are pairwise incomparable;
 (2) for i∉a each cofinal branch of S in W' contains x^i_ξ for only countably many ξ∈J.
(W,I) with a=∅ is such a pair. Take one with |a| as large as possible. Both clauses pass to uncountable subsets of J. *Claim: a={1..k}.* Suppose not. For l∉a and uncountable A⊆J, A∈W', let R_l(A) be the set of the t∈S with t<=x^l_ξ for uncountably many ξ∈A. For each θ all but countably many ξ∈A have x^l_ξ|θ∈R_l(A).
*(a) R_l(A) is a pruned Souslin tree in W'.* An uncountable antichain in it would give, with different x^l_ξ above its members, an uncountable A'⊆A with the x^l_ξ pairwise incomparable; then l could be added to a. Let c be a cofinal branch of R_l(A). Above each c(θ) there are uncountably many x^l_ξ, and only countably many are on c. Choose ξ_0,ξ_1,... (w1 many) such that x^l_ξ is off c and above c(θ), θ larger than the heights of those chosen before. They are pairwise incomparable: again l could be added.
*(b) One step.* Fix i∉a. By 16, 3.2-3.4 there is a poset Kill(R) for R=R_i(J), with (PN) kept. In its extension W'' R has an uncountable antichain E: in case (B) directly, in case (A) consisting of nodes which leave the generic branch at increasing heights. W'' has the same w1. For e∈E the set {ξ∈J : x^i_ξ>=e} is uncountable and is in W'.
*(c) The other coordinates.* Let T be the set of l∉a, l≠i. For r⊆T and s⃗=(s^l), l∈r, let I(e,s⃗) be the set of ξ∈J with x^i_ξ>=e and x^l_ξ>=s^l for all l∈r; it is in W'. For cofinal branches c⃗=(c^l), l∈r, of S in W'' let
 **G(r,c⃗):** *for each θ<w1 there are uncountably many e∈E for which some s⃗ has s^l>=c^l(θ), s^l∉c^l (l∈r), and I(e,s⃗) is uncountable.*
G(∅) holds. Take r maximal such that G(r,c⃗) holds for some c⃗, and fix c⃗.
*(d) The new set.* By recursion on ζ<w1 choose θ_ζ>=ζ above the heights of all nodes of the ρ's chosen before, a new e_ζ∈E, s⃗_ζ as in G for θ_ζ, and a new ξ_ζ∈I(e_ζ,s⃗_ζ) such that for each l∈T\r and θ<=ζ
 (3) the set of ξ∈I(e_ζ,s⃗_ζ) with x^l_ξ|θ=x^l_{ξ_ζ}|θ is uncountable, and x^l_{ξ_ζ} has height >=ζ.
This excludes only countably many ξ, as there are countably many θ<=ζ and countable levels. Let J'={ξ_ζ : ζ<w1}.
 * *Coordinate i:* the x^i_{ξ_ζ} are above different members of the antichain E, so they are pairwise incomparable.
 * *Coordinates l∈r:* x^l_{ξ_ζ} is above s^l_ζ, so it is not on c^l. For η>ζ, x^l_{ξ_η} is above c^l(θ_η), and θ_η is larger than the height of x^l_{ξ_ζ}. If x^l_{ξ_ζ}<x^l_{ξ_η}, then x^l_{ξ_ζ} would be on c^l. So they are incomparable.
 * *Coordinates l∈T\r satisfy (2).* Suppose a cofinal branch c contains x^l_{ξ_ζ} for uncountably many ζ. Let θ be given, and take such a ζ>=θ. By (3) the set A of the ξ∈I(e_ζ,s⃗_ζ) with x^l_ξ>=c(θ) is uncountable. A is in W', so by (a) R_l(A) is Souslin and is not a chain; it has a node t>c(θ) which is not on c. Then I(e_ζ,s⃗_ζ⌢t) is uncountable, s⃗_ζ is above c⃗(θ) and off c⃗, and t>=c(θ), t∉c. This holds for uncountably many e_ζ, and for each θ. So G(r∪{l},c⃗⌢c) holds, against the choice of r.
So (W'',J') is a pair with the larger set a∪{i}∪r. Contradiction. This proves the claim.
*(e) Cross pairs.* Let a={1..k}. Thin J so that the nodes of later ρ_η are higher than those of earlier ρ_ξ. If x^i_ξ<x^l_η, then for given η, i, l there is at most one such ξ, since the predecessors of x^l_η form a chain and the x^i_ξ are pairwise incomparable. So each η has at most k² earlier ξ with ρ_ξ, ρ_η not free. By Fodor's lemma the largest of them is bounded by one γ for η in a stationary set; the members of this set above γ are pairwise free. QED

**2.2 Proof of Theorem A.** More generally let Y be a P-name of a subset of a tree S as in 2.1, without uncountable chains; Sp(Y) is the set of finite functions Y→w injective on chains. (S Aronszajn, Y=S is the case stated.) Let (q_ξ,g_ξ), ξ<w1, be in P\*Sp(Y), g_ξ decided by q_ξ. Thin to a Δ-system of domains with one function on the root; ρ_ξ is the rest of the domain, all of one size k. If k=0, (PN) of P is enough.
By ccc some condition forces I={ξ : q_ξ∈G} to be uncountable. Apply 2.1 below it: P\*Q has (PN) and forces an uncountable J̇⊆I with pairwise free ρ_ξ. For uncountably many ξ choose r_ξ∈P\*Q forcing ξ∈J̇. By (PN) of P\*Q there are a nice U'' and an uncountable J\* in U'' such that each finite F⊂J\* has a lower bound r_F of the r_ξ, ξ∈F. Now r_F forces that q_ξ∈G for ξ∈F and that the ρ_ξ, ξ∈F, are pairwise free. This is a statement on V^P. So some q∈P is below all q_ξ, ξ∈F, and forces it. Then q forces g=∪_{ξ∈F}g_ξ∈Sp(Y): two comparable points of its domain are in one dom g_ξ. So (q,g) is a lower bound of the (q_ξ,g_ξ), ξ∈F, and U'', J\* are as (PN) asks. QED
*Remark.* As in 16, (PN) of P\*Q is used for finite sets only; U'' need not contain a generic filter.

**2.3 Does it prove too much?**
* It says nothing about ccc posets in general. The poset 𝕊 of 14, 8.7 adds a tree with a rigid family; so 𝕊 does not have (PN), as 16, section 6 found in another way.
* A tree whose branch destroys K (such as T of 9) is in case (B) at step (b); no branch through it is added.
* Trees for which one generic branch gives cofinal branches in other parts are what (c) is for. *Example:* x²_ξ=φ(x¹_ξ), φ an automorphism of S. The branch b gives c=φ(b), G({2},c) holds, and the nodes chosen leave b and c at the same steps.
* MA for σ-centred posets, "all Aronszajn trees are special" and ~L together are now consistent (iterate as in 16, section 4, with Sp(S)). I know no rule of the table against it.

## 3. Theorem B
**Ground.** Over L with the data of 9, 3.1 add aleph3 subsets of w1 by countable conditions, then the preparation H of [B10], for the posets below. U=V[H]: CH, 2^{aleph1}=aleph3, cardinals kept. All this is σ-closed over L. So U is nice: no new reals, hence (M); and (O^<w), because for a name of an uncountable set of objects a descending w1-sequence of conditions decides uncountably many members, in the smaller model. So K is HL in U.
**Iteration.** P=P_{w2}, finite supports, defined along H as in [B10]: at stage g the poset Sp(A_g), A_g the tree order given by H at stage g; then
* 5: Hechler and Cohen forcing;
* 1: Hechler and Cohen forcing and L_U as in [B10], 2.5.
**(PN) over U.** Limits 16, 1.3; σ-centred iterands 16, 1.4. Sp(A_g): cl(A_g) has countable levels, and A_g has no uncountable chain in U^{P_g} (check 19, "the sentence after 2.3"). So 2.2 applies with S=cl(A_g), Y=A_g. By induction all P_g have (PN) over U. By 16, 1.2 K is HL in U^P, and it stays non-separable with a left-separated sequence of type w1; so L fails (9, 2.6; 16, section 4).
**SH:** [B10], 2.4: each Aronszajn tree of the last model is a P_g-name in some V[H_g], and A_g contains a copy of it.
**Values:** c=aleph2<2^{aleph1}=aleph3, so there is no uncountable Q-set and t=aleph1. b, cov(M), and s (>aleph1 in 1, =aleph1 in 5) as in [B10], 2.5, for the same iterands; Sp(A_g) has countable traces. **So 1 power S and 5 power S have universes with ~L.**
**Plain rows.** Force over U^P with the partial functions of size <=aleph1 from w2 onto P(w1) (12, 2.8). There are no new w1-sequences. So K, ~L, SH and the cardinals stay; 2^{aleph1}=c=aleph2. An uncountable Q-set has one of size aleph1, with its aleph1-sequence and its F_σ sets in U^P, where it would be a Q-set. **So 1 plain S and 5 plain S have universes with ~L.** This replaces 23, 6.6. QED

## 4. For the second reader, in order of risk
1. 2.1 (c)-(d): the maximal r; that I(e,s⃗) and A are in W', where (a) applies, although E, c⃗ and J' are only in W''.
2. 2.1 (a): the maximality of |a| is used for W' itself with a smaller J.
3. 2.1 (b): 16, 3.2 is applied to P\*Q in place of P, over U.
4. 2.2: "a statement on V^P", when it is r_F∈P\*Q that forces it.
5. Section 3: 16, 1.2-3.4 and 9, 5.5 with U in place of V' (they use (M), (O^<w), (T5), (T7); check 27 accepted this for 22). The chains of A_g in U^{P_g}, not only in V[H_{g+1}]^{P_g}.

## 5. What failed before (realising side)
* *Preparation in one step.* Add at once a generic Kurepa tree with aleph3 branches y_ξ, whose nodes carry labels coding the earlier branches, and read each new tree S_ξ=σ(T,y_ξ) along y_ξ. No iteration of the preparation is needed then, and case (B) trees are treated together. *Failure for case (A):* if η leaves y_ξ at a limit δ, S_η and S_ξ may differ at level δ; this happens at stationarily many δ, and the folded poset has an uncountable antichain (check 27, (iii)).
* *A subtree with good splittings only, chosen generically for each σ.* The new generic sets give new names σ. In a countable support infinitely many coordinates would have to be in a decided state together. *Failure:* the descent of 23, 3.2.
* *Branches left together* (ξ and its image under the isomorphism use one node). The chain condition is then clear. *Failure:* by genericity each ξ is joined to one of aleph2 others, so 2^{aleph1} does not become aleph3.
* *Names for branches of all case (A) trees, added in advance.* *Failure:* the restrictions of a node of level δ to lower levels are names which need not lie in the countable model.
* *A stronger space.* If the finite sets α_k of 14, 8.1 dominate all functions of M_e, one gets for finite Φ_k a free cover with exactly k groups of indices, k known in advance, in bounding extensions. *Failure for Hechler reals:* the stem which decides the choice for Φ_k cannot be bounded beforehand (14, 9.7).
* *An observation on the way (PROVED HERE).* If z_α∈N_α, α∈I, I uncountable, and z_α(j)=1 implies z_α|j=z_j for j<α in I, then I with the order "z_α(j)=1" is a Souslin tree as long as K is HL: an uncountable antichain gives the right-separated family ([α→1]), and an uncountable chain gives a strictly decreasing w1-sequence of closed sets.

**The refuting side** is answered by Theorem B, if it stands. No time was spent on it.

## 6. Times (`date`, UTC)
| what | start | end |
|---|---|---|
| reading (16, 23, 9, 20, 22, check 27, [B10], property-I-11) and the first attempts of section 5 | 05:47:57 | 05:53:54 |
| 14, sections 8-11; the other attempts of section 5 | 05:53:54 | 06:00:52 |
| check 32; 14, section 7; section 2 | 06:00:52 | 06:05:58 |
| checks 19 and 22; section 3; writing | 06:05:58 | 06:07:17 |

`date` was not run between the single attempts, although it was asked for. No builds, no git changes, no literature search, no entry in a values file, no other file changed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
