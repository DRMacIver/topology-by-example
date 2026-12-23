# Second reader's report: axioms-10.md, Theorem A, Lemmas 1-4, Theorem B, Proposition C, Proposition F

23 December 2026, first `date` 03:57:56 UTC. Labels: READ (where), PROVED (here), MEMORY, SEARCH (summary only). Not read as claims to be checked: 6.4, 6.5 (sketches), Proposition D, sections 1 and 3.

## 0. Errors first

1. **Theorem A, part 4: the pruned tree need not be a Laver tree.** The proof shows, for each x in X, that a_x(t,j) is kept outside a small set of t. The small set depends on x. A front node t which is exceptional for *every* x may keep only finitely many successors, or none. Repaired in section 2; the theorem stands. The repair uses a longer stem, so slaloms are *not* found by pure extension.
2. **Part 3: "let (T^n)_t decide f(n) for t in G_n"** is not pure decision, since f(n) has infinitely many possible values. It is Lemma 3 (a front of deciding nodes), with G_n above that front. Harmless.
3. **6.1, (U).** The fact quoted from memory is safe for *selective* ultrafilters, which exist under CH; Baumgartner and Laver prove it for these, as I remember (MEMORY). P-points are preserved too (Miller, MEMORY). Take a selective one. An absoluteness step is missing, and is supplied in section 1.
4. **Proposition F** is correct. "All conditions are generic, and Lemma 2 (ii) applies" needs the reduction to countably many coordinates written out, because a measure algebra on many coordinates is not sigma-linked. Section 4.
5. **"kappa > lambda^+"** for the library's model is not immediate from "strong limit of cofinality aleph1": one must exclude c = kappa. True, by MA(aleph1) (section 4).

**No statement is false. No contradiction with the literature was found.**

## 1. Verdicts

| Step | Verdict |
|---|---|
| Section 2, localisation theorem | CORRECT (statement of `exists_diagonal_guess` READ; the Lean was not rebuilt) |
| 6.1, the set X with (L), (U), (B) | CORRECT AFTER REPAIR (item 3) |
| Lemma 1 | CORRECT |
| Lemma 2, Lemma 3 | CORRECT |
| Lemma 4 | CORRECT |
| Theorem A 1 proper, 2 dominating | CORRECT |
| Theorem A 3, X stays smz | CORRECT AFTER REPAIR (item 2) |
| Theorem A 4, Laver property | **GAP as written; CORRECT AFTER REPAIR** (item 1) |
| Theorem B | CORRECT |
| Proposition C, Corollary | CORRECT |
| after the Corollary: (L) and (B) fail in V[G] | CORRECT |
| Lemma D of `axioms-8.md` | CORRECT |
| 3.4 of Report 8 up to (1), random case | CORRECT |
| **Proposition F** | **CORRECT AFTER REPAIR** (items 4, 5; details only) |
| "Tr holds in `realised_random_martin_power` iff triv(Phi) is always dense" | CORRECT; no value of Tr follows |

*(6.1), the missing step.* Let U be the ultrafilter, i Borel, q0 perfect. For the Sacks real s, U generates an ultrafilter in V[s], so some q <= q0, B in U and a bit v force i(s) = v on B. Thin q to a perfect q' on which i is continuous. The set {x in q' : i(x) = v on B} is closed in q'. If it were not all of q', a perfect part of q' would lie in the complement, and by absoluteness it would force the opposite. So it holds at each x in q'. For countably many parts choose B_k in U decreasing; each of the countably many earlier points x is treated first, by the member i(x) or its complement of U. A pseudo-intersection of the B_k serves all.

## 2. L_X

**Lemma 1.** The point to attack is "the first front above a node has a single index". Let u be a node and F_n the first front with a member at or above u on some branch through u. Then F_(n-1) has a member strictly below u, which lies on all branches through u; so n is the same for all of them. Hence n(u), a maximum over the finite set U(u), exists. The new fronts inside T'_u are a tail of the old ones, so a node of U_x(u) which had its first front in the tail keeps it, and one whose first front was cut off has no exceptions left. U_x(u) is Borel in x: "x in lim succ(t)" is, and the rest is quantification over countable sets. For almost all u no exception remains, for the others the union of finitely many finite sets is finite.

**Lemma 2, 3.** As written. The tree of hereditarily bad (or unranked) nodes arises by removing finitely many successors at each node, so it is a condition; the extension found has a stem which is one of its nodes.

**Lemma 4.** T has at t in G_n the successors of T^n at t, minus finitely many. Nodes between G_n and G_(n+1) have those of T^(n+1). So T is a Laver tree with fronts G_n, and T ⊆ T^n. For u' in U_x(n), above some ta with t in G_(n-1), the first front among the G's at or above u' is G_n. If U_x(n) ⊆ U(n), the cone of ta is removed. So exceptions remain for finitely many n only. The removal takes away nodes only, so what was decided or met above the ta stays. Correct.

