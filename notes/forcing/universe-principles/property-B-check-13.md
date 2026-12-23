# Referee report on `property-B-proof-side-7.md`: FP, SA, J and B in cells 1 Q, 5 Q and the row t > aleph1 without MA(aleph1)

Material: the manuscript in full; `j-and-t.md` sections 1, 5 and part of 2; `property-B-check-10.md` sections 2-5; `colouring-kept-notebook.md` (the posets Q, P); Lean, statements and descriptions only: `Theorems/CompletelyNormalTightness`, `Forcing/TightnessKept/InseparableSteps` (here also the proof), `Forcing/HechlerQSet`, `Forcing/TowerQSet` (`Narrow`, `Robust`, `robust_dual`, `exists_test_sets`). No build. Published facts are marked MEMORY.

**Result.** The three rows stand. I found no error in 1.2, 1.3, 2.1-2.3, 3.1, 4.1-4.4. Three entries added to `values-B-proof.yaml`.

## 0. Points to correct, most serious first
1. **Not a proof, only a lead:** the by-product at the end of 3.2 on the recorded models of cell 3 Q, and the sentence of 3.3 on 2-big norms. The manuscript marks the first as a lead. Neither is used for the three rows; I did not check them.
2. **1.3 treats only limits.** Say that the successor step is the hypothesis on the iterand, as in 1.2, and that at a limit of cofinality omega the forcing condition p is *not* in N; only a, with p in P_a, is.
3. **4.3 should say what is iterated.** The statement kept is `Narrow`: "each infinite b meets all late A_v in infinite sets". It implies goodness of A_d for every N with d = N n omega1, at every stage. So an iterand has to be checked for `Narrow` only, and 1.2 is used for limits only (section 4).
4. **3.2, the reason why there is no conflict, can be made complete** (section 3). The manuscript does not say why CH stages with a sigma-centred P(A,C) are possible at all.
5. The remark in `j-and-t.md` section 1 ("although it may be sigma-centred") is indeed wrong under (G). That file should be corrected by its author; I did not touch it.

## 1. Limits
**1.2: CORRECT.** Checked in particular:
* The r_l are in N[G_{a_n}] n V, which is N because q_n is N-generic. They are chosen in N[G_{a_n}], decreasing, with r_l|a_n in G_{a_n}, so W* is in N[G_{a_n}]. x is not used up to here.
* W* is in E: each W*|l is an initial segment of a member of E in an extension, and E is closed.
* W* is in O_{k_n}(x) because x is good *for N[G_{a_n}]*; this is the induction hypothesis carried by q_n. The set is open, so one l suffices, and r_l forces W_n into O_{k_n}(x) by its decision of W_n|l alone.
* p_{n+1}|a_{n+1} is a P_{a_n}-name for a member of N whose restriction to a_n is in G_{a_n}, so the claim for (a_n,a_{n+1}) applies.
* The union q has countable support; supports of members of N are inside N n b, so q forces every p_n into G. Hence N-genericity and all pairs (W_n,k_n). Each member of N[G] n E has a name in N which is forced to be in E.
The definition asks that the iterand keeps goodness for N[G_c] and an x in the ground model; only this is used.
**1.3: CORRECT** with point 2. p is in P_a, a in N n b; r_l|a in G_a and p in G_a make r_l and p compatible.
**1.4, 1.5: CORRECT.** O_k is open in all four cases; the enumerations of infinite sets form a closed set; a totally generic condition gives N[G] and N the same reals. This applies to N[G_c] in place of N, since total properness is a statement about all countable elementary submodels.

