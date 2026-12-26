# Referee report on `property-B-check-27.md`, sections 3 and 4: a universe in the row 2B Q T with SA, J, B

Read: check 27 in full; `property-B-proof-side-12.md` ("file 12") in full; file 11, section 2; file 10, section 3; file 7, sections 1 to 3; file 4, 5.1 to 5.3 and 5.6; check 6, sections 2 and 3; check 22, section 2. Lean, read and not built: `CreatureQSet/ClassIterate`, `CreatureTower/{Bounds,Borel}`. Shown again here: 3.1 to 3.5 and 4.1 (a) to (g). *Not* shown again: the results of files 4, 7, 10, 11 confirmed in checks 6, 20, 22; file 12, 7.3 and 7.4, read again only where 4.1 changes them; the iteration theorem of the library. No literature search.

## 0. Errors first
**Theorem 4.1 stands. No gap was found.** To be repaired in the text:
1. **The order of the stages.** "Each kind cofinally often" must mean: *cofinal below every limit l of uncountable cofinality*, not only below k. (a) needs free stages cofinal in each such l, not only in k. *Repair:* for each limit l let the stages l+2, l+3, l+4 be free, coding, collapse; the bookkeeping concerns only the Y used at the coding stages. A limit of uncountable cofinality is a limit of limits.
2. **3.2 to 3.4, the first stem.** 3.2 speaks about m in A u B, but max s is not in A u B. *Repair:* shrink A, B first so that they lie in C_{max s}, D_{max s}, and in 3.4 take n_1 > max s. Then max t = max s falls under the first case for each j >= 0.
3. **3.4, order of choice.** c is given first, then f with c(n) >= 2^{i+3} for n >= f(i). This is what "n_i growing so fast" must mean, since the n_i come out of 3.2.
4. **4.1 (f), "this is `capturesTower`".** As check 27 says itself (its section 6), the Lean theorem does not apply. The proof is: `between_iteration` (any length, properness only) from the stage y+1, with the class `Bounding T`, and `Bounding.prod_le`. The one-step hypotheses are checked in section 2. So (f) is a paper proof which uses two Lean statements; the entry is of kind paper.

| Item | Verdict |
|---|---|
| 3.1 the poset A(U,V); 3.5 | CORRECT |
| 3.2 diagonal sets, 3.3 pure decision | CORRECT (2) |
| 3.4 Laver property | CORRECT (2, 3) |
| 4.1 (a) selectivity, also at l+1 | CORRECT AFTER REPAIR (1) |
| 4.1 (b), (c), (e) | CORRECT |
| 4.1 (d) h > aleph1 | CORRECT |
| 4.1 (f) localization | CORRECT, with the proof as in (4) |
| 4.1 (g) Borel's conjecture, and the row | CORRECT |
| 4.2, 4.3 | remarks without a claim; not refereed |

## 1. The poset A(U,V)
*3.2.* For elements a, b in the intervals i, i+1 two of the three functions g_c agree on i and i+1, and for one interval all three do; so disjoint images give a difference >= 2 between A and B. Inside A, and inside B, one element for each interval and one parity give the same. For m in I_i and a in I_j, j >= i+2: a >= n_{i+2} and A \ n_{i+2} is in C_{n_{i+1}}, which is in C_m as m < n_{i+1}. Right. The three functions are finite-to-one and in the model of U, V, so the hypothesis on g applies to them.
*3.3.* Types 0 and 1 exclude each other, since conditions with one stem are compatible. The filter concerned depends on the parity of the length of t only. If (t^k,A_k,B_k) decide in the same way for a large set of k, each extension with a longer stem is below one of them by 3.2. Right.
*3.4, the two cases.* n is in I_j, t is the part of the generic sequence below n_{j+2}.
* max t < n_{j+1}. The later elements are >= n_{j+2}, so in C_{n_{j+1}} (or D), which is in A^t_{n_{j+1}}, and n+1 <= n_{j+1}.
* max t in I_{j+1}. *The next element cannot be in I_{j+2}:* by (a) this holds also when it comes from the other set. Here, as in the last statement of 3.2, the condition on g(U), g(V) is needed, and it is available. So all later elements are >= n_{j+3}, in C_{n_{j+2}}, contained in A^t_{n_{j+2}}, as max t < n_{j+2}.

So the rest of the generic condition is below (t,A^t_{n+1},B^t_{n+1}), and h(n) = h^t(n). t is determined by its set of elements, and A u B has at most one element in each interval; so there are at most 2^{j+2} such t. Right. The slalom is in the model which contains U, V.
*Q \* A(U_l,V).* The model with V has the same reals, so a slalom found there is in V_l: the two-step poset has the Laver property over V_l. sigma-centred gives ccc, W stays Souslin, and pairs are kept (file 7, 3.1).
*Genericity of V.* For g in V_l and b in Q, one of two disjoint infinite parts of g[b] is not in the ultrafilter g(U). Its inverse image in b is infinite. Right.

