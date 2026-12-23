# Referee report on `property-B-13.md`: Theorems 1 and 2

Read: the manuscript, sections 0-4, line by line; section 5 only for consistency. `property-B-check-24.md`, section 2, checked again. Lean: headers and statements of `Theorems/ConvergentFreeSequence`, `Forcing/ConvergenceModels/SouslinCompactum`, `UniverseProperties/{SouslinCompactumRule,SequentialBRules,Translations}`. No build. "File n" = `property-B-proof-side-n.md`.

## 0. Results, errors first
1. **No error that affects a theorem. Theorem 1 and Theorem 2 are CORRECT.** All the points named for attack stand.
2. **The citation is right but not needed.** Juhasz and Szentmiklossy prove what the manuscript quotes: a compact T2 space with a free sequence of uncountable regular length has a convergent one of that length (search summary of the AMS abstract; paper not opened). The library has only the case with points of countable pi-character in all closed subspaces, which is not known for R. **Section 2 proves what is needed in a few lines**, without this theorem and without Arhangelskii's.
3. *Small gaps, filled below:* 3.1 (iii) (why the height bound is below c''); 3.2 (q_0 is among the q_j to be avoided, and the count allows it); 3.4 (which antichains, and that members of C are limits of Lim).
4. *Simplification:* check 24, step 1 (elementary submodel) is not needed for this R (section 3).
5. *Consequence for file 4, 6.2:* the plan "one Cohen real over a model of CH and SA" cannot give SA, since CH holds and there is a Souslin tree afterwards. For B it leaves the question open.

| Item | Verdict |
|---|---|
| Section 1, 2.1, 2.2, 2.3 | CORRECT |
| 3.1 with the Claim; 3.2; 3.3 | CORRECT (words added in 1.2, 1.3) |
| 3.4 = Theorem 1 | CORRECT; shorter proof in section 2 |
| Check 24, section 2, (b) => (a) | CORRECT |
| Theorem 2; 4.1; 4.4 | CORRECT |
| 4.2 | CORRECT: under t > aleph1 a compactum of weight aleph1 is sequentially compact |
| Section 5 | leads; not refereed |

## 1. The points of attack
### 1.1 2.2, constant D
Let D(x,y_j) = c1 and let the labels be below q. The label has height c1, so it is q|c1. A label is given to at most three m: a node t to itself, and possibly to * and to oo. So one value m, not x(c1), occurs infinitely often. The set {y : y|c1 = x|c1, y(c1) = m} is closed, so z is in it. Hence c'' = c1 and the label of z is q|c''. This is (E).
*Increasing D:* the limit d is in Lim, d <= c''. (F1) for x|d and the node q|d applies, as almost all y_j are in W(q|d,e). If d < c'', then x(d) = z(d) = q|d, and (F2) gives by induction x(c1) = * for d < c1 < c''. So q|d is alive at x|c'' and z(c'') = *. D > c'' infinitely often is impossible, since then z(c'') = x(c''). QED
*2.1:* if ht(p) is not a limit of Lim, no D lies in (e,ht(p)) for large e, so W(p,e) is empty.