## 2. J from pairs
**2.1: CORRECT.** If A_b \ A_a is almost inside W_v for all b > a, then so is Y_c, a subset of A_{g(c)} \ A_a modulo a finite set, for c >= a, and Y_c is infinite. In the third case "not almost inside" and "not almost disjoint" both pass to larger b.
**2.2: CORRECT.** c_v >= v >= d. The set of a with Y_a almost inside W is in N and has a member >= d, so it is uncountable; likewise for "almost disjoint"; 2.1 forbids both.
**2.3: CORRECT.** Read in Lean: J fails iff there is an increasing tower with gamma(A) completely normal; the proof of `not_completelyNormalSpace_gammaN_of_steps` gives two separated unions of intervals for *any* partition of the indices, and one open set U whose trace almost contains the steps of one class and is almost disjoint from those of the other. The disjointness of the intervals is absolute. So the partition may be fixed at the stage g. The tail of the iteration in V[G_g] is an iteration of the same kind. The name W can be named after the pair family but before N; v, w after N. Order right.

## 3. Section 3.1 against `j-and-t.md` section 5
**3.1: CORRECT.** Written again: p in Z_i forces a \ k inside W and (b \ k) n W empty. U = {n : some z in Z_i forces n in W} is in N, because (Z_i) and the name are. n in a \ k: p is a witness. n in b \ k: a witness z is compatible with p, contradiction. So U in N separates (a,b). p need not be in N. In an iteration (Z_i) is taken in N[G_c].
**No conflict with section 5 there.** The attack: that model has t > aleph1, not J, and is built over CH with sigma-centred iterands and Q_C.
* Q_C is not sigma-linked, by 3.1: it adds countably many W such that every pair (v,w) of steps of C is separated by one of them.
* After Q_C, at a stage where CH still holds, P(A,C) *is* sigma-centred. Does this contradict 2.1 and 3.1? No: 2.1 at that stage gives other steps, for a thinner club C'. C' contains a club of the ground (ccc), one that has not been treated yet: at most aleph1 of the aleph2 clubs of the ground are treated before omega2. For C' the poset P(A,C') is not sigma-linked at that stage. In the last model all clubs have been treated, CH fails, and 2.1 is not available. This is exactly the point where 2.3 needs "CH at all stages below omega2 *and* no iterand like Q_C".
* In the row of 4.2 all sigma-centred posets *of the stages* are used. P(A,C'), for the right C', is not among them at any stage, by 3.1.
* So J is not decided in this row: J here, not J in `j-and-t.md` Theorem 5. Consistent.
* (G) of `j-and-t.md` gives good pairs too: if W in N separated (z_x,z_y), x,y >= d, then W meets z_x in an infinite set for uncountably many x and misses uncountably many z_y modulo finite, against (G). So the correction in 3.2 is right.
**3.3: CORRECT** as a statement on one name; W' is in N, and "a pure extension decides, and none forces the negation" gives the second case. The fusion for Laver and Mathias forcing: MEMORY. Not used for the three rows.

## 4. The rows
**4.1: CORRECT** relative to check 10 (FP) and to the iteration theorem for the pic (Shelah; MEMORY). Checked: the reflection in check 10, 2.5, uses of the other iterands only properness, the pic and CH at the stages; a free sequence of pairs persists in every extension that keeps omega1. Posets of size aleph1 have the pic under CH (MEMORY), and all real-adding iterands have size aleph1 under CH, L(U) included. The first-order definitions of the iterands are evaluated in the current model, so Q, P, R do not disturb them (item 4 of section 7 of the manuscript): X and its codes are in V, almost disjoint in every model; "small" is computed in the current model; the poset is sigma-centred since finite unions of small sets are small; b_y, y not in the given subset, is never small.
**4.2: CORRECT.**
* *MA(aleph1) for sigma-centred posets.* Given such a poset with aleph1 dense sets, an elementary submodel of size aleph1 cuts it to size aleph1; the pieces stay centred, as finite subsets of a piece have lower bounds in the submodel. The poset, its pieces and dense sets lie in a stage; at a later stage the poset is still sigma-centred. So p > aleph1, and t > aleph1.
* *cov(N) = aleph1.* The lemma is right. The set of s in 2^l that no member of Z_i excludes is not empty: otherwise 2^l members of Z_i, together with a common extension, exclude everything. These s form an infinite binary tree in N[G_c], with a branch there, and p in Z_i cannot exclude y_i|l. Start: for each countable N one null G_delta of V contains the reals of N. By CH aleph1 such sets suffice, and 1.2 puts every real of the last model into one of them. MA(aleph1) would give cov(N) > aleph1.
* This is where linked instead of centred would not be enough (random forcing is sigma-linked and destroys the test). The manuscript uses "centred" there. Right.
* *Values.* C gives ~D, Hu, R, Me, M, ~E, ~Z (sets of size aleph1 have strong measure zero, as cov(M) > aleph1). ~Pa from cov(M) > aleph1. O by R. ~X, C2 by the chain condition.
**4.3: CORRECT** with point 3. `Narrow` at stage c gives `Narrow` at c+1: Hechler and avoiding posets, since a name has countably many test sets in the stage model, and all late A_v meet each infinite one in an infinite set; L(U) by `robust_dual`, whose ultrafilter exists under CH for a narrow sequence; Q, P, R add no reals. *Limit b:* let p force b to be infinite; N, d = N n omega1; `Narrow` at the stages below b makes A_d good for N[G_a], for each a in N n b, whatever the generic condition; 1.2 gives q <= p that forces b n A_d infinite; as A increases, b meets all later members. So no infinite set of the last model is almost disjoint from all A_v: (T_v) is still a tower, t = aleph1. s: L(U) adds a set which is not split by the stage model, and aleph1 reals appear at a stage. b, cov(M): Hechler reals, cofinally. X is a Q-set, as each of its subsets appears at a stage. J by 3.1 (all real-adding iterands sigma-centred) and 2.3.
**4.4: CORRECT.** For countable N some x in V splits the infinite sets of N (Cohen over N). The test sets for x and for its complement are in the stage model N[G_c]. The start uses N n V, whose reals are countably many in V, a = 0. So the aleph1 reals of V split everything: s = aleph1, t = aleph1.
**4.5, 4.6, section 5:** the stops are honest. I looked for a way round 4.5 and found none quickly.
**Correction of the question (0.1 of the manuscript): right.** `E => J` is a rule, so the six rows with E and b > aleph1 are not touched.

## 5. Search for a contradiction
* `tools/universe_rows.py`: the three rows with J, SA, C2 are consistent, B follows (levels lean, ordinary, checked). The three entries, closed under the rules, are consistent at levels checked and paper, one exact row each. The comparison with the recorded *models* could not be run: `Universe.models` fails at present with "unknown property RR", from an uncommitted line of `notes/forcing/universe-theorems.yaml` (683, `realised_random_randomReadings`), not mine.
* b = c holds in all three. There is then a compact infinite space without convergent sequences (Dow and Shelah, MEMORY); it need not be countably tight or T5. B with b = c is recorded elsewhere (`oca-ma-A-B`, `coherent-tree-B`). No conflict.
* Cell 5 Q: s = aleph1 gives a compact space of weight aleph1 without sequential compactness, 2^{omega1}; not T5, not countably tight. No conflict with B, SA.
* The recorded models with ~B in cells 1 Q and 5 Q (`efimov-1-Q-T`, `efimov-5-Q-T`) have Souslin trees; here there are none. So B is a new value for the S rows, and says nothing on A.
* cov(N) = aleph1 and p > aleph1 together: known to be consistent for sigma-centred iterations with finite supports. With countable supports 1.2 replaces the usual argument.

## 6. Entries
Added to `values-B-proof.yaml`: `sigma-centred-Q-noTree-B`, `tower-Q-noTree-B`, `hechler-Q-noTree-B`, all with `checked: true`. Values: the exact row with C2, J, SA, B. A is left open.

Times (`date`, UTC, 23 December 2026): manuscript read from 03:49:14; rules and Lean statements 03:52:22; entries checked 03:53:35.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
