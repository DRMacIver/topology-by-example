# Report on `perfect-normality-3.md`

Sections §n are those of `perfect-normality.md`, "part 2" is `perfect-normality-2.md`, "check-4" its report, "the notes" `notes/forcing/universe-combinations.md`, ENS the paper of Eisworth, Nyikos and Shelah. Definitions of L, N, K: `UniverseProperties/Definitions.lean`; N there has no separation axiom, and the T0 quotient reduces it to perfectly normal Hausdorff spaces, so the use in the manuscript is right.

*What was read.* All of the manuscript, both earlier parts, check-4, the notes; ENS sections 1-4 (the TeX source). Not read: Shelah VIII.2 (used through the statements quoted in ENS), Plebanek, the Lean proofs of the library (only statements and headers). Nothing was compiled.

*Numbering.* The finite-antichain theorem is 1.3 (with 1.4); section 2 is countable compactness (2.1 ccc posets, 2.2 countable supports, 2.3 tree posets); N by the ENS poset is 4.1, 4.2; section 5 (5.1-5.4) is L in 5 plain S. All of these are checked.

## 1. Errors, with repairs

### E1. Theorem 4.2, Q rows of cells 3 and 7: GAP as written; closed by the repair below
The text puts P(𝒳) for P*_T into the iterations of part 2, theorem 3.3. Three things are missing.
1. Theorem 4.1 needs a CS iteration of proper posets with the aleph2-p.i.c. The coding posets Q_Y of part 2 are proper only over models N for which the guess s^δ still works (check-4, error 1). So properness of the iterands in the intermediate models is not known.
2. The iteration lemma of part 2 needs every iterand to keep the guess for functions F on finite sequences from [w1]^{<w}×w. This domain has size aleph1. A totally proper poset adds no countable sets, but it adds functions on w1, and F↾N may be new. Part 2 itself notes this after 5.2. It is a real failure, not only a missing argument: if P(𝒳) kept this guess in all classes, the space of part 2, 5.1 would survive, and N would fail against 4.1.
3. |P(𝒳)| may be 2^{aleph1}=aleph2, so the proof of the aleph2-c.c. by dense sets of size aleph1 does not apply.

**Repair.** Let s^δ=(H_0,z_0,H_1,z_1,…) be the guess, h_i=max(H_i∩w), and s_n=(h_0,z_0,…,h_n,z_n)∈w^{<w}.

*Definition.* Let δ=N∩w1. *δ weakly escapes N* if for each F∈N, F:w^{<w}→[w1]^{<w}, there are infinitely many n with F(s_n)⊆H_{n+1}. Where part 2 uses the parity of n (cell 3), or classes, ask for infinitely many n in each class. In V this follows from the property of the guess in part 2.

*(a) Q_Y keeps it.* In the proof of 2.1 (part 2) the extension p'(s) which is found for s depends only on the integers w(s)={z_l : n_0<l≤n}. So Φ(s), consisting of the indices i',m' and of the finitely many ordinals which are decided, is a function in N on w^{<w}. The sets H_{n_k} themselves are used only as finite objects of N, after the choice of n_k. With these changes that proof can be read word for word. It gives an N-generic condition below p which forces that δ weakly escapes N[G].

*(b) The cardinals.* If f∈N[G]∩w^w, put F(s)={f(n)} for s of length 2(n+1): so f(n)≤h_{n+1} infinitely often, and b=aleph1. In cell 7 use the parity: F(s)={least element of x above h_n} gives s=aleph1.

*(c) The other iterands.* For Cohen forcing, wide trees and big families (without parity) the proofs of part 2 apply to this smaller class of functions. For P*_X every condition forces it (the finite set c(s) of possible values belongs to N, as the poset is ccc and the antichain is countable).

*(d) Totally proper posets.* Let q be a lower bound of an N-generic sequence. Each name F∈N of a function w^{<w}→[w1]^{<w} is decided by q to be a member of N, since the domain is countable. So N[G] has no new such functions, and nothing has to be shown.

