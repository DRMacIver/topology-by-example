# J and T, part 2

Codes, cells and labels as in `j-and-t.md`. "Lemma 6" is Lemma 6 there. PROVED HERE means a paper proof below that no second person has read. Nothing here is claimed to be new.

## 1. Not J in cell 10 with a Q-set (PROVED HERE)

**Theorem 7.** There are models with an uncountable Q-set, s = b = cov(M) = non(M) = aleph1, d = c = 2^{aleph1} = aleph2, in which J fails; one with a Souslin tree and one without.

The coding posets branch only at levels in the current member E_i of a second tower, by sets of labels with large norms. That the norms are used at all levels of E_i gives small slaloms (so cov(M) = aleph1).
That E_d has good gaps infinitely often, and only infinitely often, gives properness and keeps a Cohen real over the countable models (so non(M) = aleph1); this survives Miller forcing.

### 1.1 Numbers
From `Forcing/CreatureQSet/Numbers.lean` and `MeasuredQSet/System.lean` (read): numbers P_j (points), N_j (labels), C_j (colours), s'_j, relations r(j,d), subsets of P_j for d < N_j, and a notion "O is Big_j n" for sets O of labels, decreasing in n. For O write fix(O) for the set of p < P_j on which all d in O agree.
* the set of all labels is Big_j n for n <= j, and fixes no point; Big sets are nonempty and |fix(O)| <= f_j;
* *(colour)* if O is Big_j n+1 and is coloured with C_j colours, some homogeneous subset is Big_j n;
* *(prescribe)* if O is Big_j n+2, s a subset of P_j with 2|s| <= j, and g : s -> 2 agrees with the common value at the points of s cap fix(O), there is a Big_j n subset of O all of whose labels d satisfy: p in r(j,d) iff g(p) = 0, for p in s.

A *bound* is a function h in V with h(j) <= tower_a(P_j) for almost all j, for some a. If h is a bound, so are 2^h and products of finitely many bounds. For finitely many bounds the product of all values at the places j < e is at most C_e for almost all e, since C_e is a tower of height e over P_{e-1}.
A function w is *narrow* if for each n, w(j)^n <= s'_j for almost all j. Products of two narrow functions are narrow. The functions N_0...N_j f_j (j+1) and (j+1)^n are narrow. s'_j (j+1)^2 < P_j. A *narrow slalom* for h is a sequence of sets S(j) inside h(j) whose sizes are narrow.
Given countably many narrow slaloms for h there is a narrow slalom that contains each of them at almost all places (diagonal union with slowly increasing numbers of them).

### 1.2 The ground model
Assume GCH in V; for the T row let S be a Souslin tree of V. List in V, with index set omega1: all bounds h_i, and all narrow slaloms T_i, each for some bound. A *test* is F = (t,g,b) with t : omega -> 2^{<omega}, g : omega -> omega, b : omega -> omega1 and g(m) >= m + |t(m)|. List all tests F_v of V with index set omega1.
We construct E_i, A_i, c_i, S_i^l (l < i) for i < omega1:
* E_0 = omega, A_0 = empty. E_i is an infinite set of levels, decreasing modulo finite sets. A_i is a subset of the union Omega of the sets {j} x P_j, with sections A_i(j).
* (T1) n|A_i(j)| <= j for almost all j, for each n. (T2) For i <= i', A_i is almost inside A_{i'}, and A_{i'} \ A_i is almost inside the union of the {j} x P_j with j in E_i. It is infinite if i < i'.
* S_i^l is a narrow slalom for h_l that almost contains all T_v, v < i, that are slaloms for h_l.
* (T3) For i <= i' and l < y <= i, if h_l = P then (A_{i'} \ A_i) cap S_y^l is finite.
* Let e_0 < e_1 < ... enumerate E_i. The test F is *met* by (E_i,c_i) at n if there is m with e_n <= m < e_{n+1}, c_i contains the string t(m) from the place m on, m + |t(m)| <= e_{n+1}, and E_i \ (e_n + 1) is inside E_{b(m)} \ g(m). (T4) For limit i each F_v with v < i and all values of b_v below i is met by (E_i,c_i) at infinitely many n.
* (T5) Let f_v (v < omega1) list the functions from omega to omega in V. For limit i and v < i, e_{n+1} > f_v(e_n) for almost all n, where (e_n) enumerates E_i.

*Construction.* The S_i^l are diagonal unions. E_{i+1} = E_i. For limit i build e_0 < e_1 < ... with a finite set of promises "all later elements lie in E_x \ g". Given e_n, take the next task F_v (each occurs infinitely often), put m = e_n, let c_i continue from m on with t_v(m), and add the promise E_{b_v(m)} \ g_v(m).
Then e_{n+1} is an element of the finitely many promised sets above m + |t_v(m)| and above the values at e_n of the first n functions f_v, v < i; the intersection of the promised sets is infinite. The promises "all later elements lie in E_x", x < i, are put on the list of tasks as well, so E_i is almost inside each E_x, x < i.
A_{i+1}: add to A_i a point (j,p_j) for j in E_i, with p_j outside A_i(j) and outside the first n(j) of the countably many slaloms S_y^l, l < y <= i, h_l = P, where n(j) <= j tends to infinity slowly. For limit i take x_n increasing to i and A_i(j) = A_{x_n}(j) on a block of levels [L_n,L_{n+1}); choose L_n such that at levels >= L_n, for m < n and for the first n indices v < i with v <= x_n:
A_{x_m}(j) is inside A_{x_n}(j), n|A_{x_n}(j)| <= j, (A_{x_n} \ A_v)(j) misses the first n slaloms on the list for v, and is empty if j is not in E_v. Then (T1), (T2), (T3) hold. QED

