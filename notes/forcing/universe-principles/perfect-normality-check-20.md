# Referee report on `perfect-normality-14.md`, section 8 (8.1-8.6): cell 7, plain S, with L false

23 December 2026; first `date` 04:03:20 UTC. Read for this: section 8; section 7 with `perfect-normality-check-17.md`; part 9, sections 2-4 (its 4.1-4.3 and 5 were confirmed in `perfect-normality-check-12.md`). MEMORY marks facts not looked up. 8.7 and 8.8 were not checked, and no value depends on them.

## 0. Errors and omissions first

No step is false. **8.1-8.6 stand, and so does the row.** Things to add, all supplied below:
1. 8.4 needs "escaped for infinitely many k", and passes from finite sets to numbers without saying so (section 2).
2. 8.4 (a) needs that some r in the trace *decides* the value. This uses the countable chain condition of the iterand (section 3).
3. 8.4 (a) and 8.5 for s: the blocks chosen for a trace must be disjoint, so one must decide a block *beyond* the earlier ones (section 5).
4. 8.3: the root of the Delta-system must lie below all new parts, and new parts may be empty (section 2).
5. 8.5, b = aleph1: "aleph1 Cohen reals of V" means functions c_x in V, c_x Cohen over the countable model M_x. V has no Cohen real over itself.
6. 8.5: K stays compact and zero-dimensional as the space with the same finite projections; N_e is then the closure of its countable set {q_s}. The text uses this silently.

## 1. Search for a contradiction
* *L from SH?* No: part 9, Theorem A has all Aronszajn trees special and ~L (checked). There d = aleph1; here d, cov(M), non(M) are aleph2.
* *L from cov(M) > aleph1, cov(N) > aleph1?* Posets with precaliber aleph1, and measure algebras, do not add an uncountable discrete subspace to a compact L-space (for Cohen forcing 14, 1.2). The poset of Szentmiklossy, which makes L true under MA(aleph1), is not used, and by definition it does not keep K. MA(aleph1) fails in the model since b = aleph1.
* *A Souslin line as K.* For it 8.3 would be false: its nodes with their intervals form a rigid family (check 17, section 1). So 8.3 must use something a line lacks. It does: (O^<w) together with (T7), which puts each finite set of points of N_e, extended by 0, into boxes of the *family*, for any prescribed number of free copies. A line fails this.
* *Specialising T itself.* If K were ccc through cones of T, a special T would kill it. By (O^1) the points of T in a box agree on finite sets only, and boxes are not contained in cones. S = T is allowed in 4.1-4.3. No conflict.
* *The rules.* The profile below is consistent with all rules at the levels `checked` and `paper` (tested). The row has entries with L true (`narrow-no-compact-l-space` and others); those universes use other iterands.

## 2. Verdicts, and 8.1-8.3

| Step | Verdict |
|---|---|
| 8.1 construction; (T5), (T7), (O^<w), {q_s} dense in N_e | CORRECT |
| 8.1 "N_e cap [rho] inside [sigma]" | CORRECT (for dom sigma inside e, the only case used) |
| 8.2 (Psi) in V | CORRECT |
| **8.3, case 1** | **CORRECT** |
| 8.3, case 2 | CORRECT AFTER REPAIR (item 4) |
| 8.4 (a) countable traces, Cohen, Sp(S) | CORRECT AFTER REPAIR (items 1, 2) |
| **8.4 (b) measure algebras, (c) finite supports** | **CORRECT** |
| 8.4 (O^<w) for all iterands and limits | CORRECT |
| 8.4 Corollary | CORRECT |
| 8.5 SH, c = 2^aleph1 = aleph2, cov(M), non(M), d | CORRECT |
| 8.5 K compact, HL, not separable at the end | CORRECT |
| 8.5 b = s = aleph1 | CORRECT AFTER REPAIR (items 3, 5) |
| 8.6 no uncountable Q-set | CORRECT |

**8.1.** Let a condition be a finite *sequence* of steps (Phi_k, alpha_k), so that a step may enlarge alpha and keep Phi. A later point agrees on alpha_k with its parent, hence with a member of Phi_k; the closure of {q_s} inherits this. New points q_{sn} different from q_s, in U_s and equal to q_s on alpha, exist by (T5), as e is infinite. "U_s misses C(w)" can be met, as C(w) is closed. As alpha grows to e, q_{sn} converges to q_s, so N_e is closed as in part 9. The limit levels come from diamond and do not depend on how N_e was chosen, so (O^<w) holds. (T7) needs only (M+)'s second half, which comes from the clause on C(w), not from (M).
**8.2.** For large e both delta <= e and x is in M_e. Given a condition, enlarge alpha by dom rho and then by the finite set x((Phi cap [rho])|delta, m, theta), Phi unchanged. This is a dense set in M_e. Correct.
*Numbers for sets.* Fix an enumeration of delta, and let F_n be its first n elements. For e, rho, m, theta let z_k be the triple of step k, and eta(k) the largest n with F_n inside alpha_k. (Psi) is equivalent to: for each x : Z_delta -> w, all but countably many e have, for all rho, m, theta, a k with dom rho inside alpha_k and x(z_k) <= eta(k). Apply this to x+n for all n: outside one countable set of e there are *infinitely many* such k, since eta(k) is finite for each k.

