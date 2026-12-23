# Parcel menger-alpha, third note: MA* in further iterations, and what follows for Mp

Continuation of menger-alpha.md ("MA 2.7") and menger-alpha-2.md ("MA2 1d"). Labels as in BRIEF.md; everything marked PROVED HERE has had one reader (me) only.
MA* is `MillerApproximation`: for all F with |F(a)| <= aleph1 there is d such that for each real x there is a = (a_n) such that for all b in F(a) some n has b(n) < d(n) and
x, a_n agree below b(n). LEAN: MR, MG, MA* => Mp (`menger_product_of_miller`).

**Results.** MA*, and so Mp, holds in Miller/R (cell 10, power S and plain S), in all four big-family rows (cell 4, power and plain, T and S), and in cell 10 Q T and Q S (for a suitable bookkeeping). Not settled: Mp in cell 9 Q T, Q S and cell 4 Q T, Q S.
The eight other rows without a value of Mp are those without any known model (section 4).

## 1. Two general theorems

### 1.1 Miller forcing followed by any tail with the Laver property

**Theorem A.** PROVED HERE. *Let V satisfy CH, P_omega2 a countable-support iteration of proper posets to which the reflection lemma (MA 2.11) applies. Suppose that for each alpha in some club, if
cf(alpha) = omega1 then iterand alpha is Miller forcing and the tail P_(alpha+1, omega2) has the Laver property over V_(alpha+1). Then MA\* holds in V_omega2.*

*Proof.* Given F, reflection gives such an alpha with F(a) inside V_alpha for all a in V_alpha. Write W = V_alpha, m for the Miller real (strictly increasing), W[m] = V_(alpha+1).
Indices are pairs (s, i), s a finite increasing sequence, i < omega. Put d(s, i) = m(|s|) if s is an initial segment of m, and 0 otherwise.
Let x be a real of V_omega2. In W[m] the function n -> x|m(n) has its values in the finite sets 2^(m(n)), so by the Laver property there is S in W[m] with S(n) inside 2^(m(n)), |S(n)| <= 2^n
and x|m(n) in S(n) for all n. (This step is where the tail is used, and the only one.) S has a name in W for Miller forcing alone. Below any condition T in W build by fusion T' <= T such that for each
splitting node s of T' and each successor s^k in T', the part of T' above s^k decides S(|s|), say as w(s,k), a subset of 2^k with at most 2^|s| elements: above s^k one may pass to an arbitrary Miller tree, and S(|s|) has
finitely many possible values once m(|s|) = k. Now thin the successors of s: by compactness there is an infinite set of k along which w(s,k) converges to a set U_s of at most 2^|s| reals,
that is, for each j we have w(s,k)|j = U_s|j for all but finitely many of the k kept. All this is in W. By density such a T' is in the generic filter.
Let a(s, i) for i < 2^|s| enumerate U_s (repeat if necessary; arbitrary for other pairs). Then a is in W. Let b in F(a), so b in W. Below any T'' <= T' let s be the stem, B = max of b(s,i) over i < 2^|s|, and choose a
successor k > B of s in T'' so large that w(s,k)|B = U_s|B. The part above s^k forces m(|s|) = k and x|k in w(s,k), so x|B = a(s,i)|B for some i < 2^|s|; and b(s,i) <= B < k = d(s,i). So
the generic filter contains such a condition, and n = (s,i) is as required. d does not depend on x. QED