## 2. Theorem 4.1
**(a).** T_y, y a free stage, decides each A of V_y, and tower sets decrease; so U_l is an ultrafilter when free stages are cofinal in l (repair 1). A decreasing sequence (A_n) of members of U_l is in some V_x, x < l, as l has uncountable cofinality. If no infinite part of B is almost disjoint from some A_n, B meets each A_n in an infinite set, and one chooses an infinite b in B with b n (elements above a) contained in A_a for a in b. A finite change of T_y is contained in it. This diagonal property gives both the P-point and the Q-point property used in 3.2.
*At l+1, l in I.* Q * P, and the collapse, add no new omega-sequences of members of V_l. So U_l is the same family, an ultrafilter, and the same diagonal property holds. The cofinality of l may become omega1; it stays uncountable. T_{l+1} is almost contained in all T_x, x < l. No coding stage lies between l and l+1, so nobody asks for a last tower set there.
*At l of cofinality omega* the tower sets of omega many cofinal stages have an infinite T' almost contained in all of them. Right.

**(c).** The one-step hypothesis for bounds of V is satisfied by L_{Y,T}, since the products below i are at most C_i for almost all i, in T or not. (A) at a stage uses only localization before that stage. No circle.

**(d).** Let E be the club of check 6, 2.1 (c), in V by the l-c.c. Stages a in E of cofinality omega1 are unbounded in l, and none of them is in I. The iterand at a is Q * A(U_a,V) with Q computed in V_a. "b in V" is a condition of it. D_x n V_a is in V_a and is dense and open there, so V meets it for each x < omega1. m is almost contained in each member of V, so in b and in a member of each D_x; as D_x is open under almost inclusion, m and its finite changes are in D_x. **It does not matter that m is not in the tower:** h > aleph1 speaks about Q of V_l, and P takes its own Q-generic ultrafilter over V_l. Nor is there a conflict with the remark in section 3 of check 27: the dense set which the tower misses is met by m. Right.

**(e).** P of file 4, 5.1 needs h > aleph1, the guess and W Souslin at l. The tower plays no part. The pair for J is chosen at a stage after a collapse, where CH holds, and each later iterand keeps goodness: linked pieces for A(U,V) and M(U), file 11, 2.4 for full Mathias forcing below T', file 10, 3.5 for L_{Y,T}, no new reals for the rest. The Q-set: each Y is treated at a coding stage, along the last T of that stage.

**(f), hypothesis by hypothesis.** Let y be free, T = T_y, and let the class be that of the exponential towers over next(T,j); it is closed under b -> 2^b. For a stage g > y:
* Mathias forcing below T', M(U), Q * A(U,V): Laver property over V_g; Q * P and collapses: no new reals. So they localize for *all* bounds of V_g. Properness holds for all iterands.
* L_{Y,T'}: T' is almost contained in T, since T' is a later tower set. By `Bounding.prod_le` the products below i are at most C_i for almost all i in T', and file 11, 2.3 applies.

`between_iteration` asks for nothing else: any length, no pic, no `Spaced`, and the class may be given at the stage y+1. The widths are functions of V, so the width w does not depend on T. Right.

**(g).** s_n is in 2^{e_{n+1}} and is coded by a number below 2^{e_{n+1}+1}, a bound of the class at j = e_n. The width is w(e_n), and e_n = max t is known *before* e_{n+1} = k. So the sets H_{t,k} have bounded size when k varies, and their limits form a finite set C_t. If x extends a member of H_{t,k} for infinitely many k, then x is in C_t. X is uncountable and in V_y, so some x in X avoids all C_t. The three diagonal choices are possible in Mathias forcing below an infinite set. X appears at an earlier stage by the k-c.c., free stages are cofinal, and it is enough to treat sets of size aleph1. Right.
*Why this does not contradict the Q-set:* only sets of strong measure zero are excluded, and the graphs of the x_i need not have it.

**Values.** ~D from s > aleph1; Hu, Me, M from b, d, non(M) > aleph1; ~R from cov(M) = aleph1; ~C from t <= cov(M); ~E, ~O, Z, J, SA, B as proved; ~Co from the tree; ~Pa from d > aleph1; ~BN, ~X, C2 from c = 2^aleph1 = aleph2. A is not claimed.

## 3. The entry
`mathias-tower-labels-Q-tree-B` is added to `values-B-proof.yaml`: `~BN, ~X, ~D, ~C, Hu, Me, ~R, M, ~E, Z, ~Co, ~O, ~Pa, C2, J, SA, B`, kind paper, `checked: true`, source with "Mahlo cardinal". Tested first on a copy of all `values-*.yaml`: no contradiction at the levels checked and paper. On the copy `values-joint-2.yaml` was left out: at that moment it was not valid YAML (`rules: []` followed by an item). Its author has since corrected the line, and the test on a copy of all files, with it, gives no contradiction either.
For the author of file 12: 7.0 (3), 7.5 (a) and the row "2B Q, 2 Q" of 7.6 have to be changed as check 27, section 5, says, now without "one more reader needed". The row 2 Q T keeps no model.

## 4. Log (`date`, UTC, 23 December 2026)
Start 05:45:35; sources read by 05:48:55; entry added by 05:51:53; report written at 05:52:39.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