*(e) The property which is iterated.* Q is *weakly guessing with isomorphism* if the following holds. Let h:N≅N' be an isomorphism of countable elementary submodels, the identity on N∩N', with Q∈N∩N' (so N∩w1=N'∩w1=δ), let δ weakly escape N, and p∈N∩Q. Then there is an N-generic q≤p which forces h[G∩N]⊆G and that δ weakly escapes N[G].
 * If |Q|≤aleph1 and Q has the weak-guess property: an enumeration e of Q in type w1 lies in N∩N', so h fixes Q∩N={e(ξ):ξ<δ}, and there is nothing more to show.
 * For P(𝒳) under CH: the proof of the aleph2-p.i.c. in ENS builds an N-generic sequence (p_n) such that p_n∪h(p_n) has a lower bound q; use (d).

*(f) Iteration.* Claim: CS iterations of such posets satisfy (e), with the relative form for γ<α (each generic q_γ for P_γ which forces the conclusion for N[G_γ] extends to P_α below a given tail). Successors: for an N-generic condition N[G]∩Ord=N∩Ord, so the extension of h to N[G]→N'[G] is the identity on the ordinals of the intersection, and the iterand, replaced by an isomorphic copy on an ordinal, is in both models. Limits: take γ_k∈N cofinal in sup(N∩α).
At step k one has a tail condition p_k∈N[G_{γ_k}] and a name F∈N. In N[G_{γ_k}] let Φ(s) be a value of F(s) forced by some r_s≤p_k. Then Φ∈N[G_{γ_k}], so there are infinitely many n with Φ(s_n)⊆H_{n+1}; take such n>k (in the wanted class) and p_{k+1}=r_{s_n}. Dense sets of N are met as usual. The conditions h(p_k) are met simultaneously, by the isomorphism.

*(g) Consequences.* P_α is proper over V, since every N∈V in a club has the property. CH holds at stages below w2: given aleph2 different names of reals at stage α<w2, take N_i∋(ṙ_i), i<w2, isomorphic with a common root; h fixes N_i∩α for i large, and a condition as in (e) forces ṙ_i=ṙ_j. The aleph2-c.c. of P_{w2}: take p_i∈N_i for i<w2 of cofinality w1, with h:N_i≅N_j, N_i∩i=N_j∩j, p_i's support below j. A condition q for the common part forces p_i↾i, p_j↾j∈G; then add p_i on [i,j) and p_j on [j,w2). So each subset of w1 of the last model appears earlier.

*(h) N, L and the rest.* The proof of 4.1 uses only: CH at the stages below w2, the aleph2-c.c., w1 is kept, and P(𝒳) is used at stages of cofinality w1. So N and SH hold. P*_X stays in the iteration, so L holds as in 8.4. The Q-set comes from Q_Y as before, and c=2^{aleph1}=aleph2. So (L,N,K)=(+,+,-) in 3 Q S and 7 Q S. **CORRECT AFTER REPAIR.**

### E2. Theorem 3.1, cell 3 plain S: the compactness step for U is wrong as stated
The text claims finite 𝒯_k⊆H_k such that every piece "good for the promises" of a partition of A_k into k pieces contains a member of 𝒯_k. "Good" (infinitely many members of the promised families) is not an open condition on the partition, so compactness does not give 𝒯_k. Moreover the negation of the first case gives only that *some* good piece meets every H_k, not every one.

