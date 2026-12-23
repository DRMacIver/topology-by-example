# Perfect normality, third part

This continues `perfect-normality.md` (sections cited as §7, …) and `perfect-normality-2.md`. L, N, K are the three properties, T and S mean "there is a Souslin tree" and "there is none", and p, pl, Q are the power, plain and Q rows.
**Everything labelled PROVED HERE is unread by anyone else.** Nothing here is in Lean, except that Lean now has §7(a), §7(b) and theorem 8.2 (`Forcing/SubOstaszewski`, `Forcing/FillingAxiom`). Nothing is proposed as an open problem.

## 0. Corrections to earlier files
* *Attempt B of `perfect-normality-2.md`, section 4, is not an obstacle.* It supposed a relation "y_η∈K_ξ implies t_η<t_ξ" between a sub-Ostaszewski space and an Aronszajn tree. Theorem 1.3 shows that no such pair exists.
* The statement in section 7 there, that no row is known with both values of a property, is superseded by section 4.

## 1. Finite antichains keep every sub-Ostaszewski space   (PROVED HERE, unchecked)
X is a space on w1: locally compact Hausdorff, countable initial segments open, uncountable sets have co-countable closure (*sub-Ostaszewski*). It is *Ostaszewski* if moreover it is countably compact; then closed sets are compact or co-countable. K_z always denotes a compact open neighbourhood of z. A topology of the ground is used as a base in extensions.

**Lemma 1.1.** Let Y, Z_0,…,Z_k⊆X be uncountable, and K_z given for z∈Z_m. All but countably many y∈Y are in ∩_m∪{K_z : z∈Z_m}.
Proof. Let U=∪{K_z : z∈Z_m}. If Y\U is uncountable, its closure misses only countably many points, but it misses the uncountable set Z_m, as U is open. QED

**Lemma 1.2 (splitting).** Let T be an Aronszajn tree. For η<w1 let a_η be a finite set of at most n nodes and side points; a side point is a chain of T closed downwards (countable or not cofinal, as T has no uncountable branch). The levels of the nodes of a_η tend to w1. Write a_η|β for the set of the nodes of T_β which are below a node of a_η or in a side point of it.
Then for some β there are pairwise disjoint finite sets w^l⊆T_β, l<w, and uncountable E_l such that a_η|β=w^l for η∈E_l. (If all a_η|β are empty, the w^l are empty.)
Proof. T_β is countable, so all but countably many η have a_η|β in the countable set 𝒲_β of the values taken uncountably often. If for some β there is an infinite pairwise disjoint subfamily of 𝒲_β, we are done. Otherwise a maximal disjoint subfamily is finite, and its union h_β is a finite set which meets every member of 𝒲_β other than ∅. If ∅∈𝒲_β we use it for all l.
Otherwise let D be a uniform ultrafilter on w1. For each β there are u_β∈h_β and an index j_β≤n such that for D-almost all η the j_β-th member of a_η passes through u_β. For uncountably many β the index is the same. For two of them some η serves both, so u_β, u_β' are comparable. They give an uncountable branch. Contradiction. QED

P_T is the poset of finite antichains of T. P*_T is the poset of `perfect-normality-2.md`, section 3 (T⊆2^{<w1}; conditions (a,H), H⊂2^{w1} finite, new nodes are not initial segments of members of H).

**Theorem 1.3.** Let T be Aronszajn and X sub-Ostaszewski. P_T and P*_T are ccc and force that X is sub-Ostaszewski.
Proof. Let p force that Ẏ is uncountable and that uncountably many points are outside its closure. For ξ<w1 choose p_ξ≤p, y_ξ,z_ξ≥ξ and K_{z_ξ} such that p_ξ forces y_ξ∈Ẏ and K_{z_ξ}∩Ẏ=∅. Pass to an uncountable set of ξ with p_ξ=(r∪a_ξ,H_r∪H_ξ), where the levels of a_ξ exceed all levels of nodes of T contained in members of H_r, increase with ξ, and |a_ξ|+|H_ξ|=n.
Apply Lemma 1.2 to the sets a_ξ∪H_ξ. By Lemma 1.1 there is ξ, with levels of a_ξ above β, such that y_ξ∈K_{z_{η_l}} for some η_l∈E_l, for all l≤n (the y_ξ may be assumed different). A conflict between p_ξ and p_{η_l} is one of: comparable nodes t∈a_ξ, t'∈a_{η_l}; or t∈a_ξ, t⊂f∈H_{η_l}; or t'∈a_{η_l}, t'⊂f∈H_ξ. In each case
a member of p_ξ's part passes at level β through a node of w^l. Each of the n members passes through at most one node of T_β, and the w^l are disjoint. So for some l≤n there is no conflict, and p_ξ, p_{η_l} are compatible. A common extension forces y_ξ∈Ẏ∩K_{z_{η_l}}=∅. Contradiction. The same argument without X gives the ccc. QED

**Lemma 1.4.** FS iterations of ccc posets, each of which is forced to keep X sub-Ostaszewski, keep it so.
Proof. Induction on the length α. Let p_ξ, y_ξ, K_{z_ξ} be as before, for P_α. If uncountably many p_ξ are in one P_γ, γ<α, some condition forces uncountably many of these into G_γ. In V[G_γ] Lemma 1.1 gives ξ,η with p_ξ,p_η∈G_γ and y_ξ∈K_{z_η}, a contradiction. This settles cofinality w. Otherwise pass to supports which form a Δ-system with root contained in γ<α, and to
uncountably many ξ with p_ξ|γ∈G_γ. Two conditions with y_ξ∈K_{z_η} are compatible, as their supports above γ are disjoint. QED
By §3 posets with property K keep X. So **all FS iterations of property K posets and posets P_T, P*_T (T Aronszajn at its stage) keep X sub-Ostaszewski.**

**Several trees at once.** The FS product of P_T over any set of Aronszajn trees is ccc and keeps X: a Δ-system reduces it to finitely many trees, and their disjoint sum is an Aronszajn tree. (With 2^{aleph1} trees it adds 2^{aleph1} reals, so it does not serve the power rows.)

