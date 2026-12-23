# Group A once more: N, a Souslin tree and Q-sets, with the Borel version BC*_B

23 December 2026, clock from `date` (UTC). PROVED HERE = mine, **no second reader**. "Part n" is `perfect-normality-n.md`; check-28 is `perfect-normality-check-28.md`. T = there is a Souslin tree. Nothing compiled. Nothing here is claimed to be new.

## 0. Errors and shortfalls first, then results
* **Not settled:** whether N and T, or BC\*\_B and T, give an uncountable Q-set.
* **The time asked for was not reached.** See the log in section 5: both sides together, counting part 21, stay below 30 minutes per side. So this is not yet a candidate for the open list by the coordinator's own rule; the paragraph in section 4 is a draft.
* **The universal set argument does not give a Q-set "at once".** BC\*\_B codes a colouring only along its own branch. The exact failure is in 1.1.
* **Theorem A.** T, no uncountable Q-set and not WB are consistent (Miller's posets for Σ⁰₃; direct proof). No model of "E and not WB" was in the value files.
* **Theorem B.** BC\*\_B fails in that model, so **N fails there too**. So "not WB" does not give BC\*\_B, and Miller's posets alone do not give N in a plain T row.
* **Theorem C.** There are ccc posets which code every colouring g of one stage along labels y_{g|γ} that are Borel in s, without coding a generic colouring on any old set of reals. This is the first step of a model of BC\*\_B, T and no Q-set. **The iteration of two steps is not proved** (3.3).

Part 21 has been corrected as listed in section 7 of check-28 (marks [R]).

**Definitions.** *BC\*\_B:* there are different reals y_s, s∈2^{<w1}, with s↦y_s Borel on 2^γ for each γ<w1, such that for each g:w1→2 there is an F_σ set F with y_{g|γ}∈F iff g(γ)=1, for all but countably many γ. N and T give BC\*\_B; BC\*\_B refutes WB (check-28, section 3).

# 1. Proof side: does BC\*\_B give an uncountable Q-set?
## 1.1 A universal set
Fix branches x_ξ∈2^{w1} and look at the reals y_{x_ξ|γ}. BC\*\_B gives, for each ξ, one F_σ set that cuts out {y_{x_ξ|γ} : x_ξ(γ)=1}. **Failure point:** on a fixed branch x only the one colouring x is coded. To code another h on the same points one takes the branch x⊕h, and then the points y_{(x⊕h)|γ} change with h.
What a universal set does give (PROVED HERE):
**Proposition 1.** *BC\*\_B, and already "not WB", gives a set X of reals of size aleph1 such that every subset of X is both relatively analytic and relatively coanalytic in X.*
Proof. Not WB gives Borel sets A_γ, γ<w1, such that each g:w1→2 has a b with g(γ)=[b∈A_γ] for all γ. Let c_γ be Borel codes of the A_γ, made different by adding different reals. There are a Σ¹₁ set P and a Π¹₁ set S with: for each Borel code c, b∈A_c iff (b,c)∈P iff (b,c)∈S. So {c_γ : g(γ)=1} is cut out of X={c_γ} by a section of P and by one of S. QED
**Exact stop.** If the A_γ had bounded rank on an uncountable set of γ, X would contain a Q_α-set. But A_γ={b : g_b(γ)=1} comes from a recursion of length γ, and I have no bound for its rank below w1. Miller's theorem that Borel(X)=P(X) implies bounded order (*On the length of Borel hierarchies*, 1979, Theorem 48; statement read) needs relatively Borel subsets; here the set of codes is only coanalytic. He also shows that "every subset of X is analytic, not every one Borel" is consistent (*Generic Souslin sets*, 1981; introduction read).
And even a Q_α-set does not give a Q-set (Theorem A).

## 1.2 Labels which forget part of the branch
**Proposition 2 (PROVED HERE).** *Let BC\*\_B hold, except that the labels need not be different, with labels such that for some uncountable Γ⊆w1 and all γ∈Γ, y_s, s∈2^γ, depends only on s restricted to γ\\Γ. Then there is an uncountable Q-set.*
Proof. Let u_γ=y_{0|γ}, γ∈Γ. For A⊆Γ let g be the characteristic function of A on w1. For γ∈Γ, y_{g|γ}=u_γ. So one F_σ set cuts out {u_γ : γ∈A} up to countably many γ. The u_γ are pairwise different for different γ up to a countable set after pairing them with a <\*-increasing sequence, and that pairing also removes the countable errors (check-28, section 5, repair (ii)). QED
In the spaces X_g the topology at level γ+w depends on all earlier values, so this cannot be applied. By Proposition 7 of part 21, spaces without this dependence cannot be had from T alone.

## 1.3 A dichotomy for the labels
*What I wanted:* either the label at level γ can be steered to a value fixed in advance, whatever the past, and the argument of Proposition 2 applies; or the label determines the past, and what remains is a fixed real u_γ, and the F_σ set for g gives one for {u_γ : g(γ)=1}.
The first case never occurs once labels are different (one may always add a code of s to y_s), so let y_s code the pair (s,u_γ), γ=|s|.
**Exact stop.** From an F with (g|γ,u_γ)∈F iff g(γ)=1 along the branch one gets no F_σ set for the u_γ alone: the projection of F may contain every u_γ, through other values of s. Theorem C shows that this happens for generic F.
So a proof must use BC\*\_B for colourings made from the sets F themselves. I tried g=⟨A,F_0⟩ with F_0 a code for an earlier colouring, placed in g|w. The new code F_1 again speaks about labels that contain A∩γ, and nothing is gained.

# 2. Miller's posets with a Souslin tree
**The poset P(Y),** Y⊆X={x_i : i<w1}⊆2^w, the x_i different (Miller, *On relatively analytic and Borel subsets*, before Lemma 2, read; there for all of 2^w). Conditions are finite consistent sets of sentences
(0) "[σ]⊆U_{n,m}"; (1) "x∉U_{n,m}", x∈X; (2) "x∈W_n", x∈Y, where W_n=∩_m U_{n,m}.
Conflicts are only: (0) with (1), if x∈[σ], same n,m; and (1) with (2), same x and n. So (2) is never in conflict with (0). Generic sets satisfy: x∈X is outside U_{n,m} iff (1) is in the generic filter, x∈W_n iff (2) is, and Y=X∩∪_n W_n.
P(Y) is Knaster: thin out so that the (0) parts are equal and the finite sets of points form a Δ-system with equal sentences on the root.

**Theorem A (PROVED HERE; the scheme is Miller's, his rank argument in its simplest case).** *It is consistent, with c=2^{aleph1}=aleph2, that there is a Souslin tree, WB fails, and there is no uncountable Q-set.*
*Published:* Miller states that a Q_α-set without Q_β-sets, β<α, is consistent for each successor α, 3<=α<w1 (his survey notes `length.pdf`, Theorem 30, statement read). I did not find Souslin trees mentioned there.
*Model.* GCH and a Souslin tree in V, X∈V. Finite support iteration of length w2 of posets P(Y_ν), Y_ν a name for a subset of X; bookkeeping gives each subset of X, and Y_ν=X cofinally often. The iteration is Knaster, so the Souslin tree stays. Every subset of X is Σ⁰₃ in X, so WB fails (A_γ = the codes b of Σ⁰₃ sets that contain x_γ).

**Lemma 4 (reduction).** *Let P' be the tail of the iteration from a stage λ with Y_λ=X, in W_λ; N a countable elementary submodel, δ=N∩w1; p∈N∩P'; ξ>=δ; and p1<=p. After an extension of p1 there is a condition p̂<=p with p1<=p̂ such that*
*(a) p̂ contains no sentence (2) about a point x_i, i>=δ, except possibly at stage λ about x_i, δ<=i<ξ; (b) every q∈N∩P' compatible with p̂ is compatible with p1, and then p1∪q is a condition.*
Proof. A sentence (2) about x at stage ν needs that p1|ν forces x∈Y_ν. For the finitely many such sentences in p1 with x,ν∈N there are q'∈N, compatible with p1, forcing this (maximal antichains in N). Add them to p1. Let p̂ be: at stages ν∈N all sentences of p1, without the (2) about points x_i, i>=δ, apart from the exception at stage λ; at stages ν∉N nothing. It is a condition: each remaining (2) is justified by a q'⊆p̂ or lies in such a q', and at stage λ none needs a justification.
Let q∈N be compatible with p̂, and r=p1∪q. A conflict in r would be between p1 and q. If (2) is involved, then both sentences are about one x∈N at a stage in N, so both are in p̂∪q. If not, it is (0) against (1), again in p̂∪q. Those have a common extension, so there is no conflict. Every (2) of r is justified by p1 or by q. QED

*No uncountable Q-set.* Let z_i, i<w1, be different reals; they lie in some W_λ with Y_λ=X. Let D=W_0 be the set added at stage λ. Suppose p forces z_i∈∪_nF[n] iff x_i∈D, for all i, with names F[n] of closed sets. Let N contain all this, ξ>=δ. Take p1<=p containing "x_ξ∈W_0" and forcing z_ξ∈F[n], and p̂ from Lemma 4. Extend p̂ by "x_ξ∉U_{0,m}", m new. This forces z_ξ∉F[n].
So a further extension p̂' forces [z_ξ|k]∩F[n]=∅ for some k, and some q∈N compatible with p̂' forces it. By (b) p1∪q is a condition, and forces z_ξ∈F[n] and [z_ξ|k]∩F[n]=∅. Contradiction. QED

**Theorem B (PROVED HERE).** *In the model of Theorem A, BC\*\_B fails. So N fails.* 
Proof. Let the maps s↦y_s on 2^γ be Borel; their codes are aleph1 reals and lie in some W_λ with Y_λ=X. Let g(i)=1 iff x_i∈D, D=W_0 of stage λ. Suppose p forces that for all γ>=θ, y_{g|γ}∈∪F[n] iff g(γ)=1. Let N contain all this, ξ>=δ, p1<=p with "x_ξ∈W_0", p1 forcing ẏ∈F[n], ẏ=y_{g|ξ}.
Take p̂ from Lemma 4 with the sentences (2) of p1 at stage λ about x_i, i<ξ, *kept*. Extend it by "x_ξ∉U_{0,m}" and then to p̂' forcing σ⊂ẏ and [σ]∩F[n]=∅ for some string σ.
*g|ξ is Cohen over W_λ:* a condition decides finitely many values g(i), by "x_i∈W_0" or "x_i∉U_{0,k}", and any finite set of further values can be added (k new). So, after an extension of p̂', the finite set a of values g(i), i<ξ, which it decides already forces σ⊂ẏ. Let a' be the sentences of p̂' at stage λ which give these values.
Let q∈N be compatible with p̂' and force [σ]∩F[n]=∅. Then r=p1∪q∪a' is a condition: p1∪q is one by (b); a' has no conflict with q, as p̂' and q are compatible, and none with p1: the sentences of p1 at stage λ about points x_i, i<ξ, and all its (0) and (1) at this stage are in p̂⊆p̂'. r forces ẏ∈F[n], σ⊂ẏ and [σ]∩F[n]=∅. Contradiction.
N and T would give BC\*\_B (part 21, Proposition 1). QED

*What this changes.* Part 11 (after 1.2) and part 21 (1.3) name Miller's posets as the tool for a plain T row with N. They are not enough by themselves: the F_σ clause is an extra demand, and "not WB" does not give it. The implications are: Q-set => BC\*\_B => not WB; the second is strict (with T) by Theorems A and B. Whether the first is strict is the question of this part.
*Value:* not WB, no Q-set, T, ~N, c=aleph2, cov(M)>aleph1 (finite supports add Cohen reals cofinally). Entered as `miller-sigma3-tree`, `checked: false`. I did not determine non(M), b, s here.

# 3. Refuting side: a model of BC\*\_B and T without a Q-set
## 3.1 The poset
Fix different reals u_γ, enumerations of the γ<w1, and let y_s code (s,u_γ), γ=|s|. The map s↦y_s is one-to-one and Borel on each level. For g:w1→2 let
**E\*_g** = all (t,H), t a finite set of pairs (σ,n), H a finite set of pairs (r,n), r **any real** which is not a label y_{g|γ} with g(γ)=0, and σ not an initial segment of r if (σ,n)∈t, (r,n)∈H.
The difference from E_g in part 21 is that promises for foreign reals are allowed. E\*_g is σ-centred. By density y_{g|γ}∈∪F_n iff g(γ)=1.
## 3.2 One step
**Theorem C (PROVED HERE).** *Let c∈2^{w1} be Cohen over W (finite supports), and let Q∈W[c] be the finite support product of the E\*_g for all g∈2^{w1}∩W[c]. In W[c]^Q every g∈W[c] is coded along its labels, a Souslin tree of W stays Souslin, and there are no reals z_ξ∈W, ξ<w1, with an F_σ set F such that z_ξ∈F iff c(ξ)=1 for all but countably many ξ.*
Proof. The first statement is 3.1. A finite support product of σ-centred posets is Knaster, which gives the second. For the third suppose p forces the contrary, for ξ>=θ. Work in W with N countable, containing all names, δ=N∩w1. The names F[n] use countably many coordinates g_i, i<w, given by names in N. For a finite B⊆w1 let c^B be c with the bits in B flipped. c^B is Cohen, W[c^B]=W[c], **and Q is the same poset for c and for c^B**; only the coordinate named by g_i changes, from g_i^c to g_i^{c^B}.
1. *Finite dependence.* For given i, γ and B, the value g_i^{c^B}(γ) is decided by a finite part of c^B, so only finitely many further flips can change it.
2. *Choice of ξ.* Let V_i be the set of β>=δ such that flipping β in c changes g_i. If V_i is uncountable, choose for each β∈V_i a place γ_β where g_i changes and a finite e_β∋β such that c|e_β and c^{β}|e_β decide the two values. Take an uncountable part on which the e_β form a Δ-system with root R_i, and in it a countable infinite set J_i which avoids all roots R_j. Let ζ_i be above all γ_β, β∈J_i.
 By 1 only countably many ξ satisfy: ξ is in a root, in some J_i or some e_β, β∈J_i; or flipping ξ in c changes some g_i below ζ_i (V_i uncountable); or ξ∈V_i with V_i countable; or ξ is in a chosen finite part that decides a difference g_i≠g_j. Take ξ>=δ,θ outside these sets with c(ξ)=1.
3. *Flips.* Let p1<=p force z_ξ∈F[n]. For i in its support let p1 have the data (t_i,H_i) at the coordinate g_i^c. We want a finite B∋ξ, B⊆[δ,w1), such that every r∈H_i is allowed at g_i^{c^B}, that is: *not (r=y_s, s=g_i^{c^B}|γ and g_i^{c^B}(γ)=0)*, γ=|s|.
 Each of the finitely many pairs (i,s) is secured by a finite part of c, which shows either a place below γ where g_i differs from s, or g_i(γ)=1. Flip ξ. The pairs still without trouble are again secured by finite parts; let e be the union of these. A pair in trouble became so by the flip of ξ, so V_i is uncountable and γ>=ζ_i.
 Treat the pairs in trouble one after the other. Let B be the set flipped so far. If (i,s) is still in trouble, take β∈J_i\e with (e_β\R_i)∩B=∅. As B also avoids R_i, c^B and c agree on e_β; so flipping β changes g_i at γ_β<γ, where g_i^{c^B} agreed with s. The pair is now secured; add the finite part that shows this to e. Pairs secured before stay so, as β∉e. In the same way differences g_i≠g_j decided by finite parts are kept.
4. *Contradiction.* c^B|δ=c|δ, so all names of reals and all finite parts in N have the same value for c and c^B, and N decides the equalities g_i=g_j in the same way. Let p̂ have the data (t_i,H_i) of p1 at the coordinates g_i^{c^B}. By 3 it is a condition of Q. It extends p as read with c^B. As c^B(ξ)=0, p̂ forces, with c^B, that z_ξ∉F[n].
 So some extension forces [z_ξ|k]∩F[n]=∅, and some q∈N, compatible with p̂, forces this. The compatibility of q with p̂ says that no σ of one is an initial segment of an r of the other at the same coordinate and n. This depends only on the data, which are the same for c. So q, read with c, is compatible with p1, and forces [z_ξ|k]∩F[n]=∅. But p1 forces z_ξ∈F[n]. Contradiction. QED
*Test.* For a Q-set poset (label u_γ alone) the argument stops at 3: the colour at ξ changes and the label stays, whatever else is flipped. This is as it must be.
## 3.3 The iteration, and its exact stop
*Natural candidate:* w2 steps with finite supports; at each step a Cohen c∈2^{w1} and the product of **all** E\*_g, g in the current model. The iteration after c is defined without reference to c, so it is the same poset for c and c^B, and T stays. BC\*\_B holds.
**Exact stop.** At the second step a promise r is a name which may depend on the generic set at a first-step coordinate g_i^c. The proof wants to use the same r at a coordinate named g_j^{c^B}, and the conditions q∈N speak about the coordinates g_i^{c^B}. Read with c, q changes the generic set at g_i^c, and so may change digits of r, which q read with c^B did not.
So a string σ in q that avoids r in one reading may be an initial segment of r in the other. To repair this one needs a map between the generic sets at g_i^c and g_i^{c^B} that fixes the data in p1, *and a promise r̂ for the image of r*. The two posets E\*_g and E\*_g' have different forbidden reals, so the identity on data is no isomorphism.
*What would suffice (not proved):* for g, g' which differ, an isomorphism of E\*_g and E\*_g' below conditions with equal data, which respects the names in N. (Replacing the promised reals by finite approximations does not work: 3.4.)
**The same with dropped promises.** Lemma 4 avoids flips: sentences of rank 2 are dropped. For E\*_g the coded fact y_{g|γ}∈F_n is of rank 1, so nothing can be dropped, and q∈N may remove a neighbourhood of the label. This is the reason why the F_σ clause and the Σ⁰₃ clause behave differently (Theorem B).

## 3.4 Second attempt at the iteration: promises without names of reals
The trouble in 3.3 comes from names of reals. For a finite a:γ→2 (partial) let K_{γ,a}={y_s : |s|=γ, a⊆s}; for a continuous coding this is a closed set, coded in the ground model. Let **E†_g** have, besides the promises "y_{g|γ}∈F_n" for g(γ)=1, the promises "K_{γ,a}⊆F_n" for a⊄g.
E†_g is σ-centred and codes g along its labels: a 0-label y_{g|γ} is in no promised set, as a⊄g. Its conditions are finite sets of ground model objects, and a promise for the label in the reading c^B can be made with a finite a that shows one difference. So the stop of 3.3 disappears.
**But E†_g codes a generic colouring on old reals (PROVED HERE).** Let c be Cohen over W, g=c, and K_ξ=K_{ξ+1,{(ξ,0)}}, ξ a limit. Then c(ξ)=1 iff K_ξ⊆F_n for some n.
Proof. If c(ξ)=1, then {(ξ,0)}⊄c and the promise K_ξ⊆F_n can be added for a new n. If c(ξ)=0, let n be given. A promise at n covers at most the point y_{c|(ξ+1)} of K_ξ, or some K_{ξ+1,a} with a⊄c; finitely many such sets do not cover K_ξ, as they leave the points y_s with s⊇c|E, E finite. So one can remove a neighbourhood of a point of K_ξ from F_n. So K_ξ⊄F_n. QED
{K : K⊆F_n} is closed in the hyperspace, and the K_ξ are coded in W. So {K_ξ} is coded like a Q-set, and iterating E†_g gives an uncountable Q-set.
**Exact stop.** Promises for sets with finitely many conditions on s code too much; promises for single reals are names, and 3.3 stops. Between them are the sets K_{γ,a} with a infinite, which again are names if a is not in the ground model. I found no class of promises that avoids both.

# 4. Draft paragraph for the open list (not ready; time below the rule)
**N, Souslin trees and Q-sets.** *Does "every perfectly normal countably compact space is compact", together with a Souslin tree, imply that there is an uncountable Q-set?* Equivalently for our table: can N hold in a plain T row? Known here: N and T give BC\*\_B, hence that WB fails, and a set of reals of size aleph1 all of whose subsets are relatively analytic and coanalytic.
*Proof side stops here:* BC\*\_B codes a colouring only on labels that contain the colouring's own past, and generic codes of this kind do not code it on a fixed set (Theorem C). *Model side stops here:* Miller's posets give T and "not WB" without a Q-set, but there N fails (Theorem B); the posets E\*_g do the first step, and in the second step promises depend on the generic sets that the comparison of the two readings changes (3.3), while promises given by finite approximations code generic sets on old reals (3.4).
For N itself one needs moreover posets that destroy every counterexample, whose parameters v_{a,n}, a>=δ, are not generic (part 21, 1.6 and 1.16). *Literature:* four web searches in part 21 and earlier; Miller's notes and three of his papers read in part. No source treating this question was found.

# 5. Log
| from | to | content | side |
|---|---|---|---|
| 05:13:16 | 05:16:40 | check-28 and part 21 read; first thoughts on 1.1-1.3 and E\*_g, mixed with the reading | both, mixed |
| 05:17:17 | 05:17:17 | corrections of part 21 written (prepared in the block before) | - |
| 05:17:38 | 05:20:28 | Miller's papers; Theorem A; E\*_g and Theorem C; 1.1, 1.2 | both, mixed |
| 05:20:32 | 05:21:29 | Theorem B; "Borel subsets" and "Souslin sets" papers | refuting |
| 05:21:29 | 05:23:16 | the iteration (3.3); Theorem C rechecked | refuting |
| 05:23:24 | 05:24:51 | this file; repairs found while writing (labels different, 1.3; Cohen generic g\|ξ in Theorem B) | both, mixed |
| 05:24:51 | 05:28:01 | second attempt at the iteration (3.4) | refuting |

I did not run `date` around each approach separately, as was asked: the approaches ran into each other. The proof side has no block of its own here. The whole part took about a quarter of an hour, reading and writing included. Session 1 of part 21 had 31 minutes for both sides. So each side has clearly less than 30 minutes.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
