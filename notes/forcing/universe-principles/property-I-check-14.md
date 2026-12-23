# Property I, check 14: second part of `property-I-11.md` (11-A to 11-F, 8.2, 8.4, 9.3)

Second reader, 23 December 2026. Read: `property-I-11.md` sections 4, 7 to 11; `property-I-7b.md` (Good, Lemmas 5 to 8, 19); parts of `property-I-7c.md`, `property-I-8.md`, `property-I-check-8.md`. Nothing compiled, no paper opened. Not refereed: sections 1 to 6, 8.3, 9.1, section 10.

## 0. Errors first
1. **8.2 is wrong as argued.** The configuration (S_n), B which the proof calls contradictory exists already in V_0[m_0], for *all* sequences of V_0, and for the colouring used there both halves contain full sets (counterexample in section 3). So **item 7.3, "4.5 for every uncountable Y inside V_0 is false", is not established.** It may still be true through another colouring; I have no proof either way. 11-A to 11-F do not use 8.2.
2. **9.3 needs one remark:** the successors s_n of e in E_n could be eventually constant if the clubs are only decreasing. Genericity of E_{n+1} excludes this (section 5). The conclusion concerns this method only.
3. **11-B, 11-C, 11-D, 11-E:** small points to be said, in sections 2 and 4. The proofs are right.
4. **8.4:** Good+ with labels from Y is not visibly enough for (\*); the labels must also describe small sets of nodes (section 6).

| Item | Verdict |
|---|---|
| 8.1, the set Y | CORRECT |
| 11-A | CORRECT |
| 11-B | **CORRECT** |
| 11-C | **CORRECT**, under (i), (ii) of 8.1 and CH |
| 8.2 | **WRONG as argued**; the claim 7.3 is open |
| 11-D | CORRECT, with "below" read as "below or equal" |
| 11-E | CORRECT, with the clarifications of section 4 |
| 9.3 | CORRECT AFTER A REMARK; shows that this method loses all rows, not that no filtration exists |
| 11-F | CORRECT |
| (\*) from Good+ with labels from Y | not proved; I do not expect it in this form |

No row is settled and none is claimed.

## 1. 8.1 and Lemma 11-A
*The set Y.* Under CH there is a coinitial sequence (e_i) of the kind described, and the X_i exist by the usual construction of a tower with a prescribed slow growth. |K(e_i)_m | k| is at most 2^m e_i(k)^{1/2}, so at most e_i(k) for late k. For j >= i, x_j is almost inside X_i. CORRECT.

*11-A.* Steps checked:
* The list of n candidates for Z_{m_0(n)} is in V_0[m_0] by the Laver property. Once s = m_0|n and k = m_0(n) are given it has finitely many possible values, so pure decision and a diagonal set make it a function of (s,k) in V_0.
* D_0 is a P-point, so on a set of D_0 the size of the i-th candidate is bounded or tends to infinity. In the second case take e_{s,i} nondecreasing and *strictly* below this size on that set. There are countably many (s,i), so one unbounded e of V_0 is below all of them modulo finite. The finite errors depend on (s,i) only; m_0(n) is late for all s inside m_0(n-1)+1 and i < n, by a diagonal set.
* For the first kind the limit P^i_s has at most G(s,i) points. If y is not in it, some y|l differs from all restrictions to l, so y|k is outside Z^i_s(k) for D_0-many k. This set is in V_0 *because y is in V_0*. Diagonalise over (s,i), i < |s|.
The exceptional set is contained in the union of the P^i_s, which is countable in V_0. QED CORRECT. Only levels in ran(m_0) are treated; 11-B respects this.

## 2. Theorem 11-B and Corollary 11-C
**11-B.** I went through the proof with these additions.
* *The two forms of "full"* are equivalent. From the form with psi one gets infinitely many members agreeing with F, as F can be changed in small cells outside K_m (if d is empty and K_m is the whole space, first refine). Conversely psi may be taken injective. *Injectivity is used in the reduction to Clop:* if phi serves for the colour c -> colour of psi(c), then psi(phi(c)) agrees with phi(c) on K_n for all but finitely many *values* phi(c).
* *Step j.* H1 not full for (d_j,K^{j,i}) means: for one (F,m) only finitely many c in H1 agree with F on K^{j,i}_m and with A on R. There are finitely many c of each level, so all such c of late level are in H0. For uncountably many i the pair is the same, and these e_i are still coinitial. For c and F of level at most k, agreement on a compact set is agreement on its nodes of length k. So the least Z^j_k has size at most e(k) for late k, for each e in V_0, and 11-A applies. The repair in the remark (adding finitely many points of N_i to the m-th compact set) is right: d_j is not changed.
* *The sets K^{j+1}.* They have to miss the countable set Y_j. For y outside d_{j+1} let f_y(p) be the least length at which y differs from the p-th point; by (ii) one g bounds all f_y, and {y : y differs from the p-th point at length max(g(p),m), all p} is closed. Together with {y : y|k not in Z^j_k for k >= m, k in ran(m_0)} and K^j this gives K^{j+1}. Every y in Y outside d_{j+1} is covered.
* *The limit.* K*_m is the intersection over j of K^j_{max(g(j),m)}, cut down to miss d*. Good.
* *The contradiction.* At a late level k in ran(m_0) there are four sets of nodes: K*_m|k, Z^j_k, R, R_j. K*_m is inside a member of K^{j+1}, hence no node in Z^j_k; R is in d_j and K^j_{m_j} is compact and misses d_j, so R has no node in Z^j_k; R_j is in d*, so no node in K*_m|k. The demands on R u R_j are both A. So c exists; its level can be made exactly k, by separating two neighbouring nodes near a point of d* where nothing is prescribed (Z^j_k is small). c is in both colours. QED
No use is made of further properties of D_0 or of Y; the theorem holds for each Y inside V_0 which is covered up to countable sets by sets K(e_i) as in 8.1. **CORRECT.**

