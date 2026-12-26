# Property I with s = c: continuation

Labels as in the brief. Notation (X_Gamma, cov, ScP, Lemmas 1-9, Theorem A, Lemma Pi, RO form) from `property-I-2.md`. Times are UTC from `date`.
Sections 1.3, 2 and 3 have not been read by anyone else.

## 0. Corrections and results
* **Error in property-I-2.md** (now corrected there): Model 7b is not the countable-support Mathias model. It is a finite-support iteration of M(U) x Hechler forcing (cell 1).
* **Errors in the first version of this file (00:11):** the consequence of Theorem C was stated too broadly ("closes every Fedorchuk-type construction"); a claim (d) without proof stood inside Proposition D; the proof for substitutions was incomplete. All three are repaired below.
* **Rows.** not I in cell 1 with a Souslin tree: power, plain, Q-set. As second reader I confirm Lemma 9', its Corollary and Theorem A_Q of `property-I-check.md`; they are now section 3.5 of property-I-2.md. The remark "Souslin tree at the end" there was not checked. Values: `values-I.yaml`.
* **Lemma 9'' (PROVED HERE):** what an ultrafilter must satisfy for cell 3 (section 1.3).
* **Theorem C, Corollary C', Propositions D, E, F, G (PROVED HERE):** restrictions on constructions of counterexamples (sections 2, 3).
* **Not settled here:** Lemma Pi (also for T^omega); I under MA(sigma-centred), MA(aleph1), b = c, PFA; I in Models 4, 6, 6b, 7a, 7b, 8, 12; the other rows with s > aleph1 = t.

## 1. Rows with s > aleph1 = t
**1.1 Cell 1 with a tree.** Done; see above. Model 7b has the same cardinals, but its ultrafilters are chosen without regard to Lemma 8, so it gets no value.

**1.2 Cell 1 without Souslin trees: where the Delta-system argument stops.** Let T be a Souslin tree, Q_T the poset of finite specialising functions, p_xi forcing xi in S. for xi in a stationary S1. Thin out so that p_xi = p u p'_xi with p'_xi on nodes t^1_xi, ..., t^k_xi of level >= xi, with fixed values. Two failures:
* *Uniformity.* A condition q is compatible only with those p_xi whose nodes avoid the nodes of q with the same value. For k = 1 the relevant sets are S^s = {xi : t_xi >= s}, s in T, and further subsets of them. ScP_x gives a finite F_s with cov(F_s,S^s) for each s; one F for all s above some s0 is needed.
  (If s0 forces with T that cov(F, {xi : t_xi in the branch} minus gamma) for all gamma, then cov(F,S^s) for all s >= s0. So this is implied by "T preserves ScP_x", which is the other lemma that the referee names as missing.)
* *Joint compatibility.* cov uses finite sets S', and the p_xi, xi in S', must be compatible with each other. Nodes on one branch with equal values are not. So one needs either incomparable t_xi in S', or covering by a single a_gamma. Lemma 7 gives a single gamma, but Lemma 9 does not preserve that.
This is a missing lemma, not an obstruction. Next: choose D in Lemma 8 so that every Souslin tree T of the stage model forces that Lemma 8 still holds for D (diamond can guess T too), and find the invariant for trees that appear at limit stages.

**1.3 Cell 3 (b = aleph1). Lemma 9'' (PROVED HERE).** M(D): pairs (t,A), t finite, A in D; (t',A') <= (t,A) iff t' end-extends t, t' minus t and A' are inside A. Call a set J of nonempty finite subsets of omega *D-positive* if every A in D contains a member of J. Let x be long, ScP_x true, and suppose
(*) *for every D-positive J and points y_s != x (s in J), some neighbourhood W of x has {s in J : y_s not in W} D-positive.* Then M(D) forces ScP_x.
*Proof.* Let (t*,A*) force S. stationary, and S_t = {gamma : some (t,A) <= (t*,A*) forces gamma in S.}. Some S_{t0} is stationary; take F with cov(F,S_{t0}), and A0 in D with (t0,A0) <= (t*,A*) and max t0 < min A0. Let J be the set of nonempty finite s in A0 with not cov(F,S_{t0 u s}).
If J is not D-positive, some A in D, A inside A0, contains no member of J. Then (t0,A) forces cov(F,S.): given (t0 u s, B) below it and beta, take finite S' in S_{t0 u s} with w_beta inside w_F u a_{S'}, and intersect B with the witnesses for gamma in S'.
If J is D-positive, choose y_s != x outside w_F and outside a_gamma for gamma in S_{t0 u s}. The D-positive sets are partition regular (if J1, J2 are avoided by A1, A2, their union is avoided by A1 cap A2). So with W from (*) there is an ultrafilter U on the finite sets which contains J, {s in J : y_s not in W} and all [A]^{<omega}, A in D. z = U-lim y_s is not x and not in w_F, so z is in a_gamma for some gamma in S_{t0}.
Let (t0,A1) force gamma in S.. Then U contains {s in J : y_s in a_gamma, s inside A1 cap A0}. For such s, (t0 u s, A1) forces gamma in S., so gamma is in S_{t0 u s}, against the choice of y_s. QED
*What remains for cell 3:* over diamond and Cohen reals, one ultrafilter with (*) for all long x for which M(D) also keeps the chosen unbounded family (Canjar type). Lemmas 5-7 apply unchanged. In the proof of Lemma 8 the coin puts D_delta inside a set of j; for (*) one must keep a family of finite sets positive, and a coin that chooses a half can destroy the promises needed for the Canjar property. Missing lemma.

