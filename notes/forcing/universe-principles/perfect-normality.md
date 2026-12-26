# Perfect normality in compact and countably compact spaces

* **L**: every perfectly normal compact Hausdorff space is separable.
* **N**: every perfectly normal countably compact space is compact.
* **K**: every hereditarily separable compact Hausdorff space is perfectly normal.

Labels. PROVED HERE: informal proof below, not in Lean. PUBLISHED (read): I read the statement; I say when I also read the proof.
PUBLISHED (not read): known from an abstract or from another paper's report. LEAN: the declaration is named.
LEAD: a value which rests on an axiom or a model that is not in the library, so it does not count as realised. "Unread" marks a proof that nobody here has read.
A second reader has confirmed sections 1-6, 10 and 11. **Sections 7, 8, 9 (theorems 9.1-9.3) and 12 have had no second reader.**

Conventions. Spaces are Hausdorff. HS and HL mean hereditarily separable and hereditarily Lindelöf. w1 is the first uncountable
ordinal, c the continuum, FS and CS mean finite and countable support. SH is Souslin's hypothesis.
Mathlib's `PerfectlyNormalSpace` has no separation axiom, but such a space is R0, so its T0 quotient is T1 and hence T6. The quotient map induces a
bijection of open sets, so L and N for Lean's definition are the Hausdorff statements.

**Compact spaces.** A compact space is perfectly normal iff it is HL. Therefore:
* K fails iff there is a compact S-space (HS, not HL).
* L fails iff there is a compact L-space (HL, not HS). One direction is trivial. For the other let X be compact, HL and not HS, with {y_a : a<w1}
  left-separated. Put F_a = cl{y_b : b<a}, so y_a∉F_a. X is first countable, so Z=∪F_a is closed. A countable dense subset of Z would lie in some
  F_a, by first countability and closure, and then Z=F_a, which is false. So Z is a nonseparable perfectly normal compactum.

## Values in the library models

| Model | L | N | K | N decided by | K decided by |
|---|:-:|:-:|:-:|---|---|
| 1, 5a | - | - | - | diamond (LEAN 4864) | b = aleph1 (LEAN) |
| 2, 3, 5b | - | - | - | section 2, Cohen reals | b = aleph1 (LEAN) |
| 9, 9a, 9b, 9c | - | - | - | section 2, random reals | b = aleph1 (LEAN) |
| 9d, 9e | - | - | - | section 2, random reals | section 2 |
| 13, 13a, B, B1 | - | - | - | section 2, countable supports | b = aleph1 (LEAN) |
| 11, 11a | - | - | - | sections 2 and 5 | sections 2 and 5 |
| A, A1 | - | - | - | section 6 | b = aleph1 (LEAN) |
| 7b | - | - | - | section 6 | section 4 or 6 |
| 6b, 7a | - | + | - | section 1 | section 4 |
| 4, 6, 8, 10, 12 | + | + | + | MA(aleph1) (LEAN 4864) | MA(aleph1) (LEAN 4997) |

A Souslin tree refutes L and MA(aleph1) gives L (LEAN, `PerfectNormal.independent4829`). Every model outside the last line has a Souslin tree.
"b = aleph1 (LEAN)" is `not_perfectlyNormal_of_boundingNumber_eq` in `Theorems/TopologicalAlternatives.lean`: b = aleph1 refutes K.

## 1. t > aleph1 implies N   (PROVED HERE)

Let X be T1, perfectly normal, countably compact and not compact.
(a) X has countable spread. Let D be relatively discrete, and U a union of open sets each meeting D in one point, with D⊆U. Then D is closed in U. U is a countable union of closed
sets F_n, and D∩F_n is closed and discrete in X, hence finite.
(b) X is not Lindelöf, so it has a right-separated subspace of type w1. If this had a nonseparable subspace, we could thin that so that a left-separating order
agrees with the right-separating one, which gives an uncountable discrete set. So it is an HS space Y={y_a : a<w1}, with increasing open U_a and y_a∈U_{a+1}\U_a.
(c) U=∪U_a is a countable union of closed sets. One of them, F, contains uncountably many y_a. Let D be countable and dense in Y∩F and Z=cl(D)⊆F. Then Z is perfectly normal, countably
compact and covered by the U_a, and Z\U_a is nonempty for every a.
(d) The sets Z\U_a decrease and have empty intersection, so all are infinite. Choose V_{a,n} open in Z with cl V_{a,n+1}⊆V_{a,n} and
intersection Z\U_a. Finitely many V_{a,n} have an intersection which contains some Z\U_b, so it is an infinite open set and meets D in an infinite set.
As p>aleph1 there is an infinite A⊆D almost contained in every V_{a,n}. An accumulation point of A lies in no U_a, so A has none. This contradicts countable compactness. QED

Only "p = aleph1 iff t = aleph1" is used, which is `content/theorems/pseudo-intersection-and-tower-at-aleph-one.md`.
So **C => N** in the notation of `universe-properties.md`. I know the failure of the converse only from leads (section 9).

## 2. The parametrized diamond for s^omega refutes N and K

MHD is Moore, Hrušák and Džamonja, arXiv math/0608641. s^omega is the invariant ([w]^w, partitions of w into infinitely many infinite pieces, "every piece splits").

* MHD Theorem 5.2: diamond(s^omega) gives a perfectly normal, countably compact, noncompact space. PUBLISHED (read, with proof).
* The space X there is on w1, locally compact, first countable, with open initial segments, and its closed sets are compact or co-countable. It is HS: a right-separated space with
  countable spread is HS, and if D were uncountable and discrete, half of D would have a closure which is unbounded, so co-countable, and meets the other half. Its one-point
  compactification is compact, HS and not HL. So **diamond(s^omega) refutes K** too. PROVED HERE.
* MHD Proposition 5.1 (read): s^omega is at most non(M) and non(N), by Borel reductions. So diamond(non(M)) or diamond(non(N)) suffices.
* MHD Theorem 6.1 (read, with proof): adding w1 Cohen (random) reals to any model gives diamond(non(M)) (diamond(non(N))). Adding more of them factors with w1 of them last.
  This gives 2, 3, 5b and 9, 9a-9e.
* MHD Theorem 6.6 (read, without the proofs of its lemmas): for a CS iteration of length w2 of suitable Borel proper posets, the diamond of a Borel invariant holds iff the invariant is at most
  aleph1. Laver, Miller and Sacks forcing are among the examples. non(M)=aleph1 in 13, 13a, B and B1, so N and K fail there.

## 3. A preservation lemma   (PROVED HERE)

A space on w1 is *sub-Ostaszewski* if it is locally compact with countable open initial segments and every uncountable set has co-countable closure. By the argument of section 2 it is HS, not Lindelöf, and
refutes K.

**Lemma.** A forcing with property K keeps X sub-Ostaszewski, with the ground topology as a base.
Proof. Countable compact spaces are homeomorphic to countable ordinals, so they stay compact. Suppose Y is forced uncountable with uncountably many points outside cl(Y). For each a choose
r_a, points x_a, y_a ≥ a and a ground compact open K_a∋x_a such that r_a forces y_a∈Y and K_a∩Y=∅. Take I uncountable with {r_a : a∈I} linked. For a,b∈I a common
extension shows y_b∉K_a. So {y_b : b∈I} is uncountable, lies in the ground, and its closure misses x_a for all a∈I. Contradiction. QED

## 4. Finite-support iterations of sigma-centred posets refute K   (PROVED HERE)

Let P be an FS iteration of length w2 of posets which are sigma-centred at their stages, with unboundedly many stages nontrivial, as known in the ground.

*Nontriviality in the models.* In 7a and in the last step of 6b, `b3_exists_sigmaCentred_book` meets each admissible name at stages above any given one. Apply it to
the canonical name of the countable Cohen poset, padded to size aleph1. In 7b every iterand has a Hechler factor.

*A stage with diamond(non(M)).* Choose a stage a of cofinality w1, the limit of a continuous sequence a_i (i<w1), with a Cohen real over V[G_{a_i}] in V[G_{a_{i+1}}]. In V[G_a] let F be a Borel map on
2^{<w1}, with F restricted to 2^i coded by a real r_i. Choose j(i)≥i with r_i∈V[G_{a_{j(i)}}], and let g(i) be Cohen over that model. For f∈2^{w1} the countable chain condition gives a club of i with
f|i∈V[G_{a_i}]. For these g(i) avoids the meagre set F(f|i). So diamond(non(M)) holds in V[G_a], and there is a sub-Ostaszewski space there.

*The rest has property K in V[G_a].* It is an FS iteration of posets forced to be sigma-centred. Two-step iterations preserve property K: given (p_i,q_i), some p forces uncountably many p_i into the
generic filter. In the extension take uncountably many of these with q_i linked, decide members by conditions r_i≤p_i, and link the r_i. At limits use a Delta-system. Now apply section 3. QED

So **K fails in 6b, 7a and 7b**, and MA(sigma-centred) with t = c = aleph2 does not imply K.

## 5. s^omega = aleph1 in the Laver models

*From the literature.* Judah and Shelah, "Killing Luzin and Sierpiński sets", arXiv math/9401215, Remark 14: non(N)=aleph1 in the model obtained by adding aleph2 Laver reals. PUBLISHED (read). With MHD 5.1 this gives
s^omega=aleph1, and with MHD 6.6 diamond(s^omega). So **N and K fail in 11 and 11a**, although b>aleph1.

*Direct proof* (PROVED HERE). For countable M≺H(θ), f:w→w *hits* M if f^{-1}(i)∩E is infinite for all i and all infinite E⊆w in M. A Cohen real over M hits M.

**Claim.** If f∈V hits M and T∈M is a Laver condition, then some (M,Laver)-generic q≤T forces that f hits M[G].
Each active node s of a fusion carries a Laver tree T_s∈M with stem s.
* For a name e∈M of an integer, some T'≤T_s in M with the same stem has a front of nodes which decide e. Going back from the front, define the value at a node as the limit in w∪{∞} of the values at
  its successors, after thinning in M so that these converge. Further thinning does not change values.
* Let (E,i,l) be a task: E∈M names an infinite set. Let e_m name an element of E above m. In M choose a sequence T^m≤T_s, with stem s, one tree for each e_m, and let w_m be the
  value of e_m at s in T^m. If w_m is finite then w_m>m, since some extension forces e_m=w_m.
