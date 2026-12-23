# Perfect normality 9: referee report on part 8 (3.1, 3.4), and a universe with d = aleph1 < non(M), SH and not L
Times from `date -u`, 23 December 2026. PROVED HERE = written by me, **no second reader**. PUBLISHED = quoted. Notation of parts 6-8.
(Part 9b is by another author and is independent of this file.)

## 0. Result
**Theorem A (PROVED HERE, from the standard theorems on countable supports).** *Con(ZFC) implies the consistency of: d=aleph1, non(M)=c=2^{aleph1}=aleph2, every Aronszajn tree is special (so SH holds), and there is a compact, perfectly normal, non-separable space of weight aleph1. So L fails there, and not because of a Souslin tree.*
Together with L => non(M)>aleph1 (known, Lean) this shows that d=aleph1<non(M), even with SH, does not give L.
*Not claimed:* "L fails in every universe with d=aleph1<non(M)", or anything on whether L can hold in cell 11 or 11P. Which cells and columns the theorem reaches: section 7.
The proof is sections 2-6. A reader should start with 4 (Lemma 4.3) and 5 (Theorem 5.5), where an error is most likely.

## 1. Referee report on part 8
**Theorem 3.1: CORRECT.** Reconstructed. S_e is countable (it consists of values x_d|e), nonempty (pigeonhole), closed under restriction, and each member has extensions in S at all higher levels.
(1) If every p'<=p in D∩M spoils t, then for e_p<=e<d the tuple t|e lies in U* by elementarity (t|e is in M as S_e is countable), U*_e is nonempty for all e<w1, and p'' and p'<=p'' in D contradict the definition of U*.
(2) For U in G_{p_n} each level e>=d has a member free for p_n; restrictions to d are among countably many tuples, so one t^U works for unboundedly many, hence all, e. Keeping it free gives C(t^U_i)⊆∩Z_{p_n}, so p_w is a condition.
(3) If (e,Z_p\V,G_p) is not a condition, some U has "every free s in U_{e'} has some C(s_i)⊆V" at one level e', and then at all larger levels, by restriction. Compactness gives x^U; the countable set of all x^U_i is dense in Z_p; so Z_p⊆E_c, against S in G_p.
(4) A countable subfamily of G is in V by total properness, and has a lower bound r in G. (Density: a totally generic condition below p decides, for each p_n of the family, whether it lies above p_n or is incompatible with it.) By (3) r forces the trace to shrink further. That the family of *old* points is not HL suffices, since HL passes to subspaces.
Two clauses to add to the text: "and then at all larger levels" in (3), and the density remark in (4).

**Theorem 3.4: CORRECT AFTER REPAIR.** Four points; the first is an error inherited from part 7, the others are missing details.
(i) "The conclusions of part 7" include 2.3(a), every Radon measure on K has separable support. Its proof used cov(N)>aleph1 for the measure space 2^{w1}; that needs cov(N_{w1})>aleph1, where N_{w1} is the null ideal of 2^{w1} (as `perfect-normality-check-8.md` found for part 6). *Repair:* use the measure algebra of 2^{w1} (ccc, w^w-bounding, size aleph1 under CH) at cofinally many stages. Given aleph1 Baire null sets of 2^{w1} in the last model, their codes appear at an earlier stage, and the next generic point avoids them all. So cov(N_{w1})=aleph2. For general K pass to the support of the measure and to an image of weight aleph1.
(ii) The posets of 3.1 have size up to 2^{aleph1}=aleph2 (G_p is a set of aleph1-sized families), not aleph1 as part 7, 2.2 and 2.3 assume. *Repair:* those proofs use only: CH at the stages below w2, the aleph2-chain condition of the iteration, and 2^{aleph1}=aleph2 at the stages. They hold for iterands with the aleph2-pic.
(iii) aleph2-pic. Let K, (x_d) and an enumeration of the reals be in M∩M'. h fixes the reals of M, as M and M' have the same trace on w1, so the S_e (e<d), Z_q and the levels below d of U and h(U) agree. The levels from d on may differ. So one must choose t^U and t^{h(U)} *separately* in (2), and keep both free. Then the limit is below all p_n and h(p_n).
(iv) Reflection. In the intermediate model K is the inverse limit of the same coded projections. It is HL there, since an uncountable right-separated sequence would remain one. Left-separatedness of (x_d) and countability of {x_d|e : d<w1} are inherited downwards. There are aleph2 pairs (K,(x_d)) to list, at stages not reserved for the stationary sets of part 7, 2.3(b).
The partition letter Pa is unchecked, as the author says.