**Part 1.** Each T^n is in M, the sequence is not. The final removals are made in V. T_u <= (T^n)_u, which is in D_n cap M, so genericity holds.

**Part 3.** Let D_n be the set of conditions deciding f(n); take G_n above a front given by Lemma 3 inside each (T^(n-1))_(ta). A condition T' <= T has its own witness, so x is in lim succ_T'(t) for some t above any given level. If t is off the G's, then x is in X_0, by the thinning. This is legal, as witnesses ask nothing of nodes off the fronts. So t is in some G_n with n large, and some successor a, an initial segment of x with |a| >= f_t, forces g'(n) = x|f(n). Correct.

**Part 4, the choices.** I checked the order of choices: (a) the fusion with c_t(a); (b) off the fronts, C_z and k(zc), from the front down; (c) at front nodes the widths of Lambda(t,j), as a function of the index of (t,j) only; then kappa_(t,j) so fast that the nodes u with k(u) <= m are few, *counting* the sizes of the Lambda; then L_(t,j), and Lambda from (L); (d) Sigma; (e) the pruning. There is no circle, since y_t is defined with the unpruned succ(t).
 *Exceptional nodes.* The modulus of convergence at (z,m) is bounded, by (B), outside finitely many pairs (z,m) for each x. As k is finite-to-one, only finitely many nodes zc are exceptional for x. Sigma fails for finitely many m, and for each of them only finitely many u have k(u) <= m. So for each x there are finitely many bad nodes u, and the bad t are those in the first front above one of them, together with the t with x not in lim succ(t): a small set.
 *Pruning.* For t outside this set, almost all a_x(t,j) are kept, so x is in lim succ'(t).

**The gap, and its repair.** Let Bad be the set of t in the G_n which keep only finitely many successors. Fix any one x in X. Bad is contained in the small set belonging to x. So there is a finite set U of nodes such that each t in Bad lies in the first front at or above some u in U. Let N be larger than the indices of these fronts. By the definition of N no node of G_n, n >= N, is in Bad. Take v in G_N (of the tree before pruning (e)), and let T' be the pruned tree above v. *Every node of T' has infinitely many successors*: front nodes since they are not in Bad, the others since nothing was removed there. T' has the witness (G_n cap T')_(n >= N) by the paragraph above, so T' is in L_X, and it is below the original condition.
 The way to v may use words which the pruning removed, so change Sigma at finitely many places: let z0 = v^- be the last node of the form ta at or below v, and k0 the number k(z0). For m < k0 the value h(m) is decided at v; replace Sigma(m) by this one value. In "The tree is in L_X" the case "m < k(z0), z0 was kept" is, for the first section above v, true by this change; in later sections it is true because the edge was kept. For m >= k0 nothing changes. So T' forces h(m) in Sigma(m) for all m. (If v is itself reached through earlier front edges, all of their numbers k are treated the same way: replace k0 by the maximum of them.) QED

**Test of Theorem A.** One might expect a conflict with Laver's theorem that Laver forcing makes ground sets of reals lose strong measure zero. There the successors of *every* node may be thinned, which removes all but countably many x. In L_X this is forbidden at the fronts. Laver's argument reappears exactly as Proposition C, at the free nodes, and gives only failure of capture *almost everywhere*. So there is no conflict.

## 3. Theorem B and Proposition C

**Theorem B.** V_b satisfies CH, so it has aleph1 slaloms of width w below 2^(f(n)). Each function of W below this bound is almost captured, by the Laver property; finite changes make it captured everywhere. X is smz in W and b > aleph1 in W. Section 2 in W gives one slalom of V_b which captures x|f(n) almost everywhere, for all x in X. w must tend to infinity. Correct.

**Proposition C.** The names S(n) are bounded once |c| = d(n) is known, so Lemma 2 decides them above zc, inside the fusion: {zc} is a front, and G_(k+1) lies at or above it. The nodes z are on no G_k. So succ(z) may be thinned to make the decided sets converge to at most n+1 points, and finitely many further successors may be removed. Every branch meets infinitely many such z. Correct. For the Corollary: V_b[G] satisfies CH, and d, S are the f, S of Theorem B with V_b[G] as the model, w(n) = n+1.

**(B) fails in V[G].** For a name r, above a free node decide r(n) at a front (Lemma 3). Then thin all nodes below level r(n), which is allowed by Lemma 1 if the witness starts later. For x outside a countable set finitely many removals avoid x there. Correct.

## 4. Proposition F