## 2. Countable compactness   (PROVED HERE, unchecked)
Let X be Ostaszewski. For β<w1 the open set X_β=β is the union of increasing compact open sets C_m^β. A poset is *good for X* if it forces that X is Ostaszewski. X is countably compact and first countable, so every sequence in X has a convergent subsequence.

**Theorem 2.1.** Let P be ccc and force that X is sub-Ostaszewski. Then P is good for X in each of these cases.
(a) P has countable traces: for countable A⊆P there are only countably many sets {q∈A : q compatible with p}, p∈P.
(b) P=L_𝓘 for an ideal 𝓘 on w containing the finite sets. Conditions are (s,f), s∈w^{<w}, f:w^{<w}→𝓘; s may be extended to t with t(i)∉f(t|i). We require of 𝓘:
(*) if B∉𝓘 and h:B→X, there is x∈X with {n∈B : h(n)∈K}∉𝓘 for every neighbourhood K of x.
(c) P is an FS iteration of ccc posets which are forced to be good.
Proof. Suppose p0 forces that Ḋ⊆X_β is infinite without accumulation point in X. Then Ḋ∩C is finite for each compact C⊆X. For x∈X fix a compact open K_x∋x.
(a) Take p_x≤p0 and F_x with p_x⊩Ḋ∩K_x=F_x. Let A⊆P be the union of countable maximal antichains deciding "v∈Ḋ", v∈X_β. For all x in an uncountable Z the trace of p_x on A is the same τ. Let E be the set of v such that some q∈τ forces v∈Ḋ. Each p_x, x∈Z, forces Ḋ⊆E. So E is contained in no compact set, and cl(E) is co-countable.
Take x∈Z∩cl(E)\E. Then K_x∩E is infinite. For v∈K_x∩E some q∈τ forces v∈Ḋ and is compatible with p_x, so v∈F_x. Contradiction.
(b) For a stem t of a condition below p0 let B(t) be the set of x∈X such that for each neighbourhood K of x and each finite F no condition (t,f) forces Ḋ∩K⊆F. B(t) is closed.
*Claim: B(t) is contained in no compact open C.* Let ḋ_m name the least element of Ḋ\(C∪C_m^β). For fixed m let rk(s)=0 if some (s,f) decides ḋ_m, and rk(s)≤ρ if {n : rk(s⌢n)<ρ}∉𝓘. Every s has a rank: otherwise some f allows only extensions of s without rank, but a condition below (s,f) decides ḋ_m.
By induction on rk(s) there is x_m(s)∈X such that for no neighbourhood K of it a condition (s,f) forces ḋ_m∉K: at rank 0 the value; at larger rank apply (*) to h(n)=x_m(s⌢n), n∈B={n : rk(s⌢n)<rk(s)}. (K may be taken open. If n∉f(s) and h(n)∈K, then (s⌢n,f) does not force ḋ_m∉K.)
As ḋ_m∉C and C is open, x_m(t)∉C. Let x be such that each neighbourhood contains x_m(t) for infinitely many m. Given K open and F finite, take such an m with F⊆C_m^β. Some extension of (t,f) forces ḋ_m∈K, and ḋ_m∉F. So x∈B(t). As C is open and contains no x_m(t), x∉C. This proves the claim.
So each B(t) is co-countable. There are countably many t, so there is x in all B(t). Some (t,f)≤p0 decides the finite set Ḋ∩K_x. This contradicts x∈B(t).
(c) By Lemma 1.4 only countable sets matter, and they appear at earlier stages unless the length α has cofinality w. In that case take p_x⊩Ḋ∩K_x=F_x for all x. Uncountably many p_x are in one P_γ, γ<α, and some condition forces that p_x∈G_γ for all x in an uncountable Z. In V[G_γ] let D* be the set of v such that some condition of the tail forces v∈Ḋ. If D* were contained in a compact set, Ḋ would be. X is Ostaszewski in
V[G_γ], so cl(D*) is co-countable. Take x∈Z∩cl(D*)\D*. For v∈K_x∩D* a condition forcing v∈Ḋ is compatible with p_x∈G_γ, so v∈F_x. But K_x∩D* is infinite. Contradiction. QED

*Which posets are covered.* All L_𝓘 are sigma-centred, so they keep X sub-Ostaszewski (§3).
* Finite sets: (*) holds as X is sequentially compact. So **Hechler forcing** (in its tree form) is good. Countable posets are good by (a).
* Dow's avoiding posets (notes, "A Hechler real which avoids some branches"): 𝓘 is the ideal of small sets, c being small if each infinite subset of c meets some b_x, x∈A, in an infinite set. If B is not small, it has an infinite subset B' almost disjoint from all b_x, and no infinite subset of B' is small. Take a subsequence of h|B' converging to x. So they are good.
* **Laver–Prikry posets**: 𝓘 dual to an ultrafilter U such that each h:w→X converges in X along U. Under CH such U are built in w1 steps: a countably generated filter has a pseudointersection B, and h has a convergent subsequence on some B'⊆B; add B'. This can be alternated with any other tasks which are met in this way, such as those of the notes which keep a tower.
* **P_T for Aronszajn T**: ccc and sub-Ostaszewski by 1.3. For countable A⊆P_T take γ above the levels of its nodes. The trace of p on A depends only on the nodes of p below γ and on the predecessors in T_γ of the others. So P_T has countable traces.

**A stronger property.** Call X *fully Ostaszewski* if moreover for each countable family 𝒴 of finite subsets of X which is *unbounded* (for each compact C some F∈𝒴 misses C) all but countably many x∈X have in each neighbourhood a member of 𝒴. Under diamond such X exist: in the construction of §6, Model A, or of `perfect-normality-2.md` 5.1, a guessed 𝒴⊆[X_δ]^{<w} contains F_n disjoint from the n-th compact set,
and each of the infinitely many new sets Q_l is made to contain infinitely many F_n; later points are limits of the new block. The generic space of §6 is fully Ostaszewski for the same reason, by density. This property implies b=aleph1: if e_i lists a closed discrete subset of some X_β, sets {e_i : m≤i≤d(m)} with d dominating contradict it. So it is of use only in rows with b=aleph1.
*Posets with countable traces which keep X sub-Ostaszewski, and FS limits, keep X fully Ostaszewski.* The proofs of (a) and (c) apply with "F∈𝒴̇, F⊆K_x" in place of "v∈Ḋ∩K_x".

