# Check of `j-and-t-2.md`

I did not write the text. All proofs were reconstructed by hand; Lean files were read, not run, and "read" means the statement and, where said, the proof. Notation as in `j-and-t.md` and `j-and-t-2.md`. The repairs below have not been read by another person.

## 1. Errors, most important first

**E1 (Lemma 20, Theorem 7: the condition q built there need not lie in Q).** Clause (b) for q asks that, for each x, all labels at almost all levels outside E_d are right for x. The text says "for x < d all labels at late levels are right", but a state only promises this at the levels *not in* E_{i_k}.
Take a level j in E_{i_k} \ E_d with H_r <= j < G_{k+1}, H_r the height of the tree T_r used at step k. There q follows p(m,e_n,s), an arbitrary condition below p^+_{s'} that was chosen to meet dense sets of N. At levels in E_{i_k} the condition p_k only *contains* big sets of right labels, so the single label that is kept may be wrong for x.
If c_x < i_k then v_x may have points at infinitely many such levels, and this may happen at every step k. So (b) can fail.
*Repair.* A state requires: **at all levels >= G_k all labels of p_k are right for the first k indices x < d.** Lemma 18 gives this: apply it with H = the first k+1 indices when the p(m,e,s) are moved to the index b(m), and let g(m) lie above the exceptional levels. Clause (a) for p_k is kept by Lemma 18.
Now every label of q at a level in [G_k, G_{k+1}) is a label of p_k, so it is right for the first k indices, and (b) holds for x < d. For x >= d, v_x is almost inside the levels of E_d by (2). Nothing else in the proof changes; in Lemma 19 (i) "right for F" becomes automatic.

**E2 (Theorem 7, 1.6: "The iterands are proper"; also a hypothesis of Lemma 17).** This is not proved. Lemma 20 gives N-generic conditions only for *good* N. Properness needs them for club many N, and (G1) can fail for stationary many N:
*Example.* Let x be a Miller real over V (take x injective or pass to its records, that is, the values larger than all earlier ones). Let N in V be countable elementary, d = N cap omega1, T a condition of N. By (T4) with b = 0, c_d is Cohen over N.
Below a splitting node t and each successor i choose in N a condition r_i in the next dense set, with stem s_i through t^i. The set of points that are constantly 1 on [i, max s_i] for infinitely many i is a dense G_delta coded in N, so it contains c_d. Keep only these i, and among them those for which c_d has a 1 between the last record of t and i.
This fusion gives an N-generic condition forcing that c_d has a 1 in almost every interval between consecutive records of x. As N and T were arbitrary, stationary many d have this property in V[x].
For them the test with t(m) = a string of zeros that covers a whole record interval above m, g(m) = m + |t(m)|, b = 0, is met only finitely often. So the models N' in V[x] with x in N' and N' cap omega1 = d are not good, for stationary many d.
The proof of Lemma 20 applies (G1) to F_k, so it says nothing about these N'.
*Repair.* Properness of Q needs only gaps, not the points c_d, and the gaps can be made good for *all* N. Add to (T4):
> (T5) For limit i let f_v (v < omega1) list the functions omega -> omega of V. For each v < i, e_{n+1} > f_v(e_n) for almost all n, where (e_n) enumerates E_i.

In the construction of E_i choose e_{n+1} also above the values at e_n of the first n functions with index below i. This is compatible with the promises.
**Lemma G.** Let W have the same omega1 as V, let no function of W dominate all functions of V, let N be countable elementary in H(theta)^W with the lists of 1.2 in N, d = N cap omega1. Then for g : omega -> omega and b : omega -> omega1 in N there are infinitely many n with E_d \ (e_n+1) inside E_{b(e_n)} \ g(e_n).
*Proof.* Let beta in N be a countable ordinal above all b(m); it exists by elementarity, so beta < d. In N there is a nondecreasing g\* >= g such that E_beta \ g\*(m) is inside E_{b(m)} for all m. E_d is almost inside E_beta, so it is enough to find infinitely many n with e_{n+1} > g\*(e_n).
Suppose e_{n+1} <= g\*(e_n) for all n >= n0. Let f in N cap V be nondecreasing. Its index is below d, so by (T5) e_{n+2} > f(e_{n+1}) for late n. For late m let e_n <= m < e_{n+1}; then f(m) <= f(e_{n+1}) < e_{n+2} <= g\*(e_{n+1}) <= g\*(g\*(e_n)) <= g\*(g\*(m)).
So g\* o g\* dominates every function in N cap V. By elementarity it dominates every function in V. Contradiction. QED
**Lemma P.** If W is localised, has the same omega1, and has no function dominating those of V, then Q is proper in W.
*Proof.* Let N be any countable elementary submodel containing Q and the lists, p in Q cap N. (G2) holds, since N contains the ground list of slaloms and W is localised. Build q as in Lemma 20 (with E1), but with m = e, without strings t and without the choices for S; the step k uses Lemma G for (g,b) in place of (G1). The checks of (a), (b) and genericity do not mention c_d or S. QED
*The hypothesis holds in all models of the iteration:* for g in W take a good N containing g; by (G1) e_{n+1} > g(e_n) infinitely often (use a nondecreasing g), so the function "next element of E_d", which is in V, is not dominated by g. So in the induction of Lemma 17 the iterands are proper at each stage, and the standard theorems (properness of the limit, aleph2-chain condition for iterands of size aleph1 over CH) apply as the text uses them.
(T5) does not disturb (T1) to (T4).

**E3 (Theorem 8, Souslin trees).** `Mathias/Souslin.lean` proves the preservation for the iteration of Mathias forcing *alone* (`mathiasIter_preserves_binarySouslinTree`). The mixed iteration needs the one-step statement `PreservesSouslin N (mathiasPoset N.carrier)`; I did not find it in the library (for Laver it is `preservesSouslin_laver`).
*Repair.* Let N be a countable elementary submodel, d = N cap omega1, T a Souslin tree and (s,A) a condition of N, D a name in N for a dense open subset of T. By `exists_row` in that file (read), for each n and x0 there are x above x0 and an n-extension of the condition below which "x in D" is forced. The set of such x contains a dense open subset of T in N, so it contains all nodes above some level < d.
So for a node y of level d and a name D in N the n-extension can be chosen in N. A fusion treats all pairs (y,D) and gives a condition that forces every y of level d into every D. So T stays Souslin. QED

**E4 (Lemma 17, limit step).** That the committed values are really taken by the f_l at the end is not said. *Repair.* At the stage x_n choose the new sequence below r_J with J >= n; Lemma 15 allows all large J. Then the first condition of the new sequence forces f_l(j) = f\*_l(j), in S_d(j), for J_l <= j < n. The union q forces these conditions into G, so f_l(j) is in S_d(j) for all j >= J_l.

**E5 (Lemma 20, last part).** "Given r and f take a good N that contains both" is a property of W, not of Q. Add to Lemma 20 the hypothesis: every element of H(theta)^W lies in a good N. In V[G_z] it holds by Lemma 17 for P_z and density. So Lemmas 17 and 20 are one induction on the stages.

**E6 (small).** (a) "Constant tests show that E_i is almost inside each E_x": the test with value x may have an index >= i. Put the promises "inside E_x", x < i, on the list of tasks directly.
(b) g(m) must be *larger* than all m', since "met" asks for m' < e_{n+1}. (c) The count of values in "Slaloms" omits the places H_r <= j < G_k; there the value depends on the node of height G_k, that is, on a node of height e_{n'}+1 of the step before, and e_{n'} < j. The bound is the same.
(d) Lemma 6 gives a club C that need not contain 0. Use the poset for {0} u C with any function on the first difference. (e) Lemma 23: "posets without new omega-sequences" must also be proper. (f) The conclusion drawn from Lemma 24 needs CH at the intermediate stages and the aleph2-chain condition (iterands of size at most aleph1 over CH).

**Not an error, but out of date (4.1).** That Mathias forcing keeps every unfilled omega1-tower is in the library: `keepsTowers_mathias` (`JointProfiles/TowerSteps.lean`, read). Miller forcing, trees and Mathias forcing are therefore no obstacle to "not T in 2B Q". Only Laver forcing (which can perhaps be avoided) and the coding posets are left.

## 2. Verdicts

| Claim | Verdict |
|---|---|
| 1.1, 1.2 (numbers, tower) | CORRECT AFTER REPAIR (E6a; add (T5)) |
| Lemmas 15, 16 | CORRECT |
| Lemma 17 (joint preservation) | CORRECT AFTER REPAIR (E4, E5) |
| 1.4 (Miller, Souslin trees) | CORRECT |
| Lemmas 18, 19, 21 | CORRECT |
| Lemma 20 | CORRECT AFTER REPAIR (E1; also E5, E6b, E6c) |
| "The iterands are proper" | GAP as written; CORRECT AFTER REPAIR (E2) |
| **Theorem 7**, T and S | CORRECT AFTER REPAIR (E1, E2) |
| **Theorem 8**, T and S | CORRECT AFTER REPAIR (E3), relative to the repairs E2, E3 of `j-and-t-check.md` |
| Lemma 22 | CORRECT |
| Lemma 23 | CORRECT (E6e) |
| Lemma 24 | CORRECT; its consequence needs E6f |
| Lemma 25 and its consequence for NB | CORRECT |
| Open sides (2, 3, 4) | rightly left open; I found neither a proof nor a refutation |

No claimed value is false. I tried to refute both theorems along the points of the request; the results are in section 3.

## 3. Reconstruction of Theorem 7

**Numbers.** Read in `Numbers.lean`, `System.lean`, `Params.lean`: `Num.prod_le_of_tower` (product of all values at places below e is at most C_e), `Num.pow_W_le` (((j+1)W_j)^(j+2) <= s'_j with W_j = N_0...N_j f_j (j+1)), `Num.mul_s_lt`, `System.colour`, `prescribe`, `card_fixed`, and `fixed_all` (the set of all labels fixes no point; it is a field of `Params`, not of `System`). They give all uses of "narrow" in 1.1.

**Tower.** Successor: at the level j one avoids at most j points of A_i(j) and n(j) sets of size <= s'_j, fewer than P_j points. The new points lie on levels of E_i, which is almost inside E_{i'} for i' <= i, so (T2) holds. (T3) holds for all i' <= i, because S_y^l with l < y <= i' is on the list at stage i.
Limit: for v < i with v <= x_n among the first n indices the block [L_n,L_{n+1}) misses the first n slaloms of v and is empty off E_v. (T1) is clear. (T4): the string starts at m = e_n, and the next element is above m + |t(m)| and in all promised sets.

*Does the tower stay unfilled, and does it matter?* Nothing in the proof needs that (A_i) has no pseudounion. J fails as soon as gamma(A) is completely normal for a strictly increasing omega1-tower (`compact-convergence.md` 5.1), which is absolute as long as omega1 is kept. t = aleph1 comes from cov(M) = aleph1, not from this tower.

**Good models.** (G2) is automatic in a localised model: a function of N below h_l is in a ground slalom T_v with v in N, so v < d. (G1) and (G3) are not automatic (E2). In V all N are good.
(\*): S is Souslin in W, so it adds no omega-sequences; apply this in N to the generic branch b_s.

**Lemmas 15 and 16.** The set {f^J_l(j) : J <= j} has at most j+1 elements, a bound that lies in V. So the slalom X_l, coded below 2^h, is caught by a ground slalom in N, and so by S_d. For j < J the values are those of f\*_l, because r_J <= p_J. With slaloms T_J^l of width w the union has width (j+1)w(j), again narrow and in V. Both proofs work with a separate number J_l for each name.

**Lemma 17, joint preservation.** *Successor.* In N[G_z] let J be the largest number with p_J|z in G_z. The interpretation f'_l agrees with f\*_l below J, so p_J|z forces f'_l|J = f\*_l|J. Hence (p_J|z), f\*_l, J_l is a commitment for the first z steps. The induction hypothesis gives f'_l(j) in S_d(j) from J_l on, which is a commitment for Q_z with the *same* numbers. Then Lemma 16.
*Limit, any cofinality.* Stages x_n in N cofinal in sup(N cap y). Each task is one decision by a condition of N[G_{x_n}], followed by Lemma 15:
dense sets; "F is met at some n' >= k" (decided by the single value F(m), since E_d, c_d are in V; the function m -> F(m) decided by the r_m is a test of N[G_{x_n}], met by arbitrarily large m); new names f (the interpretation is caught from some J_f on, by (G2)); names of dense subsets of S (the function J -> (r_J,u_J) exists in N[G_{x_n}][b_s], so in N[G_{x_n}] by (\*)).
So the four properties are treated in one construction and do not disturb each other: commitments are closed conditions kept by Lemma 15, and the others are met by one condition each. Use J >= n (E4).
*New sequences at stages of cofinality omega1:* none are needed; tests, names of functions, trees and tasks are countable or of size aleph1 and lie in intermediate models.

**Miller forcing.** With the enumeration #, on a branch with splitting nodes s_0, s_1, ... and #s_k <= j < #s_{k+1} the value f(j) is f^{s_k}(j); so f(j) is in {f^s(j) : #s <= j}. For goodness each successor of each splitting node is treated by itself with conditions of N, and in N the r_m decide a test.

**Lemma 18.** At late levels: in E_{i'} right labels for H are kept, and (a) for F u H gives big sets for F. In E_i \ E_{i'} one label right for F_n is kept; H is inside F_0 and each x with c_x < i' is in some F_n. Off E_i use (b) for p. For c_x >= i', v_x is almost inside the levels in E_{i'}.
**Lemma 19.** The colouring at a node of height e uses only the values at places below e, at most C_e colours for all k names together; one unit of the exponent is spent. By downward induction the values at places <= e agree above each node of height e+1. Compactness gives T_oo.

**Lemma 20.** With the state of E1. For all m >= e >= G_k and all nodes s of height e+1 of T_r (r least with H_r > m) the conditions p(m,e,s) are treated one after the other. Tests are decided at a running place m', so the concatenated string t(m) contains the string of each of them at its own place.
b(m) bounds all indices and ordinals; F_k = (t,g,b) is a test of N. In the T row the choices for s_0, ..., s_k are made by functions of m in N[b_{s_i}], one i after the other; by (\*) they are in N.
F_k is met at n by m with e_n <= m < e_{n+1}. Then E_d has no element between e_n and G_{k+1} = g(m), and all its later elements are in E_{b(m)}. The part fixed is the set of nodes of height e_n + 1.
*Fixed points.* The slalom X^{(k)} belongs to N, because Lemma 19 is applied in N to *all* p(m,e); this is why it can be caught by S_d although n and m are chosen outside N. For H_{r'-1} <= j < H_{r'} the successor sets of T_r at the level j are those of T_{r'} (if r = r') or T_oo (if r > r'). The width is at most 2(j+1)^2 N_0...N_{j-1} f_j.
*(a).* At a late j in E_d the sets succ_q(t) are big with exponent k+2, right for the first k indices, with fixed points in S_d^l(j), h_l = P. For x in F with x >= d we have c_x >= x >= d > l, so (3) applies, and `prescribe` on the union of these v_x(j) gives exponent k. *(b)* as in E1.
At levels of E_{i_k} \ E_d below e_n the tree still branches; this is harmless, as all labels there are right for the first k indices and v_x (x >= d) has almost no points there.
*Generic, (G1), slaloms:* as in the text, with E6b and E6c.

**Late subsets of the Q-set.** The Q-set is {A_{i+1} \ A_i : i < omega1}, in V. For Y inside omega1 in the last model use C = omega1 and constant h_x. By the aleph2-chain condition Y lies in an intermediate model and is a task later. The posets work at every stage, because (1) to (3) speak of ground objects and of an arbitrary C with c_x >= x. The generic W makes {v : v almost inside W} an F_sigma that cuts out Y. The same holds for each pair (C,h).

**Isomorphism of names.** The argument uses isomorphic models only for the aleph2-chain condition (`isPicIn_of_finSeqs`: a proper poset whose conditions are sets of finite sequences satisfies the isomorphism condition; `csIter_hasAleph2CC`). The conditions are fixed by the isomorphism, and at a stage in the common part the name of (C,h) is mapped to the name of the *same* task, since the iteration and its bookkeeping are in both models.
Nothing is claimed about names outside the common part. But properness of Q_z in V[G_z] is a hypothesis there, so E2 matters here too.

**The 13 values, cell 10 with a Q-set.**

| Value | Reason |
|---|---|
| CH fails, c = aleph2 | Miller reals at aleph2 stages; CH below omega2 |
| 2^aleph1 = c | aleph2-chain condition, GCH |
| t = aleph1 | t <= cov(M) |
| s = b = aleph1 | s, b <= non(M) |
| d = aleph2 | Miller reals cofinally |
| cov(M) = aleph1 | localisation: aleph1 nowhere dense sets of V cover the product of the P_j |
| non(M) = aleph1 | {c_d} is not meagre, by (G1) |
| MA(aleph1) fails | b = aleph1 < c |
| Q-set | see above |
| Borel's conjecture fails | it implies b > aleph1 |
| no partition into aleph1 closed sets | d > aleph1 |
| Souslin tree, T row | S is Souslin by (G3) |
| none, S row | a Souslin tree of the last model is one in an intermediate model and gets a branch; trees keep all else, adding no omega-sequences |

The coding posets do not raise non(M): for the stationary set of good d, c_d stays Cohen over N[G].

## 4. Reconstruction of Theorem 8

*Why the tower of length omega2 is not needed.* The one-step property for points, `KeepsPoints` (`MeasuredModel/Rows.lean`, read), speaks of every model N containing the ground model M with the same omega1; the measured base enters only through `IsMeasured M U D`, a statement about M. So it does not matter that Mathias reals destroy the measured base for later models (`KeepsValues`). I looked for a hidden use of the base in `PointKept/OneStep.lean`, `Keeps.lean` and `Fix.lean`; there is none. The only condition on N is `D.Valid`, that is, avoidance of narrow slaloms.
*Localisation.* `IsLocalizing` asks for the isomorphism condition, `LocalizesIn` and smallness. For Mathias forcing: `isPicIn_mathias`, `hasLaverProperty_mathias` with `.localizesIn` as in `isLocalizing_laver`; `isLocalizing_alternate` (`SilverModels/FreeStages.lean`) mixes the two. `avoiding_extend` then gives avoidance in all intermediate models. For the finite sets u_a use (2) of section 3 of `j-and-t.md`: a narrow slalom of a later model is covered by a ground slalom S_v, and u_a cap S_v is finite for a >= v.
*Borel's conjecture.* `borelIn_of_pointSteps` (proof read) uses properness, Laver forcing at arbitrarily late stages, and the one-step property of every iterand. For Mathias forcing this is `oneStepR_point_pair hasLaverProperty_mathias`: its hypotheses are the Laver property and properness. For the modified coding posets it is E2 of `j-and-t-check.md`. That repair needs only that (C,h) can be replaced by a code in N, which holds in every model.
*Values.* s = c by `supplies_mathias_addsUnsplit`; b = d = c by Laver or Mathias reals; non(M) >= b; cov(M) = t = aleph1 by localisation; c = 2^{aleph1} = aleph2; MA(aleph1) fails, as t = aleph1; Q-set by constant h; Borel's conjecture as above; no partition, since d > aleph1. Souslin trees: E3 for the T row, trees as iterands for the S row. J fails by Lemma 6. These are the 13 values of 2B, Q.
Stationary sets of good models do not occur here: the coding posets of section 3 code at all levels and are proper in every model in which avoidance holds, so E2 has no analogue.

## 5. Lemmas 22 to 25

*22.* If every pair b < c above d1 is separated by a member of N, one U in N serves uncountably many c for each of uncountably many b. For two such b < b' and c >= b', U almost contains A_{b'} \ A_{d1}, hence A_{b'} \ A_b, and meets A_c \ A_b in a finite set. But A_{b'} \ A_b is infinite and almost inside A_c \ A_b.
*23.* For a tail condition p in N[G_{x_n}] let U0, U1 be the sets of y that some r <= p puts into U, or out of U. If v0 cap U1 and v1 cap U0 are both finite, the complement of U1 is in N[G_{x_n}] and separates the pair. So for each k some r puts a y >= k of v0 outside U or a y >= k of v1 into U. One of the two happens for infinitely many k. The property must hold for every N, and it does for Miller, Sacks and proper posets without new omega-sequences.
*24.* The chain must be strictly increasing. Then N_y cap omega1 = y = M cap omega1 = b_y, and by CH M and N_y have the same reals of W, those with index below y. The points b_y, y limit, lie in none of the intervals, so E0 and E1 are separated. In the extension U separates the pair of y, which a generic condition for M forbids.
*25.* For countably many Z one late x works. At a limit the set Z\* of possible elements is infinite and in N[G_{x_n}], so Z\* \ T_x is infinite. For NB: a tower of length omega2 of the last model reflects to V[G_d] for some d of cofinality omega1 (club many d work), as in `compact-convergence.md` 2.6; the restricted sequence stays unfilled, but its d-th member fills it. The hypothesis is that iterands are proper, of size aleph1, over CH, and keep *every* omega1-tower of their model. No diamond is needed.
*The analysis of what is missing* (end of 2, and 4.1) is accurate for the coding posets.

## 6. Order of lemmas for Lean

Already there (other workers; the files were being moved from `Wip/` to `Forcing/` while I read; statements only): `ExistsUniformisingTower`, `completelyNormalSpace_gammaN_of_uniformises` (Lemma 6) and `ExistsUniformisingTower.not_separableCompletelyNormalTightness`, with the internal form `ExistsUniformisingTowerIn` and `exists_sentence` (`TightnessModels/UniformisingTower*.lean`); `IncreasingEnumeration.lean` for clubs. So both theorems should aim at `ExistsUniformisingTowerIn`.
`TightnessKept/` treats J by `InseparableSteps`; its preservation theorem is for finite supports.
`InternalForms/MartinTowerIn` is only a pattern for internal forms (its principle NM is not used), and `Forcing/TreeNormality` has nothing that these proofs need.

**A. Theorem 8 first** (least new material).
1. The tower of finite sets of section 3 of `j-and-t.md`: from `Avoiding`, `IsFamily`, `Num.mul_s_lt`.
2. `Params` with finite sets u_a: `Params.Right`, `IsCond.big_right`, `Mixable.exists_mix`, `IsCond.exists_mixture`, `IsCond.exists_thin`, `exists_fusion_param`, with `System.prescribe`; a `Described` poset with a code for (C,h) from the current model; a new field in place of `SplittingPoset.splits`.
3. `PointKept.fixedPts`, `eventually_avoids`, `exists_target_mem`, `exists_oneStepR` for these; `keepsPoints`.
4. `PreservesSouslin N (mathiasPoset N.carrier)` (E3), from `mathias_souslinDecides` on the model of `preservesSouslin_laver`.
5. `isLocalizing_mathias`; `isLocalizing_alternate` with `isLocalizing_laver`; `isLocalizing_withTrees` for the S row.
6. `LaverAlternation.IsIterand` with a constructor for Mathias forcing, or `borelIn_of_pointSteps` restated with `AllPic`, late Laver stages and `PointSteps`; then `exists_points_step` with one more case by `oneStepR_point_pair hasLaverProperty_mathias`.
7. s > aleph1 from `supplies_mathias_addsUnsplit`; the profile as in `realised_measured_of` with the first value changed; `ExistsUniformisingTowerIn`.
Steps 1 to 3 and 7 without Mathias forcing also give 6B (Theorem 3), and steps 1 and 2 with `IsPartner` and `IsCompanion` give 9 and 4.

**B. Theorem 7.**
1. Ground: E_i, A_i, c_i, S_i^l with (T1) to (T5). Lists from CH as in `exists_isBase` or `CodingGround`.
2. `Localised` (use `LocalizesIn` and `WidthClass`), the lemma on slaloms with ground widths, countable diagonal unions.
3. Q as a `Described` poset; Lemma 18; Lemma 19 from `IsTree.exists_homogeneous` and `IsCond.exists_pass`.
4. Lemma G, then Lemma P (properness), then `isPicIn_of_finSeqs`. This must come before any iteration: `CSIterAllProper` and `AllPic` require properness in every intermediate model. Without (T5) the library's iteration theorems cannot be applied.
5. Small slaloms and `LocalizesIn` for Q; for Miller forcing from `hasLaverProperty_miller`, for trees from `hasLaverProperty_of_totallyProper`.
6. (G1) and (G2) as one `TestSystem`: bad tests are the values outside S_d (`T.Free`), caught tests are those met by (E_d,c_d) (`T.hit`). `Good`, `OneStepR`, `extendsAt_all`, `CodingGround.supplied` in `RandomGuess` have this shape, "avoid from some place on, and catch infinitely often", so Lemmas 15 to 17 may be instances. What to check first: `Merges` or `MergesR` for unions of j+1 narrow slaloms, and that a test (t,g,b) can be coded, b having values in omega1 (use Lemma G's bound beta to replace b by one ordinal).
7. One-step properties: Miller by `oneStep_miller`; trees by `oneStepR_pair_souslinTree` or the version for `OneStep`; Q by Lemma 20.
   `oneStep_of_finitelyDecisive` (`SilverModels/DecisiveStep.lean`) asks for generic conditions that meet countably many requirements given in V, for every N, with at most 2^n conditions for the n-th. The proof here does not give this: it needs the choices to be made by functions in N and the levels to come from (E_d,c_d). So do not plan on using it for Q. `companion_alternate` and `companion_withTrees` (`SilverModels/CodingQSets.lean`) are the right patterns for mixing.
8. The T row: `PreservesSouslin` for Q as a separate one-step statement, proved with Lemma P's fusion, and `souslin_iteration_of_step`. Then (G3) and (\*) are not needed in the test system.
9. Values as in `CodingGround.last_model`; tasks (C,h); `ExistsUniformisingTowerIn`; the profile `withQSet true false true false false false false sh`.

**C. Lemmas 22 to 25.** 22 is short and pure combinatorics. 23 fits the pattern of `KeepsTowers` and its iteration theorem in `JointProfiles/TowerSteps.lean`, which already contains the content of 25 for omega1-towers (`keepsTowers_mathias`, and the versions for totally proper and countable posets). 24 can reuse `exists_disjoint_intervals` and the compactness step in `not_completelyNormalSpace_gammaN_of_steps` (`TightnessKept/InseparableSteps.lean`), with triples b_x < b < c in place of single steps.

## 7. What was not checked

The modified Lean files do not exist, so the verdicts for the coding posets of section 3 are relative, as in the first check. I quote standard theorems on countable supports (properness, the aleph2-chain condition) without proof. No literature search was made. E2's example concerns goodness; I do not know whether Q can fail to be proper when (T5) is omitted.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