* If infinitely many w_m are finite, they form an infinite set in M. So there is m with k=w_m>l and f(k)=i. Continue in T^m only, along the successors with value k, up to the front, where e_m=k is decided.
* Otherwise some m>l has w_m=∞. Continue in T^m only. Keep the successors with value ∞ if there are infinitely many. If not, the finite values form an infinite set in M, and we keep the infinitely many successors
  whose value k has f(k)=i. The front is well-founded, so every branch reaches a decided k>l with f(k)=i.
* When a task ends at a node, the part of the current tree above that node is in M, and the next task starts from it. Dense sets of M are met in the same way.

The visited nodes form a Laver tree q≤T, which need not be in M. The carried trees decrease, so q is generic for M and forces that f hits M[G].

*Iteration.* Successor stages use the claim. At a limit α, along a sequence cofinal in sup(M∩α), the set of k which some extension of the current condition forces into E is an infinite set in M[G_n], so
it contains k>l with f(k)=i. Under CH in the ground there are aleph1 partitions {f^{-1}(i)}, and every infinite E in the extension is in some M[G] hit by an f in the ground. All pieces split E, since each of them
meets E in an infinite set. QED

## 6. Generic and guessed spaces   (PROVED HERE)

*Conditions.* Countable topologies on limit ordinals d, locally compact, with open initial segments, such that each block B_x=[x,x+w), x a limit, has noncompact closure. A condition e extends d
if d is an open subspace and each point of e\d is in the closure of each B_x with x<d. This order is countably closed and atomless, and has size aleph1 under CH, so it is then equivalent to Add(w1,1).

*One step.* Split X_d into compact open K_n. Let {a_i} be a partition of w into infinite sets, each meeting every n(B_x)={n : K_n∩B_x≠∅} in an infinite set. Basic neighbourhoods of the new point d+i are
{d+i}∪∪{K_n : n∈a_i, n≥m}.