### 1.2 3.1 (iii) and the last case of the Claim
Let e be the bound in (ii) for the heights of the common predecessors of q_i and q_k, i < k.
* *(iii) is meaningful.* Let p, p' of heights <= e be alive at x|c_1 and x|c_2, e < c_1 < c_2. Then p' is alive at x|c_1 too, because x is * at all levels between ht(p') and c_2. So p = p'. If x(c_1) is not *, p is dead at c_2. So there is at most one such c''; it is below c, and there are finitely many i. So e_k < c exists.
* *(E) for q_k, (L) for q_i.* c'' is in I, so c'' > e_k > e. The label of z is q_k|c'', and by 2.3 it is above p = q_i|d. So p is a common predecessor, ht(p) <= e < c''. The subcase d = c'' would give ht(p) = c'' > e; excluded. So d < c'', p is alive at x|c'', z(c'') = *, and x(c'') is not *, since z leaves x there. So c'' is the ordinal of (iii), c'' <= e_k. Contradiction.
* *(E) for q_i, (L) for q_k.* d is a limit point of (e_k,c), so d > e_k, and q_k|d is a common predecessor. Contradiction with (ii).
* *(E),(E)* and *(L),(L)*: as written. In (L),(L) with *, both nodes are alive at x|c'', so they are equal, of height d > e_k.
* *i = 0.* For q_k, c'' > e_k > ht(q_0). So (E) for q_0 fails. In (L), d < ht(q_0) requires x(ht(q_0)) = *, but it is q_0; and d = ht(q_0) gives y_j -> x by 2.1.

### 1.3 3.2: S_k and the count
* *Finite.* For fixed k apply (P) to O_k (a neighbourhood of x, as D_k is clopen), to N = k N_k, and to each of u_1,...,u_k. Each time all but finitely many c'' are good. S_k is contained in S_{k+1}, as O_{k+1} is in O_k and the required number grows.
* *Every c'' outside S_1 is treated, once, at a step k with c'' not in S_k:* if it is in some S_j, at the step where it enters; otherwise at the step of its index.
* *Enough nodes.* For each u_i there are k N_k = k^3 + k^2 + k candidates. At most k^2 k are used for all u_i together, and at most k+1 are excluded as q_j|c'', 0 <= j <= k (q_0 must be included; its restriction exists only for c'' <= ht(q_0)). k^2 + k >= k + 1. QED
* *Local finiteness.* The sets A treated at step k are closed and miss D_k and x; W(q_k,e_k) misses D_k; later W miss the finitely many earlier A. So each D_k meets finitely many of the sets, and they are pairwise disjoint. f_x is then defined piece by piece on D_{k+1} \ D_k.
* *(P) for (x,m).* At a step k >= i, n, N with O_k in O the k nodes t above u_i which received m = m_n have A(c'',t) in O and f_x = m there. So all of A(c'',t), which contains no point over x, lies in the neighbourhood given by O and V.
* *(P) at limits.* For c'' >= b all A(c'',t) are in O, and u has infinitely many extensions of level c''.

### 1.4 3.4, the use of (P)
* *u.* Suppose that each node has an extension without any s_v above it. A maximal antichain of such extensions is countable, so bounded by some e; but some s_v has height D(x,z_v) > e, and it is above a member. Contradiction. So some u is such that each node above u has some s_v above it. For e < omega1 let A_e be a maximal antichain among the s_v >= u with D(x,z_v) > e. It is countable, and maximal in cone(u). C = the limits c of Lim such that v < c implies D(x,z_v) < c, and A_e, with one index v for each member, is below c for e < c.
* For c in C and t in L_c above u, t is above a member of A_e for each e < c. (F1) gives f_{x|c}(z_v) = t for these v, once e is large. Hence the closure of {z_v : v < c} meets A(c,t), when t is not x(c).
* *(P) at c' > b.* The set {c_n} is infinite and contained in Lim n c'. So (P) for x|c', the neighbourhood O and N = 1 gives a c_n and a t above u, not x(c_n), with A(c_n,t) in O. c' may be any ordinal in Lim above b on which O depends. Right.
* *In W:* x|c, the f_x and all requirements are countable objects of V, and Souslin is used for W only through the ccc. R as computed in W is the set of all threads. R_c is compact in W, by the induction in the text (a fibre is a countable compact space).
* *No G_delta point:* right, as every M_c has more than one point.

## 2. The convergent sequence without a citation (PROVED HERE)
**Lemma.** *Let R be the inverse limit of a continuous system of length omega1 of countably tight compacta R_c, with projections pi_c. If R is not ct, there are points z_v, v < omega1, and x in R with pi_v(z_v) = pi_v(x), so z_v -> x, such that x is not in the closure of any countable part of {z_v}.*
*Proof.* Let A in R have a point in its closure which is in no closure of a countable part of A. Let A' be the union of the closures of the countable parts of A. The closure of a countable part of A' is contained in A'. A' is not closed; let x be in cl A' \ A'. For c < omega1 the set pi_c[A'] has the same property: for a countable E in A' the set pi_c[cl E] is compact, so it contains cl pi_c[E]. As R_c is ct, pi_c[A'] is closed, so it contains pi_c(x). Choose z_c in A' with pi_c(z_c) = pi_c(x). A neighbourhood of x contains a set pi_c^{-1}[O], so it contains z_v for v >= c. The closure of a countable part of {z_v} is in A', and x is not. QED
*Use:* in W each R_c is first countable. This replaces "free sequence, Arhangelskii, Juhasz-Szentmiklossy" in 3.4. All that follows uses only these properties of (z_v) and x.

## 3. The reduction of check 24
*Step 2, checked again.* (*) at a+1: the limit points of (d_n|(a+1)) are those of (e_n|(a+1)), which lie in R|(a+1). (*) at limits: R|a is closed. The c_v are disjoint, and for n in c_v, e_n|a = p_v is close to d_n|a. In the last argument a >= a_0 = v+1 > v, d|b_v converges at a to q, and two members of R differ at a over q; so b_v was treated at a. The nonempty closed G_delta set over p is not one point. Tightness: right, also in W, since d is countable and R' is closed in R. QED
*Step 1 is not needed here (PROVED HERE).* R_c has at most c points, since each coordinate is in a countable set. It is compact and first countable, so it has a base of at most c clopen sets. Under CH R has a base of aleph1 clopen sets, and it is a closed subset of 2^{omega1}. In step 2 the coordinates are then 0 or 1, "distance tending to 0" means "more and more of the first coordinates in a fixed enumeration of a agree", and the coordinate 1/n is replaced by countably many coordinates which isolate the d_n.

## 4. Does it prove too much?
* PW with a Souslin tree gives SA (Lean); there t > aleph1, and Theorem 2 needs CH. R is then sequentially compact and ct. No conflict.
* CH with A (Dow and Eisworth): no Souslin tree there. The ccc is needed to get u.
* Records: in `values-*.yaml` no entry with BN and ~O has SA or FP. The two entries with BN and SA (`ch-noTree-A-B`, `ch-noTree-with-A`) have O.
* B: from R one gets no T5 space. Nothing follows for B, and J holds under CH; so by SA, J => B only one direction is lost.

## 5. Wording of the rule (for `notes/forcing/universe-principles.yaml`; not edited)
```
- {rule: 'BN, ~O => ~SA', kind: paper, checked: true}  # property-B-13.md, Theorem 2; property-B-check-29.md
```
`kind: lean` after section 6. It has consequences by contraposition: SA, BN => O; and with FP => SA also BN, ~O => ~FP. It does not give BN, ~O => ~A by the listed rules, so that rule stays.
*Theorem in words:* "Under the continuum hypothesis, if there is a Souslin tree, there is a countably tight compact Hausdorff space which is not sequentially compact."

## 6. Lean plan
*What exists:* `SuslinLine.ExistsBinarySouslinTree` with `O_iff`, `BN_iff`; the level API of `Theorems/SubOstaszewski/Tree` (`T.Listed`, `T.height`, `T.Prefix`, `isLevelTree`), used for BN, ~O => ~A; `CountablyTightSpace`; `OmegaOne` with its club and recursion lemmas; `UniversePrinciple.SA`. I did not find resolutions of a space at all its points, nor inverse limits of length omega1 in the form needed; look once more before writing them.
*Order. Files A, D, E are independent of the hard part, so begin there.*
* **A. Tightness of a limit** (section 2). For compact T2 R with maps pi_c to ct spaces, monotone, which generate the topology. Easy; no trees.
* **B. One resolution step.** X compact T2, zero-dimensional, first countable, M_x compact metrizable and countable, f_x : X \ {x} -> M_x continuous. The space on the pairs (x,m) is compact T2, zero-dimensional, first countable; the projection is continuous. Prove compactness with ultrafilters.
* **C. Combinatorics of one step** (2.1-3.3). State it for one x, with an abstract structure `Stage` which contains: the levels of the tree up to c, the space R_c, D(x,.), labels, alive node, and the hypotheses (F1), (F2) below c and (P). Lemmas in this order: C1 = 2.2 with 2.3; C2 = choice of the e_k and the Claim; C3 = S_k and the choice of the A(c'',t); C4 = extension of a locally constant function from a locally finite disjoint family; C5 = (P) at c+ and at limits. This is the main work. Use only levels in Lim; index them by omega1 with a strictly increasing map to the limit ordinals, so that "c in Lim" becomes a type and "limit of Lim" an ordinary limit.
* **The recursion.** Avoid a recursion on types. Let the points of all stages be restrictions of functions x on omega1 with values in Option (Option (level)), and let the recursion define only the family f_x by well-founded recursion on c. The topology of R_c is generated by the sets U(x,t) and their complements, x of length c' < c, t isolated in M_{c'}: U(x,t) = {y : y|c' = x, y(c') = t} u {y : y|c' not x, f_x(y|c') = t}. The invariant "R_c is compact, first countable, and (F1), (F2), (P) hold" is proved by induction, with B at successors.
* **D. Theorem 1 in V** (3.4): A + the club argument + (F1), (P). Medium. The extensions W are not needed for the rule; leave them out at first.
* **E. The reduction** (check 24, step 2, in the form of section 3): under CH, for a closed nonempty ct R in 2^{omega1} without G_delta points there is a ct compactum with a sequence without convergent subsequence. One recursion of length omega1; no trees. Medium. Independent and usable for other R.
* **F. Weight.** Under CH R embeds in 2^{omega1}. Easy after B.
* **G. Rule.** `BN_and_not_O_imp_not_SA (h : BN) (hO : ¬O) : ¬SA`, in the pattern of `SouslinCompactumRule.lean`. The spaces are in `Type`, as SA requires.
*Risk:* C2 and C3 only. The rest is routine. Before C, write C1-C3 once more with every quantifier on k, e_k, S_k in the final order: at step k choose first e_k, then the A of step k.

## 7. For the next reader
Section 2 and the shortcut in section 3 are new here and have no second reader; the manuscript's own route (citation; elementary submodel) does not depend on them. **No value for B changes.**

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
