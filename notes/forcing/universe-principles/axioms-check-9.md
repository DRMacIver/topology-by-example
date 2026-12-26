# Hostile check of `axioms-5.md`: Theorems P1 and P2 (Tr in cell 11P, T rows)

Labels: LEAN = declaration found in the library (statement read, not rebuilt); PROVED = proof given here in full; STANDARD = textbook fact used without proof; PUBLISHED = named paper.
MHD = Moore, Hrusak, Dzamonja, Parametrized diamonds. FS = Farah, Shelah, Trivial automorphisms (arXiv 1112.3571). BRL = every real a of the model has omega1^(L[a]) < omega1.

## 0. Errors first, and verdicts

**E1 (2.3, FALSE as written).** "Let the first omega1 iterands of each interval [omega1 i, omega1 i + omega1) be random": the interval has length omega1, so all iterands are random. The posets that capture an automorphism never occur, and the
stationary sets are destroyed, not "undisturbed". *Repair:* random forcing at every alpha with cf(alpha) != omega1; the Farah-Shelah assignment only at cf(alpha) = omega1. Then [delta, delta+omega) is random for every countable limit delta, and so are all omega1 i + j, 0 < j < omega1.

**E2 (MHD 6.8, used through 6.6 and 6.11 for Pa and for the Q-set argument; the printed lemma is FALSE).** It says that the suborder P' of conditions with trivial first coordinates (names may use the first coordinates below) is completely embedded.
Counterexample, length 2: iterands P(2)+ x Q, a and a* incompatible in Q. Let p = ((1,1),(1,a)) and p' = ((1,1),(1,c)), where c is the name with c = a if the first bit is 0 and c = a* if it is 1. In P a common
extension is got by setting the bit to 0, so they are compatible. In P' the bit stays free, so the second coordinate of a common extension would be forced below a and below a* when the bit is 1: they are incompatible. *Repair:* Theorem D (section 3) and the flip argument (section 4). Neither MHD 6.6 to 6.12 nor a factorisation V[G] = W_0[f] is used.

**E3 (1.1, 1.3).** With b(l) only above the number of functions below 2^(2^f(n)) the poset does not satisfy the hypotheses of `localizesIn_iteration`: that theorem wants a class of bounds closed under b -> 2^b. The widths w^h were not fitted either. *Repair:* towers of growing height in b(l), section 2.1.

**E4 (1.1 "incompatibility is Borel": FALSE, not needed).** "The finitely branching tree U contains a condition" is Sigma^1_1-complete. Given a tree W on omega, let a node of U_W carry a state (w,n), w in omega^(<omega), start (empty,0). Its successors are of two kinds, each kind having b(l)^|w| members
(at levels where this is possible): "wait", with new state (w,n+1), always present; "exit", with new state (w^n,0), present iff w^n is in W. U_W contains a condition iff along some subtree |w| tends to infinity, iff W has an infinite branch. (If W is well founded every branch of U_W has bounded |w|; a condition has a branch, and its norms
are at most |w|+1 there.) U_W is an intersection of two conditions: add at each node a big set of new successors to one, and a disjoint one to the other. What the proofs need is only that Q and its order are computed from the set of reals.

**E5 (2.2; also FS 4.4 and `axioms-check-6.md` 5.1).** That "p forces psi", psi Borel, is Delta^1_2 is not proved by the printed argument: "in some candidate model" does not transfer, because a stronger condition need not be in that model. Only "in all candidate models" is justified, which is Pi^1_2. With Pi^1_2 clauses inside, the ideal K of 2.2 is Sigma^1_3 as printed, and (M1)
does not apply to it. *Repair:* 5.3 to 5.6: a different definition of K, with a negated forcing clause, is Sigma^1_2.

**E6 (2.1, 2.3).** Properness of the creature posets Q_x for countable models and the finite-decision property rest on a theorem of Roslanowski and Shelah that nobody here has read. *Repair:* use groupwise Silver forcing S_I (FS 6.1) instead; all that is needed is proved in 5.1.

**E7 (1.4, too pessimistic).** The "stops" for the rows S and Q of 11P are stops of the diamond method only. The library's line preservation makes all six rows of 11P with ~Tr reachable by one new lemma: section 7. EXPECTED, not proved here.

| Claim | Verdict |
|---|---|
| Lemma 1, fusion, proper, bounding, ground reals meagre | CORRECT |
| Lemma 2 | CORRECT; the parameters must be those of 2.1 |
| "incompatibility is Borel" | FALSE, not needed (E4) |
| Lemma 3 (Souslin trees, one step) | CORRECT |
| Souslin trees through the iteration (Miyamoto not read) | CORRECT: PROVED in 2.4, and LEAN `souslin_iteration_of_step` |
| preservation of localisation, ~Tr | CORRECT AFTER REPAIR (E3; 2.3) |
| partition (Pa) in P1 | CORRECT AFTER REPAIR (E2; section 3) |
| no uncountable Q-set | CORRECT AFTER REPAIR (E2; section 4); trivial in the power row |
| 13 values, 2^aleph1 > c (power), = c (plain) | CORRECT (2.5) |
| **Theorem P1**, power T and plain T | **CORRECT AFTER REPAIR**, repaired in full |
| Lemma I | CORRECT AFTER REPAIR (its main step was only cited; 5.1, 5.2) |
| 2.2, end of the proof without a measurable | CORRECT AFTER REPAIR (E5; 5.3 to 5.6) |
| 2.3, arrangement of the iterands | FALSE as written, repaired (E1) |
| **Theorem P2** and both rows, from an inaccessible | **CORRECT AFTER REPAIR** (E1, E2, E5, E6) for the iteration of section 5; not checked for the original Q_x |

