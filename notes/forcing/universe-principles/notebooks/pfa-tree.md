# The forcing axiom for the proper posets which keep a Souslin tree

W is a Souslin tree, and PW is the statement that every family of at most aleph1 dense sets of a proper poset which keeps W is met by a filter. In Lean it is `SetTheory.ProperTreeAxiom`, in [`Forcing/ProperTreeAxiom`](../../../../lean/TopologyByExample/Forcing/ProperTreeAxiom).

Statement. M a countable transitive model, kappa supercompact in M, W in M a Souslin tree of M. Then there is
a generic extension N of M with the same omega1 such that W is a Souslin tree in N and, in N, for every proper poset Q
which forces that W is a Souslin tree and every family of at most aleph1 dense sets of Q, some filter meets them all.

Sections 1 to 4 are proved in Lean, and the Lean files follow them. Section 5 is a proof on paper with no second reader; only its decoding step is in Lean.

## 1. How the class is preserved

`Forcing/PartitionForcing/Different/Iterate.lean`, `souslin_iteration_of_step`: for ANY specification S of a
countable support iteration of ANY length kappa in M (an ordinal), if all iterands are proper (`CSIterAllProper`) and
each iterand, over each generic K for its stage such that the tree is Souslin in M[K], keeps the tree, then the tree is
Souslin in the extension by every stage beta <= kappa. No CH, no bound on the size of the iterands, no chain condition,
no hypothesis on the length. So the preservation goes through for an inaccessible length. Parts: `souslin_zero`,
`SouslinLimit.lean: souslin_limit` (limits of every cofinality), `Iterate.lean: exists_split`, `stage_induction`.
The versions in `Forcing/ProperIteration/Souslin.lean` and `SouslinIterate.lean` have length omega2 or more
hypotheses and are not needed.

What it needs from each iterand is semantic: for every generic H over M[K], the tree is Souslin in M[K][H].

## 2. Construction

Keep the iteration and change the guide. Let f be a Laver function. By recursion on beta < kappa define f'(beta) =
f(beta) if f(beta) is a triple of names for which P_beta (the stage of the iteration guided by f' below beta) forces "the
poset named keeps W", and f'(beta) = empty (a trivial iterand) otherwise.
(a) P_beta depends only on f' below beta. So f' is in M, f' : kappa -> V_kappa, and the clause above holds in M with
    P_beta computed from f'. The facts about the iteration for PFA which hold for every guide apply to f'.
(b) Each iterand is proper and keeps W: section 1 applies, and W is Souslin in M[G].
(c) Let Q in M[G] be proper and keep W. By the truth lemma some p0 in G forces both; mixing with the trivial poset below
    conditions incompatible with p0 gives names which every condition forces to be proper and to keep W (the trivial
    poset keeps W by (b)).
(d) Let j : M -> N be an ultrapower with j(f)(kappa) = the triple x of (c). The clause of f' holds in N for j(f'), and
    stage kappa of the iteration guided by j(f') is P_kappa. So j(f')(kappa) = x as soon as N satisfies that P_kappa
    forces Q to keep W. Let K be N-generic for P_kappa and H be N[K]-generic for Q_K. Then K is M-generic and H is
    M[K]-generic, by closure of N. So W is Souslin in M[K][H]; it has the same omega1, hence W is Souslin in the
    smaller model N[K][H]: antichains of N[K][H] are antichains of M[K][H], and a set countable in M[K][H] is countable
    in N[K][H] if omega1 is the same.
(e) The rest of the proof of PFA is unchanged.

Class as parameter. The only facts about "W is Souslin" used in (a)-(e): it is a formula phi(W); it is preserved by countable support
iterations of proper posets if each step preserves it; it goes down to a smaller model with the same omega1; W is in
V_kappa. The Lean files take phi as a parameter with these properties (`IsIterable`), then specialise.

## 3. What follows from PW

All the rules are in [`universe-theorems.yaml`](../../universe-theorems.yaml). PW gives a Souslin tree, t > aleph1, OCA, SA, B, P and A, for every Souslin tree W; it need not be coherent. Hence C, Hu, Me, R, M, N, J, Tr and the failure of BN, D, E, O, Co, L, K, Al and Hp. With c = aleph2 also T, and the failure of V, Mp and F. The model has c = 2^aleph1 = aleph2. FB fails, since it refutes Souslin trees. No rule decides I.

**OCA.** Under CH the ccc poset of finite homogeneous sets has no uncountable antichain in any larger model with the same omega1 and no new countable sets of finite sequences from X (`ThinOver`). The extension by W is such a model. So the product of the poset with W is ccc and the poset keeps W. The collapse of c to omega1 before it also keeps W, and the two-step iteration keeps W if the second step does.