**Repair.** Invariant I(F): for each A∈F, each finite partition of A and finitely many promises (𝒯^i), one piece contains members of 𝒯^i_k for infinitely many k, for every i. Call a piece P *good* if I(F+P). If I(F), every finite partition of a set A∈F has a good piece: otherwise each piece has a counterexample (a set of F, a partition and finitely many promises), and their common refinement, with all these promises, contradicts I(F).
H_k is defined by the conditions which occur in the name, with their second parts in F. The generators A_k of F are taken decreasing, so each A∈F contains A_k for all large k. Treat one stem s at a time; as the f_ζ are <*-increasing of length w1, the countably many stems still have a common ζ.
 * *Case 1.* There are A∈F, a finite partition of A, such that each good piece P has a k without t∈H_k, t⊆P. Add a good piece. Then (s,P) forces that the name has no member off the k-th compact set (or that g(k) is undefined). So the stem s needs no treatment.
 * *Case 2.* Otherwise, for each A∈F and each partition some good piece contains for every k some t∈H_k, also with min t>k (use A∖(k+1)). For every partition of A_k∖(k+1) into k pieces there is then a piece which contains some t∈H_k and, for each i<k, a member of 𝒯^i_j for some j≥k. *This* condition is open. By compactness there are a finite 𝒯_k⊆H_k and N_k such that t∈𝒯_k and members inside N_k suffice for all these partitions.
 
*The new promise.* For each infinite E⊆w the sequence (𝒯_k)_{k∈E} together with the old promises satisfies the invariant: let A∈F be cut into m pieces, and finitely many promises be given. For large k∈E apply the choice of 𝒯_k to the partition of A_k∖(k+1) into its intersections with the m≤k pieces (A_k⊆A). One piece works for infinitely many k∈E, for all promises. So it is legitimate to pass to subsequences afterwards:
 * *for g:* E={k : f_ζ(k)>G_k}, infinite for a ζ<w1 since B is unbounded;
 * *for 𝒴:* apply "fully Ostaszewski" to the families {G_k : k≥j}, j<w, which are unbounded as G_k is off the k-th compact set. (G_k is the finite union of the decided sets.) Some x has G_k in each of its neighbourhoods for infinitely many k; as X is first countable, there is E with G_k→x along E.

So no (s,A), A∈U, forces f_ζ≤g from some point on, or that a neighbourhood of x contains no member of 𝒴̇. The rest of the proof is right: B(s) is closed and is contained in no compact C (treat {F∈𝒴̇ : F∩C=∅}), hence co-countable; the end is as in 2.1(b). The name 𝒴̇ is forced to be unbounded only below some p0, so consider stems of conditions below p0. B stays unbounded in the FS iteration: M(U) by the promises; posets with countable traces, as for each trace τ on a countable set deciding g the function n↦min{values decided by members of τ} is a bound for all conditions with trace τ; limits of cofinality w in the usual way. **CORRECT AFTER REPAIR.**

### E3. Theorem 4.1, step 3: noncompactness of X_α in V[G_α]
The family {U_x} is chosen in V[G], so {U_x∩X_α} is not known to be in V[G_α], and "no finite subfamily covers" shows only that X_α is not compact in V[G]. *Repair.* Let W_ξ, ξ<w2, be the base, E={ξ : W_ξ misses a member of 𝓕}. Put E and its name into the models M_ξ. By the argument of ENS, Claim 4.3(2), E∩α∈V[G_α]. The family {W_ξ∩X_α : ξ∈E∩α} is in V[G_α], covers X_α, and has no finite subcover. First countability and regularity of X_α in V[G_α] follow from M_α∩[α]^w=V[G_α]∩[α]^w. After the collapse the same is done with the function x↦index of U_x of X*. **CORRECT AFTER REPAIR.**

### E4. Theorem 2.2, second statement ("fully Ostaszewski")
"In the same way" meets a point which is not in the first proof: 𝒴*={F : some extension of p_k forces F∈𝒴̇} may be uncountable, and the property is about countable families. *Repair:* first strengthen p such that it forces 𝒴̇⊆[X_β]^{<w} for some β<w1 (𝒴̇ is countable, the poset proper). Then 𝒴* is a countable family.