**Theorem 2.2 (countable supports).** Suppose that for each limit η all points of X of index ≥η+w are in the closure of the block [η,η+w); all our spaces have this. Let P_α be a CS iteration of proper posets, each forced to be good for X. Then P_α is good for X. The same holds for "fully Ostaszewski".
Proof. Induction on α; let α be a limit. It suffices that each Ẏ⊆X forced to be in no compact set has a co-countable closure. Let p∈P_α, N∋p,Ẏ,X be countable elementary and δ=N∩w1. We build an N-generic q≤p which forces [δ,δ+w)⊆cl(Ẏ). Then Ẏ has all points ≥δ in its closure.
Follow the usual proof along γ_k∈N cofinal in sup(N∩α). In V[G_{γ_k}], G_{γ_k} N-generic, the current tail condition p_k is in N[G_{γ_k}]. The set Y* of v such that some extension of p_k in the tail forces v∈Ẏ is in N[G_{γ_k}] and in no compact set. X is Ostaszewski, so HS there. So some countable D⊆Y* in N[G_{γ_k}] is dense in Y*, D⊆δ, and cl(D) contains all points ≥β for some β∈N[G_{γ_k}], so β<δ.
So for the i-th point z=δ+i and its n-th basic neighbourhood K there is v∈D∩K, and some extension of p_k in N[G_{γ_k}] forces v∈Ẏ. Take it as the next condition. All pairs (i,n) are treated. For the second statement use 𝒴̇ in the same way. QED

**Theorem 2.3. Laver, Miller, Sacks and Mathias forcing are good for X**, if X is as in 2.2.
Proof for Laver forcing. Let T force Ẏ to be in no compact set, T∈N as before. For a tree T let B(T) be the set of x∈X such that for each neighbourhood K of x there is a T'≤T with the same stem and a front of T' such that at each node t of the front T'_t forces some v∈K into Ẏ.
*B(T) is in no compact open C.* Take a name for an element of Ẏ\C and a T'≤T in N with the same stem and a front whose nodes decide it. Go back from the front: thin the successors of each node such that their values converge in X, and give the node the limit as value. This is possible since X is sequentially compact. The value x at the stem is not in C. Given an open K∋x, thin again: at each node with value in K keep the successors with value in K. So x∈B(T).
So cl(B(T)) is co-countable, and by elementarity contains [δ,δ+w), as in 2.2 already for B(T)∩N. Given a basic neighbourhood K of δ+i take x∈B(T)∩K∩N. The tree T'∈N and its values are in N, and the last thinning, done outside N, leaves a front of nodes t with T'_t∈N, each of which forces some v∈K into Ẏ. So the usual fusion, in which the tree above each node of the last front is in N, meets the tasks (Ẏ,i,n) and the dense sets of N.
Miller forcing: the same, with infinitely splitting nodes. Sacks forcing: at each step there are finitely many nodes, and the tree above each may be replaced by any extension in N; use Y* as in 2.2.
Mathias forcing: for (s,A) and a name use a barrier on A whose members decide it, and thin A such that for each t⊆A below the barrier the values at t∪{n} converge to the value at t. In the fusion choose the next number n_k∈A_k so large that for each t⊆{n_0,…,n_{k-1}} with an active task the value at t∪{n_k} is still in the neighbourhood K of this task. This is one condition for each of finitely many t. A_{k+1}∈N is A_k, thinned for the new stems. QED

*Lemma A of §12 (big families) keeps fully Ostaszewski spaces only for one target at a time* (see section 6), so I do not claim it for this poset.

## 3. N, K and L fail in rows without a Souslin tree   (PROVED HERE, unchecked)

**Theorem 3.1.** N and K fail in some universe of each of the rows: **1 plain S, 1 Q S, 5 plain S, 5 Q S, 3 plain S, 8 plain S, 8 Q S**, and N fails in some universe of **1 Q T and 5 Q T**. In the two rows of cell 8 also L fails there.

*Q rows of 1 and 5.* Take the library's FS iterations (`Forcing/TowerQSet`, `Forcing/HechlerQSet`) over a model of GCH and diamond with X Ostaszewski. The iterands are Hechler forcing, avoiding posets and, for cell 1, Laver–Prikry posets for ultrafilters which satisfy (*) as well. For S use P_T, T Souslin at the stage, in place of all slim posets.
The notes show that ccc posets with countable traces keep the splitting sequence (s=aleph1) and the tower (t=aleph1). A Souslin tree of the last model is Souslin at the stage where it is treated, and P_T gives it an uncountable antichain below some condition. So all cardinals, the Q-set and SH are as in the library. X is Ostaszewski by section 2, so N fails (X is perfectly normal, countably compact, not compact) and K fails (X∪{∞}).
For T omit the P_T; the other posets are sigma-centred and keep a Souslin tree of the ground.