### 1.3 Good models
Let W be an extension of V with the same omega1. W is *localised* if each function of W below a bound h lies, at almost all places, in a narrow slalom of V for h. If W is localised and X is a slalom of W, X(j) inside h(j), with sizes at most a narrow function of V, then X is almost inside a narrow slalom of V for h: apply localisation to the function j -> X(j), whose values are below 2^h, and take the union of those sets in the slalom whose size is allowed. (It is essential here that the bound for the sizes is in V.)

A countable elementary submodel N of some H(theta)^W containing the objects of 1.2, with d = N cap omega1, is *good* if
(G1) each test in N is met by (E_d,c_d) at infinitely many n; (G2) each function of N below h_l, l < d, lies in S_d^l at almost all places; (G3, T row) each s in S_d (level d of S) determines a branch generic over N.
If W is localised, (G2) holds for each N by elementarity, since the narrow slaloms of V in N are those with index below d. In V every N is good: the tests in N are the F_v with v < d; and S is Souslin. In (G3), S adds no new omega-sequences, so
(\*) N[b_s] has the same functions from omega to N as N.

A poset Q of W *has small slaloms* if there is a narrow w in V such that for each name f for a function below a bound h and each r in Q there are r' <= r and T in W with |T(j)| <= w(j) and r' forcing f(j) in T(j), for all j. If W is localised, W[G] is then localised.
Q *keeps good models* if for each good N with Q in N and p in Q cap N there is an N-generic q <= p that forces N[G] to be good.

*Commitments.* Let R be a poset in N. A commitment for R consists of finitely many names f_l in N for functions below h_{i_l}, i_l < d; a decreasing sequence (p_j) in N of conditions of R; functions f\*_l in N such that p_j forces f_l|j = f\*_l|j; and a number J0 with f\*_l(j) in S_d^{i_l}(j) for all j >= J0 and all l. R *keeps good models with commitments* if for each good N and commitment there is an N-generic q <= p_0 that forces N[G] to be good and f_l(j) in S_d^{i_l}(j) for all j >= J0 and all l.

**Lemma 15 (changing a commitment).** Let N be good, W localised, (p_j),(f\*_l),J0 a commitment, and (r_J) in N with r_J <= p_J. In N choose for each J a decreasing sequence below r_J that decides more and more of the f_l, with the resulting functions f^J_l. Then for all but finitely many J, r_J with this sequence, the f^J_l and the same J0 are a commitment.
*Proof.* X_l(j) = {f^J_l(j) : J <= j} has size at most j+1, which is narrow, so X_l is almost inside a narrow slalom of V in N, hence almost inside S_d^{i_l}. So for large J, f^J_l(j) is in S_d^{i_l}(j) for j >= J. For J0 <= j < J we have f^J_l(j) = f\*_l(j). QED

**Lemma 16.** Let W be localised, and let Q keep good models and have small slaloms. Then Q keeps good models with commitments.
*Proof.* In N choose for each J a condition r_J <= p_J and slaloms T_J^l with sizes at most w(j), such that r_J forces f_l(j) in T_J^l(j) for all j and l. Let X_l(j) be the union of the T_J^l(j), J <= j. Its size is at most (j+1)w(j), a narrow function of V, so X_l is almost inside a narrow slalom of V in N, hence almost inside S_d^{i_l}.
So for large J, T_J^l(j) is inside S_d^{i_l}(j) for j >= J, and for J0 <= j < J, f_l(j) = f\*_l(j) is forced by p_J. So r_J forces what is committed. Take a generic q <= r_J that forces N[G] to be good. QED

