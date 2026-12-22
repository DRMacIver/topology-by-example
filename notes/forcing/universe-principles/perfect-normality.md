# Perfect normality in compact and countably compact spaces

* **L**: every perfectly normal compact Hausdorff space is separable.
* **N**: every perfectly normal countably compact space is compact.
* **K**: every hereditarily separable compact Hausdorff space is perfectly normal.

Labels. PROVED HERE: informal proof below, not in Lean. PUBLISHED (read): I read the statement; I say when I also read the proof.
PUBLISHED (not read): known from an abstract or from another paper's report. LEAN: the declaration is named. GUESS.
Sections 1-6 and 8 have had one independent check. **The first source for L with a coherent tree in section 7, and all of sections 9-13, have not been checked by anyone else.**
LEAD: a value which rests on an axiom that is not formalised in the library. A lead does not count as realised.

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
So **C => N** in the notation of `universe-properties.md`. The converse fails (section 7).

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

## 7. L, N and K without MA(aleph1)

* **CH does not refute N.** Eisworth, "CH and first countable, countably compact spaces", Topology Appl. 109 (2001): CH is consistent with a statement implying N.
  PUBLISHED (abstract only). MHD say the same after Theorem 5.2, citing Eisworth and Roitman (read there), and so does Moore (reference in section 9), Remark 5.3 (read).
* **CH + SH + not N is consistent.** MHD Theorem 6.2 with its proof (read): over a model of CH due to Hirschorn no measure algebra adds a Souslin tree, and w1 random reals give diamond(non(N)).
* **MA_{aleph1}(S)[S] implies L.** Here S is a coherent Souslin tree, Martin's axiom holds for aleph1 dense sets in the ccc posets whose product with S is ccc, and one then forces with S. Larson and Tall, "Locally compact perfectly normal spaces"
  (preprint), Lemma 8: such a forcing makes every first countable HL space HS. PUBLISHED (statement read; the proof is credited to Larson and Todorčević, "Katětov's problem", Trans. Amer. Math. Soc. 354 (2002), which I have not read). A compact HL space is
  first countable, so L follows, with no large cardinal. The lemma is for every model of the axiom, and **the axiom and a model of it are in Lean**: `exists_ctm_martinAxiomFor_coherent` in `Forcing/CoherentTree/Models.lean`. Its extension by S is the
  library's model of cell 1, plain S (`exists_ctm_noSouslin_noQSet`). So **L holds in that model**, and what remains to formalise is the lemma.
* **One model of MA_{aleph1}(S)[S] also satisfies N and K, without large cardinals.** Tall, arXiv 1607.04370, Theorem 4.1: there is a model of MA_{aleph1}(S)[S] in which all propositions of a list hold. PUBLISHED (list and statement read). From the list:
  - "Every countably compact, noncompact, first countable space contains a copy of w1" gives N, because perfect normality is hereditary and the limit ordinals are not a G_delta set in w1.
  - Proposition 8.6, "a non-Lindelöf subspace of a countably tight compactum has an uncountable discrete subspace", gives K, because a compact HS space is countably tight and has no such subspace.

  The proof given is "an amalgamation" of four papers. That 8.6 needs no large cardinal is an assertion of Todorčević reported there, so **K is weakly supported**. The model also treats proper posets which are not ccc. So this says nothing
  about N and K in the library's model, where **I do not know them**. To formalise it one needs that iteration, the extension by S, and the two propositions.
* **PFA(S)[S] implies N and K (and L). LEAD.** This is the extension by S of a model in which PFA holds for the proper posets that keep S Souslin.
  - N: Dow and Tall, arXiv 1607.04368, Theorem 2.1 (read, with its proof from their Theorem 1.1).
  - K: Dow, "PFA(S) and countable tightness", p. 2 (read): there are no compact S-spaces, credited to Todorčević.

  This is a better source for K. To count as realised it needs in Lean: the axiom PFA(S) for a coherent S; its model from a supercompact, by a countable-support iteration of proper posets that keep S Souslin (the library has PFA from a
  supercompact, Model 12, but not this version); the extension by S; and proofs of the two topological conclusions there.