**11-C.**
* *sigma-closed.* Given H_0, H_1, ... almost decreasing, list all (F,m) infinitely often; choose the p-th element in H_p, outside the finitely many exceptions, agreeing with F on K*_p and with A on the first p points of d* which lie in d_p. Correct, by (ii).
* *Ramsey.* For f finite-to-one on H the last step is easier than in the text: for each (F,m) there are infinitely many candidates and the pieces are finite, so choose each new element in a new piece. 4.2 is not needed. No reals are added, so D is an ultrafilter of the extension.
* *z in Y.* If z is in K_m put d' = d u {z} and K'_n = K_n minus the ball of radius 1/n around z, and change F near z before applying psi. If z is already in d, pass to the range of psi. So D-almost all c have c(z) = A(z).
* *Coding.* For z in Y: z is in almost all members of m iff A(z) = 1. The left side is F_sigma in z. M(D) for a Ramsey D has the Laver property, and P_A adds no reals. So cofinally many coding steps for the subsets of Y are compatible with the Laver property and with Proposition 24 of 7c. **CORRECT.** The hypotheses (i), (ii) must be repeated in the statement.

## 3. 8.2: a counterexample to the last step (PROVED HERE)
*Correct part.* If H1 (or H0) contains a full set, then in W there are an infinite B and S_n inside W_n, |S_n| <= n/2, such that all but countably many of the sequences are in S_n for almost all n in B.
*This is no contradiction.* Let a(n) be least with 2^{a(n)} >= n, and identify W_n with a set of functions from a(n) points to 2. Let B = ran(m_0), and for n = m_0(i) let S_n be the set of w in W_n which are constant on the four points m_0(i-1), ..., m_0(i-4). As m_0 grows fast, these are below a(n) for late i. So |S_n| <= 2^{a(n)}/8 < n/4.
Let y be any sequence of V_0. Put f_y(a) = the D_0-limit of y(n)(a); f_y is in V_0. As D_0 is an ultrafilter, f_y is constant on almost all of ran(m_0). For each l the set {n : y(n)|l = f_y|l} is in D_0. As D_0 is Ramsey, m_0 is almost inside the diagonal intersection of these sets, so for late i, y(m_0(i)) agrees with f_y at the four points. Hence **y(n) is in S_n for almost all n in B, for every y in V_0.**
*Both halves contain full sets.* K_m = {y : y(n) in S_n for all n in B, n >= m} is closed, increasing in m, and covers Y. Given F, m, let c of level n in B be F on K_m|k_n and empty elsewhere: it contains fewer than n/4 elements of W_n, so it is in H0. With "everything" in place of "empty" it is in H1. So H0 and H1 are both full for (empty set, K).
*Where the sketch breaks.* For each n one of log j(n) + 1 points is missed, but its index may tend to infinity with n, so no single sequence need leave S_n infinitely often. It is the phenomenon already noted in 4.5: an unsplit real makes the old reals null.
So special Y is what the proof of 11-B uses; that it is necessary is not shown.