**Lemma 17 (limits).** Let P be a countable-support iteration of length a (a <= omega2) over V whose iterands are proper, keep good models and have small slaloms, over each localised intermediate model. Then for all x <= y <= a: V^{P_x} is localised, and P_{x,y} keeps good models with commitments in V^{P_x}, in the usual form (for N in V[G_x] of the form N_0[G_x]).
*Proof.* Induction on y. *Successor y = z+1.* Given a commitment for P_{x,y}, define in N[G_z] an interpretation: if J is the largest number with p_J|z in G_z, go on below p_J in a sequence that decides more of the names (if there is no largest one, keep f\*_l). These are P_{x,z}-names for functions f'_l, and p_J|z forces f'_l|J = f\*_l|J.
So (p_J|z), f\*_l, J0 is a commitment for P_{x,z} and the names f'_l. By induction we get q with f'_l(j) in S_d(j) for j >= J0, so in N[G_z] there is a commitment for Q_z with the same J0. Apply Lemma 16. V^{P_y} is localised, as Q_z has small slaloms.
*Limit y.* Take x = x_0 < x_1 < ... in N cofinal in sup(N cap y). As in the proof that properness is preserved, build q_n in P_{x,x_n}, q_{n+1} extending q_n, such that q_n forces N[G_{x_n}] good and that there is in N[G_{x_n}] a commitment for P_{x_n,y} with sequence (p^n_J), names f_0,...,f_{k_n} and numbers J_l (for finitely many different numbers J_l the lemmas hold in the same way: the values at places j < max J_l are decided by a late p_J).
*Going up* from x_n to x_{n+1} is as in the successor step, by the induction hypothesis for P_{x_n,x_{n+1}}. At x_n we also treat finitely many tasks, each by choosing in N[G_{x_n}] conditions r_J <= p^n_J and applying Lemma 15 (V[G_{x_n}] is localised by the induction hypothesis):
(a) a dense set D of N: r_J decides a member of D in the generic set. (b) A test name F and a number k: let r_m decide F(m). The function m -> F(m) so decided is a test in N[G_{x_n}], so it is met at infinitely many n', by some m as large as we like; for such m, r_m forces that F is met at n' >= k.
(c) a new name f for a function below h_l, l < d: choose a sequence that decides f; the resulting f\* is in S_d^l at almost all places by (G2). (d) T row: s in S_d and a name D for a dense open subset of S: for each J the set of u in S such that some r <= p^n_J forces u in D is dense, so it meets the branch b_s; the function J -> (r_J,u_J) is in N[G_{x_n}][b_s], hence in N[G_{x_n}] by (\*).
In all these steps we take J >= n in Lemma 15. Then the first condition of the new sequence forces f_l(j) = f\*_l(j), which is in S_d^{i_l}(j), for J_l <= j < n; as q forces these conditions into the generic filter, the commitments hold for all j >= J_l at the end.
The union q of the q_n is N-generic, forces (G1) by (b), (G3) by (d), and by (c) every function of N[G_y] below h_l lies in S_d^l at almost all places, and the commitment holds. Since S_d^l is a narrow slalom of V and each name lies in a good N (good N in V[G_x] are of the form N_0[G_x] with generic conditions, so there are enough), V^{P_y} is localised. QED

