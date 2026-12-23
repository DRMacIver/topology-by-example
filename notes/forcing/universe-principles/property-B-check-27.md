# Referee report on `property-B-proof-side-12.md`, section 7 (second round)

Material: section 7 of file 12; files 4, 7, 10, 11; checks 6, 20, 22; `pfa-tree-notebook.md` section 10. Lean: *statements and module text* of `CreatureTower/{Borel,Bounds}`, `CreatureQSet/{Class,ClassLimit,ClassIterate,Params}`, `Mathias/Souslin`, `Wip/ProperTreeAxiom3/ChainPoset`. No build, no paper opened. "File n" = `property-B-proof-side-n.md`. Results of files 4, 7, 10, 11 confirmed by checks 6, 20, 22 are used; those marked "again" below I went through myself. **Sections 3 and 4 are my own proofs and have no second reader.**

## 0. Results, errors first
1. **7.5 (a), "exact stop": WRONG as a stop.** The free-sequence poset need not use the ultrafilter of the tower; it can use a separate generic ultrafilter. What really fails is the proof of h > aleph1, and this can be repaired (section 3).
2. **Borel's conjecture is settled for a changed iteration (Theorem 4.1): it holds.** So, relative to a Mahlo cardinal, **the row 2B Q T has a universe with SA, J and B.** For the iteration of 7.4 as written it stays undecided. **The row 2 Q T gets nothing** and still has no model.
3. **7.1, first bullet, "exactly": WRONG.** Only one direction holds (2.1).
4. **7.1, second bullet, and 7.2, last paragraph: CORRECT AFTER REPAIR.** Both claim more than is proved (2.2, 2.3).
5. **The Lean proof PW => FP does not cover the poset used in 7.4.** Its conditions are *finite* chains of models. 7.4 needs a poset without new reals, for cov(M) = aleph1. That is file 4, 5.1 (paper, check 6), and 7.4 quotes it correctly. The Lean result must not be cited for 7.4.
6. **7.3 and 7.4 (1)-(7): CORRECT.** No step uses CH where CH fails.

| Item | Verdict |
|---|---|
| 7.1, CH at the stage, "exactly" | WRONG; repaired statement in 2.1 |
| 7.1, h > aleph1 at the stage | CORRECT AFTER REPAIR (2.2) |
| 7.1, strength (k is Mahlo in L) | CORRECT |
| 7.1, integers | an attempt; not refereed |
| 7.2, the two displayed statements | CORRECT (the second uses the k-c.c.) |
| 7.2, "never available with (H) for all names" | CORRECT AFTER REPAIR (2.3) |
| 7.3 | CORRECT |
| 7.4 (1)-(7) | CORRECT |
| 7.5 (a) | WRONG as a stop; replaced by sections 3, 4 |
| 7.5 (b) | an attempt; not refereed |
| 7.6 | CORRECT AFTER REPAIR (section 5) |