**1.4 Cells 2B and 4 (cov(M) = aleph1).** Finite supports add Cohen reals, and Lemmas 7, 8 use them. After a sigma-closed step that adds an ultrafilter U, a point U-lim y_j can be a new long point, and the Mathias real gives a sequence converging to it (A10). Leaving nodes untreated for a while only postpones this: when the node set is completed below such a point, the sequence converges.
What is missing is a countable-support replacement for Lemmas 7 and 8.

## 2. Theorem C: resolving points
**Theorem C (PROVED HERE).** Let (X^zeta : zeta <= lambda) be a continuous inverse system of zero-dimensional compacta with onto bonding maps, such that each clopen a in X^{zeta+1} splits (meets, with its complement) only finitely many fibres of X^{zeta+1} -> X^zeta. Let tau be regular uncountable. If no closed subspace of X^0 or of any of these fibres maps onto 2^tau, then no closed subspace of X^lambda does.
*Resolutions of any set of points satisfy the condition:* if a splits the fibres over distinct x_k, let z be a limit point of points of these fibres. Basic neighbourhoods of z contain the whole fibre of every point u which they contain, except for u over the image of z. So each neighbourhood of z contains a split fibre, and z is interior neither to a nor to its complement.
*Proof.* Take the least zeta for which some closed K in X^zeta carries clopen sets a_xi (xi < tau) of X^zeta that are independent on K. zeta > 0. For finite sigma : tau -> 2 let A_sigma be the corresponding intersection.
(i) *zeta limit, cf(zeta) != tau.* tau many a_xi come from one earlier stage and are independent on the image of K.
(ii) *zeta = eta+1*, bonding map f; N_xi is the finite set of points of X^eta whose fibre a_xi splits. Let M be a countable elementary submodel containing everything, xi not in M. Go through the points x of N_xi, extending a finite sigma in M so that A_sigma cap K misses f^{-1}(x). If x is in M: {a_i : i not in dom sigma} is not independent on K cap f^{-1}(x) cap A_sigma, and by elementarity
an extension in M makes this set empty. If x is not in M: N_i is inside M for i in M, so a_i is constant on f^{-1}(x); add a new i in M with the value that excludes this fibre. In the end a_xi splits no fibre on K cap A_sigma, so the images of K cap A_sigma cap a_xi and of K cap A_sigma minus a_xi are disjoint. tau many xi have the same sigma, and clopen sets separating these images
are independent on f(K cap A_sigma), against the choice of zeta.
(iii) *cf(zeta) = tau.* M as before, delta = sup(M cap zeta) < zeta. All a_i, i in M, come from stages < delta. *Claim:* for eta in [delta,zeta), a clopen in X^eta and finite sigma0 in M there is a finite sigma in M extending sigma0 such that a, on K cap A_sigma, is the trace of a clopen set of X^delta. Induction on eta. Limits: a comes from an earlier stage. eta = theta+1: a splits finitely many fibres over X^theta, and
each a_i, i in M, is constant on them, as theta >= delta; add a new i for each to exclude it. On the rest a is the trace of a clopen set of X^theta, and the induction hypothesis applies. By the claim tau many a_xi have a common sigma and are traces of clopen sets of X^delta, which are independent on the image of K cap A_sigma, against the choice of zeta. QED