**Accumulation lemma.** Let P be ccc, p∈P, and A a P-name for an infinite subset of X_d. Then some extension of X_d and some q≤p force that A has an accumulation point.
Proof. If some q≤p forces one in X_d, we are done. Otherwise p forces every A∩K_n finite, so n(A) is infinite. Take almost disjoint b_z⊆w, z<w1, each meeting every n(B_x) in an infinite set.
For different z it is impossible that n(A) is almost contained in both b_z, so by ccc only countably many z are possible. Take another z. Then p forces that A meets K_n for infinitely many
n∈a_0=w\b_z. This a_0 meets each n(B_x) in an infinite set, since it almost contains another b_{z'}. Split b_z into a_1, a_2, …. Then d+0 is forced to be an accumulation point. QED

**Theorem G.** Let CH hold in V', let P∈V', let X be generic over V' for the order above, and let P have property K in V=V'[X]. Then in V[G] the space X is perfectly normal, countably compact and not
compact, and it refutes K.
Proof. X adds no countable sequences, and P is ccc, so countable subsets of X in V[G] have names in V'. By the lemma and density X is countably compact in V[G].
X is sub-Ostaszewski in V: for a name E of an uncountable set build conditions X_{d_n} and points e_n∉X_{d_n} forced into E. Each compact subset of the union X_d contains finitely many e_n, so the a_i can be chosen to make
all d+i limits of {e_n}. All later points are limits of B_d. By section 3 X is sub-Ostaszewski in V[G]. So a closed set is countable, hence countably compact and compact, or co-countable. A co-countable
closed set is a G_delta. A countable compact set lies in a countable compact open set, which is metrizable, so it is a G_delta. Of two disjoint closed sets one is compact, so they can be separated. QED

**Coordinates.** Let the ground be L[Add(w1,kappa)] with kappa>aleph2 a cardinal of L, and let P be a poset of size aleph2 there which has property K. Add(w1,kappa) has the aleph2-chain condition, so P is in the
extension by at most aleph2 coordinates. A further coordinate is a generic X over a model V' of CH containing P, so Theorem G applies.
* 5b, 7b and 9e have the ground with kappa=aleph3 (`exists_ctm_model7b_st_not_s1_large_2aleph1` for 7b).
* 9a, 9c and A1 (and 11a, 13a, B1) start from `exists_ctm_ch_large_power`, which is model 5a, where kappa=aleph_{w+1}.
* P is an FS iteration of length w2 of sigma-centred or random posets, or a measure algebra, with a dense set of size aleph2. The ultrafilters used in 7b do not matter.

So **N and K fail in 7b and A1** (and again in 5b, 9a, 9c, 9e).

**Model A: N and K fail.** Build X directly from diamond. Let P be the FS iteration of random forcing.
A condition, or a name for a countable subset of w1, involves countably many names for Borel codes, each a countable object naming earlier codes. Closing off gives a countable set S of stages. P_S is a complete suborder, as random
forcing is Suslin ccc and codes are absolute, and collapsing S to its order type fixes names for sets of ordinals. So under CH there are only aleph1 pairs (p,A) up to isomorphism, in the iterations of countable length.
Apply the accumulation lemma to each at some stage. A condition q≤p that forces an accumulation point pulls back along the isomorphism. At limits of limits diamond gives A_d⊆d, and if this is not contained in a compact
set, n(A_d) is added to the sets which the a_i must meet. The iteration has property K. Conclude as in Theorem G. QED

## 7. A Souslin tree refutes K, and CH with a Souslin tree refutes N   (PROVED HERE, checked by a second reader: `perfect-normality-check-3.md`; its repairs are worked in)

**Theorem S.** Let there be a Souslin tree.
(a) There is a first countable sub-Ostaszewski space. Its one-point compactification is a compact S-space, so **K fails**.
(b) Under CH there is a perfectly normal, countably compact, noncompact space, so **N fails**.

Dow, "PFA(S) and countable tightness", p. 2, and Rinot and Shalev, arXiv 2104.09150, introduction (both read), report constructions of M. Dahroug which give (a), and Rinot and Shalev also report (b).
Those constructions were not published. The proof below does not use them.

*Tree.* Let S be a Souslin tree in which a node of limit level is determined by its predecessors and each node has infinitely many extensions at every higher limit level. (Prune the tree and restrict it to a club of levels.)
The points of X are the nodes of limit level. S_γ is level γ, Y_γ the set of points of level <γ, cone(v) the set of nodes above v, pred(t) the set of points below t. The *blocks* of level γ are the sets S_γ∩cone(v) with v of level <γ.
We define a topology on Y_γ by recursion on limit γ. It is locally compact, zero-dimensional, Hausdorff and second countable, and Y_β is open in Y_γ for β<γ. We keep:
1. if t has level γ, a limit of limits, every neighbourhood of t contains all points of pred(t) from some level on;
2. every point of level γ is in the closure of every block of lower level.

*Consequence of 1.* For a point s the set pred(s)∪{s} is compact, by induction on the level. So pred(t) is closed in Y_η for t of level η: a point of level β has the neighbourhood Y_{β+w}, which meets pred(t) in a compact set.
If t≠u have level η, then pred(t)∩pred(u) is empty or has a greatest element, as nodes of limit level are determined by their predecessors: let v be the longest common initial segment; if its height is ρ'+k with ρ' a limit, k<w, the greatest element is v|ρ'. So pred(t)\pred(u) is closed in Y_η.

*First level.* It is discrete.

*Adding level η>w.* Let S_η={t_l : l<w}. We partition Y_η into clopen noncompact sets Q_l, and give t_l the neighbourhoods {t_l}∪Q_l\W, W compact open in Y_η. Then Q_l∪{t_l} is compact and open, and Y_{η+w}=Y_η∪S_η has the properties above.
Let Y_η be the disjoint union of compact open sets W_n.
* *η=γ+w.* Choose the W_n such that each has at most one point of S_γ, which is closed and discrete in Y_η. Let each Q_l be a union of sets W_n, chosen such that Q_l meets each block of level γ in an infinite set. There are countably many blocks, so this is possible.
  Then t_l is in the closure of each block of level γ and of each infinite set S_γ∩Q_l, whose points are in the closures of the lower blocks. So 2 holds, and 1 says nothing.
* *η a limit of limits.* Put P_l=pred(t_l). For l≤n the sets W_n∩P_l\∪_{j<l}P_j are closed and disjoint (pred(t_l)\pred(t_j) is closed). Extend them to a clopen partition G_{n,0},…,G_{n,n} of W_n, and let Q_l=∪_{n≥l}G_{n,l}. This contains P_l except for a compact set, which gives 1. As the points of P_l of level >β are in the closure of
  each block of level β, 2 holds too.

*Every uncountable Y⊆X has co-countable closure.* Let D be the set of v with Y∩cone(v) countable, and E the set of u with no v≥u in D. D∪E is dense, so it contains a countable maximal antichain. All nodes of high level are above one of its members. As Y is uncountable, the antichain has a member u∈E.
For each α the points of Y above u of level >α are predense above u. So countably many of them are, and all nodes above u of high level are above one of these. Hence for a club of γ, Y∩pred(t) is cofinal in pred(t) for all t∈S_γ∩cone(u). For such a limit of limits γ,
1 gives S_γ∩cone(u)⊆cl(Y), and 2 gives all points of level >γ. QED

Enumerate X in type w1, level by level and each level in type w. Then initial segments are open, and X is sub-Ostaszewski (section 3). This proves (a).

*(b)* Under CH let (D_ζ), ζ<w1, list the infinite countable subsets of X. When η=γ+w is added, choose the Q_l such that Q_0 also has infinitely many points of each D_ζ with ζ<η which is a closed discrete subset of Y_η. Such a set meets infinitely many W_n, so this is again a choice for countably many infinite sets.
Then each D_ζ gets an accumulation point, and X is countably compact. A closed set is countable and compact, or co-countable. X is perfectly normal and not compact, as in Theorem G. QED

**So in every row with a Souslin tree L and K fail, and N fails in "CH, T".** With t>aleph1 and a Souslin tree N holds, so (b) needs a hypothesis.

*Attempt to replace CH by t=aleph1 or b=aleph1.* A countably compact X must catch 2^w sets D⊆Y_γ in w1 steps. Fix the finite-to-one trace of D on the sets W_n.
(i) With a tower on w one wants the set of points of Y_γ with trace outside T_ξ to have compact closure for each ξ. This is impossible. For each ξ consider the set of l such that t_l is in that closure. These sets increase with ξ and their union is w or omits some l whose Q_l has a trace almost contained in every T_ξ. An increasing
w1-sequence of subsets of w is constant from some point on, so some compact set contains S_γ or some Q_l has a pseudo-intersection as trace. (ii) With an unbounded family f_ξ and the sets below f_ξ in the partition (Q_l), a later point t is in the closure of the set below f_ξ for all large ξ, by the density in 2. So these sets do not get compact
closures either. (iii) Keeping one proper map π_η:Y_η→w coherent modulo compact sets fails when a level is completed, since π must be almost constant on each of infinitely many Q_l. What is needed is a guess of the trace of D at stage η, as in section 12.

## 8. Posets which destroy compact L-spaces and S-spaces   (PROVED HERE, checked by a second reader: `perfect-normality-check-3.md`)
Let X be a compact L-space. As in the introduction choose left-separated points x_α, α<w1, put F_α=cl{x_β : β<α}, so that Z=∪F_α is compact, and choose open U_α∋x_α with U_α∩F_α=∅ and open V_α∋x_α with cl V_α⊆U_α.
Let X be a compact S-space. Choose right-separated points x_α and open U_α∋x_α with x_β∉U_α for β>α, and V_α as before. In both cases a set a⊆w1 is *free* if x_β∉V_α for α≠β in a. An uncountable free set gives an uncountable discrete subspace, which is impossible in X.
Let P_X be the set of finite free sets, ordered by reverse inclusion.

**Lemma 8.1.** P_X is ccc, in ZFC. Moreover, let p_ξ=r∪a_ξ (ξ<w1) be conditions with the a_ξ of the same size, increasing and disjoint, and let E_0,…,E_{n-1}⊆w1 be uncountable. Then there are different ξ_v∈E_v such that the union of the p_{ξ_v} is a condition.
*L-space.* Only x_β∈V_α with α<β can go wrong. For each v let D_v be a uniform ultrafilter on E_v and z^v_j=lim x_{a_ξ(j)} along D_v. All z^v_j are in one F_γ. Choose ξ_0∈E_0 with min a_{ξ_0}>γ. The points z^v_j are not in U_α for α∈a_{ξ_0}. So for D_v-almost all ξ no
x_{a_ξ(j)} is in V_α. Choose ξ_1∈E_1 like this and larger, and so on. In each step finitely many sets of D_v are met.
*S-space.* Now only x_β∈V_α with β<α can go wrong. X is countably tight, so X^m is countably tight, by a theorem of Malykhin (PUBLISHED, not read; quoted by Larson and Tall). With D_v as before, z^v_j∉∪U_α, since x_β∉U_α for β>α. Choose countable A_v⊆E_v with the point (z^v_j)_j in the closure
of {(x_{a_ξ(j)})_j : ξ∈A_v}, successively for v=n-1,…,1, with A_{v-1} above A_v, and ultrafilters D'_v on A_v with the same limits. Take ξ_0∈E_0 above A_1. For α∈a_{ξ_0} no z^v_j is in cl V_α⊆U_α, so D'_v-almost all members of A_v are compatible with p_{ξ_0}.
Choose ξ_1∈A_1 like this, then ξ_2∈A_2, and so on. QED

Some condition forces an uncountable free set, since singletons are conditions.

**Theorem 8.2. L, N and K hold in every model of the mixed iteration**, so in the row "t>aleph1, SH, not MA(aleph1)". That model has a filling function f: for every uncountable E⊆w1 there are arbitrarily large n such that every v<n is f(ξ,n) for some ξ∈E. Martin's axiom holds there for aleph1 dense sets in all
ccc posets of size aleph1 which keep f filling. So it suffices that **P_X keeps f filling**.
Suppose p forces that an uncountable set Y and n0 are a counterexample. Take p_ξ≤p forcing ξ∈Y, for ξ in an uncountable E, with the p_ξ as in Lemma 8.1. Remove countably many ξ so that for each n and v the set E^n_v={ξ∈E : f(ξ,n)=v} is empty or uncountable. As f is filling, some n≥n0 has all E^n_v, v<n, nonempty.
Lemma 8.1 gives a condition which forces ξ_v∈Y with f(ξ_v,n)=v for all v<n. Contradiction. QED
N holds there by section 1. The row is realised in Lean (`Forcing/MixedIteration/Model.lean`). What has to be checked there is that the final model satisfies the axiom in the form used here, for all such posets of size aleph1, as the notes say.

**A second poset.** Let X be a compact L-space, Z as above, and V_α^k, k<w, a decreasing neighbourhood base of x_α with cl V_α^k⊆U_α. The conditions of P*_X are pairs (a,H), a a finite function from w1 to w with x_β∉cl V_α^{a(α)} for α≠β in dom a, and H⊆Z finite. A stronger condition (a',H') has a'⊇a, H'⊇H, and
H∩cl V_α^{a'(α)}=∅ for α∈dom a'\dom a. It is ccc and adds an uncountable discrete subspace: given aleph1 conditions with common parts removed, a point of H_ξ lies in some F_c, so in no U_α for α>c, and in the other direction use limits as in Lemma 8.1.

**Lemma 8.3 (compactness).** Let p_ζ=(r∪a_ζ, H_r∪{z_ζ1,…,z_ζm}) be aleph1 conditions with min dom a_ζ increasing to w1, and let A be a countable maximal antichain. Then there is a finite Φ⊆A such that all but countably many p_ζ are compatible with a member of Φ.
Proof. Let y_ζ∈Z^n list the points x_α, α∈dom a_ζ, and the z_ζi. For z∈Z^n the pair p_z=(r,H_r∪{z_1,…,z_n}) is a condition, so it is compatible with some q_z=(a,H)∈A. In particular z_i∉cl V_α^{a(α)} for α∈dom a\dom r. This holds for all y in a neighbourhood O_z of z. If y_ζ∈O_z and dom a_ζ is above
some countable ordinal, then the U_α, α∈dom a_ζ, miss H, H_r and all points of a, and it follows that p_ζ is compatible with q_z. Z^n is compact, so finitely many O_z cover it. QED

**Consequences.** P*_X preserves the following. In each case p_ζ are aleph1 conditions forcing a counterexample for the index ζ, with common parts as in the lemma.
1. *An unbounded <*-increasing family (f_ζ), ζ<w1.* If p_ζ forces f_ζ(m)≤h(m) for m≥m0, apply the lemma to antichains deciding h(m). Let k(m) be the largest value decided by Φ_m. Then f_ζ(m)≤k(m) for m≥m0 and uncountably many ζ. Contradiction.
2. *Block splitting:* sets a_ζ⊆w such that for each sequence of disjoint finite sets J_l, all but countably many a_ζ contain infinitely many J_l and miss infinitely many. Pass to a subsequence with min J_l≥l. If p_ζ forces a_ζ∩J_l≠∅ for l≥l0, let L_l be the union of the finitely many values of J_l decided in Φ_l. Then a_ζ meets all L_l, l≥l0. Thin out
   the L_l so that they are disjoint. The other half is the same. The first aleph1 Cohen reals have this property, and it gives s=b=aleph1.
3. *The sets which prevent Q-sets in cell 7:* points u_ξ∈2^w and A⊆w1 such that a closed set containing u_ξ for uncountably many ξ∈A contains u_η for some η∉A. Let p_ξ force u_ξ∈C, for uncountably many ξ∈A. Let C* be the set of (u,z)∈2^w×Z^n such that p_z forces u∈C. This is closed: if p_z does not
   force u∈C, a condition from a countable antichain compatible with p_z forces C to miss a neighbourhood of u, and the same holds for nearby (u,z). For the p_ξ with large ξ, compatibility with such q is the same as for p_{y_ξ}, so (u_ξ,y_ξ)∈C*. The projection of C* to 2^w is closed, so contains some u_η with η∉A. Then a p_z forces u_η∈C, and
   p_z is below the common part of the p_ξ. Contradiction.


**Theorem 8.4. There is a universe in cell 7, plain S, in which L holds.** So **neither b=aleph1 nor s=aleph1 refutes L.** Start with GCH and aleph1 Cohen reals. Iterate w2 times with finite supports Cohen forcing, the posets with narrow sets, Souslin trees, and P*_X for all compact L-spaces X of weight aleph1 of the
intermediate models (|Z|≤c=aleph1 there). Properties 2 and 3 are kept by P*_X, by countable posets, by trees, which add no reals, and at limits: at cofinality w the tail decides one value of each J_l over V[G_k], and those values already give a contradiction. For the narrow sets Lemma 8.3 holds in the same form for
conditions (s,Y) with s and the width fixed: otherwise a cluster point of bad conditions is compatible with no member of the antichain. For 3 see the notes. So s=b=aleph1, there is no uncountable Q-set, and cov(M), non(M)>aleph1. There are no Souslin trees.
*L holds.* A compact L-space has an image of weight aleph1 which is one: use functions separating cl V_α from the complement of U_α. It is a closed set in [0,1]^{w1}, given by aleph1 reals, and with its points x_α it appears at a stage below w2. There it is HL, because an uncountable right-separated family of basic open sets would persist.
P*_X makes it not HL. QED
*Cell 3.* Add the Mathias-Prikry posets of the notes, which keep an unbounded family of length w1, to an iteration with Souslin trees and P*_X. Property 1 gives b=aleph1<s with SH and L. I have not decided whether this universe has an uncountable Q-set, so **L holds in cell 3, plain S, or in cell 3, Q S.**

## 9. L after forcing with a coherent Souslin tree, and after random reals   (PROVED HERE, checked by a second reader: `perfect-normality-check-3.md`; its repairs are worked in)

**Theorem 9.1. MA_{aleph1}(S)[S] implies L**, for every coherent Souslin tree S (nodes are functions on countable ordinals, and two nodes of one level differ at finitely many places). MA_{aleph1}(S) is Martin's axiom for aleph1 dense sets in the ccc posets P with P×S ccc.
Published statement: Larson and Tall, "Locally compact perfectly normal spaces" (preprint), Lemma 8 (read), for first countable spaces, credited to Larson and Todorčević, "Katětov's problem". **Nobody here has read their proof**; the publisher's copy was refused. The proof below does not depend on it. No large cardinal and no closure of S under finite
modification is used.

Proof. Let s0 force that X, x_α, U_α, V_α are as in section 8 (L-space). As S adds no countable sequences, choose levels γ_α, strictly increasing, such that every node s≥s0 of level γ_α decides x_α∈V_β for all β<α, and decides for all finite c⊆α whether some x_β, β<w1, is in ∩_{δ∈c}V_δ.
Let P be the set of finite functions p with p(α)≥s0 of level γ_α, such that if β<α and p(β)<p(α), then p(α) forces x_α∉V_β.
*It is enough that P×S is ccc.* Then the axiom gives an uncountable function H all of whose finite parts are in P. Some t≥s0 forces that uncountably many H(α) are in the generic branch, as S is ccc. The corresponding x_α form an uncountable discrete set.
*P×S is ccc.* Let (p_ξ,t_ξ) be an uncountable antichain. Pass to V[g], g a generic branch containing uncountably many t_ξ. So we have uncountably many pairwise incompatible p_ξ in V[g]. Remove the common part, and let p_ξ have values s_{ξ,i}, i<n, at α_{ξ,i}, with all levels increasing with ξ.
Each s_{ξ,i} differs from g at a finite set D_{ξ,i}. By a Delta-system D_{ξ,i}=R_i∪D'_{ξ,i}, where the values on R_i do not depend on ξ and D'_{ξ,i} lies above the levels of all earlier p_ξ'. Let g_i be g changed on R_i. All its initial segments are in S, so it is an uncountable branch of a Souslin tree, and is generic. It contains s0.
Take ξ<η. Incompatibility gives i,j with s_{ξ,i}<s_{η,j} and s_{η,j} forcing x_{α(η,j)}∈V_{α(ξ,i)}. Then s_{η,j} agrees with g_j up to all levels of p_ξ, so s_{ξ,i}⊂g_j.
Let D be a uniform ultrafilter on the index set in V[g]. There are i,j and an uncountable Γ such that for ξ∈Γ this happens with i,j for D-almost all η. Let c be a finite subset of {α_{ξ,i} : ξ∈Γ}. For D-almost all η the node s_{η,j} forces that some x_β is in ∩_{δ∈c}V_δ. It extends the initial segment of g_j which decides this statement. So the statement is true
in V[g_j]. Work there, with X compact and HL. The closed sets cl(V_δ)∩Z, δ=α_{ξ,i}, ξ∈Γ, have the finite intersection property. (Γ∈V[g]=V[g_j].) Let z be in all of them. Then z∈F_γ for some γ, while z∈U_δ for some δ>γ, and U_δ∩F_δ=∅. Contradiction. QED

*In the library.* `exists_ctm_martinAxiomFor_coherent` in `Forcing/CoherentTree/Models.lean` gives a model of the axiom with a coherent tree (posets of size aleph1 suffice, and P has size aleph1), and `exists_ctm_noSouslin_noQSet` its extension by S. So **L holds in the Lean model of cell 1, plain S.**

*K and N there.* The same proof shows that **MA_{aleph1}(S)[S] has no first countable compact S-space.** Use P with the condition "p(α) forces x_β∉V_α" for p(β)<p(α). X^{g_i} is sequentially compact and first countable, so some sequence ξ_k makes x_{α(ξ_k,i)} converge to a point outside ∪U_α for each relevant i. "This sequence converges to
a point outside ∪U_α" is one statement, so is decided by an initial segment of g_j and hence by s_{η,j} for late η, which so cannot force infinitely many of its members into V_{α(η,j)}. For a compact S-space which is not first countable the limit is along an ultrafilter, and there are more than aleph1 statements to decide. This is where the proof of K stops.
For N the limit points lie in ∪U_α, which covers the space of section 1, and there is no contradiction.
* LEAD: Tall, arXiv 1607.04370, Theorem 4.1 (statement read): one model of MA_{aleph1}(S)[S] in which N and K hold as well, by its propositions PPI' and 8.6. The proof is an amalgamation of four papers, partly on the word of Todorčević. **Unread here.** The model treats further proper posets and is not in Lean.
* LEAD: PFA(S)[S] implies N (Dow and Tall, arXiv 1607.04368, Theorem 2.1, read with proof from their Theorem 1.1) and K (Dow, "PFA(S) and countable tightness", p. 2, a report). To formalise: PFA(S) for a coherent S, its model from a supercompact by an iteration of proper posets which keep S Souslin, the extension by S, and the two conclusions.

**Theorem 9.2 (Todorčević). If MA(aleph1) holds in V, then L holds after forcing with any measure algebra R.** Published: J. Tatch Moore, "Random forcing and (S) and (L)", Topology Appl. 131 (2003), Theorem 5.1 (statement read), credited to Todorčević, "Random set-mappings and separability of compacta" (1996). **Nobody here has read his proof.** Here is one.

*Step 1. In V[G] there is no compact Z=∪_{α<w1}F_α, with F_α closed and increasing, with a Radon probability λ and ε>0 such that λ(Z\F_α)≥ε for all α.*
In V the null ideal of 2^{w1} has covering number >aleph1. This persists: let N_ν (ν<w1) name Baire null sets, given by null sets N_ν⊆2^κ×2^{w1}. By Fubini the set of y∈2^{w1} such that y∈N_ν with positive probability is null. So some y∈V is in none of these, and it is forced to avoid all N_ν.
Choose compact K_α⊆Z\F_α with λ(K_α)>ε/2. In the measure algebra of λ, restricted to a subalgebra generated by aleph1 elements, which embeds in that of 2^{w1}, let k_α be the element of K_α. The joins of {k_α : α≥γ} decrease with γ and are constant from some γ on, with value w of measure ≥ε/2. Choose Baire sets representing the k_α and a Baire set W for w. We need y∈W that avoids aleph1 null sets, namely the following and their translates by finite supports: replace each null set by the union of its translates by the
elements of finite support in the countable set of coordinates on which it depends. This is null. The set of points not in W+(finite support) is null by the zero-one law. So by the covering number some y avoids all these sets, and a translate y+e∈W, e of finite support, avoids the original ones. (Repair by the referee.) The null sets are: representatives of zero meets of finitely many k_α, and for each γ the difference of w and a countable join of k_α, α≥γ. Then {α : y∈k_α} is uncountable and its k_α have nonzero finite meets. So uncountably many K_α have the finite intersection property, and a common point is in no F_α. Contradiction.

*Step 2.* In V let X, x_α, U_α, V_α be names as in section 8, with an L-space X forced by 1 (otherwise work below a condition). Let e(α,β)∈R be the truth value of x_β∈V_α, for α<β. Let R_β be the complete subalgebra generated by e(α,β), α<β; its metric is separable. Let P be the set of finite functions p with p(β)∈R_β, μ(p(β))>1/2, and
p(β)∧e(α,β)=0 for α<β in dom p. A stronger condition has a larger domain and smaller values.
*If P is ccc*, Martin's axiom gives an uncountable H⊆w1 and, for β∈H, the meet b_β of the values, of measure ≥1/2, with b_β∧e(α,β)=0 for α<β in H. Some condition of R forces that uncountably many b_β are in the generic filter. They give an uncountable discrete set.
*Suppose P is not ccc.* Take an uncountable antichain with common part r, an initial segment, and other parts a_ξ of size n, increasing. By separability of R_β for β∈r we may suppose that the values at β differ by little, so that values at β of any two conditions have a meet of measure >1/2. We may suppose all values have measure >1/2+ε. For ξ<η, replacing p_η(β) by
p_η(β) minus all e(α,β), α∈a_ξ, must fail for some β∈a_η. So there are i,j with μ(e(a_ξ(i),a_η(j)))≥ε/n=:ε'.
Let D be a uniform ultrafilter on w1. Fix i,j and uncountable Γ such that for ξ∈Γ this holds for D-almost all η. For a name E of a subset of w1 let h_E∈L^∞(R) be given by ∫_c h_E=lim_D μ(c∧[η∈E]). In V[G] this defines a finitely additive probability m on the subsets of w1, m(E)=h_E(G), which vanishes on countable sets. Let E_ξ be the set of η with
x_{a_η(j)}∈V_{a_ξ(i)}. For ξ∈Γ the integral of h_{E_ξ} is ≥ε', so h_{E_ξ}≥ε'/2 on a set of measure ≥ε'/2. So some condition forces m(E_ξ)≥ε'/2 for uncountably many ξ∈Γ. Let λ be the Radon probability on Z with ∫f dλ=∫f(x_{a_η(j)})dm(η) for continuous f. Then λ(Z\F_α)≥λ(cl V_α)≥ε'/2 for uncountably many α, so for all α. This contradicts step 1. QED


*N and K.* Moore, Theorem 5.2 (read with proof): after forcing with a homogeneous nonseparable measure algebra over any model there is a perfectly normal, countably compact, noncompact topology on w1, and a compact S-space. So in **cell 6, power S and plain S**, whose Lean models are random reals over MA(aleph1), **L holds and N and K fail.**
There s=cov(M)=non(N)=aleph1. So L does not imply N or K, and none of these three equalities refutes L.
**Theorem 9.3. There is a universe in cell 9, plain S, and one in cell 9, power S, in which L holds.** So neither non(N)=aleph1 nor b=aleph1 refutes L, even together with s=cov(M)=aleph1.

The ground V' for cell 9 is an FS iteration of length w2 over GCH of ccc posets of size aleph1 which keep an unbounded <*-increasing family B=(f_ζ), ζ<w1, unbounded. Then many random reals are added, by the measure algebra R (section "Random reals over a restricted Martin's axiom" of `universe-combinations.md`).
P of theorem 9.2 may destroy B, and we use another poset, treated at some stage for each relevant name. The bookkeeping includes measure algebras of 2^{w1} and all posets of the Lean model, so SH and the cardinals are as there.

*Setting.* Let W=V'[G] and suppose that X is a compact L-space there, of weight aleph1 (proof of 8.4), with x_α, F_α, U_α, V_α and Z=∪F_α⊆[0,1]^{w1}. Names for these use aleph1 coordinates of R and lie in a stage V_α of the iteration with CH. We work in V_α with the measure algebra R of 2^{w1} and its measure μ,
below a condition forcing all this. Choose names of continuous g_β:Z→[0,1] which are 1 on V_β and 0 outside U_β. So g_β=0 on F_β.
Let 𝕄 be the set of Radon measures ν on 2^{w1}×[0,1]^{w1}, concentrated on the name Z, whose projection to 2^{w1} is at most μ. It is compact in the weak* topology, and ν↦∫f dν is continuous on 𝕄 also for f(r,z) which are only measurable in r and continuous in z,
because f can be approximated by continuous functions outside a set of small measure μ. A point x_β gives the measure ν_β=∫δ_{x_β(r)}dμ(r).
(†) *For ν∈𝕄 in V_α, ν(Z\F_c) tends to 0 as c→w1.* Otherwise, by disintegration, some condition forces in W that ν_G is a measure with ν_G(Z\F_c)≥ε for all c<w1. This contradicts step 1 of 9.2, which only needs that the null ideal of 2^{w1} has covering number >aleph1 in V'.

*The poset P\*\*.* A condition is (a,H): a⊆w1 finite, and H a finite set of triples (ν,θ,a0) with ν∈𝕄, θ≥0 rational, a0⊆a, such that
∫∏_{γ∈a\a0}(1-g_γ)dν>θ for these triples, and ∫∏_{γ∈a\{β}}(1-g_γ)dν_β>1/2 for β∈a. The order is reverse inclusion of both parts.
If A is the union of the sets a of a generic filter and β∈A, the infimum φ_β of the finite products of 1-g_γ(x_β), γ∈A\{β}, has ∫φ_β dμ≥1/2. So with probability ≥1/2 the point x_β is in no V_γ, γ∈A\{β}. If A is uncountable, some condition of R forces that uncountably many β∈A have this property, and X has an uncountable discrete subspace.

*Coding.* Given aleph1 conditions, pass to p_ζ=(r∪a_ζ,H_ζ), with the a_ζ increasing. A triple (ν,θ,a0) may be replaced by (ν',θ,r∪a_ζ), where ν' is ν multiplied by the product over (r∪a_ζ)\a0. The points x_β, β∈r∪a_ζ, are treated in the same way with θ=1/2. So p_ζ is described by y_ζ∈𝕄^n and rationals θ_i, which we may take fixed, and there is a rational
σ>0 such that all masses y_{ζ,i}(1) are at least θ_i+σ. Let C⊆𝕄^n be the compact set given by these inequalities.
*ccc.* Let z be the limit of the y_ζ along a uniform ultrafilter. By (†) choose c with z_i(Z\F_c)<σ/2, and then ζ with min a_ζ>c. As g_γ=0 on F_c for γ∈a_ζ, we have ∫∏_{γ∈a_ζ}(1-g_γ)dz_i>θ_i. So this holds for y_ζ' for many ζ'>ζ. For large ζ' the factors from a_ζ' change the integrals for p_ζ by an arbitrarily small amount, by (†). So p_ζ and p_ζ' are compatible.
*Lemma 8.3 holds for P\*\*.* Let 𝒜 be a countable maximal antichain and z∈C. Then p_z=(r,{(z_i,θ_i,r)}) is a condition (for β∈r the measure ν_β is among those listed), so some u_z=(a,H) is below p_z and a member q_z of 𝒜. The inequality ∫∏_{γ∈a\r}(1-g_γ)dz_i>θ_i holds for all y in a neighbourhood O_z of z.
If y_ζ∈O_z and min a_ζ is large, then p_ζ and u_z are compatible: the inequalities for p_ζ hold by the choice of O_z, those for u_z by (†), and x_β∈F_{min a_ζ} for β∈a. Finitely many O_z cover C.
So P\*\* keeps B unbounded, by consequence 1 in section 8.
*Size.* P\*\* may have size aleph2. Let M be an elementary submodel of size aleph1 closed under countable sequences, which exists by CH. For P\*\*∩M the lemma holds as well, because its countable subsets are in M, and those which are maximal antichains in P\*\*∩M are so in P\*\*. By elementarity some condition in M forces A to be uncountable. We use P\*\*∩M.
Then X has an uncountable discrete subspace in W, a contradiction. For the plain row add aleph2 random reals, and for the power row aleph_{w1} many, as in the notes. QED

In these universes N and K fail: aleph1 random reals come last, and MHD 6.1 applies.

*Cell 11P, power S and plain S*: add random reals to a model of CH in which no measure algebra adds a Souslin tree (Hirschorn, "Random trees under CH", Israel J. Math. 157 (2007), abstract only). Then N fails. The model is not in Lean: **LEAD**. The same model with w1 random reals gives CH + SH + not N (MHD Theorem 6.2): **LEAD**.

*CH and N.* Eisworth, "CH and first countable, countably compact spaces", Topology Appl. 109 (2001): CH is consistent with a statement implying N. Abstract only, **unread, LEAD**. MHD (after Theorem 5.2) and Moore (Remark 5.3) say the same (read). By section 7 his model satisfies SH.
So "CH, S" would have both values of N, on the strength of two leads.

## 10. A compact L-space from Cohen reals, without a Souslin tree   (PROVED HERE, confirmed by a second reader)

This decides L in rows with SH where cof(N)>aleph1.

**Theorem L.** Let V be any model, add Cohen reals c_δ (δ<w1), and then force with an FS iteration (of any length) of posets of three kinds: (i) countable posets; (ii) ccc posets which add no reals, such as Souslin trees; (iii) the
posets Q_Y which make Y a relative F_sigma, or its complement a relative G_delta, by finite sets of requirements "[s]⊆U_n" and "x∉U_n (x∈Y)", for sets Y⊆V∩2^w. Then there is a compact L-space at the end.

*The space.* Build an inverse system of compact metrizable zero-dimensional K_δ with probability measures μ_δ, δ<w1. K_0=2^w with the usual measure. At limits take inverse limits. Given K_δ, consider the countable poset C(K_δ) of
pairs p=(C,F): C⊆K_δ is clopen, and F is a finite set of promises (V,η) with V clopen, η rational and μ_δ(C∩V)>η. Stronger conditions have smaller C and more promises. We start from the promise (K_δ,1/2). Fix a map from finite strings to conditions such that every extension of the condition of a string is the condition of some longer string. So c_δ
defines a generic sequence of conditions, let N_δ be the intersection of its clopen sets, and put
K_{δ+1} = K_δ×{0} ∪ N_δ×{1}, dividing the measure on N_δ equally between the two copies. So μ_δ(N_δ∩V)≥η for each promise (V,η). Let K be the limit, and y_δ a real coding (K_ξ,μ_ξ), ξ≤δ, and the maps. With enumerations of all δ<w1 fixed in V we
have y_δ∈V[c_ξ : ξ<δ].

*K is not HS*, in any extension with the same w1. Take q_δ∈K with the last coordinate 1 at stage δ and 0 at all later stages. The clopen set "coordinate δ is 1" contains q_δ and no q_ξ with ξ<δ.

*The property preserved.* For a real x let (*)_x say: for all but countably many δ, for all a∈V∩2^w and all e, if the e-th set of strings enumerable in x⊕a⊕y_δ is dense, then c_δ has an initial segment in it.
1. (*)_x holds for x∈V[c_ξ : ξ<w1]: x has a name with countable support S, and for δ∉S the real c_δ is Cohen over V[c_ξ : ξ≠δ], which contains x, a and y_δ.
2. *One step.* Let V1 satisfy (*) for all its reals, let Q be of kind (i) or (iii), and suppose that uncountably many δ are bad for a name x. Take p_δ∈Q deciding that δ is bad, with a_δ and e. We may take e fixed.
   (i) We may take p_δ=p fixed. Let x* be the set of finite s such that some t≤p forces s⊂x. Let D_δ be the union over s∈x* of the strings enumerated from s⊕a_δ⊕y_δ. It is enumerable in
   x*⊕a_δ⊕y_δ, and it is dense, since p forces that the e-th set is dense. By (*)_{x*} some δ has an initial segment of c_δ in D_δ, from some s. A condition t≤p forcing s⊂x contradicts badness.
   (iii) We may take the requirements "[s]⊆U_n" in p_δ fixed. The others mention finitely many points of V, which we put into a_δ. Let N be a countable elementary submodel containing the name x. Let D_δ be the union
   over all t∈Q∩N compatible with p_δ, and all s such that t forces s⊂x, of the strings enumerated from s⊕a_δ⊕y_δ. Compatibility of t with p_δ is decidable from a code of Q∩N and a_δ, as it only compares the strings of each with the points of the other.
   So D_δ is enumerable in one real of V1 together with a_δ and y_δ. It is dense: given a string u, some t'≤p_δ forces a string extending u to be enumerated from some s⊂x. A maximal antichain in N deciding x|length(s) has a member t compatible
   with t'. This t forces s⊂x, and it is compatible with p_δ. Now finish as in (i), with a common extension of t and p_δ.
3. Posets of kind (ii) add no reals, so (*) is unchanged.
4. *Limits.* Reals appear at earlier stages if the cofinality is uncountable. At cofinality w, uncountably many bad δ have p_δ in one P_k, and some condition of P_k forces uncountably many of these into G_k. In V[G_k] use x*, the set of
   s which some condition of the tail forces to be an initial segment of x, as in (i). QED

*Consequence for K.* Let x be a closed subset of K_{ε0} in the last model, and write x_δ for its preimage in K_δ. **For all but countably many δ every nonempty relatively open subset of x_δ∩N_δ has positive measure.**
Let the real x also code a sequence of clopen x^q⊇x with μ(x^q\x)<q, for rational q>0. For U clopen in K_δ let D_U be the set of conditions (C,F) such that C∩U∩x_δ=∅, or some (V,η)∈F and rational q have μ_δ(V∩U∩x^q)-q>μ_δ(V)-η, where x^q also denotes the
preimage. D_U is enumerable in x⊕y_δ. (The index e depends on the place of ε0 in the enumeration of δ. (*) allows all e at once.) It is dense. If C∩U∩x_δ is null, remove from C a clopen set of small measure which covers it. If it is positive and θ<1 is small, take V clopen with
C∩U∩x_δ⊆V⊆C∩U and μ(V∩x_δ)>(1-θ)μ(V), and add the promise (V,η) with θμ(V)<η<μ(V). By (*) the generic sequence meets D_U for all U, for all but countably many δ. In the second case
μ(N_δ∩V)≥η and μ(V\(U∩x_δ))<η, so N_δ∩U∩x_δ has positive measure. In particular, if x is null then x_δ∩N_δ=∅ for all but countably many δ.

*K is HL.* Let F⊆K be closed and F_δ its image in K_δ. The numbers μ_δ(F_δ) do not increase, so they are constant from some ε0 on. Let x=F_{ε0}, and take ε1≥ε0 above the exceptions for x. Let S be the support of μ on x_{ε1}: the points all of whose
neighbourhoods meet x_{ε1} in positive measure. The preimages S_δ of S are self-supporting for δ≥ε1, by induction: if U∩N_δ∩S_δ≠∅, then U∩N_δ∩x_δ has positive measure, and x_δ\S_δ is null. So the preimage P of S in K is contained in F: otherwise a clopen
set b from some stage δ≥ε1 meets P and misses F, so μ(b∩S_δ)>0 and μ(F_δ)<μ(x_δ), a contradiction. Next, x_{ε1}\S is a countable union of closed null sets, and each of them has preimages that miss N_δ from some stage on. Let ε be above all these stages. If z∈K has
its image at stage ε in F_ε, then either z∈P⊆F, or z is the only point of K with that image, and z∈F. So F is the preimage of the closed subset F_ε of the metrizable space K_ε, and is a G_delta. QED

**The Lean models of cell 8.** They are not literally covered by the theorem, but L fails in them too.
* *Cell 8, Q S* (`Forcing/QSetIteration/Model.lean`). The iterands are the `Settling` posets, which add no reals, and all `Linked` posets of size aleph1. These have a colouring c by integers and labels e(p)∈P(w)∩V such that, if t≤p, there is a finite O disjoint from e(p) for which every r with c(r)=c(p) and e(r)∩O=∅ is compatible with t.
  The posets Q_Y and countable posets are of this kind. *Step for (\*).* Suppose that for uncountably many δ some p_δ forces δ to be bad for x, with a_δ and e, and fix the colour. Let z be the set of pairs (O,s) such that every r of this colour with label disjoint from O has an extension which forces s⊂x. Let D_δ be the union of the sets of strings enumerated
  from s⊕a_δ⊕y_δ, over (O,s)∈z with O∩e(p_δ)=∅. As e(p_δ)∈V, this is a set of the kind considered in (\*) for z. It is dense: given u, some t≤p_δ forces a string extending u to be enumerated from some s⊂x, and the set O for t≤p_δ gives (O,s)∈z. By (\*) for z some δ has an initial segment of c_δ in D_δ, from some (O,s). Apply the definition of z to r=p_δ.
  An extension of p_δ forces s⊂x, so c_δ meets the set. Contradiction.
* *Cell 8, plain S* (`Forcing/SouslinFree/Model.lean`). The iteration starts from a constructible model without preliminary Cohen reals. Under CH write the reals as an increasing union of countable sets R_δ, where R_δ is the set of reals of a countable elementary submodel containing the construction before δ, and let c_δ∈V be Cohen over that submodel. Then y_δ∈R_δ,
  and (\*) holds in V without the parameters a: a real x is in R_δ for all large δ. The step above with O=∅ and the limits preserve it, and the proof that K is HL and not HS uses only this. **So theorem L holds over every model of CH, without adding Cohen reals first.**

So **L fails in cell 8, plain S and Q S**, and SH, b=non(M)=aleph1 and cov(M)>aleph1 are consistent with not L. Not L does not imply cof(N)=aleph1.

**More rows from cof(N)=aleph1.** An iteration with the Sacks property over CH has cof(N)=aleph1, since old slaloms capture all new functions. The models of cells 12 and 12P with SH use partition posets, the coding posets and Sacks forcing, which have this
property, with R or Souslin trees, which add no reals. So **L fails in all six S rows of cells 12 and 12P**, and under CH + SH. The collapse for the plain rows adds no slaloms and no w1-sequences of slaloms.
The Sacks property of these iterations is taken from the notes; for the power S rows I found no declaration for it in the library, and it is a separate item to formalise.

*What is not decided.* A Souslin tree may add an uncountable right-separated sequence to a compact L-space. In Theorem L this is excluded because (*) speaks only about reals. (*) says that the c_δ form a Luzin set, so it fails once non(M)>aleph1.
Without it I can still show the following. *If B is a Boolean algebra whose Stone space is HL and not HS, this remains true after any forcing with precaliber aleph1.* (A right-separated sequence is one with b_α∉ideal{b_β : β<α}. Take uncountably
many centred conditions which decide members. Points witnessing "not HS" stay ultrafilters.) So sigma-centred posets are harmless, and the trees are the difficulty in cells 1, 3, 5 and 7. By theorem 8.4 there are also models of cell 7 in which L holds.
For the CS iterations with R, limits of cofinality w are the difficulty: the fusion must treat uncountably many δ at once.

## 11. Preservation of guessed spaces by Mathias forcing   (PROVED HERE, confirmed by a second reader)

This covers models with s>aleph1, where diamond(s^omega) is false.

*The space.* Assume diamond. Build X on w1 as in section 6. At a limit δ of limits let W_l be an increasing sequence of compact open sets exhausting X_δ, and L_δ^i=∪{K_n : n∈a_i}, so the points δ+i have neighbourhoods
{δ+i}∪L_δ^i\W_l. Say that δ *hits* a countable model N with N∩w1=δ if every E⊆w1 in N which is contained in no compact subset of X (*unbounded*) meets L_δ^i\W_l for all i and l. For E∈N∩V this concerns the sets E∩δ, which are
countably many sets contained in no W_l, by elementarity. Given an elementary chain N_δ (δ<w1) of countable models, all subsets of w1 in its union can be coded by one subset of w1. So diamond lets us choose the a_i such that, for every such chain,
stationarily many δ hit N_δ.

**Lemma.** Let P be a CS iteration of Mathias forcing. If δ hits N, P∈N and p∈P∩N, then some N-generic q≤p forces that δ hits N[G]. (As usual for countable supports, the induction treats, for α<β in N, an N-generic condition in P_α and a P_α-name in N for a condition of P_β whose restriction to α is in the generic filter.)
Then in V[G] every closed unbounded E contains all δ+i for some δ, so it is co-countable. An infinite closed discrete set would be unbounded, so X is countably compact, and as in Theorem G it is perfectly normal, not compact, and refutes K.

*One step.* We work over an intermediate model in which X is countably compact by the lemma for the earlier stages. As X is first countable it is sequentially compact. Mathias forcing is P(w)/fin followed by M(U), for the generic Ramsey ultrafilter U.
* P(w)/fin is countably closed. Build a decreasing sequence of conditions in N. For E∈N forced unbounded, the set of z which some extension forces into E is unbounded and in N, so it meets L_δ^i\W_l. Do this for all (E,i,l), and take a lower bound. So δ hits N[U].
* M(U) is ccc, so every condition is N[U]-generic. Let E∈N[U] name an unbounded set, and let W be compact open in X. Let e name an element of E\W. Call z *favoured* at a finite set s if no (s,B) forces e≠z. Define a rank on finite sets: rank 0 if some z is
  favoured, and otherwise rank at most ρ if U-almost all s∪{k} have smaller rank. All s have a rank. Otherwise, as U is Ramsey, there is B∈U such that no s∪t with t⊆B finite has a rank. But some extension of (s,B) decides e, and then the value is favoured. Define v(s)∈X as a favoured
  point at rank 0, and otherwise as the limit along U of v(s∪{k}). The limit exists: as U is generic and X is sequentially compact, some A∈U makes the sequence converge. By induction v(s)∉W, and for every open O∋v(s)
  *every* condition (s,B) has an extension forcing e∈O. The set of the points v(s) for all W is in N[U] and unbounded, so for some W we have v(s)∈L_δ^i\W_l, which is open. So every condition with stem s has an extension forcing that E meets L_δ^i\W_l.

*Limits.* In V[G_n] the set of z forced into E by extensions of the current condition is unbounded and in N[G_n]. Choose z in L_δ^i\W_l from it, and continue with a condition in N[G_n] that forces z∈E. QED

So **N and K fail in cell 2B, power T** (Mathias forcing over model 5a, which satisfies diamond), and in **plain T** after the collapse, which adds no w1-sequences.

*The poset R.* The rows S of cells 1, 2B, 4, 5, 6B, 10 and others use the poset R, which destroys all Souslin trees. I tried to prove the lemma for R. The generic sequence for R must avoid given branches b of length δ through trees in N. For a finite set s of nodes let Z_s be the set of z forced into E by a
condition avoiding s. If Z_{b|γ} is unbounded for some γ<δ, it is in N, and δ hits it. But I could not exclude that every Z_{b|γ} is countable while their union over γ<δ is unbounded in X_δ. For example, let E be the set of α such that the generic antichain has nodes below level α above every node of level less than α.
A condition avoiding a node s puts into E no α above the level of s. The union depends on b and is not in N, so diamond does not guess it. The same difficulty arises for a Souslin tree of the ground used as an iterand. So these rows remain undecided.

**Consequences of Theorem G for rows T.** Let P be any FS iteration of size aleph2 with property K over L[Add(w1,aleph3)]. The paragraph "Coordinates" applies, so N and K fail. This covers the power rows with a Souslin tree in cells
1 (7b), 3 (Fischer-Steprāns, with sigma-centred steps), 5 (Hechler), 6 (9e), 7 (A1), 8 and 9.
*Plain rows T.* The models listed in the table of `universe-combinations.md` for the plain T rows of cells 1, 2B, 3, 5-12P end with forcing by a Souslin tree (`realised_of_pair`; directly in cells 11 and 12), and a Souslin tree does not have property K. The witness used here is therefore another model: the power T model of the cell after the collapse
(`realised_withTree_of_power`). For cells 6, 8, 9 and 11P the listed models work as well. Let the last model be V[b][G], where b is a sequence of Cohen or random reals over V and G is generic for a Souslin tree of V. The tree adds no reals, so V[b][G]=V[G][b], and MHD 6.1 applies over V[G].

For *cell 8, Q T* the ground of the iteration has c=2^{aleph1}, and we argue differently, with the model of section 10 without the trees. All its posets are sigma-centred. Build X from the Cohen reals c_δ as in section 6, with a_i={k : c_δ(k)=i}. For E⊆w1 in V[c_ξ : ξ<w1] uncountable there is a club of δ with E∩δ∈V[c_ξ : ξ<δ] and not contained in a compact
subset of X_δ, so X is sub-Ostaszewski there, and stays so by section 3. By (*) of section 10, with y_δ a code of X_δ, a countable set with no accumulation point in any X_δ would have infinitely many members in L_δ^i for all large δ. So X is countably compact at the end, and
**N fails**.
In the *Q T rows of cells 1 and 5* the posets are sigma-centred with finite supports, so **K fails** by section 4. In the *T row with t>aleph1* K fails in 6b and 7a.

## 12. N in rows with a Souslin tree: only countable sets matter   (PROVED HERE, checked by a second reader: `perfect-normality-check-3.md`; its repairs are worked in)

In the space of section 7 the uncountable sets are controlled by the Souslin tree. So to keep X countably compact in an extension one only has to catch countable sets.

*The guess.* Let V satisfy diamond. For each limit of limits δ fix an enumeration b_δ=(b(0),b(1),…) of δ. It determines, by a rule fixed in advance, an increasing sequence δ_n<δ with limit δ and an increasing sequence K_n of compact open sets with union Y_δ, such that δ_n and K_n are computed from b|n:=(b(0),…,b(n)) (we code compact open sets by ordinals and repeat terms
if necessary). Using diamond choose h_δ:w→w such that for every chain of countable elementary submodels N_δ, δ<w1, there are stationarily many δ=N_δ∩w1 with the following property: for all F∈N_δ, F:[w1]^{<w}→w, we have F(b_δ|n)≤h_δ(n) for almost all n. In an extension say that *δ escapes N*, for N∩w1=δ, if
for all F:[w1]^{<w}→w in N there are infinitely many n with F(b_δ|n)≤h_δ(n).

*The space.* Fix in V enumerations e_γ of the sets Y_γ in type w. Let E_δ be the set of points x such that for some n, x∈Y_{δ_n}\K_n and e_{δ_i} gives x a number ≤h_δ(n) for some i≤n. It meets each K_m in a finite set. Build X as in section 7, with one change at the levels δ which are limits of limits. Let the W_n be K_0, K_1\K_0, …. For l≤n replace P_l∩W_n by (P_l\Y_{δ_l})∩W_n in the choice of the sets G_{n,l},
and put all points of E_δ∩W_n which are in none of these closed sets into G_{n,0}. Q_l still contains a tail of P_l.
*If D⊆Y_γ is infinite and E_δ∩D is infinite for some δ>γ, then D has an accumulation point.* A point of E_δ∩D in Q_l with l>0 has level ≥δ_l and <γ. So there are only finitely many such l, and some Q_l has infinitely many points of E_δ∩D. These have only finitely many members in each compact set K_m. So t_l is an accumulation point.

**Theorem 12.1.** Let S be a Souslin tree of V, X as above, and W an extension of V with the same w1 in which S is Souslin. Suppose that for every D∈W there is a countable elementary submodel N∋X,D of some H(θ)^W such that δ=N∩w1 escapes N. Then N (the property) fails in W.
Proof. By section 7 uncountable sets have co-countable closure in W. Let D⊆Y_γ be infinite without accumulation point. Then D meets each compact set in a finite set. For δ as above, F(b|n)=the least number under e_{δ_i} of a point of D outside K_n, where i≤n is least with γ≤δ_i, defines a function in N (with value 0 if there is no such i). As F(b|n)≤h_δ(n) for infinitely many n, E_δ∩D is infinite.
So D has an accumulation point. X is countably compact, and the rest is as in Theorem G. QED

**Lemma 12.2 (preservation).** Let P be a CS iteration of proper posets with the following one-step property: if δ escapes N, P∈N, p∈P∩N, then some N-generic q≤p forces that δ escapes N[G]. Then P has it too.
Proof. Standard fusion along a sequence cofinal in sup(N∩length). At step n, with G_n given, the task is a name F∈N and a number m. In N[G_n] let Φ(s) be a value of F(s) forced by some extension of the present condition of the tail. As δ escapes N[G_n], some n'>m has Φ(b|n')≤h_δ(n'). Take the extension for s=b|n', which is in N[G_n]. QED

*Posets with the one-step property.*
1. *Posets which add no reals and are ccc, such as Souslin trees.* A function F:[w1]^{<w}→w is then given by names decided on countable sets. **This argument is not enough**: F can be a new object. But if W=V1[H] with H generic for such a poset over V1 and X is countably compact in V1, then it is so in W, because W has no new countable subsets of w1. So a last step of this kind is harmless.
2. *Sacks and Miller forcing, the partition posets and the promise posets.* **Lemma F (referee).** Let P be `FinitelyDecisive` (`Forcing/PartitionForcing/Poset.lean`): for a countable N and sets D_j⊆N∩P, j<w, dense in N, the sequence being in V, each p∈N∩P has q≤p with finite A_j⊆D_j predense below q. Then P has the one-step property.
   Proof. For a name F∈N and m<w let D be the set of a∈N∩P which force F(b|n)≤h_δ(n) for some n>m. For c∈N∩P let Φ_c(s) be a value of F(s) forced by some extension of c. Some n>m has Φ_c(b|n)≤h_δ(n), and the extension can be taken in N. So D is dense in N; it is in V, though not in N. Take q for these sets and all dense sets of N. QED
   This covers Sacks forcing, the partition posets (`supplies_thin_finitelyDecisive`) and the promise posets of the power rows (`supplies_promise_finitelyDecisive`).
   Miller forcing: a condition is treated part by part, the parts being the cones above the successors of the splitting nodes. Different parts may use different n.
3. *Wide trees.* Let all nodes of p beyond a level have at least 2k successors. Call a node t good if there are a finite tree of nodes above t with at least half of the successors at each node, and conditions with these end nodes as stems which decide a given integer name. If t is not good, more than half of its successors are not good, so the nodes which are not good form a condition above t.
   An extension of it decides the name, and its stem is good. Contradiction. So all nodes t beyond that level are good, and there is a finite bound Φ(s) for the value of F(s) under a condition which keeps the first levels. Choose n with Φ(b|n)≤h_δ(n). Before the next step pass to a level beyond which the successor numbers have grown enough.
4. *The poset with big families.* (Proof by the referee, `perfect-normality-check-3.md` section 6, checked by me. The proof given here before had two gaps: conditions chosen for different nodes had families without a common refinement, and the union of the finite families was not a condition.)
   A condition with stem o is a pair (Z,S), Z a big family of finite sets, S a set of end extensions of o, o∈S, such that for s∈S and s<z∈Z there is a nonempty x⊆z with s∪x∈S. (Z',S')≤(Z,S) if S'⊆S and each member of Z' contains one of Z.
   *Lemma A.* Let Z be big, T finite, (Z,S(s)) a condition with stem s for s∈T, ν a name for an integer and D open dense. There are a big Z*, each member of which contains one of Z, and a set of "good" pairs (s,t), s∈T, s≠t∈S(s), with sets S(s,t)⊆S(s) and numbers m(s,t), such that
   (i) ({z∈Z* : min z>m(s,t)},S(s,t)) is a condition with stem t, below (Z,S(s)), in D, and decides ν; (ii) for all k,m there is a finite set of finite z⊆(m,w) such that every k-colouring is constant on one of them, and each contains a member of Z and, for each s∈T, a nonempty x with (s,s∪x) good.
   Proof. List all pairs (s,t) as e_0,e_1,…; put Z_0=Z. If some condition with stem t below (Z_n,{u∈S(s) : u extends t}), e_n=(s,t), is in D and decides ν, choose one, let Z_{n+1} be its family, S(s,t) its set of nodes, and call e_n good. Otherwise Z_{n+1}=Z_n. There is an ultrafilter U such that for A∈U and n<w the members of Z_n inside A form a big family.
   For A∈U and m let W_n be a finite set of members of Z_n inside A∩(m+n,w) which handles all n-colourings, and Z^A=∪W_n. This is big, and all but finitely many of its members contain a member of Z_n. Put Z*=Z^w, m=0. This gives (i).
   *For A∈U, m<w, s∈T there is a nonempty x⊆A∩(m,w) with (s,s∪x) good.* Let S'={u∈S(s) : u\s⊆A∩(m,w)}. (Z^A,S') is a condition. Some extension d is in D, decides ν and has a stem t≠s. Let e_n=(s,t). The members of the family of d *beyond some number* contain members of Z_n (a member far out can only contain members of Z^A that are far out). Keep only these. So e_n is good, and x=t\s.
   For (ii) a k-colouring has a class A∈U. The union of a member of Z in A∩(m,w) and sets x as above for all s∈T is constant for the colouring. Now use compactness (`Big.finite`). QED
   *One step.* Let F_0,F_1,… list the names in N, D_0,D_1,… the dense open sets in N. We construct in N, step by step, big families Z_i, finite sets T_i of nodes, T_0={o}, and conditions (Z_i,S_i(s)) with stem s∈T_i. At step i apply Lemma A, for each finite sequence a, to ν_a=max_{j≤i}F_j(a), D_0∩…∩D_i and T_i. Take the finite set 𝒵_i^a from (ii) for k=i, beyond all numbers used, and x(s,z)⊆z with
   (s,s∪x) good for s∈T_i, z∈𝒵_i^a. Let Φ(a) be the largest of the values of ν_a decided at these good pairs. Φ∈N, so some n_i>n_{i-1} has Φ(b|n_i)≤h_δ(n_i). Fix a=b|n_i. Put T_{i+1}=T_i∪{s∪x(s,z)}, S_{i+1}(s)=S_i(s) for the old nodes, S_{i+1}(s∪x)=S(s,s∪x) for the new ones, and let Z_{i+1} be the members of Z* beyond all numbers used, including the numbers m(s,s∪x(s,z)) of the good pairs used in this step.
   *Limit.* q=(Z_q,S_q), S_q=∪T_i, Z_q={z∪z' : z∈𝒵_i, z'∈𝒵_j, i<j}. Z_q is big: of k+1 late steps two have members of the same colour. If s<z∪z', then s∈T_{i+1}⊆T_j, so x(s,z')⊆z' gives a node. Let r≤q and i be given. Extend r so that its stem w meets I_j and a later I_l, j≥i, where I_j is the interval of step j. Then t=w∩(I_0∪…∪I_j) is a new node of step j, all nodes of r above w are in S_{j+1}(t), and the members of
   the family of r beyond I_j contain members of Z_{j+1}. So r is compatible with a condition chosen at step j. Hence q is N-generic, and F_m(b|n_j)≤h_δ(n_j) for infinitely many j is forced, for each m. QED

**Rows.** In each case V satisfies diamond, a Souslin tree S of V survives, and the last step for the plain row is harmless: a collapse adds no w1-sequences, and in the plain rows of cells 11 and 12 one tree of a pair with ccc product is forced last, and X is built from the other.
* *Cell 4, power T and plain T* (big families), *cell 11, plain and power T* (partition posets, in the power row promise posets, and wide trees), *cell 12, plain and power T* (partition posets): **N fails.**

*Not finished.* (Partly done in `perfect-normality-2.md`, section 2.) The same method should give the Q T rows of cells 4, 9, 11, 11P, 12, 12P and perhaps 10. The one-step property has to be proved for the coding posets.
* Cells 11, 11P, 12, 12P: a condition is a partial function undefined on almost all of some B_i. An extension which decides F(b|n) can lose points of the set B_δ needed in the limit. In the construction for cell 12P the next point z_{n+1} of B_δ is chosen after a bound h_{n+1}, and the library proves a preservation property for that situation (`PartitionQSet/Preserve.lean`). But it bounds almost all n, and
  the partition posets do not preserve that version (otherwise a partition would survive). I have not proved the version for infinitely many n: an extension may also shrink B_i to a B_i' whose first elements miss points z_j with j>n.
* Cell 9: the poset with large norms has a bounding fusion in N, but the limit must also treat the points x_ξ, ξ≥δ, which are not in N. The bound Φ(s) should be uniform over the finitely many possible restrictions of these points. Not written.
* Cell 4, Q: the posets of cell 9 and the good families. For the latter a version of item 4 for norms is needed.
* Cells 3 and 7, Q: finite supports. One wants the Cohen reals c_δ to stay unbounded over functions computed from a real and Y_δ. With labels a and the posets with narrow sets, the statement "this function is total" depends on the condition and the label together, and the compactness argument for narrow sets then does not apply.
* Cells 1, 5, 2B, 6B, Q: here b>aleph1 and δ cannot escape. One would need the hitting property of section 5 or 11 for countable subsets of Y_γ and the avoiding, Laver-Prikry and measured posets.

## 13. Rows

Rows and cells are those of `notes/forcing/universe-combinations.md`. T means that there is a Souslin tree and S that there is none. "p, pl, Q" are the power, plain and Q rows. A value means that it occurs in a universe with that row; "forced" that it is proved for the whole row; "?" that I know neither value.
None of the values from sections 7-12 is in Lean. In no row have I established both values of one property; "CH, S" would have both values of N on the strength of leads.

| Row | L | N | K |
|---|---|---|---|
| MA(aleph1) | + forced | + forced | + forced |
| t>aleph1, T | - forced | + forced | - forced |
| t>aleph1, S | + (8.2) | + forced | + (8.2) |
| CH, T | - forced | - forced | - forced |
| CH, S | - forced | LEAD: - (Hirschorn's model), LEAD: + (Eisworth) | - forced |
| all other rows T | - forced | next table | - forced |
| 1 pl S | + (9.1) | LEAD + | LEAD + |
| 6 p S, 6 pl S | + (9.2) | - | - |
| 7 pl S | + (8.4) | ? | - forced |
| 3 pl S or 3 Q S (one of them) | + (8.4) | ? | - forced |
| 8 pl S, 8 Q S | - | ? | - forced |
| 9 p S, 9 pl S | + (9.3) | - | - forced |
| 11P p S, 11P pl S | ? | LEAD - | - forced |
| 12 and 12P, all S rows | - | ? | - forced |
| 7 p,Q S; 8 p S; 9 Q S; 11P Q S; 3 p S; 4, 10, 11, all S rows | ? | ? | - forced |
| 1 p S, 1 Q S; 2B, 5 and 6B, all S rows | ? | ? | ? |

| Rows with a Souslin tree | N |
|---|---|
| p, pl of every cell other than cell 2 | - |
| 8 Q | - |
| 1, 2B, 3, 4, 5, 6B, 7, 9, 10, 11, 11P, 12, 12P: Q | ? |

Sources for p, pl: section 11 for 1, 2B, 3, 5-9; section 12 for 4, 11, 12; models 9, 9a, 11, 11a, 13, 13a, B, B1 for 11P, 6B, 10, 12P.
The eight rows not known to occur (cell 2, and the Q rows of cell 6) are left out. If they occur, L and K fail in those with a Souslin tree.

**Which cardinals refute L?** Not s, b, cov(M) or non(N)=aleph1 (sections 8 and 9: cells 7, 6 and 9). cof(N)=aleph1 does. For **non(M)=aleph1** I know neither a proof nor a model of L; where it holds and L is decided, L fails. cov(N)=aleph1 I leave open as well: in cell 7 I did not compute it.

## 14. Rules

LEAN: MA(aleph1) => L, N, K. Souslin tree => not L. Diamond => not N. b=aleph1 => not K. CH => not L.
PROVED HERE: t>aleph1 => N (confirmed). diamond(s^omega) => not K (confirmed). Souslin tree => not K. CH and a Souslin tree => not N.
PUBLISHED (read): diamond(s^omega) => not N. cof(N)=aleph1 => not L (Plebanek, arXiv 2012.01849, Theorem 1.2; the weakening from CH is credited to Kunen and van Mill).
In letters: `C => N`, `Co => L,N,K`, `L => O`, `K => O`, `K => Hu`, `BN => ~L`, `BN, ~O => ~N`.
Not implied: L => N, L => K, L => Hu, L => Co, `C, O => Co`; and L, N, K together do not give MA(aleph1) (section 8). O does not give L (cell 8, or CH and SH). Hu does not give K (cell 6 with SH).

## 15. Log of attempts

Session of 22 December 2026, times UTC. These are first attempts by one worker. **Nothing below is proposed as an open problem**: the recorded time is far below the 30 minutes on each side which the owner requires.

The session ran from 23:36 to 23:46. The times are for the session as a whole, not for the single questions. Attempts made before 23:36 are recorded in sections 9-12 without times.

**L when non(M)=aleph1 and SH (rows 8 p S; 10 S; and whether non(M)=aleph1 refutes L).**
* *For not L.* Run section 10 with a nonmeagre set {n_α : α<w1} in place of the Cohen reals. For each closed set x one needs that the point used at stage δ is Cohen over x and y_δ for all but countably many δ. A nonmeagre set gives this for one α, and diamond(non(M)) gives it for stationarily many δ. At the other stages closed sets keep being split, and the space is not HL.
  For 8 p S one also needs (*) at limits of cofinality w of countable supports. There a generic condition over one countable model must treat uncountably many bad δ, and only those with δ outside the model are at issue.
* *For L.* Add P*_X or P** to the Cohen iteration. The relation {(u,z) : p_z forces u∈C} is closed with nowhere dense sections, but this does not bound its projection. In fact the side conditions H put each ground model point into the closed set of points that the later V_α avoid. So these posets may make the ground reals meagre. For the space of section 10 every
  poset which destroys it must destroy (*). Next: P_X without side conditions, for spaces other than that one.

**L in 5 S and 1 p,Q S.**
* *For L.* Does P*_X keep s=aleph1 when b>aleph1? Let p_ζ force that a_ζ∩x is finite, for the splitting sets a_ζ of the Hechler models. Let X_z be the set of j which some extension of p_z forces into x. A late a_ζ splits X_z for a fixed z. But y_ζ depends on ζ, and the neighbourhood of z on which "j is possible" holds may shrink to z as j grows. Lemma 8.3 gives finite sets L_l not contained in
  a_ζ, and after dominating reals this is no contradiction. The same point stops the proof that P*_X keeps a tower (1 Q S).
* *For not L.* A compact L-space survives sigma-centred posets, so all depends on the Souslin trees used as iterands (section 10, end). Next: a space whose nonmetrizable null closed sets stay ground sets.

**L in 11 and 11P S.** *For not L:* diamond over CH gives an L-space, and wide trees make the old reals meagre, so (*) fails, and cof(N)>aleph1. *For L:* the posets of section 8 add Cohen reals when iterated with finite supports, and with countable supports it is not shown that they are bounding. Not pursued.

**L in 3 S.** By 8.4 it holds in a universe of this cell with SH and 2^{aleph1}=c. It remains to show that the Mathias-Prikry posets keep property 3 of section 8, which gives the plain row, or to add the Q-set posets, which gives the Q row. For the latter P*_X must keep the labelled form of "B is unbounded".

**K in 1 p,Q S; 2B, 5, 6B S.**
* *For K.* P_X is ccc for compact S-spaces and keeps f filling. For s=aleph1 (cell 5) I tried a splitting family that is filling: for uncountable E there is n such that all patterns on [n,2n) occur. A common extension then only shows that x misses [n,2n) for infinitely many n. That is no contradiction. The compactness lemma 8.3 fails for S-spaces: V_α, for late α, may contain earlier points, so compatibility with a
  member of the antichain is not an open condition on the limit points.
* *For not K.* The space of section 7 is destroyed together with its tree. A space from diamond is kept by sigma-centred posets, but a Souslin tree used as an iterand can add an uncountable set with small closure, and for R the obstacle is described in section 11.

**N in the S rows.**
* *For not N.* With the method of section 12 the countable sets are no difficulty for posets which add no reals. What remains is the uncountable sets under R or Souslin trees (section 11).
* *For N.* The posets P_X need a compact space. For the space of section 1 the limits of the right-separated points lie in ∪U_α, so the proof of 8.1 gives nothing, and neither does 9.1.

**K and N in the Lean model of 1 pl S.** See the end of theorem 9.1. For K one must decide more than aleph1 statements about limits along ultrafilters. Next: replace X by a first countable S-space obtained from it, or bound the character.

## 16. Candidates for the working list

1. diamond(s^omega), or diamond(non(M)) and diamond(non(N)): refute N and K, and separate models with equal cardinals.
2. "There is a sub-Ostaszewski space": refutes K, follows from a Souslin tree, is preserved by property K, and is compatible with MA(sigma-centred).
3. cof(N)=aleph1: refutes L.
4. "There is a compact L-space of weight aleph1": is preserved by precaliber aleph1 (zero-dimensional case), and is compatible with SH and large cov(M).
5. MA_{aleph1}(S)[S]: implies L with t=aleph1.
6. Martin's axiom for aleph1 dense sets in the ccc posets of size aleph1 which keep a filling function: implies L, N and K, and is compatible with the failure of MA(aleph1).

*What to formalise first:* theorem S(a) with section 3 (all T rows for K); theorem 8.2, where the model and its axiom are already in Lean; theorem 9.1, where only the topological part is missing; then section 10 for cell 8.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