### E5. Section 6, "One consequence"
"Neither L nor its negation, nor any of the cells, decides N under SH, apart from t>aleph1." The part on L is supported: L with N (3 Q, 7 Q), L with ~N (7, 9 plain), ~L with N (12), ~L with ~N (8). The part on the cells is not: both values are shown only in cells **1, 3, 5, 7, 8, 9** (9: - in p, pl, + in Q). In 2B, 4, 6B, 10, 11, 11P, 12, 12P with SH the manuscript has only +. Replace by "nor any of the cells 1, 3, 5, 7, 8, 9".

### Small repairs
* 1.3: remove from each E_l the countably many η for which a_η has a node of level ≤β.
* 3.1, plain rows: "we may assume that every node forces Ṫ to be Souslin" fails for a name of a given tree. Take the pairs (s,t) of D_Ṫ with s≥s0, where s0 forces it. A treated tree gets an uncountable antichain only below some condition of P_{D_Ṫ} (in 1.3 {root} is a maximal antichain), so use the poset below such a condition.
* 2.3, Laver forcing: choose a basic neighbourhood K'∋x with K'⊆K, K'∈N. Then T' is in N, and no thinning outside N is needed.
* 5.3: change the name ẋ off p, so that 1 forces it to be infinite.
* ENS, the proposition before Corollary 3.13: the union A_ξ=∪B^n_ξ has to be an intersection (misprint, no consequence).

## 2. Verdicts
| Result | Verdict |
|---|---|
| 1.1, 1.2 | CORRECT |
| 1.3 (P_T, P*_T; no pair (T,X)) | CORRECT (one word added) |
| 1.4, "several trees at once" | CORRECT |
| 2.1 (a), (b), (c); Hechler, avoiding, Laver-Prikry, P_T | CORRECT |
| "fully Ostaszewski": existence, b=aleph1, traces, FS limits | CORRECT |
| 2.2 | CORRECT; the "fully" clause AFTER REPAIR (E4) |
| 2.3 | CORRECT |
| 3.1: 1 Q, 5 Q (S and T) | CORRECT |
| 3.1: 1 pl, 5 pl | CORRECT with the s0 repair |
| 3.1: 3 pl | CORRECT AFTER REPAIR (E2) |
| 3.1: 8 pl, 8 Q | CORRECT (8 pl with the s0 repair) |
| 3.2 | CORRECT |
| 4.1 | CORRECT AFTER REPAIR (E3) |
| 4.2 power rows; plain rows | CORRECT, given 4.1 |
| 4.2 Q: 1, 2B, 4, 5, 6B, 9, 10, 11, 11P, 12, 12P | CORRECT |
| 4.2 Q: 3, 7 | GAP as written; CORRECT AFTER REPAIR (E1) |
| 5.1, 5.2, 5.3, 5.4 | CORRECT |
| Section 6, table | agrees with the theorems |
| Section 6, "One consequence" | not supported for the cells (E5) |

No result is false.

## 3. Reconstructions
**1.2.** 𝒲_β is the set of values w⊆T_β, taken uncountably often. If no 𝒲_β has an infinite disjoint subfamily and ∅∉𝒲_β, a finite h_β meets every member. D-almost all η have a_η|β∈𝒲_β (only countably many η have another value). Finitely many pairs (u,j), so one is D-large; one j for uncountably many β; two D-large sets meet. A set of pairwise comparable u_β of increasing level gives an uncountable branch. A side point meets each level in at most one node, as a node does. Correct.

**1.3.** After thinning, p_ξ=(r∪a_ξ,H_r∪H_ξ), |a_ξ|+|H_ξ|=n. Lemma 1.1 with the n+1 sets {z_η : η∈E_l}, l≤n, gives one ξ and η_0,…,η_n with y_ξ∈K_{z_{η_l}}. In a conflict between p_ξ and p_{η_l} the two members concerned pass through the same node of T_β, and this node is in w^l. A member of p_ξ passes through one node of T_β, the w^l are disjoint, so at most n indices l are bad. Conflicts with the root part do not occur: a_ξ has levels above all nodes in members of H_r, and r∪a_ξ is an antichain. The common extension forces y_ξ∈Ẏ∩K_{z_{η_l}}=∅. The ccc comes in the same way, without X: take any η_l∈E_l, l≤n, and ξ with levels above β.
*The non-existent pair.* Suppose y_η∈K_ξ implies t_η<t_ξ, for uncountably many different t. With w^0, w^1 disjoint (one node each) Lemma 1.1 gives η with y_η in K_ξ, K_ξ' with ξ∈E_0, ξ'∈E_1. So t_η<t_ξ and t_η<t_ξ'; for t_η of level ≥β its predecessor at level β is in w^0 and in w^1. Contradiction. So the obstacle named in part 2 is void.