So L, N, K together do not imply MA(aleph1), and N does not imply t>aleph1, on the strength of Tall's theorem. L alone does not, by the first of these points. For N the second point also follows from Eisworth's model.

## 8. Rules

LEAN: MA(aleph1) => L, N, K. Souslin tree => not L. Diamond => not N. b=aleph1 => not K.
PROVED HERE: t>aleph1 => N. diamond(s^omega) => not K.
PUBLISHED (read): diamond(s^omega) => not N. cof(N)=aleph1 => not L (Plebanek, arXiv 2012.01849, Theorem 1.2, statement read; the weakening from CH is credited to Kunen and van Mill).
MA_{aleph1}(S)[S] => L (section 7).
Reported, unpublished: Souslin tree => not K (section 12).
In letters: `C => N`, `Co => L,N,K`, `L => O`, `K => Hu`, `BN => ~L`, and as a report `K => O`.
Neither L => O nor K => Hu reverses: CH + SH has O without L, and 6b has Hu without K.

---

# The open rows

Rows and cells are those of `notes/forcing/universe-combinations.md`. T means that there is a Souslin tree and S that there is none. "p, pl, Q" are the power, plain and Q rows.
By the collapse used there, a power row with c=aleph2 gives the plain row by a forcing which adds no w1-sequences. A space on w1, or a compact space of weight aleph1, which refutes L, N or K keeps doing so.

## 9. Random reals over Martin's axiom: L holds, N and K fail

Source: J. Tatch Moore, "Random forcing and (S) and (L)" (preprint of 26 September 2002; Topology Appl. 131 (2003)). PUBLISHED (read).
* Theorem 5.1, credited to Todorčević: over MA(aleph1), after forcing with any measure algebra, a compact space which contains an L-space contains an uncountable free sequence. A compact HL space is first countable, so it has no such sequence.
  Hence **L holds**. I read the statement, not Todorčević's proof ("Random set-mappings and separability of compacta", 1996).
* Theorem 5.2, with proof (read): after forcing with a homogeneous nonseparable measure algebra there is a perfectly normal, countably compact, noncompact topology on w1, and a compact S-space. Hence **N and K fail**.

These are the realising models of **cell 6, power S and plain S**. There s = cov(M) = non(N) = aleph1 < b. So
**L does not imply N or K, and none of s, cov(M), non(N) = aleph1 refutes L.**

The first aleph1 random reals can be taken last, so MHD 6.1 also gives not N and not K in cell 9, power S and plain S (random reals over a restricted axiom), and in cell 11P, power S and plain S, by a different model:
add kappa random reals to Hirschorn's model of CH (section 7). As MHD report it, no measure algebra adds a Souslin tree there. A ground with CH gives cell 11P.
kappa = 2^{aleph1} gives the plain row, and a suitable kappa of cofinality w1 (as for cell 6) the power row.

## 10. A compact L-space from Cohen reals, without a Souslin tree   (PROVED HERE, unchecked)

This decides L in rows with SH where cof(N)>aleph1.

**Theorem L.** Let V be any model, add Cohen reals c_δ (δ<w1), and then force with an FS iteration (of any length) of posets of three kinds: (i) countable posets; (ii) ccc posets which add no reals, such as Souslin trees; (iii) the
posets Q_Y which make Y a relative F_sigma, or its complement a relative G_delta, by finite sets of requirements "[s]⊆U_n" and "x∉U_n (x∈Y)", for sets Y⊆V∩2^w. Then there is a compact L-space at the end.