## 1. What was attacked and stands
### 1.1 Lemma 7.3
* *D_h is open dense in V[h].* For r and a_0 there is (r',a) in D below (r,a_0). So the set of these a is dense in W and h meets it. V[h] has the same reals, hence the same L_Y, the same narrow slaloms and the same "all but countably many i". So (A) holds there, and 3.4 (a) of file 10 is a theorem of V[h]. CH is not used in 3.3 or 3.4.
* *One a for all u.* There are finitely many nodes u of length l, h is a chain, and D is open in the second coordinate.
* *The choice in N[e].* Each node e of level d is generic over N. In N[e] choose, for p in N, F n N and L, the condition T(p,L). It is a real, W adds none, and N[e] n V = N; so T(p,L) is in N. For fixed p and F the function L -> T(p,L) is coded by one real of N[e], so it is in N. Hence the union of the S_T(j), L <= j, is a narrow slalom *in N*, and x_i avoids it late for i >= d. This gives the thresholds. For i in F n N n Y the points are prescribed *in* first; 3.4 (a) passes to subtrees, so they stay in.
* *The list of the pairs (D,e)* is countable, as N and the level d are. It is not in N; 3.3 allows this.
* *Conclusion.* T_u is a condition of N, and (T_u,a) is in D n N with a < e. If u is on the generic branch, q_u <= T_u puts T_u into the generic filter. With D = {(r,a) : r forces a member of A below or equal to a}, each node of level d is above a member of A n N. So A is countable.

The proof is levelwise, so it holds for the posets L_{Y,T} of file 11, 2.2 as well.

### 1.2 Theorem 7.4
* **(1), again.** `between_iteration` asks for an iteration of any length and only that the iterands are *proper*: no CH, no chain condition, no pic. The bounds are a class of V closed under b -> 2^b, the widths are closed under fourth roots; this takes care of the composition of steps. Q * P and the collapses add no reals, so they localize for all bounds. Mathias forcing does, by the Laver property. L_Y does, by 3.6 (b), which uses (A) at its own stage only; (A) there comes from localization up to that stage. So there is no circle. A narrow slalom of a later model is a function with a bound in the class, so it lies in a slalom of V which x_i avoids. A Cohen real over V escapes some slalom of V infinitely often, so there is none. V has aleph1 reals and aleph1 is kept, so cov(M) = aleph1, and t <= cov(M).
* **(2).** Mathias forcing: `mathias_souslinDecides` is a one-step statement over an arbitrary transitive model with a Souslin tree; no CH. Collapses and Q are countably closed. P: file 4, 5.1, which needs h > aleph1 and that W is Souslin at the stage, and gives genericity for all nodes of level d at once. Limits: check 6, 3.3, without chain conditions.
* **(3).** The proof uses Mathias stages of cofinality omega1, the l-c.c. (sizes below l; L_Y has size c < l at stages below l), and properness. The new iterands do not disturb it. An inaccessible l does not have cofinality omega1, so no such stage is in I.
* **(4).** As in check 6, 3.4. aleph1 is kept, so the free sequence stays uncountable.
* **(5).** aleph1 many bits are in an earlier V_a by the k-c.c. The F_sigma code is absolute.
* **(6), again, where CH fails.** CH is used once, in file 7, 2.1, at the stage a' just after a collapse; it may fail at all later stages. 2.1 does not use that the tower is maximal. After a':
  * Without new reals: for N-generic q and a name W in N of a real, a condition in N n G decides W, so W is in N.
  * L_Y: file 10, 3.5. W'_t is in N for each node t of length L, because z runs through *finite* objects below l(m). Each t has its own m_t; joining the finitely many subtrees is a finite change. CH does not occur, (A) does.
  * Mathias forcing: file 11, 2.4 for all infinite sets. Diagonal intersection holds for this family in ZFC: given a decreasing sequence (A_n) choose the elements one by one. So CH is not needed.
  * Limits: file 7, 1.2 uses the closed set E and the choice of l only.
* **(7)** and the values are right; ~Pa follows from d > aleph1.

### 1.3 The strength (7.1)
If l is omega2 in V_l, it is regular in L. I is unbounded in k, so k and all limit points of I are limit cardinals of L, and by GCH in L the regular ones are inaccessible in L. The limit points of I form a club, so stationarily many l in I are among them. A club of k in L is a club in V. Right. "Collapsed at the stage l" is not used.

## 2. Repairs
**2.1 (7.1, CH at the stage).** *True:* if T adds no uncountable free sequence to K, then (H) holds, and the fragment with the pic exists (file 4, 3.1). *The converse is false whenever 3.1 applies to anything.* Let K_2 be ct after T, d dense in K_2 without convergent subsequence. Let K_T be the space of file 1, 8.5.1, with its countable dense set (c_m), and f : omega -> omega taking each value infinitely often. Let L be the closure of the points (d_n, c_{f(n)}) in K_2 x K_T.
L is ct, as a closed subspace of a product of two ct compacta (Malykhin, MEMORY). (d_n, c_{f(n)}) has no convergent subsequence. L maps onto K_T, so the free sequence which T adds to K_T lifts to L. But K_T is compact and first countable. So by density some b_0 in U has c_{f(n)} converging along b_0 to a point y, and b_0' is contained in K_2 x {y}, which is ct after T. A large Y may be cut down to b_0', so (H) holds. QED
*Replace the sentence by:* the fragment exists for those relations for which (H) holds after U; it is enough that T adds no free sequence to some b', b in U.

**2.2 (7.1, h > aleph1).** Check 6, 2.3 concerns sequences which are *eventually in b' for each b in U*. An arbitrary free sequence in K need not be of this kind. *Read:* every forcing which adds, after U, an uncountable sequence that is eventually in each b', b in U, gives omega2 the cofinality omega1.

**2.3 (7.2).** Proved is: h > aleph1 never holds after a poset of X. Not proved is that (H) then fails for some name. *Read:* "the only known sufficient condition for (H) for all names, h > aleph1, is never available". The count (14 rows not reached *by this method*) is right. For iterations add: by the k-c.c. the family is in V_l for some l of the stationary set.

## 3. A tower of Mathias sets together with h > aleph1 (PROVED HERE)
**The point.** Borel's conjecture needs a tower (T_x) such that all later coding posets branch only along sets almost contained in the earlier T_x. The Laver property at the other stages does no harm (`capturesTower`). SA needs h > aleph1 at the stages in I; then P uses its *own* Q-generic ultrafilter. h > aleph1 cannot be read off from the tower: {A : A n T_x is finite for some x} is dense open in the last model and no T_x is in it. And a full Mathias real at a stage of cofinality omega1 does not extend the tower. So one poset has to do both.

**3.1 The poset A(U,V).** U, V are selective ultrafilters such that no finite-to-one g has g(U) = g(V). Conditions (s,A,B): s a finite sequence k_0 < l_0 < k_1 < ..., A in U, B in V, all their elements above max s. Extensions add elements in turn, the k's from A, the l's from B, and shrink A, B. Conditions with the same s are compatible, so the poset is sigma-centred. Let T be the set of the k's and m the set of the l's. T is almost contained in each member of U, m in each member of V.

**3.2 Diagonal sets.** *Let C_m in U, D_m in V be decreasing, and f : omega -> omega. There are A in U, B in V and a partition into intervals I_i = [n_i,n_{i+1}) with n_i >= f(i) such that (a) two different elements of A u B lie in intervals whose indices differ by at least 2; (b) A \ n_{i+1} is contained in C_{n_i}, and B \ n_{i+1} in D_{n_i}.* So a in C_m whenever a is in A, m in A u B and m < a; the same for B, D.
Proof. Take A_0 in U, B_0 in V almost contained in all C_m, D_m (P-points), then the n_i recursively for (b). Shrink A_0 to have at most one element in each interval, with all indices of one parity; the same for B_0. For c = 0,1,2 let g_c(n) = the integer part of (i+c)/3, n in I_i. As g_c(U) and g_c(V) differ, shrink so that g_c[A] and g_c[B] are disjoint for all c. If the indices of a in A and b in B differ by at most 1, some g_c has the same value at a and b; so they differ by at least 2. For the last statement: m in I_i, a in I_j, j >= i+2, so a is in C_{n_{i+1}}, contained in C_m. QED

**3.3 Pure decision.** *For each statement phi and each (s,A,B) some (s,A',B') below it decides phi.* Call a stem t of type 1 (0) if some (t,A,B) forces phi (not phi), otherwise of type 2. If t has type 2, the next elements k for which t^k has type 2 form a set E_t in the ultrafilter concerned: otherwise those of one type i < 2 do, with witnesses (t^k,A_k,B_k), and 3.2 for the intersections of the A_k, B_k, k <= m, gives a condition with stem t which decides phi. If s had type 2, 3.2 for the intersections of the E_t, max t <= m, would give a condition below which all stems have type 2. Contradiction. QED So names with finitely many possible values are decided by pure extensions.

**3.4 Laver property.** *Let h be a name, h(n) < b(n), and c tend to infinity. Below each condition some pure extension forces h into a slalom of the ground model with at most c(n) values at n, for almost all n; the finitely many others are decided.* For each stem t let (t,A^t_n,B^t_n) decrease with n and decide h|n, with result h^t|n. Let C_m, D_m be the intersections of the A^t_m, B^t_m, max t <= m. Take A, B from 3.2, with n_i growing so fast that c(n) >= 2^{i+3} for n >= n_i, i >= 1. Let n be in I_j and t the part of the generic sequence below n_{j+2}. If max t < n_{j+1}, all later elements are >= n_{j+2}, so in C_{n_{j+1}}, D_{n_{j+1}}. If max t is in I_{j+1}, they are >= n_{j+3} by (a), so in C_{n_{j+2}}, D_{n_{j+2}}. In both cases they are in A^t_{n+1}, B^t_{n+1}, so h(n) = h^t(n). A u B has at most j+2 elements below n_{j+2}, so there are at most 2^{j+2} such t. For small n decide h|n_1 at the start. QED

**3.5** A(U,V) is ccc, keeps Souslin trees (sigma-centred), and keeps goodness of pairs (file 7, 3.1). The same proofs with one ultrafilter give all this for M(U), Mathias forcing relative to a selective ultrafilter.
*If U is a selective ultrafilter and V is Q-generic,* then in the model with V no reals are added, U is still a selective ultrafilter, V is one, and the hypothesis on g holds: given g and b in Q, split g[b] into two infinite sets; one, R, is not in g(U); the part of b over R is an extension which forces g(V) to contain R.

## 4. Borel's conjecture
**4.1 Theorem (PROVED HERE, relative to a Mahlo cardinal and the statements quoted).** *There is a universe with a Souslin tree W, an uncountable Q-set, s, b, d, non(M) > aleph1 = cov(M) = t, c = 2^aleph1 = aleph2, SA, J, B **and Borel's conjecture**.*

*The iteration.* Ground model, k, I, (x_i) and supports as in 7.4. Cofinalities are taken in V. Along the way a tower (T_x) is built, decreasing modulo finite sets. When the tower so far has no last element and cofinality above omega, let U_l be the filter which it generates.
* cf(l) = omega1: Q * A(U_l,V), V the Q-generic ultrafilter; T_l is the set of the k's.
* l in I: Q * P or a collapse, as in 7.4; at l+1: M(U_l), which gives T_{l+1}.
* other limit l of cofinality above omega: M(U_l).
* l = 0, or cf(l) = omega: Mathias forcing below an infinite T' almost contained in all earlier T_x.
* the remaining successor stages, each kind cofinally often: Mathias forcing below the last set of the tower (a *free* stage); L_{Y,T} of file 11, 2.2, T the last set of the tower, for all Y by bookkeeping; Col(omega1,c).

*(a) U_l is a selective ultrafilter in V_l if cf(l) > omega.* Each real of V_l is in an earlier V_x. A generic set of a later free stage is almost contained in A or almost disjoint from A, for each A in V_x: so U_l is an ultrafilter. Let (A_n) in V_x be decreasing, A_n in U_l. A free stage above x gives T_y such that T_y is almost disjoint from some A_n, or some finite change of T_y has b in A_a for all a < b in it; this is a dense set of conditions. The first case is impossible, as T_y and A_n are in U_l. So U_l is selective. At l+1, l in I, there are no new reals and nothing has changed.

*(b) Iterands.* All are proper and keep W: 3.5; 7.3 levelwise; the rest as in 7.4 (Mathias forcing below T' is isomorphic to full Mathias forcing). They keep goodness of pairs: 3.5; file 11, 2.4; file 10, 3.5; no reals. They have size below l at stages below l in I.

*(c) (A), cov(M) = aleph1, t = aleph1:* as in 7.4 (1), with 3.4 and file 11, 2.3.

*(d) h > aleph1 in V_l, l in I or l = k.* Let D_x, x < omega1, be dense open in Q, p a condition and b a name of an infinite set. As in check 6, 2.1 (c), take a < l of cofinality omega1, above the support of p, with b in V_a, such that each D_x n V_a is in V_a and dense there. Extend p at a by "b in V". Then V meets each D_x n V_a. So the set m of stage a is almost contained in b and in a member of each D_x. Some finite change of m is contained in b, and it is in all D_x. QED So s, b, d, non(M) > aleph1.

*(e)* SA, the Q-set, J, B, c = 2^aleph1 = aleph2 as in 7.4 (4)-(7). For the Q-set: the graphs of the x_i, i in Y, are relatively F_sigma through the levels in T, and T may depend on Y.

*(f) Localization along the tower.* Let y be a free stage, T = T_y. *Let h in V_k satisfy h(j) < 2^{next(T,j)+1}. Then h lies in a slalom of V_{y+1} of width w(j), w a fixed function of V* (the library's s'). This is `capturesTower`; its proof uses properness and the following. Iterands with the Laver property, or without new reals, localize for all bounds. An L_{Y,T'} at a later stage has T' almost contained in T, so the product of the bounds below i is at most C_i for almost all i in T' (`Bounding.prod_le`), and file 11, 2.3 applies.

*(g) Borel's conjecture.* Let X in V_k be uncountable, |X| = aleph1. X is in V_y for a free stage y, by the k-c.c. Let T = T_y = {e_0 < e_1 < ...}. Suppose X has strong measure zero. Then there are s_n in 2^{e_{n+1}} such that each x in X extends s_n for infinitely many n. By (f), with h(e_n) = s_n, there is (H(n)) in V_{y+1}, s_n in H(n), H(n) contained in 2^{e_{n+1}}, |H(n)| <= w(e_n).
Work in V_y with a condition (u,A), u not empty. By pure decision and diagonal intersections we may assume: for each stem t = u u v, v contained in A, and k in A above t, the condition (t u {k}, A above k) decides H(|t|-1) as a set H_{t,k}, contained in 2^k, of size at most w(max t). *This bound does not depend on k.* So, after a further diagonal choice, for each t the sets H_{t,k} converge for k in A to a set C_t of at most w(max t) points of 2^omega. Take x in X outside the countable union of the C_t. For each t, x extends no member of H_{t,k} for almost all k in A. Shrink A once more so that this holds for all t and all k in A above t. The condition then forces that x extends no s_n with n >= |u|-1. Contradiction. QED

**Row.** ~BN ~X ~D ~C Hu Me ~R M ~E **Z** ~Co ~O ~Pa, C2, J, SA, B: this is 2B Q T.

**4.2 Why the width matters: the model of 7.4 as written.** There L_Y branches at all levels. A sequence s_n in 2^{m(n)} is then caught only by sets whose size grows with m(n), not with m(n-1). In (g) the sets H_{t,k} grow with k, and C_t can be uncountable. I found neither a proof nor a refutation of Borel's conjecture there. It is no longer needed for the row 2B Q T.

**4.3 The other direction.** I did not find a way to keep an uncountable set of strong measure zero (row 2 Q T). Any Mathias stage followed by a tail which localizes along its real destroys all such sets of the earlier model, by (g). So a model of 2 Q T needs another proof of h > aleph1, or coding posets used on purpose with branching at all levels. *I gave this side only a few minutes; it is not a basis for an entry in the list of open questions.*

## 5. Corrections for 7.0 and 7.6
* 7.0, 3 and the row "2B Q, 2 Q" of 7.6: replace by "**2B Q T has a universe with SA, J, B** (check 27, 4.1; one more reader needed). 2 Q T: no model".
* "2 plain: the method gives 2B when Borel's conjecture holds": right; that row is already reached by file 4, 5.6.
* The remark on 1 Q T and the LEADs were not refereed.

## 6. What the next reader should attack
3.4 (the two cases for max t); 4.1 (a) at l+1 for l in I; 4.1 (d); 4.1 (f), that the library's proof of `capturesTower` allows Q * A(U,V) as a tower stage: the Lean theorem is stated for its own tower posets, for length omega2 and with `Spaced`, so it is *not* literally applicable. Only `between_iteration` is general enough.

## 7. Log (`date`, UTC, 23 December 2026)
Start 05:35:36. Lean files on the tower opened 05:39:58, on localization 05:42:07. The attack on section 7 and the search for sections 3 and 4 have no separate marks. Borel's conjecture was decided for the changed iteration, so the 20 minutes were not used up.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
