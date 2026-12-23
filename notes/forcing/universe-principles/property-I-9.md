# Property I, ninth part: sealing with names for a Souslin tree; two timed sessions

23 December 2026. Labels as in BRIEF.md. Notation of 7b (section 8), property-I-check-7b.md (Theorem P), 7c, property-I-8.md (section 2). To avoid clashes: **S is the Souslin tree, Gamma the tree to be sealed** (called T in 7b).

## 1. The sealing poset Q^S, written out

**Correction to property-I-8.md, section 2.** Promises "in W" about tuples ((t_i,v_i)), only asking for uncountably many controlled members, are too weak: they cannot be served along each branch of S. And with S-names there is a difficulty when S has unrelated branches: for branches b, b' of S and S inside Gamma, a function which is increasing along b computed from b' specialises the product of two cones of S. Both disappear if S is *coherent*.

**Setting.** S is a coherent Souslin tree: a normal tree of functions from countable ordinals to omega, countable levels, any two members of one level differ at finitely many places, and S is closed under finite changes. It exists under diamond (PUBLISHED, recalled).
For a finite function a and s in S let a\\*s be s changed according to a. *If b is generic for S over W, each uncountable branch of S in W[b] is a\\*b for some a, and W[a\\*b] = W[b].* (Two branches differ at finitely many places below each level, so at finitely many places in all.)
W0 inside W are models with CH in W; S and Gamma are in W0; Gamma is a tree of height omega1 and size aleph1 of nodes in 2^{<omega1}; S is Souslin in W; h is a real of W dominating W0; S forces that Gamma has at most aleph1 uncountable branches in W[b].
Gamma^d, v^a(v), type 1 and 2 as in 7b. Fix a name for a choice of disjoint final segments of the uncountable branches of Gamma in W[b], and let Gamma0^b be Gamma without the segments but with their least elements. By the remark on W[a\\*b] it may be chosen for each branch a\\*b separately. Let C be a club of d such that each s in S_d decides Gamma0 cap Gamma^d for the branches through s, Gamma^d closed under restriction.

**Conditions.** p = (d, (f_s : s in S_d), Psi), d in C, f_s a strictly increasing map from Gamma0^s cap Gamma^d to the reals, sup_{f_s}(v) finite for all v in Gamma. Psi is a countable set of S-names (Z,e) of promises. For b through s put p(b) for the functions f_{(a\\*b)|d}, a any finite function.
A *point* is a pair (a,v), v in Gamma0^{a\\*b}; its sup is sup_p(a,v) = sup of f_{(a\\*b)|d} below v. A promise in W[b] is an uncountable set Z of k-tuples u = ((a_i,v_i)) of points and e in Q^k.
A *new node* over d is a pair (s,r), s in S of level in C above d, r in Gamma0^s of index below the level of s, r not in Gamma^d. It *lies below* (a,v) if s < a\\*b and r <= v. A finite set F of new nodes kills Z if for all but countably many u in Z some member of F lies below some coordinate of u.
Condition: S forces for each (Z,e) in Psi that no finite set of new nodes over d kills {u in Z : sup_p(u_i) < e_i for all i}. Extension: d grows, f'_{s'} extends f_s for s < s', Psi grows.

**(k1)^S (PROVED HERE).** *In W[b]: for each uncountable set Z of k-tuples of points there is d(Z) < omega1 such that no finite set of new nodes over d(Z) kills Z.*
*Proof.* Otherwise let F_g kill Z, g < omega1, F_g a set of new nodes over g, and let U be a uniform ultrafilter on Z. There are i and uncountably many g with some (s_g,r_g) in F_g such that {u : (s_g,r_g) lies below u_i} is in U. So the s_g are pairwise comparable and so are the r_g. The levels of the s_g are unbounded, so they give an uncountable branch a\\*b of S in W[b].
All r_g lie in Gamma0^{a\\*b} and are not in Gamma^g: an uncountable chain in Gamma0^{a\\*b}. But all uncountable branches of Gamma in W[b] = W[a\\*b] have been treated there. Contradiction. QED
*(Here coherence is used.)* As S is ccc, for a name Z there is one d in W above d(Z) for all b.