## 2. The invariant (O^m)
**2.1 Data** as in part 8, 2.1: K_d, N_d, T_d, K_{d+1}=K_d×{0}∪N_d×{1}, T_d⊆K_d countable, closed under restriction, every t∈T_e extended in T_d for e<d. Put T=∪T_d. For u∈T_e let C(u)={z∈K : z|e=u}.
For distinct u_1,...,u_m in T_b let Ob(u⃗) be the set of o=(r⃗,a) with r_i∈T_c, r_i⊇u_i for one c=ht(o)>=b, and a⊆c finite. Write o→o* if a⊆ht(o*) and r*_i|a=r_i|a for all i. For t⃗∈T_d^m write o→t⃗ if a⊆d and t_i|a=r_i|a.
**(O^m)** For all b and distinct u⃗ in T_b^m, every uncountable E⊆Ob(u⃗) has distinct members with o→o*.
(O^<w) means (O^m) for all m. (O^1) implies (O) of part 8: take r_c=q_c⌢i, a_c∪{c}. If o_c→o_d then c∈d+1, c≠d, so c<d, q_d=q_c on a_c and q_d(c)=i.

**Lemma 2.2.** *Assume (O^m). Let N be a countable elementary submodel, d=N∩w1, E∈N, E⊆Ob(u⃗), o∈E, ht(o)>=d. Then some o*∈E∩N has o*→o.*
Proof. Levels are countable, so E∩N is the set of members of height <d. If the lemma fails, the set D∈N of b for which some o_b∈E, ht(o_b)>=b, has no o*∈E of height <b with o*→o_b contains d, so it is stationary. Choose an uncountable set of b∈D such that each b is larger than the supremum h_b of the earlier heights ht(o_{b'}), and h_b>=all of them. Add h_b to the finite set of o_b. By (O^m) o'→o'' for two of the new objects. If o'' belonged to the earlier one, h would be below its height, which is false. So o_{b'}→o_b with b'<b, ht(o_{b'})<b. Contradiction. QED
Conversely the conclusion of 2.2 for all such N gives (O^m).

**Lemma 2.3 (limits).** *A countable support iteration of proper posets all of whose proper initial stages force (O^m) forces (O^m).*
Proof. Let the length δ be a limit, Ė∈N a name of a subset of Ob(u⃗), p∈N, a_n increasing and cofinal in sup(N∩δ). In the usual construction we have (N,P_{a_n})-generic q_n and names p_n∈N[G_{a_n}] of conditions of P_δ, p_n|a_n∈G_{a_n}. T_d^m is countable; let t⃗ be the task of step n. In V[G_{a_n}] the set E* of all o which some p'<=p_n with p'|a_n∈G_{a_n} forces into Ė is in N[G_{a_n}]. If some o∈E* has r⃗_o|d=t⃗, then by 2.2 there is o*∈E*∩N[G_{a_n}] with o*→t⃗ (this depends only on r⃗_o|d); let p_{n+1} force o*∈Ė. If there is none, p_n forces that no member of Ė lies above t⃗. The limit forces the conclusion of 2.2 for Ė, so an uncountable Ė has two members as required. QED
**Lemma 2.4 (property K).** *Posets with property K preserve (O^m).* Proof. For an uncountable name choose p_ξ⊩o_ξ∈Ė, o_ξ distinct, and an uncountable linked set of the p_ξ; apply (O^m) to its o_ξ. QED So random forcing does.
**Lemma 2.5 (trees with free fronts).** *Let P be a poset of perfect trees with fusion in which, at each step, the part above each node of the front may be replaced by any condition in N below it (as for Sacks forcing). Then P preserves (O^m).* Proof as 2.3, node by node, with E*={o : some p'<=p_s forces o∈Ė}. QED

**2.6 (M) and the space.** By part 8, 2.3 (rechecked, correct), (M) and (O) give K compact, HL and not HS. *K has a closed non-separable subspace:* let x_c, c<w1, be left-separated and E_c=cl{x_b : b<c}. K is first countable, so E=∪E_c is closed. A countable subset of E lies in some E_c, and x_c∉E_c. So E is not separable. E is compact and HL, so perfectly normal.
(M) survives w1-preserving bounding extensions (part 8, 2.4, rechecked).

## 3. The ground model
**Theorem 3.1 (PROVED HERE; V=L, or diamond).** *There are data with (M), (O^<w), and:*
(T5) *for q∈T_d, e+w<=d and finite α⊆d there is q'∈T_d with q'|e=q|e, q'=q on α, q'|(e+w)≠q|(e+w);*
(T7) *for z∈K_d, z|e=u∈T_e, e<=d, and finite α⊆d there is t∈T_d with t|e=u and t=z on α.*
Construction. For d<w let N_d=K_d=T_d=2^d. T_{d+1} is the set of t⌢0, t∈T_d, and t⌢1, t∈T_d∩N_d.
*Limit d.* K_d is the inverse limit, and T_d is a countable set of branches through T_{<d}, one above each node, built together by finite steps such that all finite tuples of distinct branches are generic for the following countably many dense sets. Diamond gives E_d, a guess of a set of objects over T_{<d}. For u⃗ in T_b^m take the set of r⃗ above u⃗ (of one height) such that r⃗=r⃗_o for some o∈E_d∩Ob(u⃗), or no o∈E_d∩Ob(u⃗) has r⃗_o⊇r⃗. Also each branch is to split unboundedly often, that is t|c∈N_c for unboundedly many c<d.
*N_d for d>=w.* Enumerate T_d as {t_j}, the triples (e,c), e<=d, c<d, the pairs (e',w) with w∈T_{e'}, e'<=d, the pairs (e,α) of (T5), each infinitely often, and let α_n be finite, increasing, with union d. Choose q_s∈T_d and clopen U_s∋q_s, s∈w^{<w}, with q_∅ prescribed by bookkeeping, so that:
 the U_{sn}, n<w, are disjoint subsets of U_s not containing q_s; q_s∈U_s⊆[q_s|α_{|s|}]; q_{sn}=q_s on α_n, and U_{sn}⊆[q_s|α_n]; f∈U_s implies f|e∈B_e(q_s|e, g_{e,c}(q_s|e)) for the first |s|+1 pairs (e,c);
 U_s misses the first |s| of the t_j other than q_s; U_s misses C(w) for those of the first |s| pairs (e',w) with w≠q_s|e';
 if the n-th pair is (e,α), then q_{sn} is a q' as in (T5) for q_s, e and α∪α_n.
Let N_d={q_s}∪{the point of ∩_n U_{x|n} : x∈w^w}. This is closed, and N_d∩T_d={q_s}.
The prescribed q_∅ is used so that every node of T_{e} splits before e+w.
*(M):* for f=q_s take q=f. For f given by x take q=q_{x|n}, n large.
*(M+):* if moreover f|e=u∈T_e, then q_{x|n}|e=u for large n, since otherwise U_{x|n} misses C(u)∋f.
*(T5), induction on d.* d=e+w: q|c splits at some c with α∩d⊆c; continue the other way. Limit d>e+w: take b<d above α and e+w, use b and extend. Successor, q=p⌢0: use p. q=p⌢1: p=q_s, and some q_{sn} is as wanted. (N_d is built after (T5) is known for T_d.)
*(T7), induction on d.* Limits and z=y⌢0 as before. z=y⌢1: if y∈T_d, z∈T_{d+1}. Otherwise use (M+) for y.
*(O^m).* Let E⊆Ob(u⃗) be uncountable. Choose d such that E_d=E∩(objects over T_{<d}) and (T_{<d},E_d) is elementary in (T,E); take o∈E with ht(o)>=d and t⃗=r⃗_o|d. Some b<d has r⃗=t⃗|b in the dense set of E_d. If no member of E_d were above r⃗, by elementarity none of E would be. So r⃗=r⃗_{o*}, o*∈E_d, and r⃗_{o*}⊆r⃗_o; hence o*→o. QED
(T5), (T7) are statements about countable objects and closed sets, and so are absolute.

## 4. Branches, and many incomparable copies
Let W be any extension with the same w1 in which (O^<w) holds. S is a tree of height w1 with countable levels and, in W, without uncountable branches. (S=T is allowed.)
**Lemma 4.1.** *Let v⃗∈T_e^m be distinct. The poset B(v⃗) of nonempty sets V=∏_i C(v_i)∩[σ_i], σ_i finite partial functions, is ccc and adds no uncountable branch to S.*
Proof. By (T7) each V contains tuples from T at all large heights. *ccc:* choose such r⃗_ξ∈V_ξ and a_ξ=∪dom σ_i; (O^m) gives r⃗_{ξ'}∈V_ξ∩V_{ξ'}.
*Branches:* let ḃ be a name of a new cofinal branch. For c<w1 let V_c decide the node y_c of ḃ of height c. V_c contains a tuple r⃗ from T, and by (T5) a tuple r⃗' with r'_i|(e+w)≠r_i|(e+w) for all i. Shrink V_c to disjoint V¹,V² around them, separated in each coordinate by a finite g⊆e+w. As ḃ is not in W, V¹ and V² can be shrunk so that they force incomparable nodes ŷ¹_c,ŷ²_c into ḃ. Take tuples from T in V¹_c and in V²_c. Their 2m restrictions to e+w are distinct (different i differ at e, V¹ and V² on g). For uncountably many c they are the same, and we may thin so that the heights of ŷ¹_c,ŷ²_c are below the next c'. (O^{2m}) gives c<c' with V¹_c∩V¹_{c'}≠∅ and V²_c∩V²_{c'}≠∅. A common part forces ŷ¹_c and y_{c'} into ḃ, so ŷ¹_c<y_{c'}; also ŷ²_c<y_{c'}. So ŷ¹_c,ŷ²_c are comparable. Contradiction. QED
**Fact 4.2 (standard).** In a tree without uncountable branches every uncountable family of disjoint finite sets has two members with all cross pairs incomparable; so for each k it has k pairwise such members (w1→(w1,w)²).
**Lemma 4.3 (copies).** *Let N be a countable elementary submodel (of W), d=N∩w1, E∈N a set of pairs (o,ρ), o∈Ob(u⃗), ρ⊆S finite. Let (o,ρ)∈E, ht(o)>=d, ρ∩S_{<d}=∅. Then for each k there are (o_j,ρ_j)∈E∩N, j<k, with o_j→o and with ρ_j, ρ_{j'} elementwise incomparable for j≠j'.*
Proof. Call r⃗ (above u⃗) *good* if there are k members of E, with pairwise incomparable ρ_j, and o_j→r⃗. By 2.2, applied to the set of (r⃗,a) with a containing the finite sets of such witnesses, if r⃗ has height >=d and is good, then it is good by witnesses in N. In particular the lemma holds if r⃗_o is good. It also follows, by elementarity, that some c∈N has: goodness of r⃗, ht>=c, depends only on r⃗|c.
Suppose r⃗_o is not good, and let v⃗=r⃗_o|c∈N. Then no tuple of T above v⃗ of height >=c is good. By elementarity E has for every b<w1 a member (o_b,ρ_b), r⃗_{o_b}⊇v⃗, ht>=b, ρ_b∩S_{<b}=∅. Let V_b be its box ∏C(v_i)∩[r_i|a]. As B(v⃗) is ccc, some V forces that uncountably many V_b are in the generic filter. By 4.1 and 4.2, in the extension k of these have pairwise incomparable ρ_b. Their boxes have a common part, a member of B(v⃗). By (T7) it contains a tuple from T above v⃗ of large height, which is good. Contradiction. QED

## 5. A bounding poset which specialises S and preserves (O^<w)
The idea of specialising with finitely branching trees of finite functions and norms is that of Mildenberger and Shelah, *Specialising Aronszajn trees with strong Axiom A and halving* (author's version of 18 December 2017; sections 1-4 read, 5 read quickly): PUBLISHED there: a proper w^w-bounding poset specialising a given Aronszajn tree, and the consistency of d=aleph1<non(M)=c=aleph2 with all Aronszajn trees special. I use a simpler poset with its own proofs, without bounds on sizes. (I could not follow how the norm bounds n+i of their Lemma 4.8 give those needed in 4.9; nothing here depends on it. The thresholds in 5.5 are my way round.)

**5.1 Norm.** *spec* is the set of finite functions η from S to w with η(x)≠η(y) for x<y. For η∈spec and a finite nonempty set Π of (indexed) extensions of η in spec, nor(η,Π)>=n if for every union B of at most n chains of S and a⊆w with |a|<=n some ν∈Π has ν(x)∉a for all x∈B∩dom ν\dom η. (The norm may be infinite.)
*(a)* If Π=Π_0∪...∪Π_j∪Π' and Π_i has norm <n_i, then nor(Π')>=nor(Π)-Σn_i. (Unite the witnesses.)
*(b)* If nor(η,Π)>=n and some ν∈Π are replaced by extensions ν∪ρ_{ν,k}, k<=n, with ρ_{ν,k} pairwise incomparable in S for different k, the norm is still >=n. (A chain meets at most one of them; choose ν, then k.)
**5.2 Conditions.** p=(T^p,(η_t),α_p): T^p a finitely branching tree of height w without end nodes, η_t∈spec increasing along T^p, w<=α_p<w1, ∪{dom η_t : t on a branch}=S_{<α_p} for every branch, and for every n all but finitely many t have nor(t)>=n, where nor(t) is the norm of the successors.
*q is stronger than p* if α_q>=α_p and there is an order preserving π:T^q→T^p with η_t⊇η_{π(t)} and dom η_t∩S_{<α_p}=dom η_{π(t)}. This is transitive, and π is unbounded on each branch. p^t is the part of p above t. If F is a front of p, {p^t : t∈F} is predense below p.
**5.3 Filling.** *Let α'>α_p, and nor(t)>=n for t of level >=h. There is q stronger than p, α_q=α', equal to p up to level h, with nor>=n from level h on.* Proof. Let S_{<α'}\S_{<α_p}={x_j}. Choose h<=h_0<h_1<... fast increasing. A node of q is a node t of p with the values z_i of the x_i, h_i<level(t). At level h_j the successor t' is split into K_j+1 nodes with different values z_j of x_j outside the range of all values so far; and later those t' are omitted which give the value z_j to some y<x_j (y>x_j does not occur, as y∈S_{<α_p}). A later omission costs at most j+1 of the norm (add to B the chains below the x_i and to a the z_i), and at level h_j the norm is at least the minimum of that and K_j. As the norms of p tend to infinity, all is fine for large h_j, K_j. QED
Starting from a chain of nodes with empty function this also shows that conditions exist. If p∈G, the root functions of members of G unite to a function S→w which is injective on chains. **So S is special in the extension.** Under CH there are aleph1 conditions.
**5.4 Fusion.** Let p_0,p_1,... be increasing, h_0<h_1<..., p_{i+1} equal to p_i up to level h_i (with π the identity there), and nor>=M_i in p_{i+1} from level h_i on, M_i→∞, and let the functions on level h_{i+1} of p_{i+1} contain the first i elements of each S_{<α_{p_j}}, j<=i+1. Then the union q of the parts of p_{i+1} up to level h_{i+1} is a condition stronger than all p_i, α_q=sup α_{p_i}. QED

**Theorem 5.5 (PROVED HERE).** *Let W satisfy (O^<w), (T5), (T7), S as in section 4. Then the poset Q_S is proper and w^w-bounding, and preserves (O^<w).*
Proof. Let N be a countable elementary submodel with S, p∈N, d=N∩w1. Let M_0=2 and M_{i+1}>=2(M_0+...+M_i)+i, increasing. Tasks, countably many, are of two kinds: a name τ∈N of an ordinal; a pair (Ė,t⃗), Ė∈N a name of a subset of Ob(u⃗), t⃗∈T_d^m above u⃗. A condition r *settles* the task if it decides τ; or if r⊩o∈Ė for some o with o→t⃗, ht(o)<d. Say that r *touches* it if it decides τ; or if r⊩o∈Ė for some o with ht(o)>=d and r⃗_o|d=t⃗.
*Construction.* We have p_i∈N and h_i, with nor>=M_{i+1} in p_i from level h_i on. Consider the i-th task. For each node s of level h_i ask: **is there p*∈N, stronger than p_i^s, with the same root function, all norms >=M_i, with a front F such that each (p*)^u, u∈F, settles the task?** If so, s is *successful*, and we replace p_i^s by p*. If not, we leave p_i^s as it is. Fill (5.3, in N) above the nodes of level h_i, to one α'<d, as large as the bookkeeping asks. This gives p_{i+1}. Choose h_{i+1} large, so that nor>=M_{i+2} from there on, and as 5.4 wants. Let q be the fusion; α_q=d.
In q: *nodes of level in [h_j,h_{j+1}) have norm >=M_j, and >=M_{j+1} if they are above an unsuccessful s of level h_j.*
*Unsuccessful nodes.* Let s, of level h_i, be unsuccessful. Let X be the set of w∈T^q strictly above s for which some r stronger than q^w, all norms >=M_i, with root function η_w∪ρ, ρ∩S_{<d}=∅, touches the task. Let C=C_s be the least set containing X, and containing each w>=s for which the successors of w in C have norm >=M_i.
**Claim: s∉C.** Otherwise there is a finite tree above s in q (finite branching, and the ranks are well-founded), whose end nodes w are in X, w≠s, and in which each other node has successors of norm >=M_i. Let w be an end node with r and ρ as above. Let j be so large that w has level <=h_j; so w∈T^{p_j} with the same function, and q^w is stronger than p_j^w. Let E∈N be the set of all (o,ρ') [all (ρ',value of τ)] for which some r' stronger than p_j^w, norms >=M_i, root function η_w∪ρ', dom ρ'∩S_{<α_{p_j}}=∅, forces o∈Ė [decides τ so]. (o,dom ρ)∈E for the o touched. By Lemma 4.3 (for τ: by 4.2, in N) there are M_i+1 members (o_k,ρ_k) of E in N with o_k→o, so o_k→t⃗, with pairwise incomparable ρ_k. Take conditions r_k∈N for them, and fill all of them, for all w, to one α (5.3 with h=0; the roots stay). Replace each end node w by the roots of the r_k, k<=M_i, and continue by r_k. By 5.1(b) all norms are >=M_i. This p* is in N (it consists of a finite tree and finitely many members of N), is stronger than p_i^s with the same root function, and the roots of the r_k are a front as required. So s was successful. QED (Claim)
*Thinning q.* Let q' be the part of q obtained by going up from the root and omitting at w all successors in C_s, for each unsuccessful s<=w of a level h_i. Let w have level in [h_j,h_{j+1}); at most one s for each i<=j matters. w∉C_s, so the omitted successors for s of level h_i have norm <M_i. By 5.1(a) and the bounds above the norm left is at least M_j-Σ_{i<j}M_i, or M_{j+1}-Σ_{i<=j}M_i if s of level h_j is unsuccessful; in both cases it is >0 and tends to infinity with j. So q' is a condition, stronger than q, α_{q'}=d, and it has no node in C_s above an unsuccessful s.
*q' is as wanted.* Let the i-th task be given and r stronger than q' touch it. Since the norms of r tend to infinity, there is v∈T^r with all norms of r^v >=M_i and w=π(v) of level >h_i. Let s<w, of level h_i. If s is unsuccessful, then r^v is stronger than q^w, its root function is η_w∪ρ with ρ∩S_{<d}=∅ (definition of the order, α_{q'}=d), so w∈X⊆C_s, which is impossible. So s is successful, and going up in r we find v with r^v stronger than some (p*)^u, u∈F; so r^v settles the task.
For τ: some r always touches, below any (q')^s; so every s of level h_i in q' is successful, and q' forces τ into a finite set of values, which is in N. So Q_S is proper and w^w-bounding.
For (Ė,t⃗): q' forces that if o∈Ė, ht(o)>=d, then some o*∈Ė of height <d has o*→o (as o*→r⃗_o|d). For an uncountable Ė this gives (O^m). QED

*Where 2.8(i) of part 8 went.* The difficulty "one needs t in several boxes at once, with incomparable demands on S" is Lemma 4.3. The condition a task puts on S is not blocked by S=T, because o* need only agree with o on a finite set.

## 6. Proof of Theorem A
Start in L with the data of 3.1. Iterate with countable supports, length w2: at even stages random forcing, at odd stages Q_S for Aronszajn trees S, with bookkeeping. By induction all stages force (O^<w): successors by 2.4 and 5.5, limits by 2.3. PUBLISHED and standard (Shelah, *Proper and improper forcing*, III.3.1, III.4.1, VI.4, as quoted in the paper above): the iteration is proper and w^w-bounding, has the aleph2-chain condition, and CH holds at the stages below w2, so that the iterands have size aleph1.
So d=aleph1 and c=2^{aleph1}=aleph2. Any aleph1 null sets are coded at an earlier stage, and a later random real avoids them all, so cov(N)=aleph2<=non(M) (Rothberger). An Aronszajn tree of the last model is one at an earlier stage and is made special. (M) holds by 2.6, (O) by (O^1). So K is compact, HL and not HS, and by 2.6 it has a closed non-separable subspace, which is perfectly normal, of weight aleph1 and size <=c. QED
(The tree T of K becomes special as well: K does not depend on a Souslin tree of the model.)

## 7. What this settles in the table, and what it does not
1. L has the value "fails" in some universe with d=aleph1<non(M)=c=aleph2 and SH. All earlier such universes had a Souslin tree.
2. *Cell 11 (no partition of [0,1] into aleph1 closed sets):* add Miller's partition posets at cofinally many stages. Conditions, as I remember them (paper not read for this): perfect trees in which every piece of the partition is nowhere dense. 2.5 does not apply literally: so that no piece contains an open part of the limit, one keeps certain points x_s in the limit, so the nodes on x_s are not free. *Sketch of the remedy:* the parts of the tree which leave x_s are free when they are formed; one formed at step n is given the tasks 0,...,n one after the other. The generic branch leaves every x_s, so it passes through such parts formed arbitrarily late, and every task is settled. **Status: sketch, to be checked against Miller's fusion lemma. Until then the cell 11 with SH is likely, not proved.**
3. *Cell 11P:* not reached. I did not check that Q_S keeps a partition of the ground model through the iteration. Without partition posets the model is in 11 or 11P, and I do not know in which.
4. *Q-sets.* Not checked. 2^{aleph1}=c here, so an uncountable Q-set is not excluded, and the "plain" column is not established. In the "power" column 2^{aleph1}>c excludes Q-sets, but bookkeeping of length w2 does not reach all trees; the poset R, which does, destroys K (part 8, 3.3).
5. *L holds in 11 or 11P:* still unsettled. Theorem A does not touch the plan of parts 7 and 8. By part 8, 3.3, K is destroyed by a totally proper poset.
6. The answer "L fails in *every* universe with d=aleph1" is not proved. The invariant (O^<w) is built under diamond, and d=aleph1 alone gives only (M).

## 8. Unsuccessful approaches, with the point of failure
(a) *Finite antichains of S as Q_S.* Adds Cohen reals; cofinally often this gives d=aleph2.
(b) *R, or any poset without new reals.* Kills (O): part 8, 3.3.
(c) *Specialising with one large change per step, countable conditions.* A generic limit condition has infinitely many large changes, and is no longer a condition.
(d) *A product of countably supported finitely branching trees, whose reals mark nodes of all ground model trees at once.* It would kill all Souslin trees in one step, but any poset in which a condition can exclude one value at each of infinitely many coordinates also kills (O): finite set mappings have uncountable free sets.
(e) *Property K or measure algebras as Q_S.* They preserve Souslin trees.
(f) *N_d missing a sigma-ideal of small sets which contains the closed sets missing T.* Points of T would then be active at finitely many levels only, and (O) fails by free sets.
(g) *R with promises F_p on closed subsets of K* (conditions: countable antichain of S, promises on tuples of S, promises on K). Preservation of (O) and killing of S both work; the limit condition need not keep the K-promises: a box meeting F can lose, one at a time, all parts C(τ) that witness it. Not repaired; superseded by section 5.
(h) *Section 5 with one fixed threshold, or with thresholds tending to infinity and decisions "for ever" at each step.* With one threshold infinitely many replacements spoil the norms; with growing ones a condition whose norms grow slowly escapes all steps. Asking for success at step i with threshold M_i<M_{i+1}, and thinning only at the end, avoids both.

## 9. Times
| what | start | end |
|---|---|---|
| reading, then section 1 | 02:38:23 | 02:45:35 |
| 8(a)-(g), 2, 3, a first form of 4.1 | 02:45:35 | 03:05:00 |
| literature (one search on specialising posets, one on compact L-spaces and d; the paper read) | 03:08:09 | 03:09:18 |
| 4.3, 8(h), section 5, rereading part 8 section 2 and the table | 03:09:18 | 03:18:13 |
| writing, in one step with its last thoughts | 03:18:13 | 03:18:13 |
| rereading sections 2-5 step by step, 7.2 corrected | 03:18:13 | 03:18:54 |

Time on (2): 02:45:35-03:05:00 and 03:08:09-03:18:54, together about 30 minutes. I did not run `date` between the approaches (a)-(g), nor between 4.3 and 5.5, so their single times are not known. Between 03:05:00 and 03:08:09 notes were condensed, with no mathematics.
Next: an independent reading of 4.3 and 5.5; 7.2 and 7.3; Q-sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