*Plain rows of 1, 5, 3, 8.* Let V'⊨V=L, S∈V' a coherent Souslin tree, and V=V'[X], X generic for the countably closed order of §6. Countably closed posets keep S Souslin. If b is S-generic over V, then X is generic over V'[b] for the same order, since V'[b] has the same countable sets, and CH holds there. By the proof of Theorem G X is sub-Ostaszewski in V[b].
In V we iterate with finite supports posets which are sigma-centred, countable or of the following form. Let Ṫ be an S-name for a Souslin tree. There is a club of levels γ_α such that nodes of S of level γ_α decide Ṫ up to level α. Let D_Ṫ be the set of pairs (s,t), s∈S of level γ_α, t forced by s to be in Ṫ_α, with (s,t)<(s',t') iff s<s' and s'⊩t<t'. This is a tree with countable levels. *We use P_{D_Ṫ}.*
Finally we force with S. Call the model before the last step W0.
* *D_Ṫ is Aronszajn in V[b][G_β].* An uncountable branch gives an uncountable branch c of S and one of Ṫ[c]. By coherence c is b with a finite change: the finite sets where c|α and b|α differ increase, so they are constant from some α on. So c is generic, V[G_β][c]=V[G_β][b], and Ṫ[c] is Souslin there. (We assume, as we may, that every node forces Ṫ to be Souslin.) Contradiction.
* So by 1.3, applied in V[b][G_β], P_{D_Ṫ} is ccc and keeps X sub-Ostaszewski there. Sigma-centred posets of V[G_β] are sigma-centred in V[b][G_β]. By 1.4 X is sub-Ostaszewski in W0[b], and the iteration is ccc in V[b], so S is Souslin in W0.
* X is good along the iteration by section 2. So X is Ostaszewski in W0, and in W0[b], as S adds no countable sets. So N and K fail in W0[b].
* *SH in W0[b].* A Souslin tree there has a name Ṫ which appears at some stage and is treated. The generic antichain A⊆D_Ṫ is uncountable, so some node forces uncountably many s with (s,t)∈A into b. The corresponding t are pairwise incomparable in Ṫ[b].
* *No uncountable Q-set in W0[b]* and t=aleph1. Let ṙ_ξ name different reals, decided at levels γ_ξ of S, increasing. The set {r_ξ : b(γ_ξ)=1} is not a relative F_σ: a code is in W0, and some s forces it to work; take ξ with γ_ξ above s and an extension of level γ_ξ which decides r_ξ; both values b(γ_ξ) are possible. (S is pruned such that both s⌢0, s⌢1∈S.)
  In W0 embed S into [w]^w such that larger nodes go to almost smaller sets and incomparable ones to almost disjoint sets. The images of b form a tower: a pseudointersection is in W0 and would define b there.
* The five cardinals of the cell do not change in the last step, as no reals are added, and 2^{aleph1}=c=aleph2.

*Cell 1*: iterate Hechler and Laver–Prikry posets for ultrafilters with (*), and P_{D_Ṫ}. Then s, b, cov(M)>aleph1. *Cell 5*: Hechler and P_{D_Ṫ}. These have countable traces, so s=aleph1 as in the notes.
*Cell 8*: Cohen forcing and P_{D_Ṫ}; see below for non(M)=aleph1.
*Cell 3*: Cohen forcing, P_{D_Ṫ} and Mathias–Prikry posets M(U), with X fully Ostaszewski. *Construction of U.* Fix an unbounded <*-increasing family B=(f_ζ), ζ<w1, of increasing functions. Build U by a recursion of length w1 from countably generated filters F, with countably many *promises*. A promise is a sequence (𝒯_k) of finite sets of nonempty finite sets with min→∞. We keep that
for each A∈F and each finite partition of A one piece contains, for each of finitely many given promises, members of 𝒯_k for infinitely many k. So F can be extended by a piece of any partition of w. Consider a task: a stem s and an M(F)-name for a countable family 𝒴 of finite subsets of X, or for a function g. For each k let H_k be the set of t such that (s∪t,A) decides, for some A∈F,
a member F of 𝒴 disjoint from the k-th compact set, or g(k). If for some A∈F and some finite partition of A every piece which is good for the promises contains no t∈H_k for some k, add such a piece to F; then the object is not a name of the required kind for M(U), and nothing has to be done. Otherwise compactness of the space of partitions of A_k into k pieces, A_k the k-th generator of F,
gives finite 𝒯_k⊆H_k, beyond k, such that every piece of such a partition which is good for the promises treated so far contains a member of 𝒯_k. Let G_k be the finite union of the decided sets, or the maximum of the decided values. Treat the first k stems at once in 𝒯_k.
For g: infinitely many k satisfy f_ζ(k)>G_k for some ζ, and we make {𝒯_k : f_ζ(k)>G_k} a promise. So no condition with stem s forces f_ζ≤g from some point on. For 𝒴: as X is fully Ostaszewski, some x∈X has G_k contained in arbitrarily small neighbourhoods for infinitely many k. We make a subsequence with G_k→x a promise. So
no condition with stem s forces that some neighbourhood of x contains no member of 𝒴.
*X is fully Ostaszewski after M(U).* Let B(s) be the set of x such that no (s,A) forces a neighbourhood of x to contain no member of 𝒴̇. It is closed. Given a compact open C, the family {F∈𝒴̇ : F∩C=∅} also was treated, so gives a point of B(s)\C. So B(s) is co-countable, for each of the countably many s, and we finish as in 2.1(b). Sub-Ostaszewski is clear as M(U) is sigma-centred.
B stays unbounded by M(U), by the promises; by posets with countable traces (the bounds forced by the conditions of one trace); and by FS limits. Good spaces are kept by the others by 2.1(a),(c). M(U) adds a set not split by old sets. So b=aleph1<s, cov(M).

