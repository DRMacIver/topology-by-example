# Perfect normality 19: what (PN) gives for the remaining rows of ~L with SH
23 December 2026. Continues part 16 ("16"; checked in `perfect-normality-check-22.md`). PROVED HERE = mine, **no second reader**. SKETCH = steps are missing, and are named. READ / MEMORY as usual.

## 0. Result
| row | L false with SH |
|---|---|
| 3, Q | **PROVED HERE** (section 1). Part 18, section 1, has the same proof; it was found separately; mine was stated in `perfect-normality-check-23.md`, 4.1. Neither has a second reader. |
| 6 (not Borel), plain and power | **not settled.** Random reals keep (PN), so K is no obstacle; SH is. Reduced to two statements (section 2) |
| 1, 5, plain | **not settled.** Forcing last with a coherent Souslin tree: all but one case of the needed dichotomy (section 3). Cohen or random reals last cannot work, and collapsing 2^aleph1 only moves the problem to the power rows (section 4) |
| 3, plain | the same; another way is sketched in 18, section 4 |

*Correction of `perfect-normality-check-23.md`, 4.3:* it says that the missing case is mainly "(A), where one adds a branch". Section 3 is more exact: if all finite products of conjugate trees are good, adding branches works (sketch); what is missing is the case where one tree is good and a product is bad.

## 1. Cell 3, Q S
**Theorem.** *Con(ZFC) implies the consistency of: b=aleph1, s=d=cov(M)=non(M)=c=2^{aleph1}=aleph2, an uncountable Q-set, no Souslin tree, and L false.*
**1.1 The iteration.** M_0=V' of 9, 3.1 (GCH). X=the reals of M_0. First aleph1 Cohen reals g. Then finite supports, length w2, by bookkeeping:
(i) posets of size aleph1 with a linked colouring in the sense of the library: all countable posets, and the Q-set posets Q_Y, Y⊆X; (ii) Mathias-Prikry posets for ultrafilters which keep the family B unbounded with labels; (iii) Kill(S), 16, 3.4, for each Souslin tree S of a stage, in place of the forcing with S itself.
**1.2 K.** The posets of (i) and (ii) are sigma-centred: header of `CanjarQSet/Model.lean`, and its proof uses this (`isSigmaCentredIn_of_colours`, `.stage.isSigmaCentredIn`; READ). So by 16, 1.3, 1.4, 3.4 all stages have (PN) over M_0, and K is HL (16, 1.2). L fails as in 16, section 4. That g destroys (M) does not matter: (PN) speaks of extensions of M_0, not of M_0[g].
**1.3 Kill(S) keeps B unbounded with labels.** The labels are the finite y⊆X. A code D is a set of (n,(v,O)); at y it gives the relation {(n,v) : (n,(v,O))∈D for some O disjoint from y}. Invariant: for each code in the model one member b_ρ of B is, for all y at which the relation is total, infinitely often above the relation (above some v related to n). B is <*-increasing.
 Let Ḋ be a name, N a countable elementary submodel with S, E, Ḋ in it. For p let t(p)={r∈N : r compatible with p}; there are countably many t(p) (check 22, section 6, N closed downwards in S). Put D_t={(n,(v,O)) : some r∈t forces it into Ḋ}. Suppose p forces that Ḋ is total at y, and that b_ρ is not above it at any n>=m. Then D_{t(p)} is total at y: some p'<=p decides v, O for a given n; an antichain in N, maximal for this decision, has a member r compatible with p', and r forces the same. For each t the invariant gives an index ρ_t. If ρ is above all ρ_t, b_ρ is still infinitely often above, at all labels where D_t is total. So there are n>=m and (n,(v,O))∈D_{t(p)}, O disjoint from y, v below b_ρ(n). Some r compatible with p forces this into Ḋ. Contradiction. One ρ served all p and all y. QED
 If Kill(S)=S no real is added, and the same argument applies. In a mixture over an antichain of P the case is decided in the stage.