**Corollary C' (PROVED HERE).** If X^0 and every fibre either contains a copy of 2^{omega1} or has no closed subspace that maps onto 2^{omega1}, and X is obtained by resolutions of points, then X does not refute I.
*Proof.* If a stage contains a copy K of 2^{omega1}, so do all later stages: for x in K the resolving map K minus {x} -> fibre extends continuously over x, because K minus {x} contains a dense Sigma-product, which is C-embedded in K. These values define a continuous lift of K, coherent at limits. So X contains 2^{omega1} and a convergent sequence.
A copy of 2^{omega1} inside a fibre is a subspace of that stage. Otherwise Theorem C applies, no closed subspace of X maps onto 2^{omega1}, and by Shapirovskii X has a point of countable pi-character. QED
*Not covered:* fibres that map onto 2^{omega1} without containing it. Theorem A's space escapes because every step also doubles every point.

## 3. What a counterexample looks like
X is the Stone space of B, Clop(2^{omega1}) inside B inside RO(2^{omega1}), without nontrivial convergent sequences. B^zeta: members with support in zeta; X^zeta = St(B^zeta); L_zeta (zeta countable limit): inverse limit of X^eta, eta < zeta.
**Proposition D (PROVED HERE).** (a) X maps onto X^zeta x 2^{omega1 minus zeta}. (b) For every countable limit zeta and *every* x in L_zeta there are y^k -> x, y^k != x, with y^k and x equal in X^{zeta_k}, zeta_k increasing to zeta. (c) No fibre of X -> L_zeta is a single point.
*Proof.* (a) A nonempty member of B^zeta meets every nonempty cylinder supported outside zeta. (b) By (a) there is a point of X with the same image as x in X^{zeta_k} and the opposite value at the coordinate zeta_k; take its image in L_zeta. (c) Otherwise lifts of the y^k converge to the only point over x. QED
So the sequences on which Lemma Pi stops occur in every zero-dimensional counterexample in this form, above every point.

**Proposition E (PROVED HERE).** Let P be compact, p in P not a G_delta point. No clopen partition of (P x (omega+1)) minus {(p,omega)} splits the sequence ((p,n))_n into two infinite parts.
*Proof.* Let f be the characteristic function. For each n f(.,n) is constant on a neighbourhood U_n of p. The intersection of the U_n is not {p}; let q be another point in it. f(p,n) = f(q,n) for all n, and this is eventually constant, as f is continuous at (q,omega). QED

**Proposition F (PROVED HERE).** Let X be as above and p > aleph1. Then for some zeta < omega1 there is p0 in X^zeta that is not a G_delta point. So over X^zeta x 2^omega (an image of X by D(a)) the sequence (p0,e_n) -> (p0,0) cannot be split by resolving the point (p0,0).
*Proof.* Some x in X is in the closure of a countable set not containing it, so it has character > aleph1. If all restrictions x|zeta were G_delta points, {x} would be an intersection of aleph1 open sets and x would have character <= aleph1. Now use Proposition E with omega+1 = {e_n} u {0} in 2^omega. QED
In Theorem A every countable level is first countable, so this does not arise. Under p > aleph1 one clopen set has to split the fibres over (q,0) for many q near p0. This supports the choice of G_delta sets as cells in A6; it does not prove that split sets must contain G_delta sets.

**Proposition G (PROVED HERE).** Let T have at least two points, K_k compact containing omega as a subset, and rho_k : T^omega -> omega (k < omega) *arbitrary* functions. The closure of the graph of (rho_k)_k in T^omega x prod K_k has a nontrivial convergent sequence.
*Proof.* T^omega contains 2^omega. Choose uncountable R_0, R_1, ... in 2^omega, decreasing, R_k of diameter <= 2^{-k} and with rho_k constant on R_k, and distinct y^k in R_k. Then (y^k) converges and every (rho_j(y^k))_k is eventually constant. QED
So countably many index functions, however chosen, cannot do for T^omega what n_sigma does in Theorem A.