## 4. 11-D, 11-E, 11-F
**11-D. CORRECT.** A promise (u,n) must forbid the colour n also at u itself: t|b may be a member of A below t. With this reading an extension of the reduct in Q(A)|b is compatible with (f,p): a new node x comparable with t, of height > b, satisfies x <= t|b; a new node below a high u satisfies x <= u|b; old nodes of height > b are not below new promises. Reducts of common extensions show that incompatibility is the same in both orders. *ccc:* after a Delta-system each condition alpha has a node x_alpha which lies below a node or promise of U-many conditions beta, for a uniform ultrafilter U (the reverse relation holds for countably many beta only, as an element has countably many predecessors). Two such x_alpha have a common upper bound, so they are comparable: an uncountable chain. The size of the levels plays no role.
**11-E. CORRECT.** To be said: (a) "E almost contained in E_I" means up to a bounded part. (b) X' is uncountable, because by genericity E is almost contained in the club of limit points of X; so X meets the intervals of E which are kept. (c) A real of the new model uses countably many I and countably many heights, so it lies in a row; the rows increase, as E is closed under the row functions beyond i_I. (d) By 11-D the rows are complete suborders. (e) The argument with f_p is right: if p forces c_i <= f from n on, every value f(j), j >= n, that an extension of p can force is at least c_i(j).
**11-F. CORRECT.** A <aleph3-closed poset adds no subsets of omega1 or omega2. An uncountable Q-set of the extension would be one of the ground, where 2^aleph1 > c excludes it.

## 5. 9.3
Let s_n be the successor of e in E_n. If the clubs only decrease, s_n = s from some n on is conceivable, and then s need not be a limit point of the E_n.
*Remark which closes this.* E_{n+1} is generic over a model containing E_n, so it is almost contained in the club of limit points of E_n. After a countable part is removed for all n, s_{n+1} is a limit point of E_n above e, so s_{n+1} > s_n. The supremum of the s_n is then a limit point of every E_n, greater than e, and at most i. This contradicts the choice of e. **CORRECT with this remark**, up to countably many rows.
The argument uses this choice of clubs and rows. It does not show that the limit model has no filtration.

## 6. Is (\*) of 8.4 provable for Good+ with labels from Y?
**6.1 A reformulation (PROVED HERE).** Let (H,d,K) force the D-limit of (y_c) to be x, and let B_g = {c in H : y_c in w_g}. By 11-B and genericity: *this holds iff no B_g, g < omega1, contains a full set for a refinement of (d,K).* So one needs a single delta for which B_delta (hits in a_delta) contains a full set.
**6.2 What labels would do it (PROVED HERE).** Take H_i, i < omega1, almost decreasing as in 8.4, with H_i inside {c : y_c not in w_{E_i}}, and at delta a lower bound (H*,d*,K*) of the H_i, i < delta. For all F, m and finite R in d* the family {y_c : c in H, c = F on K*_m, c = A on R} clusters at x below delta. *If Good+ holds for the labels (K*_m,R), each of these families has a member in a_delta, infinitely many after changing F far out; so B_delta is full for (d*,K*), and (\*) follows at once.* No function h is needed.
But K*_m is a real of W, chosen after x|delta. Good+ for *all* reals of W as labels is false in general: use {c : y_c not in a_delta} as label, whenever these y_c cluster at x below delta.
**6.3 Labels from Y alone.** Finite sets R from Y control c on R, not on K*_m. The example in 8.4 (one point z_g for each g) is excluded by them. An obstruction which does not come from finitely many points of Y is not. By step j of 11-B it has the form: *every late c in B_delta with c = A on R disagrees with F at a node of Z_k*, where Z_k is a set of nodes in K*_m|k, slowly growing in k. Labels from Y do not see Z. I see no way to derive (\*) from them, and I have no model of a counterexample.
**6.4 What looks better (LEAD).** By the proof of 11-A, for almost all n the set Z_k, k = m_0(n), is one of n candidates given by *one* real L of V_0[m_0]. So **use the reals of V_0[m_0], together with finite subsets of Y, as labels**, for long points which enter after m_0; for them g_{x|delta} is Cohen over a model containing these labels, as Lemma 31 wants. Good+ speaks of finite sets of points, so let the members of the family with label (L,R) be finite sets {y_c : c in Q} such that for each *admissible* candidate Z at level k some c in Q equals F on Z and A on R. A member inside a_delta contradicts the obstruction.
*What is missing:* to define "admissible" from L and data in M. The family clusters only if the non-admissible candidates are left out, namely those on which F contradicts what the conditions H_i, i < delta, demand near points of d*. This again depends on K*.
*And as the manuscript says,* Good+ with the labels chosen has to be carried through M(D), the Sacks products and Q_T. For M(D) check that pure decision treats a label outside M: the ideal argument of Lemma 7 uses a set A' in M, and with labels it must be a family in M, with the label put in afterwards.
**Answer:** (\*) looks plausible, but it is not proved, and labels from Y alone do not visibly suffice. It follows (6.2) from Good+ with labels that include the small sets K*_m; labels in V_0[m_0] are my suggestion for reaching these.

## 7. Next
(1) 6.4: define admissible candidates, or find x and (y_c) for which the obstruction has a Z not seen by labels in V_0[m_0]. (2) Withdraw 7.3 and 8.2, or find another colouring.

Times (`date`, UTC, 23 December 2026): start 05:32:12, report written 05:45:18. No builds, no git changes, no other file changed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