*Cell 8.* Let c_δ (δ<w1) be Cohen reals over V0 and build X with c_δ choosing the partition (Q_l) at stage δ, generically. Let y_δ code the stages <δ of the space of §10 and of X. Property (*)_x of §10 gives: for each real x of a model in which (*) holds and codes an infinite D⊆X_β, for almost all δ the reals c_δ meet the dense sets "the n-th neighbourhood of δ+i contains points of D outside C_m^δ" for D contained in no compact set. So **X is countably compact wherever (*) holds.**
*(\*) is kept by ccc posets with countable traces.* Suppose that uncountably many δ are bad for x, with p_δ, a_δ, and e fixed. Let A be a countable union of maximal antichains deciding x|n, n<w. Uncountably many p_δ have the same trace τ on A. Let z be the set of s such that some q∈τ forces s⊂x, and let D_δ be the union over s∈z of the strings enumerated from s⊕a_δ⊕y_δ. It is dense: given u, some t≤p_δ forces an extension of u to be
enumerated from some s⊂x; the member of the antichain compatible with t which decides x|length(s) is in τ. By (*)_z some c_δ has an initial segment in D_δ, from some s. A condition of τ forcing s⊂x is compatible with p_δ. Contradiction.
So for cell 8, Q S, iterate over V0[c_ξ : ξ<w1], with GCH and SH treated by P_T, the posets Q_Y (iii) of §10, Cohen forcing and P_T. The first two are sigma-centred. By §10 and the above (*) holds at the end. So L fails (the space K of §10), non(M)=aleph1 as (c_δ) is a Luzin set, and X is Ostaszewski: it is sub-Ostaszewski in V0[c] (c_δ is Cohen over the model of the other c_ξ, so contains a name of an uncountable set as in Theorem G) and by 1.3, 1.4.
For the plain row use Cohen forcing, P_{D_Ṫ} and S as above, the c_δ being chosen in V over countable submodels as in the last paragraph of §10, but Cohen over N_δ[b'] for S as well: S adds no reals, so the dense sets named by S below δ which matter are those given by reals of N_δ. In V, which satisfies diamond, guess S-names of uncountable sets Ẏ as in §7(b): for δ in a club and each s∈S_δ the set of
points of X_δ forced into Ẏ by initial segments of s is determined; there are countably many s, and the partition at stage δ is chosen such that each new point is a limit of each of those which is in no compact set. The c_δ is Cohen over a countable model containing these sets, so it does this. So S forces that X is sub-Ostaszewski. (*) is kept by S. So L, N, K fail in cell 8, plain S. QED

**Theorem 3.2. K fails in a universe of the row "t>aleph1, S".** Over a model of GCH with a sub-Ostaszewski X iterate with finite supports, w2 times, all sigma-centred posets of size aleph1 and P_T for the Souslin trees T of the intermediate models. MA(sigma-centred) gives t=c=aleph2, SH is clear, and X is sub-Ostaszewski by section 1. In particular MA(aleph1) fails, and this is the row of theorem 8.2. QED
So **K takes both values in this row**: MA(sigma-centred) and SH do not imply K, and MA(sigma-centred), SH and K do not imply MA(aleph1).

## 4. N holds in most rows without a Souslin tree   (published poset; the rest PROVED HERE, unchecked)
Source: T. Eisworth, P. Nyikos, S. Shelah, "Gently killing S-spaces", Israel J. Math. 136 (2003), arXiv math/9812133. PUBLISHED (read: definitions, statements and proofs of sections 3 and 4).
A space is *relevant* if it is first countable, regular, countably compact, not compact, of size aleph1, and without uncountable free sequences. **Their Conclusion 2:** under CH there is a totally proper poset P(𝒳) with the aleph2-p.i.c. which gives every relevant space of the ground model an uncountable free sequence. (Totally proper: every countable elementary N has N-generic sequences with lower bounds; so no new countable sets appear.)

**Theorem 4.1.** Let P be a CS iteration of length w2 over a model of CH of proper posets with the aleph2-p.i.c., such that at stages of cofinality w1 the poset P(𝒳) of that stage is used. Then N holds in V[G], and there is no Souslin tree.
Proof. (Their proof of Theorem 6, without the parts on compactness and b>aleph1.) CH holds at each stage below w2, and P has the aleph2-c.c. Let X∈V[G] be perfectly normal, countably compact and not compact.
1. X is first countable, since points are G_δ and X is regular and countably compact. X has no uncountable discrete subspace: such a D is open in F=cl(D), so D is a countable union of closed sets, one of which is an uncountable closed discrete set. In particular X has no uncountable free sequence.
2. Let 𝓕 be a maximal filter of closed subsets with empty intersection. It is closed under countable intersections, as X is countably compact. Some separable F0 is in 𝓕; otherwise their Proposition 3.1 gives an uncountable free sequence. Replace X by F0. Then |X|≤c=aleph2 and X has a base of size aleph2. Let the points be ordinals below w2.
3. Take a continuous chain of elementary submodels M_ξ, ξ<w2, of size aleph1 as in their proof, containing X, the base, 𝓕 and G, and α<w2 of cofinality w1 with M_α∩w2=α and M_α∩[α]^w=V[G_α]∩[α]^w. Let X_α=X∩M_α. By their Claim 4.3 the traces of the base members in M_α are a base of X_α and are in V[G_α]. X_α is regular and first countable.
   A countably infinite A⊆X_α in V[G_α] is in M_α, so it has a limit point in M_α. So X_α is countably compact in V[G_α]. For x∈X_α some open U_x∋x in M_α and F_x∈𝓕∩M_α are disjoint. Finitely many F_x have a common point in M_α, so no finitely many U_x cover X_α. So X_α is not compact in V[G_α]. If CH there and |X_α|=aleph1 (it cannot be countable, being countably compact, first countable, regular and not compact).
4. X_α has no uncountable free sequence in V[G_α], since it would persist. So X_α is relevant, and at stage α it gets an uncountable free sequence. This is a discrete subspace, witnessed by basic open sets, so it is an uncountable discrete subspace of X. Contradiction with 1.
*SH.* Let S be a Souslin tree of V[G]. It is in some V[G_α] of the kind above, and is Souslin there. By theorem S(b) of §7 and CH there is a perfectly normal, countably compact, noncompact X(S) on its nodes, which is relevant by 1. So it gets an uncountable discrete subspace. But S is Souslin in V[G_{α+1}], and the proof of S(a) shows that uncountable sets have co-countable closure in every such extension. Contradiction. QED
(Remark: so no iteration as in 4.1 keeps a Souslin tree, in accordance with "CH and a Souslin tree refute N".)

**Theorem 4.2.** N holds in some universe of each of the following rows with SH:
* power and plain rows of **1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11, 11P, 12, 12P**;
* Q rows of **1, 2B, 3, 4, 5, 6B, 7, 9, 10, 11, 11P, 12, 12P**.
Proof. *Power rows.* In the notes ("Destroying all Souslin trees at once") these rows come from CS iterations over CH, 2^{aleph1}>aleph2, in which a totally proper poset R with the isomorphism condition alternates with posets which have it as well: Mathias and Cohen forcing (1), Mathias (2B), big families with Cohen forcing (3) or alone (4), Hechler (5), Laver (6B), narrow sets (7), Cohen (8), Miller (10), and partition posets, wide trees and Sacks forcing (11, 11P, 12, 12P).
Use P(𝒳) in place of R or in addition to it. *The values of the row are unchanged*: each preserved property there is a statement about the reals of N[G], for a countable elementary N and some ground model data. If P is totally proper, some generic conditions decide all names in N for reals, with values in N. So the reals of N[G] are those of N, the property holds trivially, and countable supports preserve it as before.
*Plain rows.* Collapse 2^{aleph1} to aleph2 (notes, "Lowering the power of aleph1") by the poset C of V[G], which is closed under descending sequences of length ≤w1. No reals and no w1-sequences are added, so the row is right and SH remains. A counterexample to N in V[G][C] may be new. Suppose there is one. By steps 1 and 2 of 4.1, whose argument uses only c=aleph2, there is a first countable, regular,
countably compact, noncompact X on an ordinal ≤w2, with a base of size ≤aleph2 and without uncountable discrete subspace. In V[G] build a descending sequence (c_ξ), ξ<w2, of conditions of C such that c_ξ decides the traces on ξ of the first ξ base members. The decided traces define in V[G] a space X* on the same ordinal. Along the way decide also: for each x a countable base of
neighbourhoods and for each of them a smaller one with closure inside it, and for y outside this closure a disjoint neighbourhood; for each x an index of a base member U_x, such that no finitely many U_x cover X; for each countable subset of X* a limit point (there are aleph2 countable subsets, c=aleph2). So X* is first countable, regular, countably compact and not compact.
It has no uncountable discrete subspace: a set of size aleph1, with witnessing neighbourhoods, lies in one stage ξ and would be discrete in X. So X*∈V[G], and steps 3 and 4 of the proof of 4.1 use only these properties (with U_x as above for noncompactness). Contradiction. *So 4.1 holds after the collapse as well.*
*Q rows.* The library's CS iterations for 2B, 4, 6B, 9, 10, 11, 11P, 12, 12P use coding posets of size aleph1 (under CH), which have the aleph2-p.i.c., and Souslin trees as iterands, which are totally proper. Use P(𝒳) instead of the trees; the preserved properties are again trivial for it. For 11, 12 (P or not) the library states this for all totally proper posets (`preservesLines_of_totallyProper`).
For 3 and 7 take the iterations of `perfect-normality-2.md`, theorem 3.3, with P(𝒳) in place of P*_T; P*_X stays, so L holds there as well, and (L,N,K)=(+,+,-). For 5 and 1 iterate the posets of `Forcing/HechlerQSet` and `Forcing/TowerQSet` with countable supports. The two properties preserved pass to CS limits: (s) if δ=N∩w1, then a_ξ splits every infinite x∈N[G], for ξ≥δ; (t) no infinite x∈N[G] is almost contained in T_δ.
At a limit let x* be the set of numbers which some extension of the current condition forces into x. It is infinite and in N[G_{γ_k}], so some j>m in x* is in a_δ (outside a_δ, outside T_δ), and we choose an extension forcing j∈x. For (s) treat ξ=δ only: every x is split by some a_δ, so s=aleph1.
*One step, for an iterand L_𝓘 and names in N.* For a name of the least element >m of x the values at stems, defined by rank as in 2.1(b) with w∪{∞} in place of X, are given by functions h∈N, each constant, or tending to ∞ on some B'∉𝓘 all of whose infinite subsets are not in 𝓘 (or, for ultrafilters, on a set in U as in the notes). h[B'] is an infinite set in N, so a_δ splits it, and {n∈B' : h(n)∈a_δ}∉𝓘,
similarly for its complement and for w∖T_δ. So no condition with a given stem forces x⊆*a_δ. The posets L_𝓘 are ccc, so all conditions are N-generic. QED


## 5. The Lemma "local iterations", and L in cell 5   (PROVED HERE, unchecked)
**Theorem 5.1. L holds in some universe of the row 5 plain S.** (So s=aleph1 with b, cov(M)>aleph1 does not refute L.)

*The iteration.* Let V0⊨V=L. The iterand 0 adds Cohen reals a_ξ, ξ<w1, with finite conditions. Afterwards iterate w2 times with finite supports: Hechler forcing; Cohen forcing; the poset 𝔸 of finite partial functions w1→2; P*_T for Souslin trees T⊆2^{<w1}; P*_Z (§8) for compact L-spaces of weight aleph1, Z=∪F_α⊆[0,1]^{w1}, with basic open V_α^k having finite support. All are ccc. The iteration treats all names of trees and L-spaces.

*Localisation.* Let N be a countable elementary submodel of H(θ)^{V0}, γ=N∩w1, A=N∩w2. For ξ∈A let R_ξ be the following poset with conditions coded by reals, with a parameter coded by a real.
* Iterand 0 and 𝔸: finite functions on γ. Hechler, Cohen: as they are.
* P*_T: pairs (a,H), a⊆T_{<γ} a finite antichain, H⊂2^γ finite; order as in P*_T.
* P*_Z: pairs (a,H), a a finite function on γ with x_β∉cl V_α^{a(α)} for α≠β in dom a, H⊂Z|γ finite, Z|γ the projection to [0,1]^γ; order as in P*_Z.
**Lemma 5.2.** The FS iteration P^N of the R_ξ, ξ∈A, is a complete suborder of P_{w2} in the natural way, and every p∈N∩P_{w2} is equivalent to a member of its completion. So each name in N for a countable subset of w1 is a P^N-name. P^N is, after collapsing A, an FS iteration of countable length of sigma-centred posets, defined from a real e∈V0.
Proof. By induction on ξ∈A∪{w2}; limits are trivial for finite supports. Let W0⊆W be the extensions by P^N up to ξ and by P_ξ. The parameters (T_{<γ}, the relations between x_α, V_β^k and the finite projections of Z for α,β<γ) are given by names in N, decided by countable antichains, which are subsets of N, so they are in W0 by the induction hypothesis. Let Q be the iterand in W.
We show: *for a generic G⊆Q over W the set G^R of (a,H)∈R^{W0} with a⊆G and no new node (or index) of G below γ in conflict with H is generic over W0.* Its members are pairwise compatible. Let ℬ∈W0 be a maximal antichain of R^{W0}. It is countable, and "every condition of R is compatible with a member of ℬ" is a Π^1_1 statement, so it holds in W. Given q=(a,H)∈Q let π(q)=(a|γ, H|γ ∪ rest),
where the rest is the set of f|γ for the nodes f of level ≥γ in a, or of x_α|γ for α∈dom a\γ. This is a condition of R in W, so there is a common extension of π(q) and some (a',H')∈ℬ. Then (a∪a', H∪H'') is a condition below q, where H'' consists of extensions of the members of H': any for P*_T, and for P*_Z points of Z with this projection, which exist by compactness.
For the nodes: members of a' are not below nodes of a of level ≥γ, by the choice of the rest, and not above them. For P*_Z: x_β|γ, β∈dom a\γ, is in the rest, so x_β is not in cl V_α^{a'(α)}; and x_α∈F_β is not in U_β for α<γ≤β. So G^R meets ℬ. Hechler, Cohen forcing and 𝔸 are clear (for Hechler forcing maximality of ℬ is again Π^1_1).
*Conditions in N.* Let q=(a,H)∈N. If f∈H, f has only countably many initial segments in T, all of level <γ. So q∈G iff a⊆G and no new node of level <γ is an initial segment of f|γ. For P*_Z f∈F_c for some c<γ, so f∉U_α for α≥γ. In both cases this is decided by G^R. QED

**Lemma 5.3.** s=aleph1 in the last model: every infinite x⊆w is split by some a_ξ.
Proof. Let p force that x\m⊆a_ξ for all ξ in an uncountable set, or x∩a_ξ⊆m; the cases are symmetric, and x is not split by a_ξ for uncountably many ξ in one of these ways, if it is not split by any. Let N contain a name ẋ, γ=N∩w1, and p_ξ⊩ẋ\m⊆a_ξ with ξ≥γ. The iteration P^{N,ξ}, which has a_ξ added at step 0 and otherwise the same parameter e, is also completely embedded (proof of 5.2).
Let p' be a reduction of p_ξ to it. Then p'⊩ẋ\m⊆a_ξ, since a stronger condition of P^{N,ξ} forcing j∈ẋ\m, j∉a_ξ is compatible with p_ξ. In V1=V0[a_η : η<γ] let R_e^{V1[a_ξ]} be the rest of the iteration. It is the union of countably many centred sets C_k, defined from e (finite support, and the k_β with p(β) forced into the k_β-th centred set of the iterand). Let p'∈C_k.
Let 𝓖 be the set of b such that some r∈C_k forces ẋ\m⊆b. Finite intersections of members of 𝓖 are infinite. a_ξ∈𝓖 holds in V1[a_ξ], and is forced by a finite σ⊂a_ξ. Let a* be the complement of a_ξ outside the domain of σ, and σ inside. It is Cohen over V1 with V1[a*]=V1[a_ξ], so a*∈𝓖. But a_ξ∩a* is finite. Contradiction. QED

**Lemma 5.4.** There is no uncountable Q-set in the last model.
Proof. Let Y={y_ξ : ξ<w1}∈V[G_α] and let g:w1→2 be added by 𝔸 at stage α. Suppose p forces that {y_ξ : g(ξ)=1} is the trace of ∪C_n on Y. Take N∋p,Y,(C_n), over V[G_α], and ξ≥γ=N∩w1. By 5.2 over V[G_α] the suborder P^N, which uses only g|γ, contains p and the names C_n. Some p1≤p in P^N decides whether y_ξ∈∪C_n. The value g(ξ) is independent of P^N: P^N and the poset with the two conditions g(ξ)=0,1
form together a complete suborder. So p1 is compatible with the wrong value. Contradiction. QED

*Proof of 5.1.* b, cov(M), non(M)>aleph1 by Hechler and Cohen reals. s=aleph1, so t=aleph1. 2^{aleph1}=c=aleph2. SH by P*_T (a Souslin tree of the last model is isomorphic to a tree T⊆2^{<w1}, Souslin at a stage). There is no uncountable Q-set. L holds as in 8.4: a compact L-space of the last model gives one of weight aleph1 at some stage, and P*_Z gives it an uncountable discrete subspace. QED
*What is not decided there:* K and N, because P*_Z may destroy the space X (attempt 6.2). With section 3 and 4.2: in 5 pl S N has both values, and L+ and (N-,K-) occur, in universes which may be different.
*The Q row.* Add posets Q_Y with conditions (s,F), s finite requirements "[σ]⊆U_n", F finite requirements "z∉U_n", z∉Y, Y⊆{u_ξ : ξ<w1}, u_ξ further Cohen reals. The local version allows all reals z outside {u_ξ∈Y : ξ<γ}. *Failure point:* it is a complete suborder only if no u_ξ∈Y with ξ≥γ is in W0. Hechler reals make u_ξ non-Cohen over W0, and I have no other proof that u_ξ∉W0,
because adding u_ξ to the local iteration requires the truth values of u_ξ∈Y at countably many stages. So L in 5 Q S remains open here.

## 6. Values and what is left
| Row (with SH) | L | N | K |
|---|---|---|---|
| t>aleph1 | + | + forced | **both** (8.2; 3.2) |
| 1 pl | + (9.1) | **both** | - (3.1) |
| 1 Q | ? | **both** | - (3.1) |
| 1 p, 2B p,pl,Q, 6B p,pl,Q | ? | + (4.2) | ? |
| 5 pl | + (5.1) | **both** | - (3.1) |
| 5 Q | ? | **both** | - (3.1) |
| 5 p | ? | + | ? |
| 3 pl | ? | **both** | - forced |
| 3 Q | + | + | - forced |
| 7 pl, Q | + | **both** (5.2 of part 2; 4.2) | - forced |
| 8 pl | - | **both** | - forced |
| 8 Q | - | - (3.1) | - forced |
| 9 p, pl | + | - | - forced |
| 9 Q; 4, 10, 11, 11P, all S rows; 3 p, 7 p, 8 p | ? | + | - forced |
| 12, 12P, all S rows | - forced? (cof(N)=aleph1 in the universes used) | + | - forced |
With a Souslin tree: N fails also in 1 Q and 5 Q. Unknown there: Q rows of 2B, 4, 6B, 9, 10.
In 12 and 12P the combination (L,N,K)=(-,+,-) holds in one universe, by the Sacks property. In 8 pl the universe of 4.2 is not known to refute L.

*One consequence.* Neither L nor its negation, nor any of the cells, decides N under SH, apart from t>aleph1.

## 7. Attempts
Times are UTC, 23 December 2026, from `date`. Questions marked (<30) have **not** had 30 minutes on each side.

**7.1 K in 1 p, 5 p, 2B, 6B (S). Against K: can X survive a totally proper poset which destroys all Souslin trees?** (both sides together 00:13-00:35, <30 on each side)
* The poset P(𝒳) of section 4 destroys every Ostaszewski space of its stage, so it cannot be used. R destroys the trees only.
* *Where the preservation proof for R stops.* Let r≤p be conditions, b a tuple of branches of length δ=N∩w1 which must stay free, and D*(c)={v : some r≤p leaves the cone of c free and forces v∈Ẏ}, for tuples c of nodes. If D*(c) is in no compact set for some c<b, then c∈N and the new points of level δ are limits of D*(c), as in 2.2. So the bad case is that all cl D*(c) are compact, while ∪_{c<b}D*(c) is unbounded.
  Then forcing with a power of the tree adds an uncountable subset of X whose countable subsets have compact closure, so *that power destroys X*. So R keeps X if all finite products of cones of all Souslin trees keep X.
* Trees which destroy X exist: for a fully Ostaszewski X and diamond build T with compact open C_t, increasing along T. At a limit δ choose for each node a branch along which C_t grows only inside one of the sets Q_l of the partition at δ; a given maximal antichain above c can be met, since the finite unions C_{c'}\C_c, c' in the antichain, are unbounded after a preliminary extension of c. (Sketch.)
* Destroying such a T by finite antichains is harmless for X (1.3), but adds Cohen reals, and cov(M)=aleph1 is needed in 2B and 6B. In the power rows of 1 and 5 one has to treat 2^{aleph1}>c trees with c reals.
* Next idea, not carried out: for one tree T which destroys X use a poset whose generic antichain is guided by the sets C_t.
**For K.** In the model of Eisworth, Nyikos and Shelah (Laver forcing, P(𝓘), P(𝒳); 2^{aleph1}>c, SH) every locally compact first countable space of countable spread is HL (their Theorem 6, read). So **a compact S-space in the row 6B p S can be excluded if it is first countable**; the same proof with Mathias forcing serves 2B p, with Mathias and Cohen forcing 1 p, and with Hechler forcing 5 p, since only b>aleph1 is used of Laver forcing.
* For K one needs this for all compact S-spaces, also with points of uncountable character. Reduction: such a space has an image of weight aleph1. If cov(M)>aleph1 (1 p, 5 p) every closed subset F of a compact HS space of weight aleph1 has a dense set of points of countable character in F: F has a countable π-base (Shapirovskii, countable tightness and separability), so for each of the aleph1 coordinates the fibres are trivial over a comeagre subset of a metrizable image.
* Two places in the proof use first countability. (i) In P(𝒳) the limit z of a sequence in N∩X; it is enough that z has countable character in the closure of N∩X, and such z exist. (ii) Countable compactness of the closure of the set B given by P(𝓘): a closed discrete {w_n} in U=∪U_α must be moved to a closed discrete {b_n}⊆B. *Failure point:* this needs a sequence in B converging to w_n, or w_n of countable character. b>aleph1 then suffices. For arbitrary
  w_n one would add a sequence by a Mathias–Prikry poset for the trace filter; in power rows there are too many filters. The points w_n may be exchanged for points of countable character in cl(B∩O_n), O_n∋w_n disjoint open sets, but then {w_n'} need not be closed discrete.
**7.2 L.** (00:13-00:35, <30) *P*_Z and X.* If p_ξ forces y_ξ∈Ẏ, K_{z_ξ}∩Ẏ=∅, compatibility of p_ξ with p_η is needed for some pair with y_ξ∈K_{z_η}. Compactness makes p_ξ compatible with D-almost all p_η for ξ large and any uniform ultrafilter D. So one needs D and uncountably many ξ with {η : y_ξ∈K_{z_η}}∈D. For a tail-generated D this may fail.
*Survival of a compact L-space under P_T* (rows 1, 3, 5, 7). If p_ξ=r∪a_ξ forces b_ξ∉ideal of the b_η, η<ξ, in the last ideal, HL gives a finite cover of b_ξ by b_η with η in any prescribed uncountable set. One needs a cover by k sets b_η with a_ξ∪a_{η_1}∪…∪a_{η_k} an antichain. For one node per condition this can be arranged at a level β as in 1.2. For n≥2 the number k is not bounded in advance and each a_{η_i} can conflict with the others. Not solved.
*Not L in cell 10 (Miller forcing, 00:38-00:39).* Take the space K of §10 with g_δ∈V generic over the δ-th submodel for the poset ∪_ξ C(K_ξ). Miller forcing, posets without new reals and CS limits keep "g_δ is generic over N[G]" for δ=N∩w1: above each successor of a splitting node choose an extension which forces a member of the name into g_δ. *Failure point:* the proof that K is HL needs this for all but countably many δ, not
only for δ=N∩w1. Handling uncountably many δ in one fusion amounts to preserving Luzin sets, and by the title and Remark 14 of Judah and Shelah, "Killing Luzin and Sierpiński sets" (quoted in §5), such sets need not survive.
*L in the CS rows.* "First countable compact L-spaces can be gently killed" is stated as a hope at the end of the paper cited in section 4. P*_Z has finite conditions and adds Cohen reals. Not attempted further.
**7.3 N in 3 Q S and the Q rows with a tree.** (<30) *Big families:* each step of the fusion can serve only one new point, since a finite colouring can separate the members of the family chosen for different points. *Q_Y of cell 3 (FS):* in M_0[g] the points of the Q-set are reals of the ground, and p=(s,F) with arbitrary F has neither countable traces nor compactness of roots. A property with labels, as (*) in §10, would be needed for U as well.

*Search.* "Gently killing S-spaces" (search and full text), its bibliography. I made no search for "Ostaszewski space Souslin hypothesis large continuum"; nothing here is claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