No GAP remains. P2 is a long argument in a changed form: a fresh reader should check 5.1 and 5.6 before `checked: true`.

## 1. Conventions

*Fusing poset:* a poset with relations <=_n contained in <= such that (a) if p_(n+1) <=_n p_n for all n, there is q with q <= p_n for all n; (b) for every p, n and name tau of an ordinal there are q <=_n p and a finite set A with q forcing tau in A.
Fusing posets are proper and omega^omega-bounding.
Iterations have countable supports. For a finite set F of coordinates p' <=_(F,n) p means: p' <= p and p'|beta forces p'(beta) <=_n p(beta) for beta in F. If p_(k+1) <=_(F_k,n_k) p_k, with F_k increasing, n_k strictly increasing and the union of F_k equal to the union of the supports, there is a lower bound, with this union as support (apply (a) at each coordinate).

**Lemma F (PROVED).** Let P_alpha be an iteration of fusing posets, p in P_alpha, F finite, n in omega, tau a name of an ordinal. There are p' <=_(F,n) p and a finite A with p' forcing tau in A.
*Proof.* Induction on |F|. F empty: decide tau. Otherwise let beta = max F. In V^(P_(beta+1)) there is a tail condition below p|(beta,alpha) that decides tau; so there are names r of it and sigma of the value, with sigma a P_(beta+1)-name of an ordinal. In V^(P_beta), by (b), there are q <=_n p(beta) and a finite set A* of ordinals with q forcing sigma in A*. The set A* is an element of V, so it is coded by an ordinal.
Apply the hypothesis to p|beta, F cap beta and A*: we get p'|beta and finitely many candidates for A*. Let A be their union and p' = p'|beta ^ q ^ r. QED

## 2. Theorem P1

### 2.1 Parameters (replaces those of 1.1)
T_k(m) is the tower with k twos and m on top. Recursively in l >= 1, with N_0 = 0: w(n) = max(2, product of F(m), m < l) for n in [N_(l-1),N_l); then f on this interval with f(n) >= l w(n)^l + n; then b(l) > product over n < N_l of T_l(f(n)); then F(l) = b(l)^(l+1). (N_l = l will do.) All are primitive recursive.
norm_l(X) = log|X| / log b(l). Conditions: subtrees T of the tree of all t with t(m) < F(m), nonempty, without end nodes, such that for each k the successor sets of all nodes of level >= some m_k have norm >= k. (A stem is not needed: finitely many levels are unrestricted.) Full tree: norm l+1.
*Bigness:* a colouring of X with at most b(l) colours has a class of norm >= norm_l(X) - 1. One point can be removed at the cost 1 if the norm is >= 2.
Bounds: B = {g in V : for some k, g <= T_k o f at almost all n}. It is closed under g -> 2^g. Widths: c is *wide* if there is h -> infinity with w^h <= c at almost all n. If c is wide, so is r = max(1, floor(c^(1/4))): r >= w^(h/4) - 1 >= w^(h/4 - 1) when h is large, as w >= 2.

### 2.2 One step
**Lemma 1 (PROVED).** Let the norms of T be >= k+1 at all levels >= m, and let D be open dense. There is T' in T with the same nodes up to level m, norms >= k at all levels >= m, and a level L such that T'_t (the part through t) is in D for each t of level L.
*Proof.* Call t in T of level >= m good if the claim holds for T_t above t. If the good successors of t have norm >= norm(t) - 1, then t is good: take the maximum of the finitely many levels; openness of D allows going up. So a node that is not good has, by bigness with two colours, a set of successors that are not good of norm >= norm(t) - 1.
If t0 were not good we get a condition U with stem t0, all of whose nodes above t0 are not good, with norms >= the old ones minus 1. Take S in U with S in D, and s in S beyond which the norms of S are >= k. Then S_s in D witnesses that s is good, with L the level of s. Contradiction. So all nodes of level m are good, and we take the union of the trees obtained for them. QED
*Fusion:* let L_n(T) be the least level from which the norms of T are >= n+2. Put S <=_n T if S is in T, has the same nodes up to level L_n(T), and norms >= n+1 from this level on. By Lemma 1 (with D the conditions deciding tau) (b) holds; (a) holds with q the intersection. So Q is fusing.

**Lemma 2 (PROVED).** Let g be in B, x a name with x(n) <= g(n), T a condition. There are T' in T and l_0 such that for l >= l_0 each node of T' of level l decides x|N_l.
*Proof.* Say g <= T_k o f above n_0. Take l_0 >= k with N_(l_0) > n_0, large enough that the norms are >= 3 from l_0 on; by Lemma 1 with n = 0 for the name x|N_(l_0) and by passing to one node we may assume that x|N_(l_0) is decided. For l >= l_0 the number of possible values of x|N_l is < b(l), as T_k <= T_l.
By the fusion we may assume that there are levels G(l) >= l whose nodes decide x|N_l. Fix L > l_0. Go down from level G(L) to level l_0. At a node of level m keep a class of successors for which the value of x|N_min(m,L), already determined at the successor, is the same. (Values at the node t of level m+1 are of x|N_min(m+1,L), which contain x|N_min(m,L).) There are at most b(m) colours. The cost is 1, once at each level.
We get a finite tree T^L of height G(L), in which each node of level m in [l_0,L] decides x|N_m (in T_t, for t in T^L). By Koenig's lemma there is a tree T' such that for each j there are infinitely many L with T' and T^L equal up to level j. The norms of T' are >= those of T minus 1, so T' is a condition. If t in T' has level l, choose L >= l such that T^L and T' agree up to G(l). All extensions of t in T' of level G(l) are in T^L and decide x|N_l;
in T^L they all give the same value. So T'_t decides x|N_l. QED
*Consequence.* For n in [N_(l-1),N_l), l > l_0, there are at most (number of nodes of level l) <= w(n) values. For n < N_(l_0) there is one. So x is caught everywhere by a ground slalom of width w, 1 at the start. If c is wide and c >= 1 everywhere, choose l_0 with w <= c beyond: width c. So Q localises for (wide, B).

