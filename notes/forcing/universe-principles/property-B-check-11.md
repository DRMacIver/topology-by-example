# Eleventh check of property B: the repairs of `property-B-check-8.md`, and the Q rows of `property-B-6.md`

Hostile reading, 23 Dec 2026 (UTC). [DM] = Dow, *Generalized side-conditions and Moore-Mrowka* (preprint, 22 Sept 2014). [D] = Dow, arXiv 2012.02758. [5] = `property-B-5.md`.

**What was read.** [DM]: sections 1 to 7 up to 7.1, from a text extraction of the PDF; I verified 2.8, 2.9, 4.3 and 5.2, and used the rest as confirmed in checks 5 and 8. [D]: sections 1 to 5, TeX source. `property-B-check-5.md`, `-6.md`, `-check-7.md`, `-check-8.md`, `-5.md`, `property-V-3.md`. Not read: Koszmider's paper on Souslin-free posets, Koppelberg, Velickovic-Venturi. Lemma R, Theorem R and [5] were not refereed again. No Lean was run.

## 0. Verdicts, errors first
| item | verdict |
|---|---|
| check-8, section 5, step (iv) (uncountable case of the corollary) | **GAP**: the infinite case is applied to a set of size aleph2, and it is proved for size at most aleph1. CORRECT AFTER REPAIR: a direct proof of a few lines (section 1), which makes steps (i)-(iv) unnecessary |
| check-5, section 3.2, last sentence (uncountable case of [DM] 5.5(2)) | used the order type omega1 which check-8 withdrew; CORRECT AFTER REPAIR (section 1) |
| check-8, 4.2 (successors of meets) | CORRECT AFTER REPAIR: the rule as worded gives both successors of a meet a singleton; the order must be stated (section 2) |
| check-8, 4.3 (at most one) | CORRECT AFTER REPAIR: v_i must replace u_i in the *definition* of r*, and the copies must be of the same type as u (section 2) |
| check-8, 4.1, 4.4; so Lemma 4.1' | CORRECT |
| check-8, section 5, statement, infinite case, (i)-(iii) | CORRECT |
| check-8, section 2 (prepared conditions) | CORRECT |
| B-6, 2.1, 2.2, 2.3, 2.4 | CORRECT (2.4 relative to [D], Lemma 23) |
| B-6, 2.5 (cells 1 and 5, Q T) | CORRECT; two details made explicit, and s = aleph1 in cell 5 proved (section 5) |
| B-6, 3.1 | CORRECT |
| B-6, 3.2, 3.3 (cell 8, Q T) | CORRECT; one normalisation at new branches (section 6) |

No model was found in which the hypotheses of a repaired statement hold and its conclusion fails. **The six entries stand.** The repairs in sections 1 and 2 are mine and have no other reader. They are short, and the first replaces an argument by a simpler one.

## 1. The corollary to Lemma 4.1'
**The gap.** Step (iv) says "by the infinite case A_1 is t-large for a tail". Here A_1 is the set of the t in C_x such that A cap a_t is uncountable modulo finite unions of a_v, v < t. By the corollary itself A_1 contains a tail of C_x, so it has size aleph2. The infinite case is proved for sets of size at most aleph1, because Lemma 4.1' needs an enumeration in type omega1. A subset of size aleph1 of A_1 which is still infinite modulo *all* finite unions is not provided.

**Repair in full.** Let A in V[G] be a subset of C_x, of size aleph1, uncountable modulo every finite union. Fix a one-to-one enumeration (z_i : i < omega1) of A, and put A_j = {z_i : i >= j}. No finite union of sets a_t contains an A_j, since it would contain A up to a countable set. Some p in G forces this for all j. By [DM] 2.6 and genericity there is r in G with K in M_r, where K* contains x, p and the name of the enumeration, and is as in 4.1'. As omega1 is contained in K, *the same K serves all A_j*. So for l = K cap omega2, each proper finite extension s of x|l and each finite F contained in C_s \ {s}, the set a_s minus the union of the a_d (d in F) meets every A_j. Hence it contains uncountably many members of A. So A is t-omega1-large for t = x|(l+k), 0 < k < omega. Let A_0 be the set of these t. By [DM] 4.3 and density, A_0 is t'-large for every t' in C_x above level l+omega, and [DM] 5.2 passes largeness to t'. QED
There is no reduction to an order type and no use of a least level, so the error found in check-8 does not arise.

*Infinite case, checked.* A is contained in K, because r is generic for K* and the enumeration has type omega1. So a finite subset E of A is in K, and 4.1' for A \ E gives infinitely many points. Correct.