**SA, and B from SA and J.** Let N satisfy PW, R a splitting relation of being far in N, and U generic for the infinite sets with almost inclusion. The points are all ultrafilters of N.
In N[U], if there is no free sequence for R over N, then for each set Y of points some b in U belongs to no point of Y or is in the closure of a countable part of Y; otherwise a recursion of length omega1 gives a free sequence. Since t > aleph1, aleph1 members of U have a lower bound in U.
The conditions of the second poset are finite chains of countable elementary submodels of H(theta), each with a point. This poset is proper and keeps W (`chainPoset_keeps_souslin`), and its levels give a free sequence. Filters which meet aleph1 dense sets give a free sequence in N.

## 4. PW implies P

**Result.** For every binary Souslin tree W the axiom PW(W) implies P (`SeqCompactPointsFull`). W need not be coherent.
Dow, *PFA(S) and countable tightness*, Theorem 2.1 (read, preprint of July 2017), has A for coherent trees; there the
coherence enters only through "P keeps S iff P x S is proper". The forcing below keeps every W by the lemma of
section 3 (`chainPoset_keeps_souslin`).

*Setting.* N satisfies PW(W); R is far; X is the family of points y_x, x in I = P(omega); z is an ultrafilter which is not
the place of a point of X; R has no free sequence in N. "cl" is the closure in the space of R. By MA(sigma-centred)
aleph1 sets of naturals with infinite finite intersections have a pseudo-intersection. *Tightness* (T): if D, a subset of
X, is closed under limits of its countable subsets and z is in cl D, then z is in cl c for a countable c in D (since there is no
free sequence; the number of points plays no role).

*First poset Q.* Countable c in X with z in cl c; d <= c if d is in cl c. Countably closed by (T). So W stays Souslin,
and there are no new reals or countable sequences of old sets.

**4.1 Sets.** Let D_j, j in J, |J| <= aleph1, be sets around z, b in Q. Then some a <= b in Q has cl a inside all D_j. *Proof.*
Enumerate b with each point infinitely often. For one more D around z the traces of finitely many of the sets meet, so
there is a pseudo-intersection; a cluster point of it in X is in cl b, in all D_j and in D. So z is in the closure of the
set of the points of cl b in all D_j; apply (T).

**4.2 Predense fusion.** Let H be a relation on a countably closed poset x W, hereditary in both coordinates, such that
below each (p,t) with p <= p0 there is (p',t') in H. Then some p' <= p0 has (p',t') in H for a dense set of t'. *Proof.* Otherwise
choose (p_i,t_i), i < omega1, in H, with p_i decreasing and t_i pairwise incompatible, against the ccc of W.

Let Phi be in N, a hereditary relation on Q x X x W (for a Q-name Y of a subset of X x W: q forces (y,s) in Y for some s above
or equal to t in the order of the poset). Good(q,t): there is c in Q with q <= c and Phi(q,y,t) for all y in c. Poor(q,t): there are no q'' <= q,
t'' <= t, c <= q with Phi(q'',y,t'') for all y in c. Miss(q,b,t): there are no q'' <= q, t'' <= t, y in cl b with Phi(q'',y,t'').