*The space.* Build an inverse system of compact metrizable zero-dimensional K_δ with probability measures μ_δ, δ<w1. K_0=2^w with the usual measure. At limits take inverse limits. Given K_δ, consider the countable poset C(K_δ) of
pairs p=(C,F): C⊆K_δ is clopen, and F is a finite set of promises (V,η) with V clopen, η rational and μ_δ(C∩V)>η. Stronger conditions have smaller C and more promises. We start from the promise (K_δ,1/2). Let c_δ
define a generic sequence of conditions, let N_δ be the intersection of its clopen sets, and put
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
Code x together with a sequence of clopen x^q⊇x with μ(x^q\x)<q. For U clopen in K_δ let D_U be the set of conditions (C,F) such that C∩U∩x_δ=∅, or some (V,η)∈F and rational q have μ_δ(V∩U∩x^q)-q>μ_δ(V)-η, where x^q also denotes the
preimage. D_U is enumerable in x⊕y_δ. It is dense. If C∩U∩x_δ is null, remove from C a clopen set of small measure which covers it. If it is positive and θ<1 is small, take V clopen with
C∩U∩x_δ⊆V⊆C∩U and μ(V∩x_δ)>(1-θ)μ(V), and add the promise (V,η) with θμ(V)<η<μ(V). By (*) the generic sequence meets D_U for all U, for all but countably many δ. In the second case
μ(N_δ∩V)≥η and μ(V\(U∩x_δ))<η, so N_δ∩U∩x_δ has positive measure. In particular, if x is null then x_δ∩N_δ=∅ for all but countably many δ.

*K is HL.* Let F⊆K be closed and F_δ its image in K_δ. The numbers μ_δ(F_δ) do not increase, so they are constant from some ε0 on. Let x=F_{ε0}, and take ε1≥ε0 above the exceptions for x. Let S be the support of μ on x_{ε1}: the points all of whose
neighbourhoods meet x_{ε1} in positive measure. The preimages S_δ of S are self-supporting for δ≥ε1, by induction: if U∩N_δ∩S_δ≠∅, then U∩N_δ∩x_δ has positive measure, and x_δ\S_δ is null. So the preimage P of S in K is contained in F: otherwise a clopen
set b from some stage δ≥ε1 meets P and misses F, so μ(b∩S_δ)>0 and μ(F_δ)<μ(x_δ), a contradiction. Next, x_{ε1}\S is a countable union of closed null sets, and each of them has preimages that miss N_δ from some stage on. Let ε be above all these stages. If z∈K has
its image at stage ε in F_ε, then either z∈P⊆F, or z is the only point of K with that image, and z∈F. So F is the preimage of the closed subset F_ε of the metrizable space K_ε, and is a G_delta. QED

**Rows.** *Cell 8, plain S*: over GCH add the c_δ and then iterate Cohen forcing and all Souslin trees for w2 steps. The argument in `universe-combinations.md` gives the row, and L fails. *Cell 8, Q S*: over GCH add the c_δ, and then iterate
Cohen forcing, all Q_Y for Y⊆X=V∩2^w, and all Souslin trees. X is a Q-set, there are no Souslin trees, cov(M)=c=aleph2, and by (*) the c_δ are not meagre, so non(M)=aleph1. **L fails.** (The model proved in Lean uses more posets, and I have not
checked it.) So SH, b=non(M)=aleph1 and cov(M)>aleph1 are consistent with not L, and not L does not imply cof(N)=aleph1.

**More rows from cof(N)=aleph1.** An iteration with the Sacks property over CH has cof(N)=aleph1, since old slaloms capture all new functions. The models of cells 12 and 12P with SH use partition posets, the coding posets and Sacks forcing, which have this
property, with R or Souslin trees, which add no reals. So **L fails in all six S rows of cells 12 and 12P**, and under CH + SH.

*What is not decided.* A Souslin tree may add an uncountable right-separated sequence to a compact L-space. In Theorem L this is excluded because (*) speaks only about reals. (*) says that the c_δ form a Luzin set, so it fails once non(M)>aleph1.
Without it I can still show the following. *If B is a Boolean algebra whose Stone space is HL and not HS, this remains true after any forcing with precaliber aleph1.* (A right-separated sequence is one with b_α∉ideal{b_β : β<α}. Take uncountably
many centred conditions which decide members. Points witnessing "not HS" stay ultrafilters.) So sigma-centred posets are harmless, and the trees are the difficulty in cells 1, 3, 5 and 7.
For the CS iterations with R, limits of cofinality w are the difficulty: the fusion must treat uncountably many δ at once.

## 11. Preservation of guessed spaces by Mathias forcing   (PROVED HERE, unchecked)

This covers models with s>aleph1, where diamond(s^omega) is false.

