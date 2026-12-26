# Two short checks: the new Z in step 5 of property-A-Q.md 3.1, and MG in cell 5 Q (al-6B-check.md, section 5)

Another reader, not the author of either text. Labels: PROVED (argument redone by me), READ (statement or note read). No Lean was built.

## 0. Errors first
No error found in either argument. Small additions:
1. (1) *Invariance holds for i <= alpha*, not only i < alpha, and i = alpha is used in 3.1 (i). For i > alpha it is false in general and is not needed.
2. (1) *"Slots" must include the pattern coordinates inside promises and inside conditions of H_j, j < i.* In cell 6, 4.2, a code may also mention the random real r, which has no slot.
3. (2) *S should be normal* (each node has extensions on all higher levels) before one takes a generic branch y. Otherwise y may be countable. One passes to the normal part.
4. (2) *5 Q T needs a Souslin tree in the ground*, for example over L.

| Item | Verdict |
|---|---|
| (1) Z by recursion along a ground well-order of codes: invariant | CORRECT |
| (1) every triple is caught | CORRECT |
| (1) (O2), (O3) for the new Z | CORRECT |
| (2) MG in 5 Q T and 5 Q S | CORRECT |
| (2) item 3: L_A keeps Souslin trees | CORRECT |

3.1 for cells 2 and 6 stays **conditional on `eight-models`**. The repair of step 5 now has a second reader.

## 1. The new Z (property-A-check-3.md, section 3)
**Invariance (PROVED).** Let tau be the identity below alpha and i <= alpha. As in "Permutations" of [the details of the eight models](../eight-models/details.md), the generics (G,F) and (tau G, tau F) give the same universe, T_i is carried to tau T_i, and an induction on names shows that a code with all slots below i has the same value for both. So:
* "c is a valid code" may depend on the whole preparation, but in the same way for both. Hence the set I of coded triples and its order by the least code are the same.
* Steps 1, 2 and 4 take all objects without a choice, so their filters are the same objects. In step 3 the promises are relabelled.
* "T_i forces that i is still ct" and "T_i forces that a finite set of triples is safe" are statements about T_i up to isomorphism with ground objects fixed. By recursion along the order the *same set* Z results. Only the T-names in the promises of P_T(Z) are relabelled.

An arbitrary well-order of the triples of W_i[F_i] would not do. The well-order must be one of names, in the ground, and it is.

**Every triple is caught (PROVED).** Let K_R be a counterexample.
* For club many a of cofinality omega1 the names of R_a, z and the base are unions of names from earlier stages. By the k-c.c. all slots are below a. So the triple has a code of the required kind and is in I at stage a.
* If it is dead after step 4, 3.1 (i) is contradicted. If it is in Z, P_T(Z) kills it.
* If it is in I' but not in Z, then T does not force every finite part of Z_{<i} u {i} to be safe. So some t in T forces a promise on v u {i}, v a finite part of Z, whose ban meets all A^b. This is exactly the hypothesis of Power 3.3, i in I' \ Z, read in V2[G_T] with t in G_T.
* Power 3.3 uses only that v is a safe finite part of Z, that Z lies in V2, and that F_i is generic over V1[F_j : j not i]. How Z was chosen plays no part. v is not empty by Power 3.2.
* Two codes of one compactum may be two triples of which only one enters Z. The other is then killed by the case above. Triples without a code are not treated at stage i, and none is needed there.

**(O3), (O2).** The sequence (<_i) is a ground object common to all models. h lifts to an isomorphism of the models with aligned traces of steps 1 to 4, and Z is defined from common names. So h[Z n N_0] = Z n N_1. Both parts lie in the one safe set Z, so i and h(i) together are safe. This is what failed for the poset E.
In (O2) the sets Z of different pictures may differ, but on N membership is decided by the trace of steps 1 to 4, which is common. Safety is used in each picture for its own Z.
**Chain condition and size.** There are at most aleph3 codes with slots below i. The pic of P_T(Z) does not depend on the size of Z, and the steps 1 to 5 now contain no forcing for Z. So the antichain of size aleph3 is gone.

## 2. MG in cell 5 Q (al-6B-check.md, section 5)
**Item 1, MG: CORRECT (PROVED).**
* Laver forcing is used at every stage alpha of cofinality omega1. So 2.11 applies with beta = alpha and nothing between.
* Its hypotheses hold: under CH each iterand has the aleph2-pic. L_A is proper and its conditions are sets of finite sequences (`isPicIn_of_finSeqs`), and R by `isPicIn_treePoset` (READ). So CH holds at the stages, and reals are captured before omega2.
* Traces of the aleph1 families satisfy the interval hypothesis in V_alpha. Given a Laver condition, choose intervals [n,f(n)] such that the k-th meets the successor sets of the first k nodes above the stem. A member containing infinitely many of them meets each successor set in an infinite set. Thinning gives a condition which forces the range of the Laver real almost into that member.
* The Cohen reals which make cov(M) = aleph2 do not matter, as the argument looks at one stage at a time.

**Item 2, R: CORRECT.** R adds no reals, so (H) is trivial for it. A tree which is Souslin at the end was Souslin at each later stage where R was used, and R kills all Souslin trees of its stage.

**Item 3, L_A keeps Souslin trees: CORRECT (PROVED).** Points attacked:
* *L_A is the same in V[y].* A condition is a countable tree, a countable Z and countable runs into omega1. S adds no countable sequences and keeps omega1. X \ A is the same set.
* *Density in V[y].* For T* in V and s_1 in S some T** <= T* forces some s >= s_1 into D'. So these s are dense in S, and y contains one. The set of conditions forcing some s in y into D' is a dense set of V[y] and need not be in V. Pure decision is therefore needed in V[y], and it holds there, since its proof is for arbitrary dense sets.
* *Pure decision for dense sets.* If t^z|n is good for infinitely many n and one z, gluing with the supremum of the runs + 1 makes t good. At a node that is not good, each z in X \ A loses finitely many successors, and all runs survive. An extension in the dense set then has a good stem. Contradiction.
* *One s for the whole front.* The front is countable, y has length omega1, and D' is upward closed. The extension and its front are countable, so are in V, and "forces s in D'" is a statement of V about parts in V. So s is in G_e, above s_0.
* *Back in N.* G_e is in N, dense and upward closed. Its minimal elements form a maximal antichain, countable and in N, so below delta. Hence each y in S_delta has a predecessor in G_e n N. The witness is taken in N; its front is countable, so its parts are in N.
* *Fusion.* There are countably many tasks (y in S_delta, D' in N), treated like the dense sets of N in the blocks of kind P. The blocks of kind R are not affected. The result forces S_delta into D'. For D' = the nodes above a maximal antichain, this puts the antichain below delta.

**Item 4: CORRECT.** `souslin_iteration_of_step` asks properness of the iteration and one-step preservation at each stage, for the tree of the ground (READ). `preservesSouslin_laver` serves the limit stages, item 3 the others.

**Values.** `checked: true` set for `laver_coding_5_q_T` and `laver_coding_5_q_S` in values-menger-alpha.yaml. Unit propagation with all rules at level paper gives no conflict, and all 13 exact values are determined. The values other than MG and the Souslin tree rest on al-6B-check.md, sections 1 to 4, which I read but did not prove again. L_A is not in Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