**1.4.** In V[G_γ] X is sub-Ostaszewski by induction, and uncountably many p_ξ have p_ξ↾γ∈G_γ by the ccc. Lemma 1.1 gives y_ξ∈K_{z_η}; supports are disjoint above γ. Property K posets are an instance, by §3.

**2.1.** (a) τ is one trace for x in an uncountable Z. For v∈X_β the member of the v-th antichain which is compatible with p_x is in τ and decides v∈Ḋ. So p_x forces Ḋ⊆E. If x∈Z∩cl(E)∖E, K_x∩E is infinite and inside the finite set F_x. Such x exists: E⊆X_β is countable, cl(E) co-countable.
(b) If s has no rank, {n : s⌢n has a rank} is in 𝓘 (its rank would be the sup of countably many ranks plus one), so some f avoids all ranks below s; contradiction with an extension deciding ḋ_m. In the induction, given (s,f) and an open K∋x_m(s), {n∈B : h(n)∈K}∉𝓘, so it has a member n∉f(s), and (s⌢n,f) does not force ḋ_m∉K. The limit point x of (x_m(t))_m exists by sequential compactness, also when values repeat. B(t) is closed as K is open. There are countably many stems. Correct; (*) is used only here.
(c) For cofinality w: uncountably many p_x lie in one P_γ. D* is in V[G_γ], and is unbounded, as Ḋ⊆D*. A condition of the tail which forces v∈Ḋ is a condition in P_α/G_γ, so compatible with p_x. Correct. For uncountable cofinality countable sets appear before α, and 1.4 applies to uncountable ones.
*Which posets.* Avoiding: if B is not small it has an infinite B' without infinite small subsets; a convergent subsequence of h on B' is not small. Laver-Prikry: U such that every h:w→X converges along U; under CH there are aleph1 many h, and at each step a convergent subsequence on a set B'⊆B; tasks of the notes of the same form (one infinite subset is chosen) can be alternated. P_T: the trace on A depends on finitely many nodes of a countable tree.

**2.2.** D⊆Y* countable and dense exists since X is hereditarily separable in V[G_{γ_k}]; in N[G_{γ_k}], so D⊆δ. cl(D) contains all points ≥β for some β<δ by elementarity. By the hypothesis on blocks it is enough to put [δ,δ+w) into cl(Ẏ): this block has all later points in its closure. (Limits of blocks are absolute.) Ẏ with co-countable closure whenever it is unbounded gives both sub-Ostaszewski and countably compact. The iteration uses goodness of P_γ and properness only.

**2.3.** Correct. For Mathias forcing there is a shorter proof: P(w)/fin is countably closed and keeps X by the argument of 2.2, and Laver-Prikry (or Mathias-Prikry) forcing for the generic Ramsey ultrafilter is covered by 2.1(b). No entry of the yaml file uses 2.3.