*The space.* Assume diamond. Build X on w1 as in section 6. At a limit δ of limits let W_l be an increasing sequence of compact open sets exhausting X_δ, and L_δ^i=∪{K_n : n∈a_i}, so the points δ+i have neighbourhoods
{δ+i}∪L_δ^i\W_l. Say that δ *hits* a countable model N with N∩w1=δ if every E⊆w1 in N which is contained in no compact subset of X (*unbounded*) meets L_δ^i\W_l for all i and l. For E∈N∩V this concerns the sets E∩δ, which are
countably many sets contained in no W_l, by elementarity. Given an elementary chain N_δ (δ<w1) of countable models, all subsets of w1 in its union can be coded by one subset of w1. So diamond lets us choose the a_i such that, for every such chain,
stationarily many δ hit N_δ.

**Lemma.** Let P be a CS iteration of Mathias forcing. If δ hits N, P∈N and p∈P∩N, then some N-generic q≤p forces that δ hits N[G].
Then in V[G] every closed unbounded E contains all δ+i for some δ, so it is co-countable. An infinite closed discrete set would be unbounded, so X is countably compact, and as in Theorem G it is perfectly normal, not compact, and refutes K.

*One step.* We work over an intermediate model in which X is countably compact by the lemma for the earlier stages. As X is first countable it is sequentially compact. Mathias forcing is P(w)/fin followed by M(U), for the generic Ramsey ultrafilter U.
* P(w)/fin is countably closed. Build a decreasing sequence of conditions in N. For E∈N forced unbounded, the set of z which some extension forces into E is unbounded and in N, so it meets L_δ^i\W_l. Do this for all (E,i,l), and take a lower bound. So δ hits N[U].
* M(U) is ccc, so every condition is N[U]-generic. Let E∈N[U] name an unbounded set, and let W be compact open in X. Let e name an element of E\W. Call z *favoured* at a finite set s if no (s,B) forces e≠z. Define a rank on finite sets: rank 0 if some z is
  favoured, and otherwise rank at most ρ if U-almost all s∪{k} have smaller rank. All s have a rank. Otherwise, as U is Ramsey, there is B∈U such that no s∪t with t⊆B finite has a rank. But some extension of (s,B) decides e, and then the value is favoured. Define v(s)∈X as a favoured
  point at rank 0, and otherwise as the limit along U of v(s∪{k}). The limit exists: as U is generic and X is sequentially compact, some A∈U makes the sequence converge. By induction v(s)∉W, and for every open O∋v(s)
  *every* condition (s,B) has an extension forcing e∈O. The set of the points v(s) for all W is in N[U] and unbounded, so for some W we have v(s)∈L_δ^i\W_l, which is open. So every condition with stem s has an extension forcing that E meets L_δ^i\W_l.

*Limits.* In V[G_n] the set of z forced into E by extensions of the current condition is unbounded and in N[G_n]. Choose z in L_δ^i\W_l from it, and continue with a condition in N[G_n] that forces z∈E. QED

So **N and K fail in cell 2B, power T and plain T** (the Mathias models over L and over model 5a, which satisfy diamond).

*The poset R.* The rows S of cells 1, 2B, 4, 5, 6B, 10 and others use the poset R, which destroys all Souslin trees. I tried to prove the lemma for R. The generic sequence for R must avoid given branches b of length δ through trees in N. For a finite set s of nodes let Z_s be the set of z forced into E by a
condition avoiding s. If Z_{b|γ} is unbounded for some γ<δ, it is in N, and δ hits it. But I cannot exclude that every Z_{b|γ} is countable while their union over γ<δ is unbounded in X_δ. For example, let E be the set of α such that the generic antichain has nodes below level α above every node of level less than α.
A condition avoiding a node s puts into E no α above the level of s. The union depends on b and is not in N, so diamond does not guess it. The same difficulty arises for a Souslin tree of the ground used as an iterand. So these rows remain undecided.