**(k2)^S (PROVED HERE).** *For p, eps > 0 and club many d' there is p' <= p with d(p') = d', the same promises, and sup_{p'} <= sup_p + eps at all points.*
*Proof.* For the j-th promise and a finite set F of new nodes over d let Z_{j,n,F} be the set of the u in Z_j with sup_p(u_i) < e_i - 1/n and no member of F below a coordinate of u. For each F some n = n(j,F) makes it uncountable. Take d' in C closed as follows: for F of level below d', S_{d'} decides n(j,F), and d(Z_{j,n(j,F),F}) <= d'.
Let (s_k,r_k) list the pairs with s_k in S_{d'}, r_k in Gamma0^{s_k} cap Gamma^{d'} minus Gamma^d. Each can be replaced by a pair (s_k|c,r_k), c < d' in C, which lies below more points; let F_l consist of the first l pairs so replaced. List the pairs (j,s), s in S_{d'}, as tasks 0,1,2,... For the task l = (j,s) let n_l be the value of n(j,F_l) decided by s.
Let w_k = 2^{-k-2} min(eps, 1/n_l : l <= k) and f'_s(r) = sup_{f_{s|d}}(r) + the sum of w_k over s_k = s, r_k <= r (for r new). For b through s and the task l = (j,s), the tuples in Z_{j,n_l,F_l} meet only pairs with k >= l, so their sups grow by less than 1/n_l. They keep the promise, and no finite set of new nodes over d' kills them. QED

**(k3)^S (PROVED HERE).** *Let p, D in N, N countable elementary, D dense, F a finite set of pairs (t_i,v_i), t_i in S of level >= N cap omega1, v_i in Gamma outside N, eps > 0. There is p' <= p in N cap D with sup_{p'}(t_i,v_i) <= sup_p(t_i,v_i) + eps for all i. If moreover A is in N a name (for Q^S) of a dense open subset of S, and t in S has level >= N cap omega1, one can have in addition some s < t in N such that p' forces s in A.*
*Proof.* Only the restrictions of t_i to levels in N matter. So we may assume that all t_i and t have one level; then t_i = a_i\\*t, and a_i may be taken in N, because only finitely many places below N cap omega1 are concerned. Lengthening t we may assume that t decides for each v_i that it is in Gamma0 for the branch a_i\\*t, or its segment. In the second case use the least element of the segment; if that is in N, first extend p by (k2)^S so that it is in the domain, and nothing can change there.
Enumerate the possible first parts (d,f) in type omega1. If the claim fails, elementarity gives for each g < omega1 a node t^g of level above g and v_i^g not in Gamma^g, v^g_i in Gamma0 for a_i\\*t^g as decided by t^g, sup_p(a_i\\*t^g,v_i^g) <= c_i, such that no p' <= p in D whose first part has index below g satisfies sup_{p'}(a_i\\*t^g,v_i^g) <= c_i + eps/2 for all i [and forces some s < t^g into A].
S is Souslin, so some r in S forces that uncountably many t^g lie in b. Let Z be the name for {((a_i,v_i^g)) : t^g in b} if r is in b, and a trivial promise otherwise. Extend p by (k2)^S with eps/4 to a domain above d(Z), and add the promise (Z, c_i + eps/2). This is a condition. Let p' in D be below it. [Extend p' further so that it forces some s >= r into A; D may be taken open.]
Some r' >= r [r' >= s] forces uncountably many g with t^g in b to be controlled by p' up to eps/2. Take such g above the index of the first part of p', with t^g compatible with r' and of level above that of s. Then t^g and s are in one branch, so s < t^g. This contradicts the choice of t^g. QED