**3.1.** *1 Q, 5 Q.* The iterands are ccc with countable traces, or L_𝓘 with (*), so s=aleph1 in cell 5 and t=aleph1 in cell 1 as in the notes; X is Ostaszewski by 1.3, 1.4 and 2.1. For T omit P_T; the others are sigma-centred.
*Plain rows.* V'[b] has the same countable sets, so X is generic over it for the same order. A branch of S in V[b][G_β] is, by coherence, a finite change of b, so generic, with the same extension; so D_Ṫ is Aronszajn. 1.3 and 1.4 are applied in V[b][G_β]. X is Ostaszewski in W0 by 2.1; in W0[b] countable sets are those of W0, uncountable sets are covered by 1.4. SH, no Q-set, t=aleph1: as written, with the s0 repair.
*Cell 8.* (*) is kept by posets with countable traces: with A, τ, z, D_δ as in the text, z and the D_δ are in the model over which (*)_z is applied, and D_δ is dense. The space X is countably compact wherever (*) holds: c_δ meets the countably many dense sets for D, so [δ,δ+w)⊆cl(D) for almost all δ. For the plain row: each S-name for an uncountable set is guessed at a stationary set of δ; the countably many sets E_s, s∈S_δ, are in the countable model over which c_δ is Cohen. So L, N and K fail.

**3.2.** MA(sigma-centred) with c=aleph2 gives t=aleph2. 1.3 and 1.4 keep X. The size of the trees is aleph1. X∪{∞} is a compact S-space, so K fails; t>aleph1 gives N. Correct.

**4.1 and the paper.** ENS section 3: under CH P(𝒳), for a maximal safe family 𝒳 of relevant spaces, is totally proper, has the aleph2-p.i.c., and gives each relevant space an uncountable free sequence. ENS section 4 iterates w2 times with countable supports over CH, uses P(𝒳) at limit stages and proper p.i.c. posets elsewhere, and leaves 2^{aleph1} free. So the use in 4.1 is what the paper allows. *No new reals* are added by P(𝒳); reals come from the other iterands only. The hypotheses hold at each stage: CH below w2 by the p.i.c. iteration theorem, and P(𝒳) is defined from CH alone. Steps 1, 2, 4 are correct; step 3 after E3.
*SH.* If S is Souslin at stage α of cofinality w1, X(S) is relevant there and gets an uncountable free sequence, whose closure properties contradict S(a) if S is Souslin at stage α+1. So S is killed at α+1, for each Souslin tree of the last model at a club of stages. Correct.

**4.2.** *Power rows.* |P(𝒳)|≤2^{aleph1}, the aleph2-c.c. holds, so 2^{aleph1} is unchanged and c=aleph2. Each preserved property speaks about reals of N[G], and for a lower bound of an N-generic sequence these are the reals of N. Correct; 2^{aleph1}>aleph2 is allowed by the paper.
*Plain rows.* C is closed under descending sequences of length ≤w1; c=aleph2 in V[G]; one step decides at most aleph1 statements, w2 steps suffice for all tasks (aleph2 countable subsets). X* is a space of V[G] with the properties used in steps 3 and 4. SH and all reals stay. Correct.
*Q rows with coding posets of size aleph1.* Proper of size ≤aleph1 implies the aleph2-p.i.c. At stages of cofinality w1 use P(𝒳) followed by the usual iterand, so that P(𝒳) is that of V[G_α]. 2^{aleph1}=aleph2 from GCH. Correct.
*Q rows 1, 5.* CS iteration of ccc posets of size ≤aleph1 after CH. One step: ranks with values in w∪{∞}; h constant or tending to ∞ on a positive B'; h[B']∈N is split by a_δ, so both sides are positive. For an ultrafilter: h maps some member of U off a set T_ξ, ξ<δ, or is constant on one, and T_δ∖T_ξ is finite. Limit: x* is infinite and in N[G_{γ_k}]. (s) is needed only in cell 5, (t) only in cell 1. Correct.

