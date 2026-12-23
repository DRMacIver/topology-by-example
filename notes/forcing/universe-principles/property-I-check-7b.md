# Property I, check 7b: `property-I-7b.md`, sections 3, 6 and 8, and a proof of (P)

23 December 2026, begun 03:42 UTC (`date -u`). Nothing was compiled. Labels: READ, MEMORY (not looked up), PROVED HERE (mine, **no second reader**).
I was read in `Definitions.lean`: every infinite compact Hausdorff `X : Type` contains a copy of beta N, a point of countable
pi-character, or a nontrivial convergent sequence. Notation of part 7b; Q = Q_T; W is the model in which Q is defined, W0 the smaller model containing T.
`property-I-7c.md` was not opened.

## 0. Errors first, and results

1. **Lemma 21 has a GAP.** "By the weights of (k2) the countably many promises Z_c can be added to one extension" is wrong. Each Z_c has its own margin eps_c, and these may tend to 0.
   If one new node r lies below almost all tuples of infinitely many Z_c, every condition with r in its domain has f(r) > sup_f(r) by a fixed amount, and breaks almost all of these promises.
   Repair: fix eps before asking which c can be hit (section 3). This also removes the restriction to countable sets.
2. **"Controllable" in Lemma 21 asks too much**: all eps at once. At step m of (k4) only the one given eps_m is needed. This is the change which makes (P) provable.
3. (k4): two small repairs (section 2): coordinates of a tuple which lie in T^delta, and the value of sup over the empty set.
4. Section 6, first bullet on (Seal) ("Q_T must add reals"): true only if T is the full tree of the model in which one forces. As 8.2 says, it is no obstacle when T is in W0.

**(P) is true (Theorem P below, PROVED HERE).** So, given the steps marked correct and an inaccessible cardinal, I fails in a model of b = s = c = 2^{aleph1} = aleph2, cov(M) = aleph1.
This rests on my proof of (P), which nobody has read, so nothing was entered in a values file.

| Item | Verdict |
|---|---|
| Lemma 3, Lemma 4 | CORRECT |
| Traces, hits, Lemmas 5, 6, 7 | CORRECT |
| Lemmas 8, 9, 10, 11 | no error found; not used in the block of 8.1, read less closely |
| Lemma 16 | CORRECT (also when cf(mu) becomes aleph1 only after the collapse) |
| Lemma 17 | CORRECT |
| Theorem C from (Seal), with the block of 8.1 | CORRECT, given the standard theorems (MEMORY) |
| Lemma 19 | CORRECT (the y_j may be new points: the hits are for names) |
| Reduction to T0, (k1), (k2), (k3) | CORRECT |
| (k4) | CORRECT AFTER REPAIR (small) |
| Theorem 20 | CORRECT |
| Lemma 21 | GAP; closed by Theorem P |
| (P) | TRUE, Theorem P |

## 1. Search for contradictions

*Cases in which I is proved.* The only positive rule in the yaml files is BN => I, that is, CH => I (Lean). The I files contain no universe with I and not CH (`property-I-check-4.md` says so as well). The model has c = aleph2: no conflict.
*The number h.* By Corollary 2 of 7b, not I by an X_Gamma forces h = aleph1. The usual proof of h = aleph2 for Mathias-like iterations needs D_mu generic over a model to which aleph1 dense open families reflect. Here D_mu is generic over V_mu[(1),(2)],
and reflection reaches V_mu only. No conflict, and step (2) is essential, as the author says.
*Does the sealing poset prove too much?* Let E be stationary and co-stationary and T the tree of countable closed subsets of E in W0. If no real over W0 were needed, sealing T without new reals would contradict shooting a club through E.
In W the tree of all countable closed subsets of E is larger than T, and a club shot with it is no branch of T. No conflict. The proof uses the dominating real exactly where nodes of T above T^delta are controlled.
*Does Theorem P prove too much?* It says only that Q does not spoil a point x to which no sequence of W converges. It uses no relation between x and T. Q adds no countable sequences of ordinals, so this is no surprise for countable sets of old points.