*Meagre.* Let y be the generic branch. For z in V, z(l) < F(l), remove z(l) from the successors of nodes of level l. So y(l) != z(l) for almost all l. The set of such z is meagre in the product of the F(l), a perfect compact zero-dimensional space with a homeomorphism to 2^omega in V. So 2^omega cap V is meagre after Q. CORRECT.

**Lemma 3 (PROVED).** A fusing poset P which, with its <=_n, is defined from the set of reals (and a parameter) by a definition for which "fusing" is a theorem of ZFC, preserves Souslin trees.
*Proof.* Let S be Souslin (normal), A a name of a maximal antichain. *Claim:* for p, n, s_0 there are q <=_n p, s >= s_0 with q forcing "s is above a member of A". Force with S below s_0 to get a branch b. V[b] has no new reals, so P is the same poset there and is fusing in V[b]. If G is P-generic over V[b], then b is S-generic over V[G], so b meets A[G].
So there is in V[b] a name a of a member of A in b, and there are q <=_n p and a finite subset E of b with q forcing a in E. So q forces over V[b] that E meets A; since each condition below q is in a filter generic over V[b], q forces this over V too. Let s in b be above E and s_0. This proves the claim.
Let N be a countable elementary submodel with everything, delta = N cap omega1, S_delta = {t_0,t_1,...}. Given p_n in N, the set of all s for which there is q <=_n p_n in the claim is open, dense and in N. S is Souslin, so t_n is generic over N, and some s < t_n is in this set. Take p_(n+1) in N for it. The fusion q forces that each t_n is above a member of A of level < delta. So A is countable. QED
P(2)+ x Q, random forcing and S_I satisfy the hypotheses. (P(2)+ x Q: two conditions of Q treated one after another.)

### 2.3 Localisation through the iteration, with the widths
**Theorem L (PROVED; LEAN `CreatureQSet.localizesIn_iteration`).** If all iterands are proper and localise for (wide, B), so does the iteration: for c wide with c >= 1, g in B, every x <= g of V[G] is in a slalom of V of width c.
*Successor.* (All pairs of stages are treated alike; V is the model of the lower one.) Let r be wide with r^2 <= c. x is in a slalom Y of V[G_alpha] of width r. Y is a function with Y(n) a subset of g(n)+1, so bounded by 2^(g+1), which is in B; it is in a slalom of V of width r. The union has width r^2.
*Cofinality omega.* Let e be wide with e^4 <= c. Let p force x <= g. Let N be a countable elementary submodel with all parameters, alpha_n cofinal in N cap alpha. Choose in N a decreasing sequence p_0^k below p with p_0^k forcing x|k = x_0|k; so x_0 is in V. Enumerate as S_0, S_1, ... all slaloms in N cap V of width e^3, with S_0 = {x_0}, and let T(i) be the union of S_m(i), m < e(i). T is in V, of width <= e^4 <= c, and each S_m is contained in T at almost all i.
We build p_n in N (names), and q_n generic for P_(alpha_n) with q_n forcing: p_n|alpha_n in G, and x_n in N[G_(alpha_n)] is an "interpretation" of x below p_n, that is x_n is the function computed from a decreasing sequence p_n^0 >= p_n^1 >= ... in N[G_(alpha_n)] below p_n with p_n^k forcing x|k = x_n|k; and x_n is in T everywhere.
*Start:* x_0 is in T everywhere, as S_0(i) is contained in T(i) for all i.
*Step.* Work in V[G_(alpha_n)]. For each k consider in the poset P_(alpha_(n+1))/G_(alpha_n) the conditions below p_n^k. There an interpretation y_k of x below p_n^k exists, with y_k|k = x_n|k. By the induction hypothesis for alpha_(n+1) (applied to V[G_(alpha_n)] as ground; the theorem is proved by induction for all pairs of stages) there are r_k <= p_n^k|alpha_(n+1) and a slalom S_k in V[G_(alpha_n)] of width e with r_k forcing y_k in S_k. The sequence is in N[G_(alpha_n)].
Choose k_0 < k_1 < ... in this model with at most e(i) of the k_j <= i, where k_0 is as large as we like. S**(i) = union of S_(k_j)(i), k_j <= i, has width e^2. By the induction hypothesis for alpha_n and the bound 2^(g+1), it is contained in some slalom of V of width e^3, which is in N; so S** is contained in T at all i >= m for some m.
Choose j with k_j >= m, n+1. Below r_(k_j) let x_(n+1) = y_(k_j). It equals x_n below k_j, so it is in T there; for i >= k_j it is in S_(k_j)(i), in S**(i), in T(i). Let q_(n+1) be generic below r_(k_j) extending q_n, and p_(n+1) a term of the interpretation which also lies in the n-th dense set of N and decides x|(n+1).
In the end q forces x|(n+1) = x_(n+1)|(n+1) for all n, so x is in T.
*Uncountable cofinality:* no new reals. QED