**5.2.** Each R_ξ is sigma-centred by first coordinates (P*_T: conditions with the same a are compatible). Order and compatibility are arithmetical in the parameter, so "maximal antichain" is Π^1_1 and passes from W0 to W. The common extension (a∪a',H∪H'') exists, as the conditions f↾γ, x_α↾γ were put into π(q). So G^R is generic over W0. Conditions in N are decided by G^R, since a member of H has only countably many initial segments in T (levels <γ), or lies in F_c, c<γ. FS limits of commuting complete embeddings are complete. Correct.
**5.3.** The sets C_k are defined from e for the iteration of countable length, uniformly in V1[a_ξ]=V1[a*]. "a_ξ∈𝓖" is forced by a finite σ over V1, and a* extends σ. So a_ξ, a*∈𝓖, with finite intersection. But members of C_k are centred and each forces that ẋ∖m is an infinite subset of its b: contradiction. Correct.
**5.4.** 5.2 is applied over V[G_α]; g(ξ), ξ≥γ, is independent of P^N. Correct.
**5.1.** L as in 8.4: P*_Z gives the L-space an uncountable discrete subspace. SH from P*_T. s=aleph1 from 5.3, 2^{aleph1}=c=aleph2, no Q-set. Correct.

## 4. The 50 variants of `values-perfect-normality.yaml`
A script compared each new variant with the cell and the row named in its source (cells and rows of `universe-combinations.yaml`, S or T): **49 of 49 agree in all values** which cell and row fix, and in ~BN, ~C, ~Co. The remaining one (`antichains-sigma-centred`, row t>aleph1) was compared by hand and agrees. Ids are unique and do not clash with those of `universe-properties.yaml`. The 46 rules there between properties with codes give no contradiction in any variant.

| Variants | L, N, K | Holds |
|---|---|---|
| `ostaszewski-{all-large, tower-qset, hechler, hechler-qset}-notree` | N -, K - | yes |
| `ostaszewski-bigfamilies-cohen-notree` | N -, K - | yes, after E2. The model has Mathias-Prikry posets M(U) with finite supports and no big families, so the id is misleading |
| `ostaszewski-nosouslin-cohen`, `ostaszewski-qset-notree` | L -, N -, K - | yes |
| `ostaszewski-{tower,hechler}-qset-tree` | L -, N -, K - | yes (L by the Souslin tree) |
| `antichains-sigma-centred` | N +, K - | yes |
| `local-iteration-no-compact-l-space` | L + | yes |
| `gently-*`: 13 plain rows, 13 power rows, Q rows 1, 2B, 4, 5, 6B, 9, 10, 11, 11P, 12, 12P | N +; K - where b=aleph1 | yes, after E3 |
| of these, the six in cells 12, 12P | L - | yes: cof(N)=aleph1 by the Sacks property, which totally proper posets and the collapse keep |
| `gently-qset-largesplitting-notree`, `gently-qset-narrow-notree` | L +, N +, K - | yes, only after E1 |

So all 50 hold after the repairs; the three which depend on a substantial repair are `ostaszewski-bigfamilies-cohen-notree`, `gently-qset-largesplitting-notree`, `gently-qset-narrow-notree`. The mechanical test covers consistency with the lists, not the forcing arguments; those are section 3.

## 5. Order of lemmas for Lean
Names are of declarations or modules in the library now; "new" is what has to be written.

**A. Theorem 3.2 (the shortest new value).**
1. New: 1.1 for `IsDenseSystemIn` (`Forcing/SubOstaszewski/Internal`), from `IsBad`, `IsBad.false` (`Preserve`).
2. New: 1.2, for families of finite sets of nodes and closed chains. A uniform ultrafilter can be replaced by a finite counting argument on n+1 levels, or used externally.
3. New: 1.3, with the pattern of `exists_isBad` and `IsDenseSystemIn.extend_of_propertyK`; the ccc from the same lemma.
4. 1.4: in `Iteration` generalise `IsDenseSystemIn.fsIter` from `HasPropertyKIn` to "keeps the system in every stage" (done: `isDenseIn_of_keeps`) (`exists_generic_uncountable` stays).
5. The iteration of `exists_ctm_denseSystem_martinAxiomSigmaCentred` (`Models`) with P_T at the Souslin tasks; final step by `ExistsDenseSystem.existsSubOstaszewskiSpace` (`Bridge`) and `not_perfectlyNormalSpace_onePoint`, `perfectlyNormalSpace` (`Theorems/SubOstaszewski/Space`). As a sentence: `ExistsDenseSystemIn.exists_sentence`.

**B. 1 Q and 5 Q.**
1. New: a predicate "countably compact" for a dense system in M, and its bridge to `ExistsCountablyCompactSubOstaszewskiSpace`; construction from diamond as `existsDenseSystemIn_of_diamondIn`.
2. New: 2.1(a) from `CountableTraces` / `Slim` (`HechlerSouslin/Traces`, `HechlerQSet/Slim`); P_T has countable traces as in `hasCountableTraces_souslinTree`.
3. New: 2.1(b), ranks over L_𝓘; (*) for the ideal of `HechlerQSet/Poset.small` and for `TowerQSet/Poset.dual`; in `TowerQSet/Ultrafilter.exists_good` add the convergence tasks.
4. New: 2.1(c), beside `isDenseIn_of_keeps`.
5. Values: `TowerQSet/Step.robust_dual`, `HechlerQSet/Preserve.eventuallySplits_mixed`, with P_T in place of the trees.

**C. Plain rows 1, 5.** New: D_Ṫ below s0; it is Aronszajn over V[b] by coherence (`CoherentTree`); `HechlerSouslin/Stages.stage_souslin`, `stage_prod_hasCCC`, `Antichain.exists_thinOrder_antichain` have the pattern; genericity of X over V'[b].
**D. Cell 8.** (*) of §10 and its preservation by countable traces (`exists_trace_cover`); countable compactness from (*).
**E. Cell 3 plain.** Fully Ostaszewski; the filter of E2 as a lemma without forcing (invariant, good pieces, open condition, compactness, subsequences); then M(U).

**F. N (4.1, 4.2).**
1. New, pure topology: a perfectly normal countably compact space has no uncountable discrete subspace; ENS Proposition 3.1 (a separable member of the filter, or an uncountable free sequence); a free sequence is discrete.
2. New: P(𝒳): safe families; `TotallyProper` (`SouslinFree/Countable/ProperStep`); the p.i.c.; the free sequence.
3. *Interface.* `ProperIteration.IsPicIn` with `IsoPair` asks only that h fixes Q.P and Q.le. Shelah's condition also has "h is the identity on K₁∩K₂", and the proof for P(𝒳) uses it. As it stands `IsPicIn` is a stronger demand, which this proof does not give. Add the clause to `IsoPair` (existing instances stay true, as the hypothesis gets stronger) and supply it in the proofs of the aleph2-c.c. and of CH at the stages (`ProperIteration/Frame.AllPic`, `Alternate.allPic_mix`), where the pairs come from a Δ-system.
4. Reflection: step 3 with the index set E of E3; stages of cofinality w1.
5. Power rows: P(𝒳) beside `treePoset` as iterand. Lemmas for all totally proper posets exist: `exists_decides`, `hasLaverProperty_of_totallyProper`, `goodR_of_totallyProper`, `oneStepR_pair_of_totallyProper`, `hasMasters_of_totallyProper`, `oneStep_of_totallyProper`, `oneStep_pair_of_totallyProper`, `preservesLines_of_totallyProper`, `givesBounding_of_totallyProper`. For the models of `CreatureModel`, `CreatureTower`, `FiniteNorm`, where trees are treated separately, such a lemma is new.
6. Plain rows: `PowerCollapse/{Collapse,Sequences,Realised}` and the lemma that a counterexample after the collapse gives X* before it.
7. Q rows 1, 5 with countable supports: (s), (t) for L_𝓘 and at limits.
8. Q rows 3, 7: E1 (a)-(g). The iteration theorems now assume `CSIterAllProper`; here only the property relative to submodels which the guess weakly escapes is available, so a relative version is needed. Do these last.

**G. 5 plain S.** 5.2 (local iterations, by induction along A), 5.3, 5.4, then 5.1 with P*_Z. 2.2 and 2.3 are needed for no value.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