## 2. The sections as written

**Section 3.** *Lemma 4:* the conditions in M0 have supports in mu', so the collapse of M0[G_mu] is in V_mu'. x|delta is there; its proper restrictions enter cofinally below mu', so it enters at mu'. *Hits:* z in a_delta is decided by a clopen set
w_{e(n)} minus the earlier ones, with indices below delta; it misses the cell of x|delta. *Lemma 6:* the extension of p_n is made in M[G_{alpha_n}], where Good holds. *Lemma 7:* if (t,B) forced A to miss c, this would contradict z in A', for every (t,B) below p. All correct.

**Section 6.** *Lemma 16:* the values of the increasing enumeration of R_A(s) at each place are finitely many by fusion, so F_A exists. A pair (sigma,q1) can be found in V_mu' because the statement is Sigma^1_2 in a real of V_mu'. Every x long for Gamma_mu in the model of steps (1), (2) is covered, new or old.
*Theorem C:* step (1) gives |T| <= aleph1; after (2) the levels are smaller than c, so the sigma-closed step (3) adds no branch; M(D) is sigma-centred and adds none; after (3) there are at most aleph1 branches; sealing stops all later ones. So each long x of the last model is in some V_mu[(1),(2)], and is good there.
Then only strong preservation is needed: Lemmas 5, 6, 7, 17, 19 and (P). For the end: characters aleph1 < c, no countable pi-character, Lemma 3.

**Section 8.** *Convention:* f takes positive values and sup of the empty set is 0. In (k2) also f'(s) <= sup_f(s) + eps for new s.
*(k1)* The r_b lie below a common u_i, and r_b is outside T^b, so they form an uncountable chain. *(k2)* {r_k : k<j} is outside T^d and so does not kill the j-th set. *(k3)* For b in N the tuple F itself is a witness for u^b, since an f' of index below b is in N. All correct.
*(k4), first repair.* A coordinate u_i in T^delta is not "outside N_m". Thin W_j so that such coordinates are constant. When W_j is activated, extend the condition by (k2) so that these finitely many nodes are in the domain. Then nothing changes there.
*Rest of (k4).* For t of type 1 the domain of p'_m lies in T^{delta_m}, so control at v^{delta_m}(t) is control at t; h takes care of almost all m. For t of type 2, T^a is in the domain from some m on. For a given W_j the exceptional steps are the same finitely many for all its tuples.
Only the W_j for which m is exceptional have to be thinned at step m, so each W_j changes finitely often. If no p' in N_m worked for uncountably many tuples of each W_j, remove for each p' a countable part from one W_j, and apply (k3) to tuples from the rest: a contradiction.
At the end each new node r is in A_j for almost all j, so w(r) > 0 can be chosen. The final condition is below all p_m. Correct.

## 3. Theorem P: Q strongly preserves every long x

**Setting.** X = X_Gamma for any Gamma in W, x long, A a Q-name of a set of points different from x. For p' <= p and finite F inside T write inc(p',p;F) <= eps if sup_{f'}(v) <= sup_f(v) + eps for all v in F.
For v in T minus T0 let l(v) in T0 be the least element of the segment containing v. The members of T0 below v are those which are <= l(v).

**Definition.** Let eps > 0. A clopen c is *eps-free for p* if for each countable elementary N containing p, c, A, x, T, Q and each finite F inside T minus N there is p' <= p in N which forces A cap c nonempty, with inc(p',p;F) <= eps.
Free_eps(p) is the set of the points z different from x all of whose clopen neighbourhoods are eps-free for p.

**Lemma P1 (obstacles).** *If c is not eps-free for p, there are a finite L inside T0, e in Q^k and tuples u^b in T0^k (b < omega1) with members outside T^b and sup_f(u^b_i) < e_i, such that:*
 (O) *if p' <= p forces A cap c nonempty, f' has index < b, and f'(l) <= sup_f(l)+eps (or sup_{f'}(l) <= sup_f(l)+eps if l is not in dom f') for all l in L minus dom f, then sup_{f'}(u^b_i) > e_i + eps/2 for some i.*