**1.4 The 13 values.**
| Letter | Reason |
|---|---|
| ~BN, ~X | c=2^{aleph1}=aleph2: ccc, length w2, iterands of size aleph1 (CH at the stages), GCH in M_0 |
| ~Hu | B is unbounded (y=∅) at the end: 1.3, and for (i), (ii) and limits the library (`unbounded_extend`, statement READ: at each stage a linked colouring, or no new reals, or `Keep`; 1.3 is `Keep`) |
| ~D | (ii) cofinally often adds a real not split by the stage; the ultrafilters exist by CH and the invariant (`In.exists_preserving`) |
| ~C | t<=b |
| R | Cohen reals cofinally: cov(M)=aleph2 |
| Me | d>=cov(M) |
| M | non(M)>=s |
| ~E | X is uncountable, since w1 is kept; Q_Y is used for each Y⊆X of the last model at a stage which contains Y |
| ~Z | rule R => ~Z |
| ~Pa | rule Pa => ~Me |
| O | each Souslin tree of the last model is one at a late stage, and Kill(S) was used (16, 3.3) |
| ~Co | b=aleph1 |
Script: L is open in this row and ~L is consistent at lean, checked and paper. L is true in other models of the row. QED

## 2. Cell 6, plain and power
**2.1** *Measure algebras of any size keep (PN)*: `perfect-normality-check-23.md`, 4.4 (PROVED there, no second reader). So over any model M=M_0[P], P with (PN), b>aleph1, 2^{aleph1}=c=aleph2, adding λ random reals (λ=aleph2, or aleph_{w1} for power) gives the values of cell 6 other than SH, and K HL, L false. (b>aleph1 is kept; s, cov(M)<=non(N)=aleph1; strong measure zero sets of size aleph1 of M remain, so ~Z.) **Only SH is missing.** If one does not ask for SH, nothing new: ~O => ~L.
**2.2 Reduction.** As in 14, 11.4, it is enough to find, for P with (PN) and a P*𝓑-name Ṡ of a Souslin tree, a poset R∈V[P] of size aleph1 with (PN) for P*R such that Ṡ is not Souslin in V[P*R*𝓑].
**2.3 Is Theta needed?** *"All trees of M special" does not help:* Ṡ is a name, not a tree of M. A 𝓑-name of a specialising function in M would do ("special in a measure-robust way"), that is a poset of finite approximations to a name; it has the difficulties below and asks for more than Theta. *A restricted axiom* does not help by itself either: one must still show that the posets for Ṡ belong to the class, which is 2.2.
**2.4 The direct attempt.** A nice V'' and an ultrafilter W on RO(P) turn μ into a finitely additive measure on the algebra generated by the events x<_Ṡ y (the W-limit), and this into a measure algebra 𝓑_W and a random order <_W, whose predecessors form chains almost surely. Let q_k force the finite set F_k into Theta, k in J', q_k∈W, slack ε.
*(a) Suppose <_W has no uncountable chain on ∪F_k in V''^{𝓑_W}.* One wants a nice V''' and an uncountable J with, for each a∈F_k, the probability that a is above a point of ∪_{j∈J, j≠k}F_j at most ε. Then all finite unions are in Theta by W-many conditions, and (PN) follows.
 - *Adding J by Theta itself* over V'' does not keep (M) (not bounding). With the space 14, 8.1 and (Ψ) in place of (M), one needs 11.3 for <_W; but <_W may have no predecessors on many levels, so uncountably many points may have different traces on a countable set, and the library's lemma does not apply. *Point of failure.*
 - *Independent copies:* add independent random r_0,r_1,... to V'' and specialise all <_{r_n}; probabilities are then frequencies in n. The pressing down of 16, 2.2(b) has to be uniform for all n outside a set of density ε; frequencies are not countably additive. *Point of failure.*
 - *A poset with norms (SKETCH, the best candidate):* as Q_S in 9, section 5, but the nodes carry finite members of Theta, and nor(η,Π)>=n if for each union B of at most n random chains some ν∈Π has P(ν\η meets B)<2^{-n}. Subadditivity (5.1(a)) holds, as in 9. The copies (5.1(b)) hold with a loss of 1, by the second moment of 14, 9.4, for copies which are free in pairs up to a small ε'. *To be written:* 14, 11.1 for random orders without full levels (take for ḃ a maximal chain, and y_c its first member of level >=c; I expect no change); filling (5.3), where now only uncountably many F_k are to enter; the bookkeeping of the losses.
*(b) Suppose <_W has uncountable chains in all nice extensions.* Then in 16 one adds a branch of S. Here Ṡ is not in V[P], and a poset of V[P] would have to add a 𝓑-name of a branch: finite sets of pairs (b,x), b∈𝓑, giving chains on common parts. *Missing:* (PN) for this poset, or a way to avoid the case.
**So Theta with (PN) needs: 1. the poset with norms of (a); 2. a treatment of (b).**

## 3. Plain rows of 1, 5, 3: force last with a coherent Souslin tree
**3.1 The frame (PROVED HERE).** *There is a nice extension V_1 of V' (GCH) with a coherent Souslin tree S_0, closed under finite modifications of nodes, such that S_0 has (PN) over V_1.* Proof. Let 𝕋 be the poset of countable such trees with a top level, ordered by end extension. 𝕋 and 𝕋*S_0 have sigma-closed dense sets (for a descending sequence with a chosen branch, add the finite modifications of the union of the branch), and S_0 is Souslin (standard). A sigma-closed poset keeps (O^m): build a descending sequence of length w1 deciding different objects o_a∈Ė; by (O^m) of the ground model o_a→o_{a'} for two of them, and the later condition forces both into Ė. No reals are added, so (M) stays. So V_1 and V_1[b], b⊆S_0 a generic branch, are nice, and an uncountable family in S_0 has an uncountable part in some b. QED
*If P×S_0 has (PN) over V_1, and R∈V_1[P] is sigma-centred, then (P*R)×S_0 has (PN); the same at limits.* (16, 1.3, 1.4, with one more coordinate.)
*Then V_1[P][b] has:* K HL (16, 1.2); the cardinals of V_1[P]; t=aleph1 and no uncountable Q-set (notes, "Forcing with one of two Souslin trees"; READ). So **only SH is missing** for 1, 5 and 3 plain, with the sigma-centred iterands of the library.
**3.2 The trees to kill** are S_0-names Ṙ∈V_1[P] of Souslin trees on w1. Let S* be the tree of pairs (s,β), s minimal in S_0 deciding Ṙ|(β+1), (s,β)<(s',β') iff s⊆s' and s' forces β<_Ṙ β' (the library's `CoherentTree`, header READ). For a finite partial function d let b⊕d be b changed by d. Call a family (p_i,u_i,(s_i,β_i)) in (P×S_0)*S* *aligned* if u_i=s_i⊕d for one fixed d.
**Lemma (PROVED HERE).** *If some aligned family is bad (no nice extension has an uncountable part with lower bounds for finite subsets), then a poset Sp(E), E⊆S* a P-name of an uncountable set, keeps (PN) for (P*Sp(E))×S_0, and Ṙ is not Souslin after it.*
Proof. E={(s_i,β_i) : p_i∈G}, below a condition which forces it uncountable. *(\*)* Let V'' be nice, W an ultrafilter on RO(P), p_i∈W for i∈J, and {(s_i,β_i) : i∈J} a <_W-chain. For finite F⊆J some p is below all p_i, i∈F, and forces them to be a chain; let m be the largest. s_i⊆s_m gives u_i⊆u_m. So (p,u_m,(s_m,β_m)) is a lower bound. Hence J is countable. 16, 2.2 applies to S* with β as height: for each β only countably many s are possible, since for one value of the P-generic the minimal s form an antichain of S_0, and P is ccc. Now 16, 3.2, case B, goes through, with (PN) of P×S_0 applied to (q_k,w_k) and the largest w_k as the last coordinate. In the end an uncountable E'⊆E is an antichain of S*. By the ccc of S_0 some node forces uncountably many (s,β)∈E' to have s∈b; the β are an antichain of Ṙ. QED
**3.3 The other case.** Suppose no aligned family is bad. By homogeneity this says that (P×S_0)*Ṙ has (PN). One cannot force with Ṙ, since b is added last. (S* does not help: an uncountable chain of S* gives a branch of S_0.) One must add an S_0-name of a branch: Br=the finite h⊂S* such that (s,β),(s',β')∈h are comparable whenever s, s' are.
**Sketch.** *If for all finite sets 𝔻 of modifications (P×S_0)*⊗_{d∈𝔻}Ṙ[b⊕d] has (PN), then so has (P*Br)×S_0.* Thin the nodes s_i^k of the k-th condition so that their differences from w_k form Delta-systems with roots d_i. Nodes with differences outside the root are never comparable with later or earlier ones; for the others one needs uncountable chains in the trees Ṙ[b⊕d_i] at the same time, for the finitely many d_i. (Lower nodes of h have to be treated by adding intermediate nodes; not written out.)
**Missing case:** *(P×S_0)*Ṙ has (PN), but for some 𝔻 the product does not.* The lemma, applied to tuples, makes an uncountable set of tuples an antichain of the product; that does not kill Ṙ. No branch can be added by a name either: one name gives branches of all Ṙ[b⊕d] at once, so the product would stop being Souslin-like and S_0 or w1 would have to go. *Attempt:* specialise the first coordinates of the tuples, and for its (PN) use nice extensions with a long chain of second coordinates. This works for families whose finite sets have one element. For n elements one needs chains in n positions at once, that is (PN) for powers of Ṙ[b⊕d]. *Not solved.* I do not know whether the case occurs.

## 4. Other ways to "no uncountable Q-set"
* **Cohen reals last.** aleph1 or more of them, by a product, kill all uncountable Q-sets if 2^{aleph1}=c (notes, first method; the condition is c=2^{aleph1}, *not* 2^{aleph0}<2^{aleph1}, in which case there is no Q-set anyway). But the first aleph1 of them are a nonmeagre set: non(M)=aleph1. Then L is false trivially, and the universe has left the cells 1, 5, 3. A Cohen real also adds a Souslin tree.
* **Random reals last** give s, cov(M)<=non(N)=aleph1: cells 6 or 9, not 1, 5, 3.
* **Collapsing 2^{aleph1}** to aleph2 without new w1-sequences (notes, "Lowering the power of aleph1"; READ) changes nothing else, and leaves no Q-set if there was none. It turns a *power* row into the plain row. So plain 1, 5 follow from power 1, 5. By 18, 2.5-2.6 for these one needs (PN) for P*Sp(A), A the universal name.
* *Attempt for that:* take g generic for the poset 𝔸(P) of 18, 2.1. A long <_W-chain of A in V'' must, on stationarily many levels, go through the images of one old tree S, as in 18, 2.4 (new branches can be chosen outside any compact set of chains, and V'' is bounding; SKETCH). So A is good if no old S has a long <_W-chain. *Point of failure:* a new name S, made by the last sigma-centred iterand, may have such chains, by an accident of W. One would need (PN) with W chosen so that *no* tree of the model gets a long chain. For P=Hechler forcing this is the statement (NR) of 14, 9.7 once more.
* **Definability** (second method of the notes) and **the invariant 14, 8.6(A)**: check 23, 4.3 and 18, 5.1.

## 5. Next
1. A second reader for section 1 (or 18, section 1). 2. For 6: write the poset with norms, 2.4(a); case (b) is the real question. 3. For 1, 5 plain: the missing case of 3.3; or (PN) with a good W. No entry was made in a values file.

## 6. Times (`date`, UTC)
| what | start | end |
|---|---|---|
| reading check 22, part 18, library; all approaches of sections 1-4 | 04:20:48 | 04:25:50 |
| 18, section 5; statements of the library; writing | 04:25:50 | 04:26:58 |

`date` was asked around every approach. I ran it only at these points, so the approaches have no single times.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