**Consequences of Theorem G for rows T.** Let P be any FS iteration of size aleph2 with property K over L[Add(w1,aleph3)]. The paragraph "Coordinates" applies, so N and K fail. This covers the power rows with a Souslin tree in cells
1 (7b), 3 (Fischer-Steprāns, with sigma-centred steps), 5 (Hechler), 6 (9e), 7 (A1), 8 and 9, and by the collapse the plain rows T of the same cells.
For *cell 8, Q T* the ground of the iteration has c=2^{aleph1}, and we argue differently, with the model of section 10 without the trees. Build X from the Cohen reals c_δ as in section 6, with a_i={k : c_δ(k)=i}. For E⊆w1 in V[c_ξ : ξ<w1] uncountable there is a club of δ with E∩δ∈V[c_ξ : ξ<δ] and not contained in a compact
subset of X_δ, so X is sub-Ostaszewski there, and stays so by section 3. By (*) of section 10, with y_δ a code of X_δ, a countable set with no accumulation point in any X_δ would have infinitely many members in L_δ^i for all large δ. So X is countably compact at the end, and
**N fails**.
In the *Q T rows of cells 1 and 5* the posets are sigma-centred with finite supports, so **K fails** by section 4. In the *T row with t>aleph1* K fails in 6b and 7a.

## 12. Does a Souslin tree give a compact S-space?

I have no proof. Two papers report one by Dahroug, a student of W. Weiss in Toronto, which was never typed:
* Dow, "PFA(S) and countable tightness", p. 2 (read): Rudin built an S-space from a Souslin tree and Dahroug made it compact.
* Rinot and Shalev, arXiv 2104.09150, introduction (read): from a Souslin tree Dahroug constructed a first countable, locally compact, non-Lindelöf *O-space*, that is, an uncountable regular space whose uncountable open sets are co-countable; under CH it can be made countably compact and normal.

An O-space is HS. So the one-point compactification of this space is HS and not HL, and the reported result does give **Souslin tree => not K**. Rinot and Shalev prove (Theorem C, statement read) only that a Souslin tree gives a
normal, non-Lindelöf O-space. They do not claim that it is locally compact, so it cannot be used for K as it stands.

*What stops the obvious construction.* Let S be a Souslin tree and X have the points (b,i), with b∈S of limit level and i<w. Let X_b be the set of (b|γ,j) with γ limit and below the level of b. Give (b,i) the neighbourhoods {(b,i)}∪(g_b^{-1}(i)\C), where g_b:X_b→w is continuous and C⊆X_b compact. This is locally compact.
If Y is uncountable, then for some s and a club of levels every b≥s of such a level has Y∩X_b not contained in a compact set, by the Souslin property. But one needs more: g_b^{-1}(i)∩Y must be unbounded in X_b for all i and most b.
The functions g_b are chosen for all b at a level, before Y is known. With diamond we can guess Y. A Souslin tree alone guesses only through its antichains, so one would want to read g_b from the branch b in such a way that every uncountable Y gives dense open sets of nodes
deciding "g_b=i at a point of Y beyond C". I found no such rule that also keeps g_b continuous for the topology being defined. This is a gap in my argument, not evidence against the report.

## 13. Rows

Values: "-" or "+" means that this value occurs in a universe with that row. "forced" means that it is proved for the whole row. "?" means that I know neither value. [r] marks a value which rests on the report in section 12.
"Occurs" refers to the proofs and publications cited here. None of the values obtained in sections 9-13 is in Lean.
In no single row have I established both values of any of the three properties. Where a value is given without "forced", I do not know whether the other also occurs.