*So for every N as above there is a finite F inside T minus N such that no p' <= p in N forces A cap c nonempty with inc(p',p;F) <= eps/2.*
*Proof.* Let N, F be a counterexample. If v in F is not in T0 and l(v) is not in N, replace v by l(v): the same members of N cap T0 are below both. If l(v) is in N, put l(v) into L (if it is in dom f, nothing can change at v; omit v). The other members of F form the tuple v_1..v_k in T0 minus N.
Take rational e_i in (sup_f(v_i), sup_f(v_i)+eps/4). For b in N this tuple is as required of u^b, as in (k3). By elementarity u^b exists for all b. For the last statement take b = N cap omega1, F = u^b together with, for each l in L minus dom f, a node outside N of the segment (it is uncountable) which starts at l. QED
(k = 0 is allowed; then (O) says that such p' do not exist, and no promise is needed below.)

**Lemma P2.** *If c_1,...,c_n are not eps-free for p, their union is not eps/4-free.*
*Proof.* Let N contain everything and let F be the union of the sets given by P1 for the c_j. If p' in N forces A to meet the union with inc(p',p;F) <= eps/4, then (k3), applied in N to p' and the dense set of conditions deciding a j with A cap c_j nonempty, gives p'' <= p' in N with inc(p'',p;F) <= eps/2. This contradicts P1 for that j. QED

**Theorem P0 (PROVED HERE).** *Let p force x in cl(A). If x is not in cl(Free_eps(p)) for some eps > 0, then in W some sequence of points different from x converges to x.*
*Proof.* There is a finite G such that each z different from x outside w_G has a clopen neighbourhood which is not eps-free. By compactness and P2, with eta = eps/4: *for every beta < omega1 the set C_beta = w_beta minus w_G is not eta-free for p.* **The number eta does not depend on beta.** Let L_beta, e^beta, u^{beta,b} be obstacles for C_beta and eta.