**~Tr.** Put w'(n) = max(1, w(n)^l) for n in [N_(l-1),N_l); it is wide. Let b = T_3 o f, in B. As k w'(n) <= l w(n)^l <= f(n) for l >= k, 2^(2^(k w')) <= b at almost all n, for every k. V satisfies CH, so there are aleph1 slaloms in V, and they catch all functions <= b of V[G]. This is `SetTheory.OneBoundLocalization`. LEAN: `RemainderSlaloms.exists_not_isTrivial_of_oneBoundLocalization`
gives an autohomeomorphism of the remainder that is not trivial, i.e. the negation of `UniverseProperty.Tr`; it is the rule `LB => ~Tr` in `notes/forcing/universe-principles.yaml`. So the refutation is by a rule of the repository. Lemma 3.2.1 of `axioms.md` applies as well.

### 2.4 Souslin trees through the iteration
**Theorem S (PROVED; LEAN `PartitionForcing.Different.souslin_iteration_of_step`; Miyamoto's paper was not accessible to me and is not needed).** If all iterands are proper and preserve that S is Souslin, so does the iteration.
*Proof.* (i) If P is proper and preserves S and q is (N,P)-generic, then q forces every t in S_delta, delta = N cap omega1, to be S-generic over N[G]: a maximal antichain in N[G] is countable, so bounded below N[G] cap omega1 = delta.
(ii) Limit alpha. Let A be a name of a maximal antichain, p in P_alpha, N as usual, alpha_n increasing and cofinal in N cap alpha, and (D_n,t_n) an enumeration of all pairs of a dense open D in P_alpha x S, D in N, and t in S_delta. Build q_n generic for P_(alpha_n), q_(n+1)|alpha_n = q_n, and names p_n in N with p_n|alpha_n in G. Given p_n, in N[G_(alpha_n)] the set of s in S such that some p' <= p_n has p'|alpha_n in G and (p',s) in D_n
is dense and open. By (i) and the induction hypothesis t_n has a predecessor s in this set; let p_(n+1) in N be a corresponding p'. The limit q forces all p_n into G, so it is N-generic. With D = {(p',s): p' forces s above a member of A} each t in S_delta is above a member of A, so A is bounded below delta. The same proof works for every cofinality. QED

### 2.5 The models and the 13 values
Ground: LEAN `exists_ctm_ch_large_power` (CH, a binary Souslin tree, no injection of P(omega1) into omega2; so diamond is not needed). Plain row: a ground with CH, 2^aleph1 = aleph2 and a Souslin tree; or collapse 2^aleph1 to aleph2 over the final power model (LEAN `exists_extension_powerAleph1EqContinuumIn`; conditions of size aleph1, no new aleph1-sequences).
P: length omega2, all iterands P(2)+ x Q. Proper; under CH the intermediate stages satisfy CH and P has the aleph2-c.c. (STANDARD; LEAN through `AllPic`). So cardinals are preserved.

| Property | Value | Reason |
|---|---|---|
| BN (CH) | F | new reals at each of omega2 stages: c = aleph2 |
| X (2^aleph1 > c) | T power, F plain | power: 2^aleph1 >= aleph3 in V, cardinals are preserved, c = aleph2. Plain: nice names, aleph2^aleph1 = aleph2 |
| D (s = aleph1) | T | s <= d |
| C (t > aleph1) | F | t <= b |
| Hu (b > aleph1) | F | b <= d |
| Me (d > aleph1) | F | omega^omega-bounding over a CH model |
| R (cov(M) > aleph1) | F | cov(M) <= d |
| M (non(M) > aleph1) | T | aleph1 reals are in some V[G_alpha], and the next Q makes these meagre |
| E (no uncountable Q-set) | T | power: a Q-set of size aleph1 gives 2^aleph1 <= c. Plain: section 4, or the collapse adds no aleph1-sequences |
| Z (Borel conjecture) | F | it implies b > aleph1 |
| Co (MA(aleph1)) | F | there is a Souslin tree |
| O (Souslin's hypothesis) | F | 2.4 |
| Pa (partition) | T | section 3 |

So s = b = d = cov(M) = aleph1 < non(M) = c = aleph2. All 13 agree with the T rows of 11P (`realised_random_power`, `realised_random`). Tr is false in both rows; for the collapse: no new reals and the same omega1, so OneBoundLocalization stays (LEAN `SameReals.oneBoundLocalizationIn`). **P1 is proved.**

## 3. The partition survives: Theorem D (replaces MHD 6.6 to 6.12)

Hypotheses: V satisfies CH; P is an iteration of length omega2 of fusing posets of the kind above; for each countable limit delta the iterands at delta + n, n < omega, have a free bit (P(2)+, or the first bit of the random real).
In V fix e_delta : omega -> delta bijective and a Borel surjection H : 2^omega -> omega^omega. In V[G] let g_delta : delta -> omega be H(bits at delta, delta+1, ...) o e_delta^(-1).

**Theorem D (PROVED).** In V[G], for every f : omega1 -> omega there is an indecomposable delta > omega with f|delta <= g_delta everywhere.
*Proof.* Let p force f to be a name of such a function. Let N be countable elementary with p, f, P; delta = N cap omega1; e = e_delta. Inside N, by Lemma F, build p_(n+1) <=_(F_n,n) p_n, p_n in N, with F_n finite, increasing with union N cap omega2, such that p_(n+1) forces the n-th name of an ordinal in N into a finite set (a subset of N), and f(e(n)) into a finite set with maximum b(n).
(f(e(n)) is a name in N as e(n) < delta.) Let q be the fusion: q <= p is N-generic, supp q is contained in N, b is in V, and q forces f(e(n)) <= b(n) for all n. As N cap omega1 = delta, supp q does not contain delta + n. Choose z in 2^omega with H(z) = b and add to q the conditions "the bit at delta + n is z(n)". This condition forces f|delta <= g_delta. QED

**Corollary (PROVED; the argument is that of MHD 7.6, which I read and found correct).** In V[G], omega^omega is a union of aleph1 disjoint nonempty compact sets, and [0,1] is a union of aleph1 disjoint nonempty closed sets.
*Proof.* For C closed and y not in C let Delta(y,C) be the least m such that no member of C extends y|m; Delta = infinity on C. {y : Delta(y,C) <= m} is clopen. Let C_delta be empty unless delta > omega is indecomposable, and then
C_delta = {y : y(n) <= g_delta(n) for all n, and Delta(y,C_xi) <= g_delta(omega + xi) for all xi < delta}. It is compact, and disjoint from C_xi, xi < delta. Suppose y is in no C_xi. Let f(n) = y(n), f(omega + xi) = Delta(y,C_xi). By Theorem D some delta has f|delta <= g_delta, so y is in C_delta. Contradiction.
Uncountably many C_delta are nonempty, as omega^omega is not sigma-compact. The irrationals of [0,1] are homeomorphic to omega^omega; add the rational points as singletons. QED
Pa in Lean is "every uncountable cofinite space has a nonconstant path", equivalent to this partition: a nonconstant path into a cofinite space of size aleph1 has at least two, so by Sierpinski uncountably many, closed fibres; conversely a partition gives the map. The truth value is T here, as the row requires.

## 4. No uncountable Q-set: the flip (PROVED; replaces the use of MHD 6.11)

Let X = {x_i : i < omega1} be in V[G_alpha]; aleph1 reals always are. Take V[G_alpha] as the ground model. For i < omega1 let beta_i be the i-th coordinate >= alpha with a free bit (in P2: alpha+1+i). Let A = {i : the bit at beta_i is 1}. Suppose p forces that c codes an F_sigma set F_c with X cap F_c = {x_i : i in A}.
Let N be countable with p, c, X, and delta = N cap omega1. Let q <= p be N-generic with support in N, as in Theorem D; beta_delta is not in N, since i -> beta_i is in N. Let G contain q. Let G* be G with the bit at beta = beta_delta flipped. Flipping is an automorphism of the iterand (x -> x + (1,0,0,...) for random forcing).
V[G_(beta+1)] = V[G*_(beta+1)], and the later iterands are given by one definition with codes in V, so the tail is the same poset over the same model; G* is generic. q is in G*, as beta is not in its support.
*N cap G = N cap G*.* By induction on gamma in N cap omega2 (N cap G_gamma = N cap G*_gamma): for p' in N and coordinate gamma != beta, p'(gamma) is a name in N of a condition, which is coded by a real; by genericity over N its digits are decided by members of N cap G_gamma, so it has the same value for both; and G(gamma) = G*(gamma).
So c[G] = c[G*], again since c is a name of a real in N. But delta is in exactly one of A[G], A[G*], while x_delta in F_c is the same statement. Contradiction. QED
This uses only that posets are definable with ground codes, and not 2^aleph1 > c. The manuscript's own argument (f in W_0[f] \ W_0) is right if MHD 6.11 holds; its proof goes through the false 6.8.

## 5. Theorem P2

**The iteration.** V satisfies CH and BRL. For an interval partition I = (I_n) let S_I be the set of partial f : omega -> 2 whose domain is disjoint from infinitely many I_n ("free" intervals), ordered by extension. R is random forcing (Borel sets of positive measure in 2^omega). Fix in V disjoint stationary sets E_* and E_I (I an interval partition in V; there are aleph1) of ordinals < omega2 of cofinality omega1.
P has length omega2, with S_I at the stages in E_I and R at all others. This proves the theorem for this iteration, which is all the row needs.

### 5.1 The posets, and generic conditions over arbitrary countable models
*S_I is fusing.* We may assume that all intervals of f which are not free are contained in dom f. f' <=_n f: f' extends f and the first n free intervals of f stay free. (a) is clear. (b): let J be the union of the first n free intervals and t_1,...,t_m all functions J -> 2. Put f_0 = f; given f_(i-1), let g extend f_(i-1) with t_i and decide tau; f_i = g restricted to the complement of J. Then f_m forces tau into m values.
*R is fusing.* p' <=_n p: p' in p and mu(p \ p') <= 2^(-n-2) mu(p). (a): the intersection has positive measure. (b): countably many disjoint pieces decide tau; finitely many have almost full measure.
**One step (PROVED).** Let M be a countable transitive model of enough of ZFC, p in M a condition (I in M). There is q <= p such that q forces the generic real to be generic over M for the poset of M. For R: remove from p all null sets coded in M. For S_I: a fusion in V with p_n in M, where p_(n+1) <=_n p_n and all fillings of the first n free intervals give members of the n-th dense set of M.
The filter given by x is {f in M : f contained in x}; for f, g in it the conditions h of M which extend f and g, or contradict one of them, are dense: if h is compatible with f as a function and h union f is not a condition, almost all free intervals of h meet dom f, and h can be extended to contradict f at one point. So the filter is directed. For models M[g] the same holds: the definition of the posets is absolute.

**Lemma C (PROVED).** Let S be a countable set of coordinates, M a countable transitive model (of enough ZFC) in which the order type of S is countable and in which the sequence of labels and codes along S is an element. Let P^S be the iteration along S, and p~ in (P^S)^M. There is q in P with support in S that forces (g_i : i in S) to be (P^S)^M-generic over M, with p~ in its filter.
The same holds if S has in M an uncountable order type but supports are countable in M (for collapses of elementary submodels).
*Proof.* Induction on b <= sup S, for the statement: if a < b, q_a in P_a forces g|a to be generic over M and p* is a name of a member of (P^(S cap b))^M with p*|a in the filter of g|a, then there is q_b with q_b|a = q_a that forces g|b to be generic over M and p* into its filter. Coordinates outside S get the trivial condition. Successor: the one-step fact in V[G_a] for the countable transitive model M[g|a].
Limit: choose a_n cofinal in S cap b, and an enumeration of the dense sets of (P^(S cap b))^M in M. Build q_n and names p_n of conditions in M with p_n|a_n in the filter of g|a_n; in M[g|a_n], by genericity, there is p_(n+1) <= p_n in the n-th dense set with p_(n+1)|a_n in the filter; then apply the hypothesis to a_n, a_(n+1), p_(n+1)|a_(n+1).
q = union of the q_n. It forces p_n|a_m into the filter for all m >= n, and so all p_n. QED
By this lemma applied inside a model V', it holds also for P^S in place of P.

**Names.** Let y be a P-name of a real, p in P. Take a countable elementary N0 of H(theta) with y, p, P; let S = N0 cap omega2, Nb its transitive collapse, yb, pb the images. By Lemma C for M = Nb (inside "P^S of V") there is p~ in P^S below pb that is Nb-generic. (*) If G is P-generic and the filter of g_S contains p~, then g_S is generic over Nb, p is in G, N0 cap G is N0-generic, and y[G] = yb[g_S].
Indeed, by induction along S, the values of conditions of N0 at each coordinate are computed from g_S as in Nb.

### 5.2 Lemma I (PROVED): BRL holds in V[G] and in every V[G_xi]
Let y be a name of a real, p a condition, and Nb, S as above. Let b in V be a real coding Nb, S and the labels. In L[b], Nb is countable. omega1 = omega1^V is inaccessible in L[b]: it is regular, and if z is a real coding eta < omega1, the successor cardinal of eta in L[b] is at most omega1^(L[b,z]) < omega1 by BRL; L[b] satisfies GCH. So the size mu of P^S as computed in L[b] (conditions being nice names) is < omega1.
Choose p~ in L[b] by Lemma C applied in L[b] to Nb. Let M = L_gamma[b], gamma < omega1 a regular cardinal of L[b] above 2^mu. M is countable in V. By Lemma C in V there is q forcing g_S to be generic over M with p~ in its filter. M contains all subsets of P^S in L[b], so g_S is generic over L[b]. By (*) q forces p in G (so p is compatible with q) and y = yb[g_S] in L[b][g_S].
So omega1^(L[y]) <= (mu^+)^(L[b]) < omega1^V = omega1^(V[G]). QED
The Levy collapse of an inaccessible kappa to omega1 satisfies BRL, as every real is in an extension by a poset smaller than kappa. Forcing with countable conditions afterwards (Add(omega1,1) for diamond, Add(omega1,omega3)) adds no reals and keeps BRL and CH.
**Consequence (STANDARD).** In V[G_xi] and V[G] all Sigma^1_2 sets of reals have the Baire property: for z a parameter, the reals Cohen over L[z] are comeagre, and by Shoenfield membership of such a real is decided by its Cohen condition. With uniformisation of Sigma^1_2 relations (Kondo), such relations have uniformising functions, on their domain, for which preimages of open sets are Sigma^1_2, so Baire measurable.

### 5.3 The complexity of forcing
Work in V' = V[G_xi] with the tail iteration, p~, yb and S as in "Names". Let psi(a,g) be a Borel statement. Then "p~ forces in P^S psi(a,g_S)" is equivalent to: for every countable transitive M containing a, p~ and the codes, M satisfies "p~ forces psi(a,g)". (If M thinks some p1 <= p~ forces the negation, Lemma C gives a condition below p1 forcing the negation. If p1 <= p~ in V' forces the negation, take M containing p1.) So it is **Pi^1_2** in a and the codes. No Sigma^1_2 form is claimed or used.
*Transfer.* If p forces psi(a,(y,g)) in P, then p~ forces psi(a,(yb[g],g)) in P^S: otherwise some p1 <= p~ forces the negation; Lemma C for M containing p1 and (*) give a condition of P forcing p in G and the negation.
Conversely if p1 <= p~ forces psi in P^S, some condition of P forces p in G and psi.

### 5.4 Set-up for an automorphism
Let Phi be a P-name of a lifting P(omega) -> P(omega) of an automorphism of P(omega)/fin. Triv1 is the set of a such that some continuous f : P(a) -> P(omega) has f(c) =* Phi(c) for all c in a. It is an ideal containing the finite sets (join two representations). By CH in the intermediate models, the aleph2-c.c. and closing off, there is a club of xi such that for cf(xi) = omega1 Phi|V' is in V' = V[G_xi] and (H(aleph1)^V', Phi|V') is an elementary submodel of (H(aleph1)^V[G], Phi).
"a is in Triv1" and "omega is in Triv1" are expressed in these structures.
**Fact T.** If a map has a Baire measurable lifting on P(a), it has a continuous one; if omega is in Triv1, Phi is trivial. The first: the lifting is continuous on a comeagre set, which contains all sets that agree with some t on infinitely many blocks of a suitable partition of a; let O, E be the unions of the odd and even blocks, t^O, t^E the parts of t; then c -> (f((c cap E) u t^O) cap Phi(E)) u (f((c cap O) u t^E) cap Phi(O)) is continuous and lifts Phi on P(a).
The second is Velickovic's theorem; I need not cite it: LEAN `Jcont_subset_Jca` (a continuous lifting gives a completely additive one) with `exists_perm_of_addMap`. The library also has `mem_Jcont_of_relComeager`, `mem_Jsigma_of_baireMeasurable`.

### 5.5 Triv1 is not meagre (FS 4.11, repaired)
Suppose it is meagre in V[G]. Then there is an interval partition such that no member of Triv1 contains infinitely many of its intervals (Talagrand, Jalali-Naini; STANDARD). As P is bounding, some I in V is coarser, i.e. each I_n contains one of the intervals; the same holds for I. Take xi in E_I in the club. In V' let x be the generic real of S_I at xi, y = Phi(x), p a condition of the tail that forces this and the elementarity, and p~, yb as in 5.3; S contains xi.
Let s be the first coordinate of p~, c the union of infinitely many free intervals of s with infinitely many other free ones left, d = Phi(c). For a in c let p~_a be p~ with s replaced by s united with the characteristic function of a on c. It is a condition below p~. By (*) and transfer, p~_a forces yb cap d =* Phi(a), as x cap c = a and Phi(x) cap Phi(c) =* Phi(x cap c).
Let Gamma = {(a,e) : a in c, e in d, p~_a forces yb cap d =* e}. It is Pi^1_2 by 5.3. By the previous line (a,e) is in Gamma iff e =* Phi(a) iff p~_a does *not* force yb cap d !=* e. So Gamma is also Sigma^1_2. By 5.2 it has a Baire measurable uniformisation on P(c), which is a lifting of Phi on P(c). By Fact T c is in Triv1. It contains infinitely many I_n. Contradiction. QED

### 5.6 omega is in Triv1 (replaces 2.2)
Take xi in E_* in the club; so x is a random real over V' (coordinate xi), y = Phi(x), p, p~, yb as before. For a in P(omega) let a be in K if there are b and a continuous f : P(a) -> P(b) such that
(i) f induces a homomorphism P(a) -> P(b)/fin with kernel fin; (ii) p~ does **not** force f(x cap a) !=* yb cap b.
(i) is Pi^1_1 and (ii) is Sigma^1_2 by 5.3. So K is **Sigma^1_2**.
*Triv1 is contained in K.* Let f represent Phi on P(a), b = Phi(a), values cut to b. Then y cap b =* Phi(x cap a) =* f(x cap a) is forced by p (f remains a representation by elementarity), so by transfer p~ forces equality.
*K is contained in Triv1.* Let a, b, f be as in the definition, and p1 <= p~ forcing f(x cap a) =* yb cap b. For u in Triv1 with a continuous representation f_u let
E_u = {z : f(z cap a) cap Phi(u) =* f_u(z cap u) cap b}. By (i) this is a Borel set closed under symmetric differences and finite changes. By Lemma C and (*) some condition of P puts p1 into the filter of g_S and p into G. It forces f(x cap a) cap Phi(u) =* y cap b cap Phi(u) =* Phi(x cap u) cap b, so x is in E_u.
x is random over V', so E_u has positive measure. By Steinhaus's theorem the subgroup E_u is open; being closed under finite changes it is dense, so it is everything.
Hence for every c in a and u in Triv1: f(c) cap Phi(u) =* Phi(c) cap Phi(u) cap b. Suppose the symmetric difference W of f(c) and Phi(c) cap b is infinite. Let v be infinite with Phi(v) =* W. By 5.5 and elementarity Triv1 is a nonmeagre ideal containing fin, so it contains an infinite u in v (otherwise Triv1 is contained in the meagre set of all z with z cap v finite). Then Phi(u) is infinite and almost contained in W, against the last formula.
So f(c) =* Phi(c) cap b for all c in a. If Phi(a) \ b were infinite, let c in a be infinite with Phi(c) =* Phi(a) \ b; then f(c) is finite, against kernel fin. So Phi(c) is almost contained in b and f(c) =* Phi(c) for all c in a. So a is in Triv1. QED
*Conclusion.* In V', K = Triv1 is Sigma^1_2, so it has the Baire property by 5.2; it is not meagre and is closed under finite changes, so it is comeagre by the 0-1 law. Then it meets its image under complementation: a and omega \ a are in it for some a, and so is omega. By elementarity omega is in Triv1 in V[G], and by Fact T Phi is trivial. QED
(The pressing-down argument at the end of 2.2 is also correct; elementarity makes it superfluous.) (M2) is not used, and the only use of the large cardinal is BRL.

### 5.7 The rows
Grounds: M a model with an inaccessible kappa (in the library: `isStronglyInaccessibleIn_of_isSupercompactIn` for the supercompact of Model 12), then Col(omega, <kappa), then Add(omega1,1) (this gives diamond, so a Souslin tree), then for the power row Add(omega1,omega3), which preserves the tree: sigma-closed posets preserve Souslin trees (proof of Lemma 3 with decreasing sequences: given p_n in N, the set of s such that some p' <= p_n forces s above a member of A is dense, so it contains some s < t_n). For the plain row first make 2^aleph1 = aleph2: collapse 2^aleph1 to aleph2 with conditions of size aleph1, before P. No step after the Levy collapse adds reals.
P is proper, bounding (5.1), aleph2-c.c.; so d = aleph1, c = aleph2. aleph1 null sets are coded at an earlier stage, so cov(N) = aleph2 <= non(M). This gives D, ~C, ~Hu, ~Me, ~R, M, ~Z, ~BN as in 2.5. ~O and ~Co: Lemma 3 and Theorem S. Pa: Theorem D with the free first bits of the random reals (delta + n is countable, so has cofinality != omega1). E: section 4 with beta_i = alpha + 1 + i. X as in 2.5.
All 13 values are those of 11P power T and plain T. Tr is true by 5.6.
The collapse of 2^aleph1 may *not* be done after P here: it adds new liftings (they are objects of size aleph2), and Tr need not survive. The manuscript's order (in the ground) is right.
Realisation: Levy collapse and an iteration of named posets over a transitive model defined in Lean; by the rule for paper entries that is a realisation "paper". It rests on a much stronger hypothesis in Lean than P2 needs.
FS Question 6.1 (whether large cardinals are needed) is not answered; I did not search whether 5.6 or Theorem P2 is in print, and make no claim about it.

## 6. What I read
Read: `axioms-5.md` complete; MHD section 6 (6.5 to 6.16) and 7.6; FS sections 1 to 6; the Lean statements named here. Not read: Miyamoto (Fund. Math. 142, 1993); Bartoszynski-Judah on (f,h)-bounding; Roslanowski-Shelah on creatures; Velickovic. None of them is needed after the repairs. STANDARD facts used without proof: aleph2-c.c. of these iterations under CH, Talagrand's criterion, Kondo, Shoenfield, Solovay's argument for the Baire property, Steinhaus, Sierpinski.
Nothing was compiled; lake, lint and pytest were not run. No tracked file was changed.

## 7. Order of lemmas for Lean, Theorem P1

**The library makes P1 shorter than the manuscript's plan.** The partition follows by line preservation (`Lines.closedPartitionIn`) instead of diamonds, and the numbers of the creature posets (`CreatureQSet.Params`, `Num`, `widths`, `Bound`) are already fitted for `localizesIn_iteration` and for OneBoundLocalization. So no diamond(d), free bits, flip, MHD or new arithmetic is needed. The creature poset itself cannot be used: its condition
`IsCond.right` consists of aleph1 many requirements, and the limit of an arbitrary fusion sequence can violate one of them, so `Fusing.fuse` fails. The new poset Q0 is that poset without `right` and with T = omega.
All directories are under `lean/TopologyByExample/Forcing/`.

1. *The poset.* For D : `CreatureQSet.Params M`, conditions = trees in `D.full` closed downwards, without end nodes, with `D.BigAt (lh t) n (nums (lab p t))` for all n beyond some level. Replace `Big` by its closure under supersets inside N_j (`MeasuredQSet.System` has no monotonicity in the set; `colour`, `remove` and `mono` pass to the closure). Model: `CreatureQSet/Poset.lean`.
2. *Decision (Lemma 1).* From `CreatureQSet/Decide.lean`: `IsTree.exists_glue`, `IsTree.good_of_succs`, `IsCond.exists_bad`, `IsCond.good`, `IsCond.exists_decide`, with the clause `right` and the hypothesis `Valid` deleted. Bigness is `BigAt.colour`.
3. *Codes.* Conditions as subsets of omega: `PartitionForcing/Different/{Code,Copy,Nice}.lean`, `isPicIn_code`, `niceSpec`, `supplies_niceSpec`.
4. *Fusion.* `PartitionTight.Fusing` for Q0: copy `PartitionTight/WideOrder.lean` (`level`, `Fuses`, `exists_fuse`) and `IsCoded.fusing` from `PartitionTight/Wide.lean`; `fin` is item 2, `fuse` the limit of trees. This is the main new work. Then `preservesLines_of_fusing` and `Supplies (spec) (PreservesLines ..)` as in `supplies_wide_preservesLines`.
5. *Proper and bounding:* as `widePoset_isProper`, `widePoset_exists_bounded`.
6. *Souslin trees (Lemma 3):* `PartitionForcing/Souslin.lean`, `souslin_of_bounded`, from item 2.
7. *Meagre:* `BigAt.remove`, then the pattern of `widePoset_makesMeagre`. No family and no `Avoiding`.
8. *Localisation (Lemma 2):* `Params.poset_localizes` without `right`, T = omega; the product hypothesis is `Bound.prod_le`, the count of nodes `Params.prod_le_W`.
9. *Iterate* (T row, power): `localizesIn_iteration` with `widths` and `Bound`, `Bound.pow`, `bound_P`; `souslin_iteration_of_step`; `AllPic.not_meagreUniformity`; `exists_lines`, `Lines.withParam`, `Lines.closedPartitionIn`; `not_closedPartitionIn_of_not_dominatingNumberEqAleph1In` gives d = aleph1; `AllPic.continuumEqAleph2In`, `AllPic.not_powerAleph1EqContinuumIn`. Ground: `exists_isGround true` (it has `ch`, `diamond`, `large`) or `exists_ctm_ch_large_power`.
10. `LocalizesIn.oneBoundLocalizationIn`, unchanged, as `widths` and `Bound` are unchanged.
11. *Profile and the plain row:* `InvariantValues.of_dominating`, `exists_withTree_of_power` with `SameReals.oneBoundLocalizationIn`. The proof of `exists_noPartition_splitting_tree` in `JointProfiles/SplittingNoPartition.lean` is the template: replace the alternation with promises by Q0 alone. Target: `(withTree power true false false false true false true).Holds N.carrier` and `OneBoundLocalizationIn N.carrier`, for power = true, false.
12. ~Tr: `OneBoundInternal.univ_iff`, `RemainderSlaloms.exists_not_isTrivial_of_oneBoundLocalization`.

Items 1 to 8 are changes of existing files, not new mathematics.
**EXPECTED extension to the other four rows of 11P with ~Tr (not proved here; to be checked).** Rows S: mix Q0 with `treePoset` by `souslinFree`, as in `UniverseProfile.realised_noSouslin_partition_uniformity` (`souslinFree_closedPartitionIn`, `preservesLines_of_totallyProper`) and with `slalom_of_totallyProper` for localisation, as in `exists_noPartition_splitting_noTree`. Rows Q: `withCodes` with Q0 as backdrop in place of wide trees, as in `PartitionQSet/Uniformity.lean`
(`withCodes_preservesLines`), with `codePoset_slalom` and `supplies_tree_slalom` for localisation. All ingredients other than Q0 are in the library.

## 8. Log
Second session (writing, library check for section 7), UTC 23 December 2026: 02:23:59 to 02:31:30. (First session, reading and proofs: ended before 02:23:59; its start was not kept.) No information from the memory notes was used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