**Contradictions, first.**
* *Random models.* Whether there are nontrivial automorphisms after adding random reals is **stated as open** in Brian and Dow, arXiv 2603.07214, Question 3.4 (READ), for aleph2 and for more random reals. So nothing known contradicts F, and F is a partial statement on that question. I say nothing on whether F is known.
* *Cohen models: the real test.* The same proof works for lambda^+ Cohen reals (3.4 has the Cohen case). It says that a nontrivial automorphism there has triv(Phi) not dense. Brian and Dow (READ: abstract, main theorem, introduction, section 3 end) prove that every ground model automorphism, the identity included, has 2^kappa extensions in the kappa-Cohen model. No conflict: these extensions agree with a trivial map on *ground model* sets only, and the paper, where I read it, does not claim that they are densely trivial. By the Cohen form of F, those that are not trivial cannot be.
* *MA and nontrivial automorphisms* (Velickovic; Shelah and Steprans, arXiv math/9308214, statements READ): there are models with a nontrivial Phi which is trivial on many sets. They are not extensions by many random or Cohen reals of a model with smaller continuum. Under CH there are nontrivial Phi with triv(Phi) dense; there kappa <= c, and F does not apply.
* *Sharpness.* With kappa <= lambda there is no coordinate outside S, and the proof stops, as it must.

**(i) Reflection.** Let Phi be a name for a lifting. Over W0 there are lambda nice names of reals with supports in a set S_a of size lambda, by lambda^aleph0 = lambda. For each choose, in W0, a name of its image, of its inverse image, and names of Skolem witnesses for (H(omega1), Phi); all have countable supports. Let S_(a+1) contain them. For limits take unions, and S the union over a < omega1. A real of W0[G|S] has a countable support, so it occurs at some a. So Phi|W is evaluated from a function in W0 and G|S, and it is in W; elementarity is clear. |S| = lambda < kappa. Correct.

**(ii) (E) for the rest.** W[x] is a random extension of W by a coordinate outside S, the rest is a measure algebra B over W[x]. Let M* = M[x] be countable and elementary, and let (A,z) escape M*. Let e' in M* be a name of a partial function and k<w, and suppose that some r in B forces e'(j) = z(j) for all j >= k in A. e' has a countable support K in M*, as a set of coordinates. The projection r' of r to the subalgebra B(K) forces the same, since these are statements about B(K)-names. B(K) is sigma-linked, by linked sets C_n with (C_n) in M* (K is countable in M*). Let r' be in C_n. Put e(j) = v if v is the only bit which no member of C_n refutes. e is in M*, and as in Lemma 2 (ii) e(j) = z(j) for all j >= k in A. Contradiction. So every condition has an extension refuting e' at some j >= k. By density, 1 forces that no name of M* captures z. All conditions are M*-generic by the ccc. Correct.

**(iii) Countably many injections.** Let q force y' = Phi(x), y'' = Phi^{-1}(x), and let h_a in W induce Phi|W on P(a). By elementarity it does so in V[G]. So y' cap B =* h_a[x cap a] and y'' cap a =* h_a^{-1}[x cap B], B = h_a[a]. By (E) both pairs do not escape M[x] for x below the projection of q, and (1) of 3.4 holds on a set of positive measure. By Lebesgue's theorem it holds on more than 9/10 of some [s]. The relation h of (s,i,i') is a one-to-one function: two values l, l' for one j would give x(l) = x(l') on more than 8/10 of [s], and l, l' >= |s| makes this 1/2; the same with j, j' by the second equation. h contains h_a up to finitely many points, and h is in W. There are countably many (s,i,i'). Category and "not meagre" are not used. Correct.

**Lemma D**, checked again. (1): if D_k is not in p, take A_k disjoint from D_k. (2): the choice of points is possible, since each demand excludes finitely many points of A_n; phi(p) contains E_k for all k. (3): an injection which fixes an ultrafilter p is the identity on a set of p (Katetov, MEMORY; proof: colour the graph {l, h(l)} with three colours); triv(Phi) is closed under finite unions. Correct. In W it needs that triv(Phi|W) is dense *in W*; for infinite a in W, "there are an infinite a' inside a and an injection inducing Phi on P(a')" reflects by elementarity.

**The library's model.** READ: `exists_strong_limit` and `exists_ctm_random_over_martin_large_power`. kappa is a limit cardinal of cofinality aleph1 with c <= kappa in the ground M, which satisfies MA(aleph1). There 2^aleph1 = c, so cf(c) > aleph1 by König, and c is not kappa. So lambda^+ < kappa. lambda^aleph0 = lambda holds as lambda = c. So F applies. If Tr holds, triv(Phi) = P(omega) for all Phi; the converse is F. The statement is a reduction, and density is still unproved. For the *plain* row (`realised_random_martin`: aleph2 random reals, c = aleph2 in the ground) F does not apply, as the manuscript says by restricting to the power row.

## 5. Values

None proposed by the manuscript for Tr or LB in cell 6, none added here.

Second reading: 03:57:56 to 04:01:58 UTC (`date`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