*(a) Many hits.* Let N_0 in N_1 in ... be countable elementary, containing everything, with union N, delta_i = N_i cap omega1, delta = N cap omega1. Let h be the function of (k4) for delta, and F_i the finite set of nodes of T^delta outside N_i with number <= h(delta_i).
Choose p = p_0 >= p_1 >= ..., p_i in N_i, where p_{i+1} comes from p_i by (k2), with domain containing T^{delta_i} and increments <= eta_i everywhere, sum of the eta_i <= eta/16.
By (k3) choose p'_i <= p_i in N_i with inc(p'_i,p_i;F_i) <= eta/16, a name y_i and gamma_i < omega1 such that p'_i forces y_i in A minus w_G and y_i in w_{gamma_i}. This is a dense requirement, as p forces x in cl(A).
(The p'_i need not be compatible with one another.)
*For each t in T minus T^delta, sup_{f'_i}(t) <= sup_f(t) + eta/8 for almost all i:* for type 1, v^{delta_i}(t) is in F_i for almost all i, and dom f'_i is inside T^{delta_i}; for type 2 the part of t in T^delta is in dom f_{p_i} for almost all i.
If l is in T0 cap T^delta and not in dom f, then l is in dom f_{p_i} for almost all i, and f'_i(l) = f_{p_i}(l) <= sup_f(l) + eta/8.

*(b) Uniform i_beta.* Fix beta. For each b above delta and above the indices of all f'_i, by (a) for almost all i there is control up to eta/8 at all coordinates of u^{beta,b} and on L_beta. So there are i_beta < omega and an uncountable B_beta such that this holds for all i >= i_beta and b in B_beta. Let Z_beta = {u^{beta,b} : b in B_beta}.

*(c) Avoiding w_beta.* **Let E be finite, i_beta <= i for beta in E. Then some r <= p'_i forces y_i outside w_beta for all beta in E.** Extend p'_i by (k2) with increments <= eta/8 to a domain T^d which contains the L_beta, with d >= d(Z_beta), beta in E. Add the promises (Z_beta, e^beta + eta/2).
All u in Z_beta have sup < e^beta_i + eta/4 there, and no finite set outside T^d kills Z_beta, by (k1). So r is a condition. Suppose r'' <= r forces y_i in w_beta. Then it forces A cap C_beta nonempty.
The values on L_beta are those of r, hence <= sup_f + eta/4 (nodes of L_beta in dom f do not matter). By the promise uncountably many u^{beta,b}, so one with b above the index of f_{r''}, satisfy sup_{f''}(u^{beta,b}_i) < e^beta_i + eta/2 for all i. This contradicts (O). QED(c)

*(d) The sequence.* Let K_i be the set of z in X such that for each clopen c containing z some r <= p'_i forces y_i in c. K_i is closed, and inside w_{gamma_i}, so x is not in K_i. For E as in (c) the same set formed for r is nonempty by compactness, contained in K_i, and disjoint from w_beta, beta in E.
By compactness there is z_i in K_i outside all w_beta with i_beta <= i. Then z_i is different from x, and for each beta, z_i is outside w_beta for all i >= i_beta. The complements of the finite unions of sets w_beta are a base at x. So z_i -> x. QED

**Theorem P (PROVED HERE).** *Let M be countable elementary containing Q, x, p, with Good(M,x). There is an (M,Q)-generic q <= p, below a sequence in M meeting all dense sets of M, which forces Good(M[G],x).*
*Proof.* Do the construction (k4). At infinitely many steps m a name A in M is given, for which p_m decides whether x is in cl(A) (extend p_m first); assume that it is. Let eps_m be the increment allowed at step m.
By Good(M,x), Lemma 3 and elementarity no sequence of points different from x converges to x in W. So by P0 x is in cl(Free_{eps_m}(p_m)), and this set is in M. Good(M,x) gives z in it, in a_delta and not extending x|delta, and a clopen c in M containing z, inside a_delta and missing the cell of x|delta. So c is eps_m-free for p_m.
*Now* choose N_m in M containing p_m, c and A, with delta_m as large as wanted, and then F_m. For each choice of one tuple from each W_j which is exceptional at m, freeness gives p'_m in N_m with control eps_m on F_m and on the corresponding nodes v^{delta_m}(u_i), which forces A cap c nonempty.
The pigeonhole argument of (k4) gives one p'_m for uncountably many tuples of each such W_j. Go on as in (k4). q forces a point of A into c, hence into a_delta and outside the cell. QED

*What is used:* compactness of X, the base {w_beta} at x of size aleph1, (k1)-(k4), Good. Countability of A plays no role. The four places to check first: P2 (one N for all c_j), the uniform eta in P0, (b), and that r in (c) is a condition.
*Why the attempts (p1), (p2) stopped:* they tried to add aleph1 promises at one time. Here only finitely many are added, below different conditions p'_i, and compactness of X puts the results together.

## 4. Consequence, and what it does not give

**Corollary (from 7b with the block of 8.1, and Theorem P).** If there is an inaccessible cardinal, there is a generic extension with b = s = c = 2^{aleph1} = aleph2, cov(M) = aleph1 in which I fails.
So cov(M) = c is not needed for not I. Rows: cells 2 and 2B, in the plain or Q column. Borel's conjecture, Souslin trees and Q-sets were not decided, so no single row is realised by this proof. h = aleph1 there, hence t = aleph1.
Cell 4 (b = aleph1) is not reached: (a) uses the dominating real as well.
*Lead, not checked:* the inaccessible is used only to collapse 2^{aleph1} in every block.

## 5. Reading

READ: 7b in full (sections 1, 2, 4, 5, 7, 9, 10 without a verdict); `property-I-2.md`, sections 2 and 3; the lines on I in the yaml files. From MEMORY: preservation of properness and of the Laver property, the Laver property of M(D) for Ramsey D, the Sacks property of countable-support products, the kappa-chain condition.
None of these was looked up, and no literature search was made.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