| Row | L | N | K |
|---|---|---|---|
| MA(aleph1) | + forced | + forced | + forced |
| t>aleph1, T | - forced | + forced | - (6b, 7a) |
| t>aleph1, S | ? | + forced | ? |
| CH, T | - forced | - (1, 5a) | - forced |
| CH, S | - forced | - (section 7) | - forced |
| all other rows T | - forced | next table | next table |
| 1 pl S | + (in the library's model) | + (another model, published) | + (another model, weakly supported; LEAD from PFA(S)[S]) |
| 6 p S, 6 pl S | + | - | - |
| 8 pl S, 8 Q S | - | ? | - forced |
| 12 and 12P, all S rows | - | ? | - forced |
| 9 p S, 9 pl S, 11P p S, 11P pl S | ? | - | - forced |
| 8 p S; 9 Q S; 11P Q S; 3, 4, 7, 10 and 11, all S rows | ? | ? | - forced |
| 1 p S, 1 Q S; 2B, 5 and 6B, all S rows | ? | ? | ? |

Eisworth's model has CH and N. It lies in "CH, S" or in "CH, T", and I do not know in which, so both values of N occur in one of these two rows.

| Rows with a Souslin tree | N | K |
|---|---|---|
| 1, 5: p, pl | - | - |
| 1, 5: Q | ? | - |
| 2B: p, pl | - | - |
| 2B: Q | ? | ? (- [r]) |
| 6, 6B: p, pl | - | - |
| 6B: Q | ? | ? (- [r]) |
| 3, 7, 8, 9, 10, 11P, 12P: p, pl | - | - forced |
| 8: Q | - | - forced |
| 4, 11, 12: p, pl, Q; 3, 7, 9, 10, 11P, 12P: Q | ? | - forced |

The eight rows not known to occur (cell 2, and the Q rows of cell 6) are left out. If they occur, L fails in those with a Souslin tree.
For 10 and 12P the models are 13, 13a, B, B1, and for 11P they are 9 and 9a.

**Do b, cov(M), cov(N), non(M) = aleph1 refute L?** cov(M)=aleph1 does not (section 9), and neither do s or non(N). For b, cov(N) and non(M) I know neither a proof nor a model of L with SH. If the null ideal of 2^{w1} has covering number aleph1, there is a nonseparable first
countable Corson compactum supporting a measure (Kunen and van Mill, as reported in arXiv 1511.04979, Theorem 1.3, read there), but that theorem does not say that it is HL. Where non(M)=aleph1 and L is decided under SH, L fails.

## 14. Comparison with cell 2

For cell 2 no iteration is known even as a candidate: one needs dominating and unsplit reals without Cohen reals, while an uncountable strong measure zero set survives. The notes record several lines of attack which fail. The open items here differ in kind, because the rows are realised and the question is about one space.
The comparisons below are my judgement.

| Open item | What is missing | Compared with cell 2 |
|---|---|---|
| N in the S rows built with R; K in 1, 2B, 5, 6B with SH | the lemma of section 11 for R or for Souslin trees as iterands | one preservation lemma, with a known difficulty for the ground-model space. **Easier.** Another space, or R built together with X, may work |
| N in the T rows of cells 4, 11, 12 and most Q rows | the lemma of section 11 for the posets with big families, wide trees, partition posets and coding posets | **Easier**, and probably routine for some of them (GUESS) |
| L in 8 p S, 9, 10 with SH | (*) or a measure version of it at limits of countable supports; for 9, whether Todorčević's theorem survives when only the posets keeping b=aleph1 are allowed | **Easier** or comparable |
| L in the remaining S rows | a compact L-space which Souslin trees or R do not destroy when non(M)>aleph1, or a proof of L | comparable: no candidate construction |
| L and K for t>aleph1 with SH | whether posets destroying a given compact L- or S-space can keep the filling function of the mixed iteration; or an iteration protecting the space, in which every Souslin tree can still be destroyed | comparable |
| b, cov(N) or non(M)=aleph1 => not L | a construction below cof(N)=aleph1, or a model | comparable |
| N and K in the library's model of cell 1, plain S | whether the ccc version of the axiom suffices | **Easier** or comparable |
| Souslin tree => not K | a written proof (section 12) | not open according to two papers, but unproved here |

So by the rule of the brief only the items called comparable can be left as open problems. The easier ones are unfinished work. I looked for sources on compact L-spaces, S-spaces and Souslin trees by web search and in the papers cited above. I do not claim that any
of these questions is open in the literature, or that Theorem L or section 11 is new.

## 15. Candidates for the working list

1. diamond(s^omega), or diamond(non(M)) and diamond(non(N)): refute N and K, and separate models with equal cardinals.
2. "There is a sub-Ostaszewski space": refutes K, is preserved by property K, and is compatible with MA(sigma-centred).
3. cof(N)=aleph1: refutes L.
4. "There is a compact L-space of weight aleph1": refutes L, is preserved by precaliber aleph1 (zero-dimensional case, section 10), and is compatible with SH and large cov(M).
5. MA_{aleph1}(S)[S]: implies L with t=aleph1. I do not know whether it implies N or K. PFA(S)[S] implies all three, but is only a LEAD.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