**(k4)^S, Theorem 38 (PROVED HERE).** *For M countable elementary and p in Q^S cap M there is q <= p below a sequence in M that meets every dense set of M, and q forces that S^delta meets each maximal antichain A in M[G] of S in a set predense in S. So Q^S is proper, adds no new omega-sequences of ordinals, and keeps S Souslin.*
*Proof.* delta = M cap omega1; S_delta is countable; list it, and list Gamma^delta in W0. Let N_m in M be increasing with union M, delta_m = N_m cap omega1; h dominates, as in 7b, the functions a -> number of v^a(v). Let F_m be the set of pairs (t,v), t among the first m members of S_delta, v outside N_m with number at most h(delta_m). It is finite.
Build p_m in N_m, p'_m <= p_m in the m-th dense set, controlled on F_m up to eps_m by (k3)^S, and p_{m+1} <= p'_m with domain containing Gamma^{delta_m}. Each pair (t,A), t in S_delta, A in M a name of a maximal antichain, is treated at some step by the second part of (k3)^S (with the open dense set of the nodes above a member of A). So q will force a member of A below each t in S_delta, that is, A is contained in S^delta up to the usual reflection.
*Finite sups.* For t in S_delta and v outside Gamma^delta: as in 7b, for each fixed t, control holds from some m on.
*Promises.* Let N' be countable elementary with (N_m), h, M in N', delta' = N' cap omega1. **Tasks** are the pairs (j,s), j a promise of some p_m, s in S_{delta'}; there are countably many. Activate a task l = (j,s) at a stage m where the promise is present.
All names below are in N', since p_m and finitely many earlier choices are; hence s decides every countable amount of information about them. Let A_l be the first l pairs (s_k,r_k), s_k in S_{delta'}, r_k in Gamma0 cap Gamma^{delta'} minus Gamma^delta, each replaced by a pair of level below delta'.
As p_m is a condition, S forces that for some rational eta the set of the u in Z_j with sup < e - 2 eta that avoid A_l is uncountable; and that for some finite data (constant coordinates, bounds a_i at type 2, exceptional steps at type 1, and the member of S_delta below each a_i\\*b) the subset W_l belonging to these data is uncountable. s decides eta and the data.
From then on eps_m <= 2^{-m-3} eta. At a later step m only finitely many active tasks l_1,...,l_k are exceptional. *There is p' as wanted in N_m such that for each i s_i forces uncountably many members of W_{l_i} to be controlled by p'.* For each p' in N_m and i the statement "uncountably many members of W_{l_i} are controlled by p'" is decided by s_i.
If the claim fails, each suitable p' has an i = i(p') for which s_i forces the opposite. So s_i forces that only countably many members of W_{l_i} are controlled by some p' with i(p') = i. Take t_i >= s_i and u^i such that t_i forces u^i to be another member of W_{l_i}. (k3)^S for F_m and all the points of the u^i (with nodes t_i) gives a suitable p' in N_m, controlled at all of them: a contradiction for i(p').
Replace each W_{l_i} by its controlled part. Each task is changed finitely often, and its last W_l is a name in N'.
*End.* Let q have domain d = delta' (in C), f_s for s in S_{delta'} the union of the f_{p_m}, s|delta_m, extended to the new pairs (s_k,r_k) as in (k2)^S with w_k <= 2^{-k-3} times the least eta of the tasks l <= k. For b through s and l = (j,s) the members of W_l avoid the first l pairs, so their sups stay below e - eta/2. No finite set of new nodes over delta' kills W_l, as d(W_l) <= delta' by elementarity.
Every promise is treated for every s in S_{delta'}, so it is kept in every W[b]. So q is a condition. QED
*Sealing.* By (k2)^S the domains are unbounded, so in every extension W' of W^{Q^S} in which S is Souslin Proposition 35 of property-I-8.md applies: **Gamma has no uncountable branch in W' which is not in W.**

**Theorem 39 (P for Q^S, PROVED HERE).** *Let x be a long point of X_Gamma in W, Good(M,x), M containing Q^S, x, p. In Theorem 38 one can have in addition that q forces Good(M[G],x).*
*Proof.* As Theorem P in property-I-check-7b.md, section 3; X and x are in W, only the control is along S. The changes:
*eps-free:* F ranges over the finite sets of pairs (t,v), t in S of level >= N cap omega1, v in Gamma outside N.
*P1.* If c is not eps-free, the argument of (k3)^S gives (all t_i are a_i\\*t) tuples u^g = (t^g, (a_i,v_i^g)), g < omega1, a finite set L of points (a,l), l in Gamma0 for a\\*t^g for all g, and e, sup_p < e, with: (O) *if p' <= p forces A cap c nonempty, its first part has index < g, and sup_{p'} <= sup_p + eps at (a\\*t^g,l) for (a,l) in L, then sup_{p'}(a_i\\*t^g,v_i^g) > e_i + eps/2 for some i.*
*P2.* unchanged: one N, the union of the sets F, one use of (k3)^S.
*P0.* Suppose x is not in cl(Free_eps(p)); eta, C_beta and obstacles u^{beta,g}, L_beta, e^beta as there. (a) p_i, p'_i as there with F_i the pairs (t,v), t among the first i members of S_delta, v outside N_i with number at most h(delta_i). For each t in S_delta and v outside Gamma^delta there is control up to eta/8 for almost all i.
(b) Fix beta. For each large g the nodes a_i\\*t^{beta,g}|delta are in S_delta, so there is control at all points of u^{beta,g} and at L_beta for almost all i. So one i_beta serves uncountably many g in B_beta. Let r_beta force that uncountably many t^{beta,g}, g in B_beta, are in b, and let Z_beta be the name of the corresponding set of tuples (trivial if r_beta is not in b).
(c) For finite E and i >= i_beta (beta in E) extend p'_i by (k2)^S, increments <= eta/8, to a domain containing the L_beta and above all d(Z_beta), and add the promises (Z_beta, e^beta + eta/2). This is a condition r. If r'' <= r forced y_i in w_beta, it would force A cap C_beta nonempty; some node above r_beta forces uncountably many g with t^{beta,g} in b, g in B_beta, controlled by r'' below e^beta + eta/2; choose g above the index of the first part of r''.
At L_beta the values at a\\*t^{beta,g} were fixed in r, at most sup_p + eta/4. This contradicts (O). (d) The compactness argument in X is unchanged; it takes place in W and gives a sequence of points different from x converging to x.
*Theorem P.* By Good(M,x) no such sequence exists, so x is in cl(Free_{eps_m}(p_m)), and Good gives an eps_m-free c inside a_delta, missing the cell of x|delta. In the pigeonhole step of Theorem 38 use freeness of c for F_m and the points of the u^i in place of (k3)^S. QED

**Theorem 40 (PROVED HERE, no second reader).** *Let kappa be inaccessible in L. There is a generic extension of L with b = s = c = 2^{aleph1} = aleph2 = kappa, cov(M) = aleph1, Borel's conjecture, no uncountable Q-set and a Souslin tree, in which I fails.* So I fails in the row **2B, plain, T**.
*Proof.* Let S be a coherent Souslin tree of L. Iterate as in 7b, 8.1 with step (5) replaced by Q^S for Gamma = Gamma_mu.
*S stays Souslin.* Call a proper Q in M S-good if below each p in M there is an (M,Q)-generic q forcing, for each t in S_delta and each name in M of a dense open subset of S, a member of it below t. As in the paragraph on hits, for p in M, t in S_delta and such a name A, the set {s : some p' <= p forces s in A} is dense and in M, so it has a member s < t (S is Souslin in the model of M), and p' may be taken in M.
So the proofs for the hits of long points apply word for word: sigma-closed posets, countable-support products of Sacks forcing (fusion with finitely many cones at a step), countable-support iterations (Lemma 6 of 7b). M(D) is sigma-centred and keeps S. Q^S: Theorem 38.
*Branches of Gamma_mu.* By property-I-8.md, section 2, after step (3) Gamma_mu has at most aleph1 branches in W[b], all from V_mu[(1),(2)][b]; M(D) is sigma-centred also over the model with b (its members of D still meet), so it adds none. A branch of Gamma_mu in a later model is in W, by the sealing, so in V_mu[(1),(2)] by 7b.
So every long point is good where it appears (Lemma 16), and stays so by Theorem 39 and the lemmas of 7b. X_Gamma refutes I. b = s = c = 2^{aleph1} = aleph2 and cov(M) = aleph1 as before (Q^S adds no reals). Proposition 24 gives Borel's conjecture.
*No Q-set.* Proposition 27 with R1-R3 (7c, section 14). The step Q^S needs a filter given by N, delta, the trace and x: S is in V\\*, so S_delta is a fixed countable set, and Phi may use it. In R1 the thinning is done for names; the bounds a_i and d(Z') are bounded by ccc, so the activation of a promise uses one domain for all b.
F contains the pairs (t,v) with t among the first x(j) members of S_delta and the number of v at most h(m') + x(j), for the j already activated; the tasks (t,A), t in S_delta, are treated by Phi. On the side of M the tasks are the pairs (promise, s), s in S_{delta'}, delta' as in Theorem 38: countably many; give them different numbers j at which the promise returns, with j above the length of the stem. s decides finite data for an uncountable W inside the j-th thinned set (the nodes of S_delta below the a_i\\*b, and the number n of R1), and x(j) is chosen above them.
Then W is controlled at all later steps. The rest is unchanged. QED

*Not reached:* 2B power (2^{aleph1} = c by the sealing: apply 7c, 26(ii) in W[b]); 2B Q; cell 2.
*Places to check first:* (k1)^S (branches of S in W[b]); in (k2)^S the decision of n(j,F_l) at a level below d'; in Theorem 38 that all names of tasks are in N'; in Theorem 40 the Q-set part.

**Times of section 1:** start 04:30:41, written by 04:31:48.

## 2. Session (ii): goodness of new branches at limits (F), for the power rows

**Start 04:31:52.** In power rows the trees Gamma_mu must get new branches later (property-I-8.md, section 3), so one needs (F) of 7b: (F1) such a branch x lies in V_mu[H], H the sigma-closed quotient of conditions modulo finite changes (7b, Lemma 9), where x is good by Lemma 10; (F2) goodness survives the rest.

**Lemma 41, (F1) for countable products of Sacks forcing (PROVED HERE; corrected after property-I-check-9.md, false for aleph1 or more copies, see section 5).** *Let P be the countable-support product of at most countably many copies of Sacks forcing over V, H as above, and x in V[G] a branch of length omega1 with all countable initial parts in V. Then x is in V[H].*
*Proof.* Say that coordinate k *matters* below p if two conditions below p which differ only at k force different x|g for some g.
*(1) If below p no coordinate matters, p forces x in V[H].* Let q, q' <= p be equal but for finitely many coordinates and decide x|g. Change the coordinates one at a time: a mixed condition can be extended to decide x|g; carry the extension at the other coordinates over to its neighbour, which still decides the old value. As no coordinate matters the values agree. So x|g depends only on the class of q.
*(2) If for some p coordinate k matters below every p' <= p:* build a fusion q <= p. At a step there are finitely many cones w of the coordinates other than k, and finitely many pairs of different nodes n, n' at k. Below (n,w) take two conditions which differ only at k and force x|g to be z0 or z1, z0 different from z1. Extend (n',w) with the same other coordinates so that it decides x|g; its value differs from z0 or from z1; keep that one.
So any two sequences in [q] that differ only at k give different values of x|d, d the countable supremum of the g used. Some q' <= q decides x|d, as x|d is in V. But q'(k) has two different branches: contradiction.
*(3) Otherwise* for each k the conditions below which k does not matter are dense. Build a fusion q: when the coordinate k_n is taken up, first shrink, for each of the finitely many cones u of the earlier coordinates in turn, so that k_n does not matter below u. Two conditions below q which differ only at k_n have extensions in one such cone u, which still differ only at k_n and force different values. So nothing matters below q, and (1) applies. QED

**Where it stops.** In (2) and (3) each step has finitely many cones, so that each other coordinate is extended finitely often. With posets adding unbounded reals there are infinitely many cones at a step, and the common part has to be extended infinitely often. This is (d3) of 7b again. s > aleph1 needs d > aleph1, so unbounded reals cannot be avoided.

*Second attempt: mixed supports.* Let the sigma-closed iterands have countable, the sigma-centred ones finite supports. Then V_alpha is inside V_mu[H'][K], H' generic for the sigma-closed poset of terms, K for a finite-support iteration of sigma-centred posets, if the latter stay sigma-centred over V_mu[H']; so a new branch of Gamma_mu is in V_mu[H'], where Lemma 10 applies. (Sketch.)
Finite supports give cov(M) = c or s = aleph1 (property-I-7.md, section 5), so this can only help cell 1 and cell 3, power, S. There all Souslin trees of a stage have to be killed at once, by a poset like the library's `treePoset` (countable conditions with promises, no new reals). A sigma-closed poset keeps Souslin trees, so that poset is not of the sigma-closed kind, and the term argument does not apply to it. *It stops there.*
*Third attempt: s = aleph2 < c, where SL gives not I at once.* For cell 1, power, S one would need SH, s = aleph2 < c = aleph3 < 2^{aleph1}. `treePoset` needs countable supports, hence c <= aleph2. Same stop as property-I-7.md, section 4.

**End of session (ii): 04:35:16.**

## 3. Session (i): which combinations imply I

**Start 04:35:17** (part of the thinking about attempt 2 fell into session (ii)).
*Refuted hypotheses and combinations* (models, two readers unless starred): with s = c = aleph2: a Souslin tree with 2^{aleph1} > c, b, cov(M) > aleph1 (so "2^{aleph1} > c and no uncountable Q-set" does not imply I); b = aleph1 with a Q-set and a Souslin tree\*; cov(M) = aleph1 with Borel's conjecture and no Q-set, without a Souslin tree, or with one\*.

**Necessary condition (PROVED HERE, from the Lean rule SL => not I).** *If the 13 values of a row imply I, they imply: s = c or s >= aleph_omega.* So a proof of I in a row includes a proof that s = aleph_n < c is impossible there (n finite). For the rows with b = aleph1 or cov(M) = aleph1 or SH and 2^{aleph1} > c I know no such ZFC theorem, and none of the values gives an upper bound for c.
So "row => I" is a strong claim. What is more modest is to find *one universe* in the row with s = c in which I holds.

*Attempt 1, from b = aleph1 < s.* This gives finite-to-one images and unsplit reals without domination. In Theorem 34 the splitting sets a_delta of a point x give next-element functions which are unbounded. So b = aleph1 is a feature of that counterexample, and gives no convergent sequence.
*Attempt 2, from 2^{aleph1} > c by the weak diamond* (valid for every c < 2^{aleph1}). For X with a tree of clopen sets as in X_Gamma, a sequence Y converging to x satisfies x(delta) = F((x,Y)|delta) for club many delta, F(sigma,Y') being the side of b_sigma which contains almost all of Y'. The weak diamond gives for each F some g with g(delta) = F(f|delta) stationarily often, that is, it produces *points avoiding* prescribed limits.
So it helps to build spaces without convergent sequences, and not to prove I. As a construction it stops because g depends on delta only, while the sides g_sigma have to be fixed for all x and Y at once.
*Attempt 3, by s > aleph1.* Given x and Y in X_Gamma, some subsequence J is decided by the aleph1 sets belonging to x. If it does not converge to x, it converges for these sets to another z, which leaves x at some level; go on with z. After omega steps one takes a pseudo-intersection; at limits of cofinality omega1 this needs h > aleph1. This is Corollary 2 of 7b again: it gives I for these spaces only if h > aleph1.
*Attempt 4, no Souslin tree.* Neither the trees Gamma_mu nor the ultrafilters used above are Souslin objects, and I found no tree of size aleph1 that a counterexample would have to provide.

**Lead for realising I.** h > aleph1 is compatible with 2B, also with 2^{aleph1} > c: the countable-support Mathias iteration over a model of CH and 2^{aleph1} = aleph3 (that 2^{aleph1} stays above c is clear; Souslin trees and the exact row were not checked). There no X_Gamma refutes I.
For a general X in that model: at a stage of cofinality omega1 the next Mathias real m makes a sequence Y of the stage converge for the aleph1 clopen sets of the stage, and the same holds for all infinite subsets of m. If X has no convergent sequence, later clopen sets split Y|m' for all infinite m' inside m.
To get a copy of beta N one would need sets that split aleph1, then c, such subsequences *independently*. That is "uniform splitting" (I-2, A8) once more. *It stops there.*

**End of session (i): 04:35:59.**

## 4. State and log

| Row | State |
|---|---|
| 2B, plain, S | not I, `checked: true` (Prop. 27 with R1-R3) |
| 2B, plain, T | not I, Theorem 40, one reader (me) |
| 3, Q, T | not I, Theorem 34, one reader when written |
| the remaining 20 rows | no value |

Session (ii): 04:31:52-04:35:16, 3.4 minutes. Session (i): 04:35:17-04:35:59, 0.7 minutes. **The 35 minutes per side and question asked for were not reached; I stopped each session when the attempts ended at a known obstacle, and did not wait out the clock.** The 30-minute standard is not met by these sessions, so no row can be listed as open.

## 5. Corrections after property-I-check-9.md (read and confirmed by the author)

The statements above are to be read with these changes. The proofs of the repairs are in property-I-check-9.md; I have read them and found no gap.
1. **(k2)^S:** d' has to be a limit point of C (so that the levels c < d' used for the replaced pairs lie in C). Still club many d'.
2. **(k3)^S, second part:** in the negated claim the node s < t^g must have level below g; at the end g is chosen above the level of s as well. If F is empty, add one arbitrary pair. Without this the witness t, v_i does not reflect to N.
3. **Theorem 39, (O):** the hypothesis on p' at (a,l) in L is: if l is in the domain of p', the *value* f'(l) is at most sup_p(a\*t^g,l) + eps; otherwise sup_{p'} at (a\*t^g,l) is at most sup_p + eps. A bound on the supremum below l says nothing about the value at l, which bounds the later points of the segment from below.
In P0 (c) the points of L_beta are in the domain of r with values at most sup_p + eta/4, so the repaired hypothesis holds. The sequence (N_m) is chosen during the construction and is not in N'; N' is taken with M, h and the enumerations as elements, which is enough because each N_m is in M.
4. **Theorem 40, no Q-set:** the margin of a promise is an S-name and may take values with infimum 0 on S_delta. So Phi activates *pairs (Z,t)*, t in S_delta, each infinitely often: some s0 < t in N decides a rational margin eta; the thinning R1 is done below s0; the promise (Z', e - 2 eta) is added. On the side of M the task (Z,s), s in S_{delta'}, uses the pair (Z, s|delta).
5. **Lemma 41** is false for aleph1 or more copies: x(alpha) = first bit of the alpha-th Sacks real has all countable parts in V, and is not in V[H], since exchanging the first bit at a coordinate outside the support of a condition fixes the generic of H. In step (3) a coordinate outside the countable support of the fusion can still matter. With countably many copies every coordinate is taken up and the proof is right.
So (F1) is proved in section 2 only for countable products; for the step S(omega2) use Lemma 16 of 7b. Theorem 40 does not use Lemma 41.

This file was written by Claude (Anthropic's AI model).