*Corollary (cell 10, power S and plain S).* Miller forcing alternated with R. R is totally proper; Miller forcing and R have the Laver property and countable support preserves it: LEAN, `hasLaverProperty_miller`, `hasLaverProperty_of_totallyProper`,
`laver_iteration` (ProperPreservation, between any two stages; used for instance by `AllLaver.localizes`). Miller stages are cofinal and contain the limit ordinals. So MA\* holds; MR and MG hold (MA 2.11);
hence **Mp is true in Miller/R**, and in the plain row by MA 2.14 (b').
*Remarks.* (i) This replaces the "bounded width" analysis of MA2 1c, which was unnecessarily complicated: the width comes from the Laver property of the tail over V_(alpha+1), applied to the function read from the Miller real.
(ii) The proof needs no fusion structure of the tail. For Lean, every ingredient about the tail exists; what is left is a fusion for Miller forcing alone (`Miller/Predict.lean` is the last paragraph).

### 1.2 Big-family forcing does not have the Laver property

PROVED HERE. Let phi be a function with phi(n) -> infinity, I_n consecutive finite intervals with |I_n|/phi(n) -> infinity, Z = {z inside some I_n : |z| >= phi(n)} (big: a colouring with k colours has a class of size >= |I_n|/k in I_n),
S = the finite sets which meet each I_n in at most one point. (Z, S) is a condition, all steps being single points. Let x(n) be the point of the generic set in I_n, or infinity. If (Z', S') <= (Z, S) has stem o, let X be the set of points a
with o u {a} in S' beyond o. Each z' in Z' above o meets X; colouring X against its complement, some z' in Z' beyond any bound lies inside X, and it contains a member of Z, so |X cap I_n| >= phi(n) for infinitely many n. So no
condition below (Z, S) forces x(n) into a set of fewer than phi(n) elements for all n. Hence Theorem A does not apply to cell 4 and another preservation property is needed.

### 1.3 Good systems

Let W be a model of ZFC (an intermediate model). A *system* is a sequence R = (R_k), k < omega, of closed subsets of 2^omega, increasing with k; x is *k-good* if x is in R_k. (Closedness is all that is used about R_k.) Let N' be a countable set of the form
N[G], N an elementary submodel. We say **R is good for N'** if for each sequence (Y_l), l < omega, of finite sets of reals which lies in N' there are infinitely many l such that every y in Y_l is l-good.
(In particular each real of N' is k-good for some k.)

Let Q in N' be a poset. An *interpretation* of a name x in N' for a real below p is (x\*, (p_l)) in N' with p_l decreasing, p_0 = p, p_l forcing x|l = x\*|l. **Q preserves good systems** if: whenever R is good for N', p in Q cap N', x_0, ..., x_(r-1) in N' are
names for reals with interpretations x\*_i along one sequence (p_l) below p, and x\*_i is k_i-good, there is an (N', Q)-generic q <= p which forces that R is good for N'[H] and that x_i is k_i-good for each i < r.

**Lemma 1.** PROVED HERE. *Totally proper posets preserve good systems* (R, Souslin trees, and all posets which are sigma-closed).
Proof. For each l choose in N' an extension p'_l of p_l deciding all x_i completely, as z^i_l (no reals are added). Then z^i_l|l = x\*_i|l. The sequence of the sets {z^i_l : i < r} is in N', so for some l >= max k_i all z^i_l are l-good, and then
k_i-good by (M) below. Let q <= p'_l be totally generic for N'. By genericity every real of N'[H] is in N', so R stays good (a sequence of finite sets of reals is coded by a real).

(M) *We use only systems of the form R_k = {x : x|e(j) in C_j for all j in E with e(j) > k}*, where E is a subset of omega, e : E -> omega and C_j a set of strings of length e(j). For these: if z is l-good, x\* is k-good, k <= l and z|l = x\*|l, then z is k-good.
(For k < e(j) <= l use x\*, for e(j) > l use z.) (M) is a property of the system and is used in all the lemmas.

**Lemma 2.** PROVED HERE. *Big-family forcing preserves good systems.* Conditions are p = (Z, S) with stem o: Z a big family of finite sets, S a set of nodes, and each z in Z above a node s contains a nonempty x with s u x in S. We write p^s for the part of p above
the node s (stem s). An extension of p^s is *pure* if its stem is s. Facts used: (a) if p^s and finitely many colours are given, some pure extension decides the colour (LEAN `FilterMiller.exists_pure` for two alternatives); so for a name x of a real there is a decreasing sequence of pure
extensions deciding x|l, l < omega, which gives the *pure interpretation* x\*_s; (a') by `exists_diagonal` (LEAN, FilterMiller/Windows.lean) the decreasing sequence in (a) has a pure lower bound r such that for each l the parts r^t, for all nodes t far enough above s, decide x|l as x\*_s|l. Call x\*_s **stable** for r. It stays the
interpretation of x for every further pure extension of r, and removing finitely many blocks above s from r gives a pure extension which decides x|l. *All interpretations below are made stable when they are introduced*, by a pure extension above the node; (b) for open dense D, p^s has a pure extension in which p^t is in D for every node t other than s (LEAN `exists_skeleton`); (c) if Z is big, then for each k and u some finite interval [u, v) contains finitely many members of Z such that
each colouring with k colours is constant on one of them (LEAN `Big.exists_window`), and a family containing such windows for arbitrarily large k, u is big (`big_of_windows`).
A pure extension above one node may be made for finitely many nodes s in turn: each time only Z shrinks and nodes above s are removed, and the other nodes keep their property, since the new Z refines the old one.
*Construction.* First, for each l, take the stem o_l of p_l and the pure interpretations u^i_l of the x_i under p_l; choose p_l first such that this makes sense, all in N'. u^i_l|l = x\*_i|l. By goodness there is l >= max k_i with all u^i_l l-good, so k_i-good by (M). Replace p by p_l.
Now build a decreasing sequence p^(0), p^(1), ... in N' and finite sets of nodes T_0 = {o}, T_1, ..., blocks B_1 < B_2 < ..., and for s in T_j a finite list L_s of names of reals (with numbers k) whose pure interpretations under (p^(j))^s are k-good. Step j -> j+1: for each l take in N' a pure extension p^[l] of p^(j) (at all s in T_j) such that
 (1) for s in T_j and names x in L_s, (p^[l])^s decides x|l, as x\*_s|l (possible since x\*_s is stable: remove finitely many blocks);
 (2) for each s in T_j and each node t of p^[l] above s, t not s, (p^[l])^t lies in the first j open dense sets of an enumeration of those of N', and decides |Y^(j)_l|, the size of the l-th term of the j-th member of an enumeration of all names in N' of sequences of finite sets of reals (each name listed infinitely often);
 (3) the family of p^[l] contains a window B_l beyond l and beyond B_j for colourings with l colours.
There are finitely many nodes t = s u x of p^[l] with s in T_j and x a nonempty subset of B_l (all of them are taken, also those reached from s by several steps inside B_l). For each such t take the pure interpretations y\*_t under (p^[l])^t of all names y in L_s and of the members of Y^(j)_l. For y in L_s we have y\*_t|l = y\*_s|l by (1). Let Y_l be the finite set of all these reals. The sequence (Y_l) is in N',
so there are infinitely many l with Y_l consisting of l-good reals; take one with l > j. Let p^(j+1) = p^[l], B_(j+1) = B_l, T_(j+1) = T_j together with these nodes t, L_t = L_s with the members of Y^(j)_l added with the number l. By (M) each y in L_s, with number k <= l, has k-good y\*_t. Interpretations at the old nodes s do not change.
The construction is in W, each p^(j) in N'. Let q consist of the nodes in the union of the T_j and the members z of the family of p^(j) lying inside B_j, j >= 1. If such a z lies above a node t in T_j (old or new), it contains a nonempty x with t u x a node of p^(j), and t u x is in T_j, since all nodes inside B_j were taken; nodes of T_i, i > j, which are not in T_j do not lie below z. With (c), q is a condition with stem o, and q <= p.
If m is generic through q, then m cap (o u B_1 u ... u B_j) is a node of T_j for each j: a node t on m beyond B_j is s u x with x inside one block and s a node of an earlier T_i; induct.
*Verification.* A generic set through q passes infinitely many nodes t_0 < t_1 < ..., t_i new in T_(j_i), and j_i tends to infinity. So by (2) q is (N', Q)-generic. For a name y in L_(t_i), y|l = y\*_(t_i')|l for larger and larger l (by (1) at the times when t_i' is current), where all y\*_(t_i') are k-good; R_k is closed, so y is k-good.
In particular this holds for the x_i. *Bookkeeping:* so that each sequence is treated infinitely often on every branch, Y^(j) in the above depends on s: for s in T_j it is the r-th name of the enumeration, where r is the number of blocks met by s; Y_l is the union over the finitely many s. If t_i is new in T_(j+1), with number l, then the members of the l-th term of the sequence
treated there are in L_(t_i) with the number l, so they are l-good. So R is good for N'[H]. QED

**Lemma 3.** PROVED HERE. *Miller forcing preserves good systems.* The same proof, with splitting nodes for nodes. Here a pure extension above s keeps infinitely many successors s^k and may take an arbitrary subtree above each, so stable interpretations are immediate: let the part above s^k decide x|k, and thin the
successors so that the decided strings converge. At step j one node s of T_j is chosen by bookkeeping (each node infinitely often) and gets one new successor k > l beyond the thresholds for (1); the new node t is the next splitting node above s^k after the extension needed for (2). The condition q has the splitting nodes
in the union of the T_j. In Lemma 5 the step J(j) is the one at which the next node of m after s_j was added; so m(|s_j|) > l_J(j).

**Lemma 4.** PROVED HERE. *Countable-support iterations of proper posets which preserve good systems (over every intermediate model) preserve good systems.* More exactly: for beta <= gamma in N, if R is good for N[G_beta], p in N[G_beta] a condition of P_[beta,gamma), x_i, x\*_i, k_i as above, there is an N[G_beta]-generic q <= p
(with domain inside N, and with prescribed restriction in the usual sense) forcing the same conclusions.
Proof by induction on gamma. *Successor step gamma = delta + 1.* Given the interpretations x\*_i along (p_l). In V_delta put x^+_i: if all p_l|delta are in G_delta, then x^+_i = x\*_i with the sequence p_l(delta); otherwise let l be the last index with p_l|delta in G_delta and continue from p_l(delta) with any interpretation of x_i as a Q_delta-name. So x^+_i is a P_[beta,delta)-name of a real,
with an interpretation sequence from p_l(delta), and p_l|delta forces x^+_i|l = x\*_i|l. By the induction hypothesis some generic q_delta forces x^+_i to be k_i-good and R good for N[G_delta]; then use the one-step property for Q_delta.
*Limit step.* Let gamma_n be increasing and cofinal in sup(N cap gamma), gamma_0 = beta, gamma_n in N. Enumerate the open dense sets D_n of N, and names of sequences (Y^n_l) of finite sets of reals (each infinitely often). We construct q_n in P_[beta,gamma_n), q_(n+1)|gamma_n = q_n, and P_gamma_n-names p^n for elements of N[G_gamma_n] cap P_gamma with p^n|gamma_n in G,
p^(n+1) <= p^n, and a finite list L_n of names of reals of V_gamma, with numbers, such that q_n forces: R is good for N[G_gamma_n], and each x in L_n has an interpretation x\*^n in N[G_gamma_n] below the tail of p^n which is good for its number. L_0 = {x_i}.
Given stage n, work in V_gamma_n. First extend the tail of p^n into D_n and so that it decides x|n = x\*^n|n: for each l there is p^(n,l) <= p^n on the interpretation sequence, forcing x|l = x\*^n|l for x in L_n, then an extension in D_n which also decides |Y^n_l|, and then interpretations x'_l of the x in L_n and of the members of Y^n_l below it. x'_l|l = x\*^n|l.
The finite sets of all these reals form a sequence in N[G_gamma_n], so for some l > n and all numbers used so far they are all l-good. Take this l; by (M) the x'_l keep their numbers; add the members of Y^n_l to the list with the number l. Then pass from gamma_n to gamma_(n+1) by the induction hypothesis for P_[gamma_n,gamma_(n+1)) as in the successor step, with x^+ the
interpretation in V_gamma_(n+1). q = the union of the q_n. It is N[G_beta]-generic as usual, and each x of a list is the limit of the x\*^n, which are good for its number; as R_k is closed, x is good. So the x_i keep their numbers and R is good for N[G_gamma]. QED

**Lemma 5 (the first coordinate).** PROVED HERE. *Let W be a model of ZFC, Q big-family forcing or Miller forcing in W, N countable elementary in W, p in Q cap N. There are q <= p, (N,Q)-generic, numbers l_1 < l_2 < ..., finite sets U_j of reals (j < omega) and finite sets T_j of nodes, all in W, and blocks B_j with min B_j > l_j as in Lemma 2, such that the following holds for the generic m through q.
For j let s_j = m cap (o u B_1 u ... u B_j), a node of T_j, let J(j) be the next index J > j with m cap B_J not empty, and e(j) = l_(J(j)). Then the system R_k = {x : x|e(j) in U_j|e(j) for all j with e(j) > k} is good for N[H].*
Proof. The construction of Lemma 2 without any choice of l by goodness (take l = l_(j+1) > l_j arbitrary). Let U_j be the finite set of all pure interpretations y\*_s, s in T_j, y in L_s (made at the end of step j; they do not change later). If y is in L_t for a node t = s_i on m, then for all j >= i y is in L_(s_j) and y|e(j) = y\*_(s_j)|e(j), by (1), since the next step
of m from s_j is in B_J(j) and so was chosen inside p^[l], l = e(j). The members of Y_l treated at a node t new in T_(J), l = l_J, are in L_t, hence x|e(j) is in U_j|e(j) for all j >= J; and e(j) > l_J implies j >= J. So they are l_J-good. Each sequence is treated infinitely often on m. QED

**Theorem B.** PROVED HERE. *Let V satisfy CH and let P_omega2 be a countable-support iteration of proper posets preserving good systems, to which the reflection lemma applies, such that at each alpha of cofinality omega1 in a club the iterand is Miller forcing or big-family forcing. Then MA\* holds in V_omega2.*
Proof. Given F choose alpha as in Theorem A, W = V_alpha, m the generic set (or real) at alpha. For big-family forcing take as indices pairs (t, i), t a finite subset of omega, and d(t,i) = min(m minus t) if t is an initial segment of m (t = m cap k for some k) and d(t,i) = 0 otherwise; for Miller forcing as in Theorem A. d is defined from m alone. Let x be a real of V_omega2, with a name; let p in G
force that x is a counterexample. In W, where the rest of the forcing is again such an iteration, choose N containing the names, take q_0, U_j, T_j, e from Lemma 5, below p(alpha), and then by Lemma 4 for P_(alpha+1, omega2) a condition q <= p generic for N[G_(alpha+1)] which forces R good for N[G_omega2]; so x is k-good for some k. Use triples (t, j, i) as indices, with d(t,j,i) = d(t,i) (still defined from m alone), and let a(t,j,i), i < |U_j|, enumerate U_j (repeat for larger i).
Then a is in W. Let b in F(a), so b in W, and b'(j) = max of b(t,j,i) over t in T_j and i < |U_j|, a function in W. By density there are infinitely many j with e(j) > b'(j): for a condition below q_0 with stem s in T_j take a step into a block B_J with l_J > b'(j), k; then s_j = s, e(j) = l_J. Take such a j with e(j) > k. Then x|e(j) = u|e(j) for some u = a(s_j, j, i) in U_j, and
b(s_j,j,i) <= b'(j) < e(j) = l_J < min B_J <= min(m minus s_j) = d(s_j, j, i). For Miller forcing the last three terms are l_J < m(|s_j|) = d(s_j, j, i). QED

*Corollary (cell 4).* The iteration of big-family forcing (`realised_filterMiller_power`) and its alternation with R (`realised_filterMiller_noTree_power`): CH in the ground, properness, aleph2-c.c. and CH at intermediate stages are LEAN (`iterPoset_isProper`, `iterPoset_hasAleph2CC`, `isPicIn_fmPoset`, `supplies_isPicIn`). R is totally proper (Lemma 1). So **MA\* holds**. With MR (LEAN) and MG (MA 2.11 [2R])
**Mp is true in cell 4, power T and power S**; in the plain rows by MA 2.14 (b').

**Limits of the method.** Random forcing and the creature posets of 2.3 do not preserve good systems (by MA 2.7b, 2.7c they destroy MA\*). In the creature posets a condition must split at every level of a fixed set, so
one cannot wait for a good l once a finite front is fixed; this waiting is where "infinitely many l" enters.

## 2. The rows with a Q-set

### 2.1 Cell 10, Q T and Q S: the coding posets preserve P-points

Notation (LEAN, Forcing/RandomGuess): V is the ground model with the family x_beta (beta < omega1) of points; conditions T for Y are trees of strings, the terms at place j having length len(j) = (j+1)^2; a node with two successors is big; from some level on the successors of non-big nodes
and the missing successors of big nodes lie in a set E in V of finite weight (weight of v is 2^-|v|); for beta not in Y almost no non-big node has its successor on x_beta, and for beta in Y almost all big nodes have a successor on x_beta (`IsCond`).
E+ is E with the least missing string of each length, also of finite weight (`Small.plus`). From a long node s there is a unique *walk*: the infinite branch of least successors in E+ (`IsWalk`, `IsCond.exists_next`). Below each condition there is one with the same root which reads given names continuously
(`exists_readsC`); then the walk from s decides a real x\*_s for each name x read. A *state* is (F, E, s) with F reading the names in question.
*Catching.* For N' as in 1.3 with a good submodel there is S in V of finite weight such that for each sequence (A_l) in N' of sets in V with weight(A_l) <= 2^-l there are infinitely many l with A_l inside S, and with A_l free from the segments of finitely many given points of a list (z_i) of the points of index in S's stage and outside N' (`Lists.catches`,
`Catches`); the other points outside N' have almost no segment in S (`Lists.cover`).

**Lemma 6 (paths are light).** PROVED HERE. Let (F, E, s) be a state, u a big node of F with |u| = j, and for each successor v of u let s_v in F extend u^v, with states (F_v, E_v, s_v), F_v inside F above s_v. If the s_v are long enough, then the set of all terms of the s_v at places > j, together with the missing successors of u (in E) and the
strings of E_v+ of length at least |s_v|, has weight at most 2^(-2j-2) + 2^-j + (tail of E beyond j). Proof: there are at most 2^len(j) successors v, and each contributes at place i > j one string of length (i+1)^2; the sum over i > j of 2^((j+1)^2 - (i+1)^2) is at most 2^(-2j-2). The tails of the finitely many E_v+ are made small by lengthening s_v along its walk. QED
The set is in V: E and the E_v are in V, the rest is finite.

**Proposition 7.** PROVED HERE. *Let U be a P-point of V (or of an earlier stage) which generates an ultrafilter in the stage model W, where W has the catching property. Then U generates an ultrafilter after forcing with the coding poset for Y over W.*
Proof. Let x be a name for a subset of omega, F a condition. Call a state good if x\*_s is in (the filter generated by) U. Either some state below F has no good state below it; then all states below it are good for the complement of x, and we replace x by its complement; or each state below F has a good state below it. So assume the latter.
Let N' be a countable elementary submodel (of a large H(theta) of W) containing all the data, good with a set S as in *Catching*; let beta_0, beta_1, ... enumerate the ordinals of N' below omega1.
*Positions and moves.* A position consists of finitely many good states with nodes in a finite set T_j, l_1 < ... < l_j, and the bookkeeping. Fix in N' a choice function giving for each position and each l a *move*: for the state (F, E, s) prescribed by the bookkeeping, a point t_l on its walk such that F above t_l decides x|l as x\*_s|l, with |t_l| so large that
Lemma 6 gives weight at most 2^-l below; a condition F_l in F above t_l, with stem t'_l, which avoids x_beta for the first j points beta = beta_i not in Y (possible: remove those successors; they are light) and follows x_beta at all big nodes from t'_l on for the first j points beta_i in Y; a big node u_l of F_l; and for each successor v of u_l in F_l a good state (F_v, E_v, s_v) with F_v inside F_l above s_v, s_v extending u_l^v.
Let A_l be the set of all strings used: terms of u_l after t_l, missing successors of u_l, terms of the s_v after u_l^v, long strings of the E_v+. It is in V and has weight at most 2^-l. The sequence (A_l) for a fixed position is in N'. So the set I(pi) of the l such that A_l is inside S and avoids the first j points z is infinite, for each position pi in N'.
The new position has the nodes s_v added, with l_(j+1) = l.
*Choice of B'.* For a position pi let D(pi) in U cap N' be the intersection of the x\*_s over its nodes. Let B in U be almost contained in all sets of U cap N' (U generates a P-point of W, the iteration being proper), and let f in W be such that for each l and each of the finitely many positions pi reached by moves with numbers <= l, B minus D(pi) is inside f(l). Let pi_0, pi_1, ... enumerate the positions in N'.
Divide omega into consecutive finite intervals K_0, K_1, ... such that for each m <= i there is l in I(pi_m) cap K_i, l at least all numbers in pi_m, with f(l) in K_i. For one parity the union of the K_i of this parity is in U; let B' be the intersection of B with it. (If the parity is odd read "even" for "odd" below; say it is even.)
*Fusion.* From a position pi_m pass by a move with a number l in I(pi_m) cap K_i, i odd, i >= m, l larger than the numbers used, f(l) in K_i. The bookkeeping treats each node infinitely often on every branch.
Let q be the tree of the initial segments of the nodes in the union of the T_j. Its big nodes are the u_l, with all successors which F_l has. It is a condition: all exceptions beyond the first position lie in S (the part of a walk from s to t_l consists of strings of E_s+, counted in an earlier A_l'); for beta in Y the late big nodes have their successor on x_beta: by the choice of F_l if beta is in N', and otherwise
because the missing successors avoid the points z and x_beta has almost no segment in S if it is not one of them; for beta not in Y the other nodes avoid x_beta for the same reasons.
*q forces B' minus l_1 inside x.* On a branch let s be current for x until it is treated with the number l' ; then x|l' = x\*_s|l'. Let the numbers used be l_1 < l_2 < .... For n in B' cap [l_j, l_(j+1)) we have n >= f(l_j), since f(l_j) lies in the same odd interval as l_j and B' misses it; so n is in D(pi) for the position pi after step j, hence in x\*_s for the node s current on the branch at that time. As s is treated with a number
greater than l_j, so greater than n, n is in x. QED

**Corollary.** PROVED HERE, given LEAN results. MR holds in cell 10 Q T and Q S: Miller forcing preserves P-points (LEAN, `Forcing/Miller/Reaping.lean`, `millerIter_pPoint_succ`), Souslin trees are totally proper (LEAN `TotallyProper.preservesPPoints`), coding posets by Proposition 7, limits by `csIter_generates` (LEAN; its hypothesis is exactly the one-step property). So a P-point of V with a base of size aleph1 generates an ultrafilter in V_omega2.

**Proposition 8.** PROVED HERE. *The coding posets preserve good systems jointly with catching:* R is good for N' with S if for each j and each sequence of pairs (Y_l, A_l) in N', Y_l finite sets of reals and A_l in V of weight at most 2^-l, there are infinitely many l such that all members of Y_l are l-good, A_l is inside S and A_l avoids the first j points z.
*For this joint notion the one-step statements of Lemmas 1 and 3, Lemma 4 and Lemma 5 (Miller case) hold, and the coding posets satisfy the one-step statement.*
Proof. In Lemmas 1, 3, 4 the number l is always chosen by applying goodness to one sequence in N'; now names of sequences of pairs are treated, and the l-th set A_l is decided at the new node (Miller forcing: an arbitrary extension above the new successor is allowed; limits and totally proper posets: it is decided outright). In Lemma 5 choose l_(j+1) by catching for N
applied to the sequence of the sets A_l decided for the candidates l; then all sequences of pairs of N[H] are treated infinitely often with members l-good and A_l inside S. N with S exists by LEAN `Supplied` at all stages.
For the coding posets use the moves of Proposition 7, without U: t_l is taken on the walk of s where x|l is decided for the names in L_s; F_l is in addition so small that it *decides at its stem t'_l* the size of Y_l and the set A'_l of the sequence of pairs treated; the F_v lie in the first j dense sets and read the names in L_s and the members of Y_l. Let Y'_l be the finite set of the reals
decided along the walks of the finitely many s_v by these names, and A''_l the union of A'_l and the A_l of Proposition 7 (weight at most 2^(1-l); shift the index by one). By joint goodness for the sequence (Y'_l, A''_l) in N' there is l as required. Names in L_s keep their numbers by (M), the members of Y_l get the number l, and A'_l is inside S. The rest is as in Proposition 7 and Lemma 2. QED
(The decision of A'_l is made before the big node u_l, otherwise the union over its successors would be too heavy.)

**Theorem 9.** PROVED HERE. *In the models of cell 10, Q T and Q S, built with a bookkeeping function which gives no task at limit stages (so that Miller forcing is used there), MR, MG, MA\* and Mp hold.* Proof: MR by the corollary, MG by MA 2.11 [2R], MA\* by Theorem B with the joint notion, Mp by `menger_product_of_miller`.
The library's `exists_book` only says that each task occurs cofinally; whether limit stages are Miller stages is not specified, and Theorem B needs the Miller coordinate at the reflection stage itself. Re-indexing the bookkeeping by successors changes nothing in the proofs of the row values. So the values are entered as variants, not under the library names.

### 2.2 Which other rows are touched
Cell 4 Q T, Q S and cell 9 Q T, Q S use creature posets.

### 2.3 Cell 9, Q T and Q S: MR and Mp. Attempts, not settled
MG holds and MA\* fails (MA 2.7c). By 'Mp, C2 => MR', a failure of MR would refute Mp; if MR holds, this is a model of u < g without MA\*.
* *For MR: the creature poset preserves P-points?* Attempt 1: homogenise one n at a time. For a node t say that t has verdict i (loss 2) if for U-many n some subtree above t, with norms smaller by at most 2 down to the level deciding x(n), decides x(n) = i. Colouring labels (`BigAt.colour`) gives: a node without verdict 0 has a subtree, with loss 1, all of whose nodes are without verdict 0, and there each homogenisation gives 1.
  So one may assume that all nodes have one fixed verdict, and single numbers n can be decided one after the other with bounded loss. *Stops at:* all n of a set in U must be decided, and each needs its own front; one n per front is enough only if U is a Q-point as well.
* Attempt 2: decide x on a whole interval [l, l') by colouring with 2^(l'-l) colours. The number of colours allowed at place j is bounded by C_j, so the levels between the current front and the first j with C_j >= 2^(l'-l) are not homogenised, and different nodes there have different limits x\*. *Stops at:* a common verdict of these nodes on a set in U.
* Attempt 3, against preservation, giving a criterion. PROVED HERE: let W be the stage model, a an interval partition ([a_j, a_(j+1))) of W and H in W give for each j and each n in the j-th interval a set H(j,n) of labels at place j. In the extension let x = {n : g(j) in H(j,n), n in the j-th interval}, g the generic branch.
  If B is such that for infinitely many j in T (T the set of splitting places) the sets H(j,n), n in B, separate all labels at place j, then no condition puts almost all of B inside x or inside its complement, since at such a late j it has two labels d, d' and some n in B with exactly one of them in H(j,n). So if W contains such a and H for which *every* B in U has this property, U is destroyed.
  Conversely the coding of one label set H(j,n) costs one in the norm, so for sets x of this special form U survives if some B in U shows at most h(j) different sets H(j,n), n in B, in the j-th interval, for a slow h. For selective U and a, H in V such B exist (one n per interval). *Stops at:* whether the ultrafilter generated by a selective U of V keeps this "few types" property at the later stages; Miller reals destroy the Q-point property, and I have no
  preservation argument for few types, nor a and H destroying it. This is now the exact point to attack, on both sides.
* A second difficulty: the choice of n is made outside N', while the condition "some label is right" for the functions with index outside N' is obtained in Lean from a slalom listing the assignments with code at most j at place j; a move chosen late has a large code but acts on low places.
* *Literature:* I recall that forcing with finitely branching trees with norms (PT_(f,g) in Bartoszynski-Judah, section 7.3) preserves P-points. PUBLISHED (not read), and it does not cover the extra condition on right labels. GUESS: MR holds.
* *For MR false:* a reaping family of size aleph1 is destroyed only by a real splitting it, and s = aleph1 gives nothing on r. The generic branch gives sets {n : g(n) in H_n}; for every such set a condition can be thinned to make it constant on all late places of T (one colouring per place), so these sets do not split any ground-model set. No other candidate found.
* *Mp directly, assuming MR:* a counterexample would need Menger sets X, Y with product mapping onto a dominating set although d > r, add(Menger) = d. The construction of Theorem G below needs two ultrafilters which are not nearly coherent; under u < g all are nearly coherent, so it cannot apply. A proof would need a substitute for MA\*. Stops there on both sides.

### 2.4 Cell 4, Q T and Q S. Attempts, not settled
MG holds. Here the creature poset at a stage splits only at the places of a set T which is generic over the earlier stage. *MA\* false?* The product lemma MA 2.7c asks for one fixed product of the H(n) for all aleph1 functions; the generic branch, read along T, is bounded only by a function which outgrows the earlier stage, so 2.7c does not apply. *MA\* true?* In the fusion for good systems every place of T beyond the front is a splitting place, so goodness is needed at the numbers next(T, j) for *all*
late j in T, while T outgrows a function h of the earlier stage only on a large set of j (b = aleph1). A version of "good" asking agreement for U-many n, U a P-point, might survive; it needs preservation of P-points, that is, 2.3.

## 3. Mp with b > aleph1 or cov(M) > aleph1

**3.1 What is known.** Mp implies r = u < d = add(Menger), d regular, and b, cov(M), cov(N) <= r (menger-alpha-2.md section 1). So with c = aleph2 Mp gives MR and b = cov(M) = aleph1; Mp in such a row needs c >= aleph3.
**Theorem 10.** PUBLISHED (read: arXiv 1903.03170, Lemma 2.10 (2); it is stated under d <= r, but its proof uses only the hypotheses here) and PROVED HERE independently. *If U and U' are ultrafilters on omega which are not nearly coherent, and the ultrapowers of omega by U and by U' both have cofinality d, with d regular, then Mp fails.*
Proof. Let b_alpha, d_alpha (alpha < d) enumerate dominating families of increasing functions. As the ultrapowers are linearly ordered of cofinality d, for each alpha there is an increasing g_alpha above all b_gamma, gamma < alpha, both modulo U and modulo U'. Take an interval partition with end points i_(k+1) > max(g_alpha(i_k), d_alpha(i_k)), and let k(n) be the number of the interval containing n.
Apply the failure of near coherence to the maps n -> floor((k(n)+e)/3), e = 0, 1, 2, and intersect: there are P in U', Q in U such that k(p), k(q) differ by at least 2 for all p in P, q in Q (two equal or neighbouring numbers lie in one triple for some e). Let a_alpha be the union of the intervals with number k(p) or k(p)+1, p in P.
Then [n, g_alpha(n)] is inside a_alpha for n in P and disjoint from it for n in Q. Let A = {a_alpha : alpha < d}. If an open set contains all finite sets there is an increasing b such that it contains each x missing some [n, b(n)] with n large (compactness of the power set of n); so it contains a_alpha for all but fewer than d many alpha. Hence A together with Fin is d-concentrated on a countable set, and Menger, as sets of size
less than d are Menger. Symmetrically A together with the cofinite sets is Menger. A is homeomorphic to the diagonal of their product, a closed set, as Fin and the cofinite sets are disjoint. But A is not Menger: the function assigning to n the second change of a_alpha after n is continuous in a_alpha and lies above d_alpha. QED
**Corollary 11.** PROVED HERE. *Assume Mp. Then u < d, all ultrafilters whose ultrapower has cofinality d are nearly coherent, and exactly one of the following holds: (i) near coherence of filters (NCF); (ii) some ultrapower of omega by an ultrafilter has cofinality less than d.* (An ultrafilter with a base of fewer than d sets has ultrapower of cofinality d, and nearly coherent ultrafilters have ultrapowers of the same cofinality, so (i) excludes (ii); if (ii) fails, Theorem 10 gives (i).)

**3.2 Which question the rows amount to.**
* Rows with b = aleph1 < cov(M): there u >= cov(M) > b, while u < g implies u = b (Blass, MA2 section 1b). So **Mp in such a row is a model of Mp without u < g**; "does Mp imply u < g?" is stronger than what is known to me. It is an instance of Problem 4.4 of 1903.03170 (are d <= r or add(Menger) < d necessary for the failure of Mp?) in the other direction: the row needs a proof of Mp from less than u < g.
* Rows with b > aleph1: Mp there has u >= b > aleph1 and c >= aleph3. If moreover u < g holds, the model answers Todorcevic's question (does u < g imply u = aleph1?) negatively. If not, it is again a model of Mp without u < g. So either way it settles one of two questions, and conversely **"Mp implies u < g" together with a positive answer to Todorcevic's question would refute Mp in every row with b > aleph1 or cov(M) > aleph1.**
* All rows of the table with a known model have c = aleph2, so Mp is false in those models by a rule; the question only concerns the second value.

**3.3 Attempts at a proof.** (1) Mp implies u < g, through Theorem 10: reaches NCF except in case (ii). (2) Case (ii): let kappa < d be the cofinality of the ultrapower by U', with b_beta (beta < kappa) cofinal. The sets {f : f <= b_beta modulo U'} cover omega^omega, so if they were Menger, add(Menger) <= kappa < d would refute Mp. *Fails:* each contains a closed copy of omega^omega (functions bounded on a co-infinite member of U').
(3) The same with a set A as in Theorem 10 divided into the A_beta = {a in A : a meets [n, b_beta(n)] for U'-many n}: A_beta is a closed subset of (A u Fin) x U' (graph of a continuous map), so it is Menger if U' is a Menger filter. *Stops at:* nothing gives a Menger U' in case (ii). In the Blass-Shelah model, where case (ii) occurs, add(Menger) < d is obtained from the unions of submodels (their Lemma 2.17).
(4) Mp and b > aleph1 contradictory: no use of b > aleph1 found besides u >= b (as in MA2 log).
**3.4 Attempts at a model.** (1) Finite supports: excluded (Theorem C of MA2, [2R]). (2) Countable supports of length omega2 over CH: c <= aleph2, excluded. Countable supports over a model of u < g and c = aleph2: after omega1 further steps which add reals the continuum is collapsed to aleph1, and the cardinals of the new model are those of an iteration over CH.
(3) Short iterations with mixed supports, or matrix iterations of length kappa over many Cohen reals: they give u = kappa < d as in Blass-Shelah, but the reals are an increasing kappa-union of submodels with unbounded reals over each, so Lemma B of MA2 gives add(Menger) <= kappa = u < d and Mp fails. So **any model in which r is made small by a chain of length r with unbounded reals over each stage fails Mp**; this is the usual way to get r = aleph2 < d.
(4) Starting from the Miller model and adding aleph3 reals by a ccc or closed forcing preserving a base of size aleph1 for an ultrafilter keeps u = aleph1 and so b = cov(M) = aleph1: not in these rows. Stops there on both sides.

## 4. Al in the rows without a value

After the coordinator's entry of c = aleph2, 8 rows have no value of Al: +Hu, -R, -Z in all, namely (-D, -E), (-D, +E, -X), (-D, +E, +X) and (+D, -E), each with and without a Souslin tree. **These are exactly the eight assignments for which no model is known at all** (cell 2 and the Q rows of cell 6 in universe-combinations.md, line 10; checked with
the rows program: they are the rows in which C2 has no value either). So there is no model in which Al or Mp could be decided, and the task is to say what a model would give:
* PROVED HERE: *in the six rows with s > aleph1 a model with c = aleph2 has Al and Mp false.* b > aleph1 and c = aleph2 give b = d = c = aleph2 and s = aleph2 = b, and Al implies s < b (MA 4.5); Mp implies b = aleph1 when c = aleph2.
* In the two rows of cell 6 with a Q-set, with c = aleph2: Mp is false, and Al holds iff HS (MA 4.7). There cov(N) = c refutes Al (MA 4.5); Al would need cov(N) = aleph1.
* Al true in a row with s > aleph1 needs aleph1 < s < b = d, so c >= aleph3, together with cov(M) = aleph1. I tried property (H) (finite-support iterations of tame posets): they add Cohen reals, so cov(M) >= cf(length) >= b there, against -R. Countable supports give c <= aleph2. Stops there; on the refuting side I found no use of cov(M) = aleph1 besides t = aleph1.
Any method that realises one of the eight rows by a countable-support iteration of length omega2 therefore settles Mp, and in six rows also Al, at once.

## Log
* 00:44:18-00:49:57 question 1: Theorem A (Laver-property tail), failure of the Laver property for big families (1.2), good systems, Lemmas 1-5, Theorem B. Settled, one reader.
* 00:49:57-00:51:33 reread of Lemmas 2-5: the pure interpretations were not stable along the fusion; repaired with (a').
* 00:51:33-00:59:30 question 2: cell 10 Q rows settled (Propositions 7, 8, Theorem 9); cell 9 Q and cell 4 Q rows, attempts on both sides (2.3, 2.4), not settled.
* 00:54:33-01:01:34 question 3: Theorem 10, Corollary 11, attempts 3.3 and 3.4. Question 4: reduced to the rows without any known model.
The clock times are far below 30 minutes on each side for the items not settled (cell 9 Q, cell 4 Q, question 3), so on this record **none of them may be listed as open**.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