**4.3** Below each (q,t) there is (q',t') which is Good or Poor. *Proof.* If none is Poor, then by 4.2 there are
q = q_0 >= q_1 >= ... such that for a dense open set of s there is c <= q_n with Phi(q_{n+1},y,s) for y in c. Take one s for
all n (W is omega-distributive), and c_n. The sets e_m = union of c_n, n >= m, are in Q, decrease, and e_m <= q_m. A lower bound q'
of all e_m is below e_0 and below all q_n, so Good(q',s).

**4.4** If Poor(q,t), q1 <= q, b <= q, then there are q' <= q1, b' <= b, t' <= t with Miss(q',b',t'). *Proof.* Let
Y(q',s) be the set of y with Phi(q'',y,s) for some q'' <= q'. (i) If for some q' <= q1, b' <= b, t1 <= t and all s <= t1 the point z is not
in the closure of Y(q',s) in cl b', then 4.1 with J = the nodes s <= t1 (this is where aleph1 many nodes are treated at once)
gives a <= b' with cl a disjoint from all Y(q',s); so Miss(q',a,t1). (ii) Otherwise, by (T), for all such q', b', t1 there are
s <= t1 and c <= b' in Q with c in Y(q',s). Take a countable elementary K with everything in it and a node t* <= t of
height at least K cap omega1; t* is below a member of each dense set of K. Enumerate K cap Q as q_j, and choose a_j in K decreasing,
a_0 = b, a_{j+1} in Y(q_j,s_j) with s_j in K, t* <= s_j (for q_j <= q1). The closed set Z, the intersection of the cl a_j, has a countable
pi-base at z (this is `FarRel.exists_family`, from no free sequence in N, with J = the sets which some a_j avoids). Go through the
pi-base infinitely often: y_m in a_{j+1} and in the current set, with q_j the current condition and j >= m; then
the next condition is below q_j, in K, with Phi( . ,y_m,s_j). So z is in the closure of c = {y_m}, c <= b <= q, and a lower bound
q'' has Phi(q'',y,t*) for all y in c, against Poor(q,t). (No new reals, and nothing about t* beyond its height.)

**4.5** By 4.2 for Q and for Q x Q: the q' with the following property are dense. For all q1 <= q', b <= q' there are q2 <= q1 and
a <= b such that for a dense set of t', Good(q2,t') or Miss(q2,a,t').

**4.6 ChainData in V = N[G].** Points I. Requirements: the g in G ("x in cl g"), and *the sets Y themselves*, where x
meets Y if for each t with (x,t) in Y some t' <= t is good: there are a countable c and g in G with g in cl c and each y in c has
(y,s) in Y for some s with t' <= s. With this choice `key` holds by definition, and the content is in `ok_ex`: countably many
requirements have a common point. *Proof.* For Y_n take q_n in G as in 4.5, and S in G below all q_n and all given g. By
genericity and 4.5 each b <= S has a <= b all of whose points in cl a meet Y_n. Q is still countably closed in V, so there is
one a <= S for all n; take a point of a. `nb`: x and z have disjoint closed neighbourhoods, and some g in G lies in that of z.

**4.7** The forcing with chains of models for these data is proper, keeps W and gives a free sequence (as in section 3). Two-step
iteration, one filter for aleph1 dense sets: a free sequence in N, a contradiction. So P holds. With SA (section 3), A.

*What does not work.* The stronger form of `key` with one g in G for all t is not needed: G has no lower
bounds for aleph1 members. Here the a of 4.6 is not in G.

## 5. PW => c = aleph2 (also PFA => c = aleph2)

The idea of Moore's set mapping reflection (Set mapping reflection, 2005: coding by comparing two
ladders), with a poset made directly, without elementary submodels in the conditions. For limit v < omega1 fix h_v : v -> omega monotone and
unbounded, for y < omega2 of cofinality omega g_y : y -> omega monotone and unbounded; S_n disjoint stationary sets in omega1. For r in P(omega) let
b_r(v) say "v in S_n for some n in r".
*Poset.* Countable subsets c of omega1 x omega2 with a last point, strictly increasing in both coordinates, closed under limits of strictly increasing
sequences, such that for each limit (v,y) of c, for all earlier (x,z) in c near (v,y): h_v(x) < g_y(z) iff b_r(v). Order: end-extension.
*Decoding.* aleph1 dense sets give an uncountable closed chain C with sup y-coordinate d < omega2. If r, r' have the same d, then C and C' meet in an
unbounded closed set (interleaving), whose limits meet each S_n. At a limit of common points in S_n both conditions hold for the same points, so
n in r iff n in r'. So r -> d is injective, c <= aleph2.
*Step.* Let D be dense, p a condition. (1) There is a < omega1 such that for each z0 < omega2 some extension in D has all new points with x <= a, z > z0
(pigeonhole). (2) There is e < omega2 such that for each x0 < omega1 some extension in D has all new points with x > x0, z <= e. Let M be a countable set
of conditions closed under choice functions for (1), (2), v and y the suprema of its last points. If b_r(v), use (1) with g_y(z0) > h_v(a); otherwise (2) with
h_v(x0) >= g_y(e). So the new points obey the rule for (v,y), and the union of a sequence of steps with (v,y) on top is a condition below all of them.
*W.* The same with, for each node t of level v (countably many), an extension p' in M and s < t with (p',s) in a dense open subset of P x W: for p and a set E
of extensions which is open, the s with (p',s) in the set for some p' in E contain a whole level (W Souslin). So the poset is proper and keeps W.

*Lean plan for 12.1, at the level of types* (no models of set theory needed; `SetTheory.IsProper` is a game and `KeepsTree` speaks of the order only):
1. ClosedChain: counting functions, conditions, order, one more point, decoding (`Code.exists_agree`). This is in Lean: `Wip/ProperTreeAxiom/ClosedChain.lean`.
2. Fusion: a countable set M of conditions closed under choice functions for the two steps; then the sequence with (v,y) on top.
3. Properness (strategy: the closure under the functions of the dense sets played so far) and `KeepsTree` (uses `exists_forall_mem_of_dense` in
   Theorems/SubOstaszewski/Tree, private).
4. c <= aleph2 with K = omega2 and `StationaryPsi.statT`; PFA => c = aleph2 is the same without the tree.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