### 1.4 Miller forcing and Souslin trees
*Localisation, Miller.* Let f be a name for a function below h. By fusion we find T' <= T with an enumeration # of its splitting nodes by numbers, with #s < #s' if s is below s', and functions f^s, such that T'_s, cut to the successors with number > j, decides f|j = f^s|j, and f^{s'}|#s' = f^s|#s' if s' is a next splitting node above s:
for a splitting node s let T_{s,i} (i < omega) below the i-th successor decide f|i, thin out the successors so that these values converge to a function f^s, and continue, keeping only successors with late agreement. Then f(j) is in {f^s(j) : #s <= j}, a set of size at most j+1. So Miller forcing has small slaloms.
*Miller keeps good models.* Fusion in W of conditions of N: at the n-th splitting level treat below each successor t the n-th task separately. Dense set: extend. Test name F and k: in N let r_m <= T_t decide F(m) (m < omega). This is a test in N, so it is met at some n' >= k by some m; replace T_t by r_m. (G3): choose r and u in b_s as before. (G2) for N[G] follows from localisation. The result is N-generic and forces N[G] good, since every branch passes all splitting levels.
*Souslin trees as iterands.* They add no omega-sequences, so they have small slaloms, and any s in the d-th level of the tree is an N-generic condition; tests of N[G] are in N. In the T row they are not used.

### 1.5 The coding posets
Let W be localised with the same omega1 and CH. Let C = {c_x : x < omega1} be a club, c_0 = 0, and h_x : v_x -> 2, where v_x = A_{c_{x+1}} \ A_{c_x} (all in W). A label d at the place j is *right for x* if for all p in v_x(j): p is in r(j,d) iff h_x(p) = 0. Then:
(1) finite unions of sets v_x(j) have 2 times their size at most j for almost all j, and different v_x are almost disjoint; (2) v_x is almost inside the levels in E_i if i <= c_x; (3) v_x cap S_i^l is finite if l < i <= c_x and h_l = P. Note c_x >= x.

Q = Q(C,(h_x)) consists of the subtrees p of the tree of sequences (d_0,...,d_{j-1}), d_i < N_i, without end nodes, such that for some i < omega1 (an *index* of p):
(a) for each finite F inside omega1 and each n, at almost all levels j in E_i, each set succ_p(t), |t| = j, contains a Big_j n set of labels that are right for all x in F; (b) for each x, at almost all levels j not in E_i, all labels in succ_p(t), |t| = j, are right for x.
The order is inclusion. The full tree is in Q with index 0: all labels form a Big_j j set without fixed points, so *(prescribe)* with s = union of the v_x(j), x in F, gives (a).

**Lemma 18.** Let p in Q have index i, let i' >= i and let H be a finite subset of omega1. There is p' <= p in Q with index i' such that at almost all levels all labels in succ_{p'}(t) are right for all x in H.
*Proof.* Let F_0, F_1, ... be increasing finite sets with union {x : c_x < i'} u H (a countable set), H inside F_0. At a late level j in E_{i'} keep the labels of succ_p(t) that are right for H. At a late level j in E_i but not in E_{i'} keep one label right for F_n, where n = n(j) tends to infinity so slowly that (a) gives such labels. Elsewhere keep everything.
(a) holds for p' and F, since it holds for p and F u H. (b) is clear for x with c_x < i'; for the other x, v_x is almost inside the levels in E_{i'} by (2), so it is trivial. QED

**Lemma 19 (homogeneous trees).** Let p in Q have index i, let f_0,...,f_{k-1} be names for functions below bounds, and G a level such that for levels j >= G in E_i the sets succ_p(t) contain Big_j k+3 sets of labels right for a given finite set F of indices, and the product of the values of all the bounds at the places below j is at most C_j. There are heights H_0 < H_1 < ..., finite trees T_r inside p of height H_r and an infinite tree T_oo inside p, all containing the nodes of p of height G, such that for each r:
(i) at levels j >= G in E_i all sets of successors in T_r (below its top) and T_oo are Big_j k+2 sets of labels right for F; at levels j >= G not in E_i they have one element; (ii) T_{r+1} and T_oo have the same nodes up to height H_r; (iii) for each top node s of T_r there is p^+_s <= p_s (the part of p compatible with s) that decides f_l|H_r for l < k, and for G <= j < H_r the values f_l(j) so decided depend on s|(j+1) only, those with j < G on s|G only.
*Proof.* At levels j >= G in E_i first cut the sets of successors to Big_j k+3 sets of labels right for F. For a height H > G choose for each node s of p of height H a condition p^+_s <= p_s that decides f_l|H, with value u_s. Go down from e = H-1 to G. Suppose that for the nodes s' of height e+1 that are kept the values of f_l|(e+1) are the same for all kept top nodes above s'. For t of height e colour d in succ_p(t) by the values of f_l|e above t^d; if e is in E_i use *(colour)*, otherwise keep one label. Then the values of f_l|e are the same above t.
This gives a finite tree T(H) with (i) and (iii). As p is finitely branching, a subsequence of the T(H) converges to a tree T_oo; thin it out further to get (ii). QED

**Lemma 20.** Q has small slaloms with w(j) = N_0...N_j, and keeps good models.
*Proof.* Let N be good, Q in N, p in Q cap N. We build q <= p outside N. A *state* is a condition p_k in N, with an index i_k, a height G_k such that p_k has only one node of height G_k above each node of the part already fixed, the hypotheses of Lemma 19 hold for G_k, the first k names (in a list of all names in N for functions below the h_l, l < d) and the set F of the first k indices x < d, and at **all** levels >= G_k all labels in p_k are right for these x. (It is not enough to ask this at the levels not in E_{i_k}. At a level of E_{i_k} \ E_d the tree q below keeps labels of p_k which are not chosen again, and clause (b) for q asks that they are right.) Let (H_r),(T_r),T_oo, p^+ in N be as in Lemma 19.

*Functions in N.* For numbers m >= e >= G_k let r be least with H_r > m, and let Z be the set of nodes of T_r of height e+1. For each s in Z fix one top node s' of T_r above it. Go through the finitely many pairs (e,s), e <= m, s in Z = Z(e), one after the other, with a number m' that starts as m. For (e,s) take a condition below p^+_{s'} that lies in the first k+1 dense sets of a list of those in N, and, for the T row, for s_0,...,s_k (the first members of S_d) and the first k+1 names of dense open sets D of S in N, forces some u in b_{s_i} into D.
Then for each of the first k+1 names F of tests in N strengthen it to decide F(m') = (t',g',b'), and replace m' by m' + |t'|. Call the result p(m,e,s).
Let t(m) be the concatenation of the strings t' used, in order. Let b(m) be an ordinal above all indices of the p(m,e,s) and all b'; by Lemma 18, applied with the set H of the first k+1 indices, we may assume that all p(m,e,s) have index b(m) and that at almost all levels all their labels are right for these indices. Let g(m) be so large that it is larger than all m' and at least all g', H_r, that E_{b(m)} \ g(m) is inside all the E_{b'}, and that from the level g(m) on the p(m,e,s) satisfy what a state k+1 needs.
For the T row these choices are made in N[b_{s_0}][...]; one branch after the other, and they use only members of N; by (\*) (applied to each branch in turn, as separate functions of m, each chosen after the earlier ones) the functions are in N. So F_k = (t,g,b) is a test in N.
*Fixed points.* For m, e let p(m,e) be the union of the p(m,e,s), each cut to one node of height g(m), and let X_{m,e}(j), for j >= g(m) in E_{b(m)}, be the union of the sets fix(succ(t')), |t'| = j, over the trees T_r and T_oo that Lemma 19 (applied in N) gives for p(m,e): there T_oo and the only T_r with H_{r-1} <= j < H_r (put H_{-1} = 0). Let X(j) be the union of the X_{m,e}(j) with e <= m, g(m) <= j.
Its size is at most 2(j+1)^2 N_0...N_{j-1} f_j, a narrow function of V. So X is almost inside S_d^l, h_l = P; say from the level L on.

*The step.* By (G1) F_k is met at some n with e_n >= max(G_k,L), by some m, e_n <= m < e_{n+1}. Fix the part of q up to height e_n + 1 as Z(e_n), let p_{k+1} = p(m,e_n) and G_{k+1} = g(m). Since E_d \ (e_n+1) is inside E_{b(m)} \ g(m), there is no level of E_d between e_n + 1 and G_{k+1}, and all later levels of E_d are in E_{b(m)}.

*The limit.* Let q be the union of the parts fixed; it is below p and all p_k. We show that q is in Q with index d. Each late level j of E_d satisfies G_k <= j <= e_n for some k >= 1 (n as in the step k), it lies in E_{i_k}, and the sets succ_q(t), |t| = j, are those of the tree T_r of p_k with H_r > m >= j; so they are Big_j k+2 sets of labels right for the first k indices.
By Lemma 19 (ii) they are those of T_r with H_{r-1} <= j or those of T_oo, so their fixed points are in X^{k-1}(j), where X^{k-1} is the slalom X of the step k-1. As G_k is at least the number m of that step, which is at least its L, they are in S_d^l(j).
(a) Let F be finite. For x in F with x < d all labels are right at late levels. For the x in F with x >= d we have c_x >= d, so by (3) and (1) the union s of these v_x(j) misses S_d^l(j) and has 2|s| <= j, if j is late; so *(prescribe)* gives a Big_j k subset of labels right for all of F.
(b) Each x < d is among the first k indices for all late k. The labels of q at a level in [G_k,G_{k+1}) are labels of p_k, so they are right for x. For x >= d the set v_x is almost inside the levels in E_d, by (2).
*Generic.* q is N-generic: each dense set is met by the p(m,e_n,s), s in Z(e_n), and each branch of q passes one s. *(G1):* let F be a name of a test in N. At each late step k the condition through s decides F(m') = (t',g',b') for some m' with m <= m', m' + |t'| <= g(m) <= e_{n+1}. As F_k is met by m, c_d contains t(m) from m on, so it contains t' from m' on; and E_d \ (e_n+1) is inside E_{b(m)} \ g(m), so inside E_{b'} \ g'. So F is met at n, and there are infinitely many such n. (G3) is clear.
*Slaloms:* let f be the l-th name. For late j, f(j) is decided at the first step k at which j < H_r (and k > l) by the node s of q of height e_n + 1. If j <= e_n it depends on s|(j+1) only, otherwise on s. In both cases there are at most N_0...N_j values, and they form a slalom in W. (For H_r <= j < G_k the value depends on the node of height G_k, so on a node of height e_{n'} + 1 of the step before, and e_{n'} < j; the bound is the same.) Given r in Q and f, take a good N that contains both, and start with the state k = 1, p_1 = r cut to one node of height G_1, and f as the first name. Then by (iii) all places j are covered (those below G_1 have one value). So Q has small slaloms. (G2) follows from localisation. QED

**Lemma 21.** The generic branch (d_j) of Q gives W_G = {(j,p) : p in r(j,d_j)} with W_G cap v_x =\* h_x^{-1}(0) for all x < omega1. *Proof.* Lemma 18 with H = {x}. QED

*In Lemma 20 we assume that each element of H(theta)^W lies in a good N.* For the intermediate models this follows from Lemma 17 for the stages before. So Lemmas 17 and 20 form one induction on the stages.

**Why Q is proper.** Lemma 20 gives N-generic conditions for good N only, and properness needs them for club many N. But (G1) can fail for stationarily many N. For example, let x be a Miller real over V, N in V countable and elementary, d = N cap omega1. By (T4) c_d is Cohen over N, so a fusion below a condition of N gives an N-generic condition which forces that c_d has a 1 in almost every interval between consecutive records of x.
Then a test with b = 0 for which t(m) is a string of zeros covering a whole such interval above m is met only finitely often. This happens for stationarily many d. But properness needs only the gaps of E_d and not the point c_d, and for the gaps (T5) suffices.

**Lemma G.** *Let W have the same omega1 as V, let no function of W dominate all functions of V, and let N be a countable elementary submodel of H(theta)^W containing the lists of 1.2, d = N cap omega1. For g : omega -> omega and b : omega -> omega1 in N there are infinitely many n with E_d \ (e_n+1) inside E_{b(e_n)} \ g(e_n).*
*Proof.* N contains a countable ordinal beta above all b(m), and beta < d. In N there is a nondecreasing g\* >= g such that E_beta \ g\*(m) is inside E_{b(m)} for all m. As E_d is almost inside E_beta, it is enough to find infinitely many n with e_{n+1} > g\*(e_n). Suppose that e_{n+1} <= g\*(e_n) for all late n.
Let f in N cap V be nondecreasing. Its index is below d, so e_{n+2} > f(e_{n+1}) for late n by (T5). For late m let e_n <= m < e_{n+1}; then f(m) <= f(e_{n+1}) < e_{n+2} <= g\*(e_{n+1}) <= g\*(g\*(e_n)) <= g\*(g\*(m)). So g\* o g\* dominates all functions of N cap V, and by elementarity all functions of V. Contradiction. QED

**Lemma P.** *If W is localised with the same omega1 and no function of W dominates all functions of V, then Q is proper in W.*
*Proof.* Let N be any countable elementary submodel that contains Q and the lists, and p in Q cap N. (G2) holds for N, since W is localised. Build q as in Lemma 20 with m = e, without the strings t and without the choices for S, and use Lemma G for (g,b) in place of (G1). The proofs of (a), (b) and genericity do not mention c_d or S. QED
The hypothesis holds in each model W of the iteration. For a nondecreasing g in W take a good N containing g. By (G1) e_{n+1} > g(e_n) for infinitely many n, so g does not dominate the function "next element of E_d", which is in V.

### 1.6 The iteration
Let P be the countable-support iteration of length omega2 over V that alternates Miller forcing and posets Q(C,(h_x)), with bookkeeping of all pairs (C,(h_x)) of intermediate models; for the S row also all Souslin trees of intermediate models are used as iterands. (If C does not contain 0, use {0} u C with any function on the first difference.) The iterands are proper, Q(C,(h_x)) by Lemma P, and have size c = aleph1 over the intermediate models, which satisfy CH; so P has the aleph2-chain condition, aleph1 is kept, c = 2^{aleph1} = aleph2, and each pair (C,(h_x)) and each Souslin tree lies in an intermediate model.
By Lemmas 17 and 20 and 1.4 all models are localised, and each countable N_0 in V leads to a good N_0[G].
* *J fails:* by Lemma 21 and Lemma 6 gamma(A) is completely normal, for A = (A_i), which is strictly increasing modulo finite sets. With constant h_x, {A_{i+1} \ A_i} gives a Q-set.
* *non(M) = aleph1:* {c_d} is not meagre. If K_l (l < omega) are closed nowhere dense sets of the final model, take a good N containing the sequence. For each l there is a test (t,g,0) in N such that each point that extends a string of length m followed by t(m) is not in K_l. It is met, so c_d is not in K_l. Hence s = b = aleph1.
* *cov(M) = aleph1:* by localisation each function below P lies in one of aleph1 closed sets {x : x(j) in S(j) for j >= n}, S a narrow slalom of V; these are nowhere dense in the product, since |S(j)| < P_j.
* *d = aleph2* by Miller forcing. *T row:* S is Souslin at the end by (G3). *S row:* every Souslin tree has been given a branch.
* *The other values.* MA(aleph1) and Borel's conjecture fail, since b = aleph1 < c. There is no partition of the reals into aleph1 closed sets as in Pa, since d > aleph1. QED

*What is used from the library:* only the finite combinatorics of 1.1. The argument is close to the proofs for the cells 9 and 2B (`CreatureModel`, `CreatureTower`: branching only at the levels in a set T) and 10 (`RandomGuess`), and to Lemma 7 of `j-and-t.md`.

*For a formal proof.* Theorem 7 is not proved in Lean. Properness (Lemmas G and P) must come before any iteration, as the iteration theorems of the library ask for it in every intermediate model (`CSIterAllProper`, `AllPic`). (G1) and (G2) may be put into one `TestSystem` (`Forcing/RandomGuess/Basic.lean`); by the bound beta of Lemma G the function b of a test can be replaced by one ordinal.
In the T row it may be simpler to prove that Q preserves S as a separate statement about one step (for `souslin_iteration_of_step`), with the fusion of Lemma P; then (G3) and (\*) are not needed for the tests. `oneStep_of_finitelyDecisive` cannot be used for Q: the choices in Lemma 20 have to be made by functions in N, and the levels come from (E_d,c_d). The aim should be `ExistsUniformisingTowerIn`.

## 2. J in cell 10 with a Q-set, and in the other countable-support cells: partial results

In cell 10 with a Q-set J holds in some model, with and without a Souslin tree: LEAN `UniverseProfile.exists_qSet_coding_unseparatedSteps`, with `UniversePrinciple.unseparatedSteps_imp_J`. The attempt below is an argument on paper which does not reach this; the lemmas are of use for other cells.

Here is what goes through and the exact step that does not.

**Lemma 22 (selection, ZFC).** Let A be an increasing omega1-tower, N countable, and d1 < omega1. There are d1 < b < c such that no U in N satisfies: A_b \ A_{d1} is almost inside U and (A_c \ A_b) cap U is finite. (Say: the pair is *unseparated over N*.)
*Proof.* Otherwise choose such U(b,c) in N for all d1 < b < c. For each b some U_b equals U(b,c) for uncountably many c, and some U equals U_b for uncountably many b. Take two such b < b' and c >= b' with U(b,c) = U. Then A_{b'} \ A_{d1} is almost inside U, while (A_{b'} \ A_b) cap U is finite; but A_{b'} \ A_b is infinite. QED

**Lemma 23 (limits).** Let P be a countable-support iteration of proper posets over W, and let each iterand Q keep pairs unseparated: if N[G_x] is a generic extension of a countable elementary submodel and (v0,v1) is a pair of sets unseparated over it, then below each p in N[G_x] there is a generic q forcing (v0,v1) unseparated over N[G_{x+1}]. Then P has the same property.
*Proof.* As for properness; only the task "name U, number k" at the stage x_n is new. In N[G_{x_n}], with the tail condition p, let U0 be the set of y for which some r <= p forces y in U, and U1 the same for "y not in U". Then U0 u U1 = omega and both are in N[G_{x_n}].
If v0 cap U1 is infinite, take y >= k in it and r forcing y not in U. If v1 cap U0 is infinite, take y >= k in it and r forcing y in U. Otherwise v0 is almost inside omega \ U1, which is inside U0, so v1 cap (omega \ U1) is finite, and omega \ U1 separates the pair, a contradiction. So the task can be done with a condition r of N[G_{x_n}], and in the end U does not separate the pair. QED
The same proof shows that Miller forcing, Sacks forcing and proper posets without new omega-sequences keep pairs unseparated (in the fusion each node is treated by itself, with conditions of N).

**Lemma 24.** Let W satisfy CH, let A be a tower in W, and let P in W be proper and keep pairs unseparated. Then gamma(A) is not completely normal in W^P.
*Proof.* Let N_x, x < omega1, be a continuous chain of countable elementary submodels with A in N_0, and b_x increasing and continuous, with N_x cap omega1 <= b_x, such that some pair from Lemma 22 for N_x and d1 = b_x lies below b_{x+1}: J0(x) = (b_x,b], J1(x) = (b,c]. Let E_0 and E_1 be the unions of the J0(x) and of the J1(x). They are separated in gamma(A): a limit of infinitely many intervals is some b_y with y limit, which is in none.
Suppose that p forces that disjoint open sets separate them, and let U be a name for the trace on omega of the first. By compactness of the intervals, v0(x) = A_b \ A_{b_x} is almost inside U and v1(x) = A_c \ A_b almost misses U, for all x.
Take a countable elementary M containing all this, y = M cap omega1. By CH M and N_y have the same subsets of omega of W. So the pair for y is unseparated over M, and a generic q <= p forces that U does not separate it. Contradiction. QED

So J holds in each countable-support iteration of length omega2 whose iterands are proper, of size at most aleph1 over intermediate models of CH (so that the aleph2-chain condition holds), and keep pairs unseparated; and for J the limit steps are no obstacle. This corrects the diagnosis in `j-and-t.md` 7.7, where the limit steps were named as the obstacle. But in a model with a Q-set some iterands must code subsets of the Q-set, and for them the one-step property is what is missing.

**Where it stops.** Take the poset Q_Y that codes Y inside omega1 for a family (v_a), a < omega1 (section 1 with constant functions, or any of the library's). Its fusion over N needs more than single conditions: q has to be right also for the countably many a in [d,d'), where d' is the height of a model that contains the pair (needed since the resources E_{d'} must be good for functions computed from the pair).
So a condition r of N that puts some y of v0 outside U must have a stem that obeys finitely many constraints "right for a", a >= d.
For *one* such poset over W this can be done. Let v_a = {(j,z_a|k_j) : j in E_a} for different z_a in 2^omega. Two finite sets of constraints from a level h on, with the same restrictions z_a|k_h on both sides (a in Y, a not in Y), are jointly satisfiable. So there are countably many classes of constraints, each closed under finite unions. The proof of Lemma 22 then gives a pair that is unseparated even by names under constraints: use the condition that obeys the constraints of (b,c) and of (b',c') at the same time.
In the *iteration* the pair is chosen at a stage x, and the set Y at a later stage y is a new set. To keep the pair good one has to treat at the earlier stages names under constraints whose sides (a in Y or not) are given by the name of Y, for a >= d. Conditions of N do not decide them, and the conditions which force "the constraints of (b,c) have the right sides" and the same for (b',c') may be incompatible for all choices, since the iteration is not ccc.
So the argument with b < b' breaks down exactly there. I have no example that this really happens, and no rule that refutes J in these cells.

## 3. Not J in cell 2B with a Q-set (PROVED HERE, relative to section 3 of `j-and-t.md`)

**Theorem 8.** There are models with an uncountable Q-set, Borel's conjecture, cov(M) = aleph1, s = b = d = non(M) = c = 2^{aleph1} = aleph2, in which J fails; one with a Souslin tree and one without. Both are proved in Lean: `UniverseProfile.exists_qSet_mathias_uniformisingTower`.
*Proof.* Take the iteration of `j-and-t.md` section 3 for 6B (countable supports, length omega2: Laver forcing, the coding posets with measured creatures for all pairs (C,(h_x)), and trees), and use Mathias forcing at a further cofinal set of stages.
No tower of length omega2 is used: the difficulty of `j-and-t.md` 7.5 came from coding only at the levels in the current member of such a tower, and here the posets code at all levels.
What has to be checked is that Mathias forcing keeps what the argument for 6B uses.
* *Localisation* (each function of a later model below a bound of V lies in a narrow slalom of V). Mathias forcing has the Laver property (`hasLaverProperty_mathias`, `ProperPreservation/Model.lean`, LEAN, statement read), which gives this for one step; the countable-support iteration keeps it, as for the other iterands. So the tower keeps property (2) of section 3 for the slaloms of all models, the coding posets work at all stages, and cov(M) = aleph1.
* *The one-step property for points.* Borel's conjecture is derived from it for all iterands (`exists_points_step`, `borelIn_of_pointSteps`, read). Its form for a proper poset with the Laver property is `oneStepR_of_mem` (`MeasuredModel/Bounded.lean`, read) and `oneStepR_point_pair` (used there for Laver forcing and for Souslin trees with no other hypothesis on the poset). So it holds for Mathias forcing. For the coding posets it is E2 of `j-and-t-check.md`. Laver forcing still occurs cofinally often, as the proof needs.
* *The property for the base system* (`KeepsValues`), which gives s = aleph1 in 6B, is not kept and not needed.
* Mathias reals are not split by sets of earlier models, so s = aleph2; Laver or Mathias reals give b = d = aleph2; non(M) >= b. Mathias forcing is proper of size c = aleph1 over the intermediate models, so the chain condition and the bookkeeping do not change.
* *Souslin trees.* One step of Mathias forcing preserves them (LEAN `preservesSouslin_mathias`; the theorem in `Mathias/Souslin.lean` is about the iteration of Mathias forcing alone, which is not enough for a mixed iteration), and so do countable supports; in the S row the trees are iterands as before.
By Lemma 6, gamma(A) is completely normal. QED

*J in 2B with a Q-set* stops at the same step as in section 2: coding posets and pairs from a tower that is not known when the family is chosen. Moreover it is not checked whether Laver and Mathias forcing keep pairs unseparated; there the fusion treats infinitely many stems with the same finite part, so the argument for Miller forcing does not apply as it stands.

## 4. T in cell 1 with a Q-set and in cell 2B with a Q-set, c = aleph2: not settled

By `compact-convergence.md`, for c = aleph2 = 2^{aleph1}, T holds iff n(N\*) > aleph2: for all dense open D_x (x < omega2) of P(omega)/fin there is an ultrafilter meeting all of them. NB refutes T.

**4.1 Toward not T in 2B Q.** Without the tower of length omega2 (section 3) the way through NB is open again.
**Lemma 25.** Let (T_x), x < omega1, be almost decreasing without an infinite pseudointersection in W, N a countable elementary submodel containing it. There is x such that Z \ T_x is infinite for all infinite Z in N. This property of T_x passes the limit steps of countable-support iterations of proper posets that keep it (for N[G]).
*Proof.* For each of the countably many Z some x works, and larger x work too. Limits: for a name Z of an infinite set and a tail condition p in N[G_{x_n}], let Z\* be the set of y that some r <= p forces into Z. It is infinite and in N[G_{x_n}], so there is y >= k in Z\* \ T_x; take r. QED
So, with the argument for NB in `j-and-t.md` 6.2 (no diamond is needed: at a stage of cofinality omega1 *every* unfilled sequence would stay unfilled), a countable-support iteration in which all iterands have the one-step property satisfies NB, and T fails.
For Miller forcing and trees the one-step property holds as in Lemma 23. *Where it stops:* the coding posets with labels at all levels. After fusion a name Z has finite sets F_l in N with Z cap F_l nonempty. For a subset a of F_l one can thin the tree so that Z cap F_l is inside a, or so that it is not. The family of the a for which the first can be done need not be linked, so T_x cap F_l may belong to it for almost all l although no infinite Z in N is almost inside T_x.
I could neither exclude this for the names of these posets nor find an unfilled tower that such a poset fills. Mathias forcing has the one-step property (LEAN `keepsTowers_mathias`). For Laver forcing it is not proved here.

**4.2 Toward T in 1 Q and 2B Q.** Given (D_x), x < omega2, build a decreasing path Z_x in D_x in the final model. Successor steps and limits of cofinality omega are free. At a limit d of cofinality omega1 the path up to d must have a pseudointersection. For club many d it lies in V[G_d], and one can arrange that it generates there an ultrafilter that is good for the narrow sequence which witnesses t = aleph1 (handle one function at each step, by `exists_tame`), so a Laver-Prikry real at the stage d would continue it.
*Where it stops:* the iteration can use only aleph1 of the aleph2 possible paths at the stage d, a guess is right only for stationary many d, and the path needs a pseudointersection at *all* d of cofinality omega1; at later stages the filter of the path need not extend to a good ultrafilter.
One generic tower of length omega2 (as in the library's 2B Q) is not enough: if (T_x) is any such tower without pseudointersection, D = {Z : Z cap T_x is finite for some x} is dense and open, and no ultrafilter that contains all T_x meets it.

## 5. Results of this round

| Question | Result |
|---|---|
| J, 10 Q (T, S) | not J realised (Theorem 7); J open |
| J, 2B Q (T, S) | not J realised (Theorem 8); J open |
| T, 1 Q | not T was known; T open |
| T, 2B Q, c = aleph2 | both open |
| J in countable-support cells with a Q-set | open; J holds if all iterands keep pairs unseparated (Lemmas 22 to 24), so what is missing is one step of the coding posets, not the limits |

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