**No invariance under all substitutions (PROVED HERE).** Let C be a subalgebra of RO(2^omega) with a non-clopen member b, closed under b -> b_i = {r : r o i in b} for all injections i of omega. Then St(C) contains beta N. *Proof.* Let z be a boundary point of b. Code finite 0-1 sequences by integers, and for nu in 2^omega let i_nu(m) be the code of nu|m. If i_nu(m) = i_mu(m') then m = m'.
For distinct nu_1, ..., nu_k only finitely many m have a common value of two of the i_nu. Prescribe r(i_nu(m)) = z(m) for these m; the remaining coordinates used by the nu_j are disjoint, and b and the interior of its complement meet every neighbourhood of z. So every Boolean combination of the b_{i_nu_j} is nonempty: c independent sets. QED
So one algebra cannot serve all limit steps by symmetry alone.

## 4. Log of attempts
**Counterexample side**
* 00:05-00:11 (d) and resolutions of points: section 1 (cell 1), Theorem C, Proposition D, substitutions.
* 00:13-00:22 **(a) one function for all sequences over (c+1)^omega.** Let rho(y) be the least n at which y_n is minimal, and add a factor containing omega as a discrete subset. This separates the points (value zeta at place n) for all zeta at once, but rho is continuous only where the minimum is 0. Elsewhere the fibre contains remainder points (y,t), and (y^m,t) -> (y,t) for a common t. Obstruction for countably many such functions: Proposition G.
* 00:13-00:22 **(b) coherent splitting.** For points (t,r), t in T^{omega1}, r in 2^{omega1}, and nodes sigma put pi_sigma(y) = t_y(Delta(sigma,y)), Delta the first difference. Where y does not extend sigma, pi_sigma and pi_{sigma|xi}, xi = Delta(sigma,y), agree near y, so the maps are coherent, with no hypothesis on characters. But sequences whose value at the first difference is constant converge.
  Twisting the values by maps theta_{sigma,xi} : T -> T kills them if each point of T lies in only finitely many images theta_{sigma,xi}[T]. Coherence at points of T that are not isolated forces theta_{sigma,zeta}(P_{sigma|zeta}(xi)) = P_sigma(xi) for all zeta > xi, where P_sigma(xi) = theta_{sigma,xi}(sigma(xi)); so P_sigma(xi) lies in infinitely many images. Obstruction for twists that depend only on the value
  at the first difference. The general reason is Proposition E. Next: maps that also use the later coordinates of y, with split sets that are G_delta sets.
* 00:13-00:22 **(b) a finite-support iteration over a ground space of weight aleph1**, splitting one point at a time (no beta N by 4.3). A sequence y_j -> x can be split by clopen U_j around y_j with U_j -> x only if there are G_delta sets K_j around y_j with K_j -> x; over 2^{omega1} each K_j contains points with any prescribed value at all coordinates outside one countable set, so K_j does not converge to x. Generic clopen partitions of X minus {x} (approximated on
  the sets w_F) give an uncountable antichain, since w_F has aleph1 clopen subsets. Obstruction for both posets. Next: conditions taken from a countable coherent family at each node, with whole G_delta cells split at once.
* 00:22-00:25 **(d) cell 1 without trees, cells 3, 2B, 4:** section 1.2-1.4. Missing lemmas, named there.

**Proof side**
* 00:13-00:22 **(a) uniform splitting over (c+1)^omega, c regular.** PROVED HERE: choose points u(alpha,beta) of X over (alpha at place n, beta at place m, c elsewhere); let x(n,alpha) be a cluster point of u(alpha,beta) as beta -> c, and x(m,beta) one of u(alpha,beta) as alpha -> c. If a clopen b contains x(n,alpha) for all large alpha and x(m,beta) for no large beta, then b splits fibres over points with values (delta,delta) at the places n, m for club many delta of cofinality omega. (For each large alpha there are cofinally many beta with u(alpha,beta) in b, and for each large beta cofinally many alpha with
  u(alpha,beta) not in b. For delta in a club, of cofinality omega, choose pairs of both kinds with both entries increasing to delta; cluster points of the two sequences lie over (delta,delta), one in b and one not.) So every splitting is seen on the diagonal. A given delta is involved for the fewer than c sets with index below delta, so no family of size c lies over one point. Stops there; to turn it into independence one needs one fibre for c many indices. Missing lemma.
* 00:13-00:22 **(c) submodels of size aleph1.** Under p > aleph1 every sequence has a subsequence converging in St(B cap M), |M| = aleph1. Take an increasing chain M_alpha (alpha < omega2 = c), sequences converging in St(B cap M_alpha) to z_alpha, and b_alpha in M_{alpha+1} splitting them. For independence the z_alpha should cohere along a stationary set of alpha of cofinality omega1. But z_alpha is not determined by any B cap M_beta, beta < alpha, so
  pressing down does not apply. Coherent Shapirovskii maps fix the free coordinates only, not the fibres, and by A7 (property-I-2.md) all the splitting can happen in the fibres. Missing lemma: coherent choice of the z_alpha. PFA was considered only through this chain; no proper poset was found that would give more.
* The first approach on this side that seems worth continuing: combine Proposition F with the diagonal remark, that is, study the G_delta set of q near p0 that a single set must split, along a chain as in (c).

**Recorded time.** First session 23:42-00:04, this one from 00:05; the end is given in the last line. The two sides were worked on in the same intervals. The owner's requirement of 30 minutes on *each* side is **not met**, so by that rule the question should not yet be listed as open.

End of this session: Wed Dec 23 00:25:31 UTC 2026.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