**[DM] 5.5(2), uncountable case.** Let Q be ccc of size at most aleph1, and let q force that (z_i : i < omega1) enumerates A one to one and that A is uncountable modulo finite unions, but that for each l the set A is not large at t_l = x|(l+1). Take q_l <= q, a finite L_l contained in C_{x|l}, and j_l < omega1 (by ccc) such that q_l forces every z_i in a_{t_l} outside the union over L_l to have i < j_l. By pressing down, q_l = q', L_l = L and j_l = j on a stationary set of l. Let A_1 be the set of the t in no a_v, v in L, such that some r <= q' and some i >= j have: r forces z_i = t. A_1 has size at most aleph1. It is contained in no finite union (q' forces A to be uncountable modulo the union over L and any further finite set), so it is infinite modulo finite unions. By the infinite case A_1 meets a_{t_l} for some l of the stationary set. This contradicts the choice of q_l. QED

## 2. Lemma 4.1'
I reconstructed the whole proof with the repairs. These points must be stated.

**2.1 The definition of r\*.** At the meet w of u_j with x, both successors of w lie below some u_i (one below or equal to u_j, the other below all later u_i). "Every new successor node c < u_i gets {c}" therefore gives a singleton to both, which is impossible for twins. *Rule in full.* Treat the indices in increasing order. The nodes *of index j* are v_j, its twin, the nodes between v_j and the last limit below it, the meet w of v_j and x with its successors, the nodes between w and the last limit below w, and all twins, as far as they are not in H^r. For c < v_j of index j put a_c = {c}, and give the twin the complement, that is, everything else below it. For v_j itself put a_{v_j} = {v_j} u (trace), and give its twin the complement. A node of index j is never treated again for i > j.
*This is consistent, and r\* is a condition.* All nodes of index j have length at least l_j = K_j cap omega2, and they are in K_{j+1}. Let X be a countable model of r*. If X is in r|K then X is contained in K_1 and has no new node. If X is in M_r \ K then X cap K is in r|K, so again it has none. If X is in M_{r_i} \ K_i, then X cap K_i is in r|K and X is contained in K_{i+1}, so its new nodes have index i. Among the nodes of X of index i: [c]_X = {c}. The twin of c has no node of X above it, since the only nodes above it have larger index. The set {c} splits nothing below, and the complement contains everything below. For v_i and z in D cap X, the set [z]_X is the one computed in r_i, by the clause r_i|K_i = r|K of check-8, 4.1. QED

**2.2 The nodes v_i.** Ask of the copies, by elementarity, also: the twin of u_i is on x if and only if the twin of u is on x. Put v_i = the twin of u_i in this case, v_i = u_i otherwise, with trace e' = D \ e or e. The definition in 2.1 uses v_i. If r* were defined with a_{u_i} = {u_i} u e, then for u_i with its twin v_i on x the set a_{v_i} would contain every earlier v_j on x, and "v_j is not in a_{v_i}" would be false.

**2.3 At most one.** Let q <= r*, k in Q outside a_d. Let z be the least node of H^{r*} cap C_{v_i} with k in a_z. If k is in a_{v_i} then z is in a_{v_i}, as q extends r*. But z is not in D, since D is contained in a_d. So z = v_i: *k is in a_c for no c < v_i in H^{r\*}.* Suppose that k is in a_{v_j} and a_{v_i}, j < i. If v_j < v_i this is a contradiction. Otherwise v_j leaves x strictly below itself, and k is in one of the two complementary sets at the successors of the meet. One successor is strictly below v_j, the other strictly below v_i, and this is again a contradiction. QED

**2.4 The rest.** With this, for z in Q cap N, the intersections of a_z with a_{v_i} and a_{v_j} are in B(z,N), so a_z cap b(e') is, and for trace D also a_z cap a_d. If e' = D \ e, then a_z cap b(e) = (a_z cap a_d) \ b(e'). I checked that:
* r|K <= p, and r* <= r|K;
* k in K_1 and q|K_1 forces k in A (genericity for K_1, enumeration of type omega1);
* the models of q' form a chain closed under intersections, and H^{q'} is in H_T;
* the sets a_u and their twins are complementary;
* q' <= r: W is contained in the atom of y, the first node of the branch off x_0, and in no other;
* all pairs z < u in P: for z, u in U the set [z]_P only becomes smaller than the image of the old one; for z in Q it is an atom of B(z,N);
* the final claim for F.

So Lemma 4.1' is proved. It uses only CH and the genericity of section 2 of check-5.

## 3. Prepared conditions (check-8, section 2): CORRECT
Own proof. Each t in L is a limit node not in M. Take v_t in M on C_t above the meets and the bounded traces.
* *Adding v_t.* If t has a last limit node w0, then w0 is in M, and the new nodes are the nodes between w0 and v_t with their twins, all in M. L is a set of traces of nodes outside M, so it does not change. Let t1 in L with v_{t1} given, and let n be a new node in v_{t1}^+ \ t1^+. If t is not above t1, then t in H^r contradicts the choice of v_{t1} (or v_{t1} >= t, impossible for a node below v_t). If t > t1, then v_t is above the meet t1, so v_t >= u_{t1}, and all new nodes are >= u_{t1} or twins of such nodes, so above t1.
* *Adding u_t.* It is a limit, since a predecessor would be in M cap t^+. If H^r has no node above u_t, the largest meet m of u_t with nodes of H^r above t is >= t. The new nodes other than u_t lie between t and u_t or are their twins, are not in M, and have trace t. So L is unchanged. If one of them is in v_{t1}^+, then v_{t1} < t, so t >= t1 by the property of v_{t1}, and the new node is above t1.
* *Missing meets in Theorem R.* A meet m = s cap t is >= v_t. If the last limit below m is below v_t, the nodes under v_t down to it are already in H^{r'}, by closure under twins and meets. So the added nodes are in v_t^+ \ t^+ also when v_t is a successor.
* *G(r,M).* It is defined from r', the v_t and the u_t, contains r, and its members in M satisfy the hypothesis of Theorem R.

"Limit" is used nowhere. The example t = x|omega, x a real not in M, x|3 in H^r, is right, so the repair is needed.

## 4. B-6, sections 2.1 to 2.4: CORRECT
**2.1.** (a) Pull a left-separated family of Y_x back to X under phi_x; it stays one, and [5] 4.5 does not use the covering property. (b) CC => ScP: the closed complement of the union of the hat a_g, g in S, misses S, so it contains no club.
**2.2.** The rank is defined for stems of conditions below p0. If {n : s^n is ranked} is not in I, then s is ranked; so an unranked s gives f avoiding all ranked nodes, and no extension decides d_m. d_m exists because D is not contained in the compact set C u C_m. Two conditions with the same stem are compatible, which gives rank 0. At positive rank, f(s) is in I and {n in B : h(n) in K} is not, so one can choose n. For l in B(t): take m with F cap b contained in C_m and l_m(t) in K. L_I adds no uncountable branch, so (*) for the branches of V_a suffices. HS at the next stage (2.1(a)) passes from closures of countable sets to all closed sets.
**2.3.** (a), (b) correct. The small sets form an ideal, and omega is not small, because an infinite antichain of codes meets each b_y in at most one point.
**2.4, the points which I attacked.**
* *[D], Lemma 23.* Let K be the set of limit points of a sequence. If K has a point of countable character in X(Gamma), there is a convergent subsequence. Otherwise K consists of uncountable branches, all in V'. If K is infinite, one condition decides infinitely many of its points; the closure of this ground-model set contains a convergent sequence by Koppelberg's theorem, and its limit is of countable character by [D], Proposition 10, a contradiction. If K is finite, an isolated point of K gives a convergent subsequence. (Dow's text goes at once to uncountable K; this is enough.)
* *Counting.* h' depends on h and on x up to the supremum of h, so there are aleph1 many. Correct.
* *The limit is never x.* Let h' converge to z on a set of U. If z is an uncountable branch, then h' is equal to z at almost all n of this set, by Proposition 10. As phi_x(h'(n)) = h(n) < omega1, no h'(n) is x, so z is not x. If z is countable it is not x. Correct.
* By continuity of phi_x, h converges to phi_x(z) on a set of U, which is (*) for the dual ideal.

## 5. B-6, 2.5 (cells 1 and 5, Q T): CORRECT
*Details to state.* (1) A stage with L_U is placed directly after a Cohen stage, so that Gamma and its algebra are in V'. (2) ScP is proved by induction on *all* stages, as in check-7, section 4. For branches of trees of earlier stages use [D], Lemma 15 at limits; for new branches, which occur only at limits of E of cofinality omega1, [D], Lemma 30. That proof uses of the other iterands only that they are sigma-centred. (3) [5] 5.3 needs conditions with decided stems whose union at a common coordinate is a lower bound; all posets here have this.
*Q-set.* For Y contained in A and y in Y, b_y is small. For x in A \ Y no infinite subset of b_x is small, so the generic set meets b_x infinitely often. By 2^aleph1 = aleph2 all subsets of A are treated.
*t = aleph1.* X is infinite, has character at most aleph1 and no nontrivial convergent sequence.

***s = aleph1 in cell 5, proved here*** (B-6 cites it as read). Let (a_i : i < omega1) be such that every infinite subset of omega is split by all late a_i. It exists under CH: let a_i split the first i infinite sets. *Claim: the iterands (Cohen, L_I for I the finite or the small sets) and limits keep this.*
* *L_I.* Both ideals satisfy (+): each B not in I has an infinite subset none of whose infinite subsets is in I. Let b name an infinite set, b_m its m-th element. Let G_m(s) be the set of k such that no (s,f) forces b_m different from k. *If G_m(s) is empty, then for late i no (s,f) forces b_m outside a_i, nor inside.* Induct on the rank of s for deciding b_m; the rank is positive. Let B be the set of n with rank(s^n) < rank(s), which is not in I. If G_m(s^n) is empty for a set of n in B not in I, use the hypothesis for these n. Otherwise choose k(n) in G_m(s^n) for a set of n not in I. No value is taken on a set not in I, since it would be in G_m(s). So by (+) k is one to one on an infinite set none of whose infinite subsets is in I. A late a_i splits its image, and n can be chosen outside f(s) with k(n) in a_i, or outside a_i. *Conclusion.* Given s: if G_m(s) is empty for almost all m, take a large such m, with b_m >= m. Otherwise choose k_m in G_m(s) for infinitely many m; k_m >= m, and late a_i split the set of the k_m. In both cases, for late i, no (s,f) forces b cap a_i, or b \ a_i, into a finite set j. There are countably many s.
* *Cohen forcing* is the second case, for each of countably many conditions.
* *Limits.* At cofinality omega, with g_n cofinal, choose in each V_{g_n} conditions of the tail deciding b_m = k_m for all m; late a_i split the set of the k_m, for all n at once. At larger cofinality there are no new reals. QED

So s = aleph1, and D holds. The other values are clear. L_U does not satisfy (+), as it must not.

## 6. B-6, section 3 (cell 8, Q T): CORRECT
**3.1.** Correct: if n enters s after (0,{r_g}) is in the filter, then r_g is in C_n, so k is in no a_g, g in S; by density k can be taken outside any given finite union.
**3.2.** *R(Y).* H_g is a finite subset of A, so SC(A) applies to r(g) followed by an enumeration of H_g. The condition (s', H' u H_g) extends (s,H_g), because H_g agrees with H_d on the levels which decide C_n, n in s' \ s. To get uncountably many g, take g above any given bound. Correct.
*Limits, x old.* Correct for every cofinality, since the root of the Delta-system is bounded.
*Limits, x new.* I went through [D], Lemma 30. Given p' with p'|n in the filter and l forced outside hat a_F, *every* g of the stationary set with p' in P_{mu_g} and l < g works: p' and p_g have a common extension below the coordinate alpha_g; the index j of l in x|g is decided below alpha_g and is not in the domain of psi, because l is not in hat a_F; so psi can be extended to put the j-th piece into a^x_g. *Normalisation.* Dow writes a_g for the generator at level gamma_g. The levels gamma_g increase continuously, so gamma_g = g on a club of the ground model; thin S to it. p_g also decides x(g), and the side on which the piece is put depends on it. After removing the countably many g whose r(g) is not a condensation value, any d with p_d|n in the filter works, by density. Correct.
**3.3.** Put E above omega1, so that the first omega1 iterands are Cohen. `property-V-3.md` has had no referee as far as I know, so I proved non(M) = aleph1 for this iteration again. Conditions with F_a a finite subset of A in V are dense. Let N be countable, x not in N, and let r force c_x into the nowhere dense set K_j of N. Choose r' in G cap N deciding u extending r(x) with [u] disjoint from K_j, with r' extending r at the common Cohen coordinates, and containing s^r_a at the others. Then F^r_a is contained in C_n for n in s^{r'}_a \ s^r_a, because r is in G. So r and r' have a common extension whose value at x can be changed to u, a contradiction. Hence non(M) = aleph1, and so s = b = t = aleph1. cov(M) = 2^aleph1 = c = aleph2, A is a Q-set, and the tree of a Cohen real remains. SC(A) at i = 0 gives ScP at all stages, and [5] 5.3 applies.

**All three rows.** By [5] 5.2 the space X is an infinite HS T5 compactum without nontrivial convergent sequences, which refutes A, B and K.

## 7. Consistency test
With `tools/universe_rows.py` (level paper, 226 clauses) and the `values-*.yaml` of this directory, each of the six entries is satisfiable, and each determines all 13 exact values, which are those of the intended row. In the three Q rows ~A, ~B, ~K agree with everything that is forced. This tests only against recorded rules.

## 8. Changes made and to be made
* `values-B.yaml`: `checked: true` for `dow-ma-not-A`, `dow-sigma-centred-tree-not-A`, `dow-specialised-not-A`, `efimov-1-Q-T`, `efimov-5-Q-T`, `efimov-8-Q-T`, with this file in `source`.
* `dow-ma-not-A` remains relative to Koszmider's theorem that Martin's Axiom can be forced by an iteration of ccc Souslin-free posets of size aleph1, quoted in [DM]; nobody here has read it. The Q rows remain relative to [D] and [5].
* Not done (other manuscripts): check-8, 4.2, 4.3 and section 5, and check-5, 3.2, should refer to sections 1 and 2 here; property-B-6.md 2.5 and 3.2 to sections 5 and 6.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