**8.3, case 1.** Checked in this order.
(1) Uncountably many xi fall into one case. In case 1 the e_xi are different, so all but countably many escape x. x need not be in N; it is a function in V', and (Psi) is about V'.
(2) q in Phi_k cap [rho] is in N_e cap T_e, so q⌢1 is in T_{e+1}. The point q⌢1⌢0⌢0... is in K. By (T7) there is a member of T, of any large height, which extends q⌢1 and agrees with it on dom sigma_alpha. It lies in [sigma_alpha], because sigma_alpha is rho, then 1 at e, then 0.
(3) One such extension for each q|delta gives a tuple whose restrictions to some b<delta are distinct; b and these restrictions are in N. 4.3 applies to the set E in N of all ((r, dom sigma_xi), rho_xi) with r a tuple in [sigma_xi] and rho_xi above theta. So there are m pairwise free beta in N with (Phi_k cap [rho])|delta inside [sigma_beta]. So x is a true choice for *every* k, before k is selected by escaping. There is no circle.
(4) At the k given by escaping, dom sigma_beta is inside alpha_k, so N_e cap [rho] is inside [sigma_beta]. A point z of [sigma_alpha] has z(e) = 1, so z|e is in N_e cap [rho]. Hence [sigma_alpha] is inside each of the m boxes.
(5) A node of rho_alpha has height >= delta, so it is above nodes of at most one of the pairwise free rho_beta. So n+1 suffice. For n = 0 the same argument, with m = 1 and 2.2 in place of 4.3, gives that K is HL.

**8.3, case 2.** *Repair.* Thin so that the root is below all new parts, inside delta', and all new parts have the same size l. If l = 0 all boxes are equal, and among n+1 pairwise free rho_beta one is free from rho_alpha. Let l > 0. x' is definable from N', so x' is in N, and so is a bound for the e which do not escape it. So beta_1 can be found in N as claimed. A point of [sigma_alpha] outside [sigma_{beta_1}] has value 1 at some e^i. For finite Phi in N_{e^i} cap T_{e^i} cap [rho_0] extend by 1 and zeros up to a height above dom sigma_{alpha'}, where the new part of alpha' lies above e^i. This gives a tuple in [sigma_{alpha'}], and 4.3 for N' gives the values of x'. So by escaping, with rho = rho_0, each box rho_0 with e^i -> 1 is inside *every* one of m boxes sigma_beta, beta in N', pairwise free, with nodes above theta.
Choose the groups with theta above the nodes of the earlier groups. In the descending choice at most l+1 sets, each with n nodes, have been chosen before (rho_alpha, rho_{beta_1}, and those from higher groups), and each node excludes one member of the group. m > n(l+2) is enough. QED

## 3. 8.4
**(a).** Let the iterand Q be ccc with countable traces, x' a Q-name for a function to w, N countable with x', Q in N. For a trace t = {r in N : r compatible with p} and z in Z_delta, a maximal antichain in N of conditions deciding x'(z) is contained in N by the ccc. So some r in t decides x'(z), and x_t is defined. Let e escape all of the countably many x_t. If some p forced that e does not escape x', extend p to decide rho, m, theta. Then p forces x'(z_k) > eta(k) for all k with dom rho inside alpha_k. With t the trace of p, take k with x_t(z_k) <= eta(k), and r in t which forces x'(z_k) = x_t(z_k). r and p are compatible: contradiction. So one countable exceptional set in the ground serves the name.
 *Cohen forcing* with any number of coordinates: the trace is given by p|N. *Sp(S)*: for r in N, r cup f is a condition iff it holds with f|N and, for each s in dom f outside N, no node below s in dom r has the colour f(s). The nodes of N below s are given by the predecessor of s at level N cap w1, and that level is countable. So there are countably many traces.
**(b).** A name for a function on a countable set is bounded by a ground function x'' with probability as near to 1 as we like, below any condition. An e which escapes the larger function escapes the smaller one. Take countably many conditions and functions, by the ccc. Correct, for measure algebras *of the stage model*, whatever its continuum.
**(c).** Let P be the union of P_n, x' a P-name. In V[G_n] let x_n(z) be the least value forced by some r in P/G_n. By (Psi) in V[G_n] a countable set of e is exceptional, and the ccc bounds it by a countable set of V, for all n together. Let e be outside, and p force that e does not escape x' at (rho,m,theta). The support is finite, so p is in some P_n; let p be in G_n. For the k given by x_n some r in P/G_n forces x'(z_k) <= eta(k). r|n is in G_n and p is in P_n, so they are compatible: contradiction. For larger cofinality x' is a countable object of an earlier stage. Correct.
**(O^<w).** Measure algebras and Cohen forcing have property K. *Limits:* o_xi forced by p_xi; in cofinality w uncountably many p_xi are in one P_n and, by the ccc, in G_n for a suitable generic; apply (O^m) in V[G_n]. In cofinality w1 use a Delta-system with root in alpha and (O^m) in V[G_alpha] for the p_xi with p_xi|alpha in G_alpha; the tails are disjoint. *Sp(S):* with one function on the root, 4.3 gives n+1 objects o_j -> o with pairwise free new parts, one of which is free from that of o; then f_j cup f is a condition, since it is one on root with either new part, and the new parts are free. 4.1-4.3 use only w1, (O^<w), (T5), (T7) in the stage model. Correct.
There is no circle in the use of 8.3: Sp(S) is ccc for each Aronszajn tree in ZFC (MEMORY, Baumgartner), and it keeps (Psi) and (O^<w). HL of K follows from these at the end.

## 4. The space at the end
K is compact by its definition through finite projections, and HL by 8.3 with n = 0. (T5) and (T7) concern countable objects and closed sets, and are absolute. A point z of K is a G_delta, so some c<w1 has: z is the only point of K with restriction z|c. As z|c⌢0⌢0... is in K, z is 0 from c on. A countable set of points of the *last* model has such a common bound c, and misses the nonempty open set {z in K : z(c) = 1}; N_c is not empty. So K is not separable, new points included. It is perfectly normal as a compact HL space. **L fails.**

## 5. The row
* The posets have size at most aleph2 and are ccc, and 2^aleph1 = aleph2 at all stages; so c = 2^aleph1 = aleph2. Each tree on w1 of the last model is in a stage, and is Aronszajn there if it is so at the end. So all Aronszajn trees are special and there is no Souslin tree.
* cov(M) = aleph2: Cohen reals over each stage. cov(N) = aleph2: random reals over each stage; non(M) >= cov(N) (Rothberger, MEMORY). d >= cov(M). All sets of size aleph1 have strong measure zero, so Borel's conjecture fails. d > aleph1 gives ~Pa.
* *b = aleph1.* In V let c_x (x<w1) be Cohen over M_x. "For each g, all but countably many c_x are not eventually below g" is preserved by 3 (a), (b), (c), with w in place of the k.
* *s = aleph1, repaired.* Property (S): for each sequence of disjoint nonempty finite blocks, all but countably many a_x contain infinitely many blocks and are disjoint from infinitely many. In V it holds by genericity over M_x. (a) Given a name (F_i) and a trace t, choose E_j, j<w: consider "the first i >= j such that F_i lies above max E_{j-1}, and the value of F_i". It exists, since only finitely many disjoint blocks meet a finite set. Some r_j in t decides it; let E_j be this value. If a contains infinitely many E_j, no p with trace t can force that a contains no F_i, i >= i_0: take j >= i_0. The same for "disjoint". (b) Let E_j be finite sets, one above the other, such that with probability > 1 - 2^{-j} E_j contains some F_i with i >= j. By Borel and Cantelli almost surely this holds for almost all j. (c) As (a), with r_j in P/G_n and p in G_n. With one-point blocks (S) gives that every infinite set is split by some a_x. So s = aleph1, D holds, t = aleph1 and C fails.
* **8.6.** A Q-set of size > aleph1 contains one of size aleph1, so let |X| = aleph1. X is in a stage, and later aleph1 Cohen reals are added at one step; the preservation begins there.
 *The start:* a closed C there has a code using countably many c_x; X is older, so if C cap X is uncountable, it has, in the model of these c_x, a point x_xi with xi outside this countable set, and even infinitely many; by genericity one of them has c_xi(0) = 0.
 *Countable traces:* uncountably many x have conditions p_x <= p with p_x forcing x in C', and one trace t. C_t is closed and is in the stage model. Let y be in C_t cap X, p' one of the p_x. If p'' <= p' forced a neighbourhood [y|n] to miss C', then an r in N, compatible with p'', from an antichain deciding "[y|n] misses C'" would force it, and r is in t: contradiction with y in C_t. So p' forces y in C' cap X, inside A. So C_t cap X is an uncountable subset of A, against (A) at the stage.
 *Measure:* y -> mu(p and [y in C']) is upper semicontinuous, so the sets for epsilon = 1/n are closed, and one is uncountable on X. *Cofinality w:* in V[G_n], with p and uncountably many p_x in G_n, let C* be the set of y such that no r in P/G_n forces some [y|k] to miss C'. If y is in C*, then by density 1 forces that y is in C'. So C* cap X is inside A, and uncountable. *Larger cofinality:* C' is in an earlier stage.
 So A is not a relative F_sigma in the last model. Correct. This gives E.

## 6. Value
One entry in `values-perfect-normality.yaml`: `generic-levels-random-special`, cell 7 plain S, with ~L, `checked: true`. N is not decided there; ~K follows from b = aleph1. L now has both values in this row.

Times: 04:03:20 to 04:06:29 UTC (`date`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
