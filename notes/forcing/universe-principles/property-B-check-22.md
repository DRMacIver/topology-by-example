# Referee report on `property-B-proof-side-11.md`: FP, SA, J and B in the exact rows 11P Q, 12P Q, 2B Q, 6B Q, 10 Q

Material: the manuscript in full; `property-B-proof-side-10.md`, `-7.md`; `property-B-check-20.md`, `-13.md`. Lean: section 6; there READ means that I opened the declaration. File 7, 10 and the earlier checks are taken as confirmed. No build, no paper opened.

**Result.** The five rows stand, after two repairs, written out in full below. Neither touches a statement of a theorem. Five entries with `checked: true`.

## 0. Errors, most serious first
1. **4.3, step B: the sequence R^l is not known to be in N'.** z_F uses x_i for all i in F_n \ Y. F is defined from S u S', and S' is chosen *after* N', so F_n can contain i outside N'. Then neither z_F nor the paths chosen with it need be in N', and S' need not catch R^l. *Repair:* put into z_F only the i in F_n n N', and use the freeness clause of the catching property a second time, for N' (section 4.2). The manuscript asks freeness for S only.
2. **2.4, pure decision: the property used is not shown to be hereditary.** "Some shrinking of the infinite part decides phi" passes to a smaller part A' only if the shrinking still meets A' in a set of the coideal. A coideal is not a filter, so this can fail for the given shrinking. `hPure_decision` asks for hereditary. *Repair:* use the property "(t,X) forces phi", or quote `hExists_colour` (section 2.1). No division of the k is needed.
3. **4.3, E(p) must be a light set of V.** The set of the actual exceptions of p need not be in V, and catching speaks only of sets in V. *Repair:* E(p) is a witness: a light set of V, in N, which contains the late exceptions.
4. **4.3, smaller points:** freeness holds in the library only for i below the stage of S; the path to t_l has to be chosen in N; "possible at levels >= |F_n|" and the start need a word; p_v contains v but its stem may be longer. All are settled in 4.2.
5. **3.3: "three places" are three roles, and each occurs twice.** (V) is proved in `MeasuredQSet`, (P) in `PointKept`, with separate limit arguments. For i outside N the second one does not use one fixed slalom but thresholds. A fourth use, `MeasuredQSet/Combine.exists_refinements`, has the empty set of indices. The change of the manuscript works in both proofs (section 3.2).

## 1. Section 1: 12P Q and 11P Q
### 1.1 Lemma 1.2: CORRECT
Each of (a)-(e) is the exact counterpart of a library lemma: (a) `modify`, (b) `exists_decided`, (c) `exists_index`, (d) `exists_decide`, (e) `limit_mem`; genericity uses only finite changes (`exists_corner_mem`, `exists_full`). I looked for a place where a *sign* is needed.
* `Walk.Move`, `Rich.positive`, `walk_marks` speak about domains only.
* Y enters the limit only through the coding clause, and it need not be a parameter of the line (`preservesLines_codePoset`).
* **(d).** l outside Y: the value 1 at the free points of A_l outside F. (ii) for other i in Y holds, since A_l n A_i is finite. (iii) for l: with infinitely many free points there are now infinitely many ones; with finitely many, (iii) before the step says that f was already 1 infinitely often on A_l. (i): keep an index above l, whose set is almost disjoint from A_l. l in Y: the value 0 is allowed, and does not disturb (iii) for i outside Y, as A_l n A_i is finite.
* **(e).** This needs "B_d is almost contained in free(q)", not only "the chosen marks are free". It is true: by `IsLine` the marks are *exactly* the row of B at height d, and all late marks stay free. For l < d the domain of q covers almost all of A_l, because that of r_n does, so q and r_n agree there. For l >= d, A_l is almost contained in B_d; so (ii) and (iii) hold.
The remark on h = d and h > d is right: the two tests are carried by two applications of limit theorems, and no condition serves both.

### 1.2 Theorem 1.3: CORRECT
* `preservesLines_of_totallyProper`: hypothesis `TotallyProper` only (READ). Q * P is one totally proper iterand.
* `supplies_wide_preservesLines`: needs that the parameter X determines the code of the nodes. This is arranged by `withParam` (READ in `PartitionQSet/Uniformity`); so in 11P Q the parameter must be fixed at the start. Harmless.
* `supplies_wide_makesMeagre` gives non(M) > aleph1 in 11P Q. The library has both rows with these iterands (`exists_ctm_noSouslin`, `exists_ctm_noSouslin_uniformity`).
* *Norm.* In `WideOrder` a tree is wide if the number of successors tends to infinity; pure extensions keep n+1 of at least 2(n+1). A division into two parts halves the number. In file 10, 2.6 the number r of moves is bounded before the level is chosen, so take a level with at least 2^r (n+1) successors at each later node. Then 2.6 applies word for word.
* (U) from the tower with lines: clause 5 of `IsTower`. Partition posets are not used, and Pa holds, so nothing is needed in their place.

## 2. Section 2: 2B Q
### 2.1 Mathias forcing, 2.4: CORRECT AFTER REPAIR
*Pure decision, repaired.* Let (s,A) be a condition, A in the coideal H, and phi a statement. Let R(t,X) be "(t,X) forces phi". R is hereditary. It is joinable: if (t^k, X above k) forces phi for all k in X, then (t,X) forces phi, since each extension of (t,X) can be extended to one with a longer stem, which lies below one of these conditions. By `hPure_decision` there is B contained in A, B in H, such that (s,B) forces phi, or no (t,X) below (s,B) forces phi. In the second case (s,B) forces not phi. QED
This is `hExists_colour` for the two sets of conditions which force phi and not phi. It gives the hypothesis of file 7, 3.3, for each stem.
*The diagonal intersection.* The clause `Coideal.diag` is: for a decreasing sequence (X_n) of members *in the model* there is B in H, contained in X_0, with k in X_{n+1} for all n < k in B. Let A_n serve all stems contained in n and the first n tasks and dense sets. For a stem s contained in s_0 u D with largest element m, s is contained in m+1, and D above m lies in A_{m+1}. So (s, D above m) is below (s, A_{m+1}): "up to one step" is right, with the index m+1. The stem s_0 itself is served by A_{max s_0 + 1}, if the sequence starts there. A task with index n is met below every extension whose stem has an element >= n, and these are dense below (s_0,D).
*Three things are in the current model and not in N:* the enumeration of the tasks, (a,b), and the sequence (A_n). Each A_n is in N. This suffices, as `diag` is a property of the current model. N-genericity: countable sets of N, predense below (s,A_n), are contained in N. QED

### 2.2 The poset L_{Y,T} and localization, 2.2, 2.3: CORRECT
* {A : almost all points of A at levels in T are in W} is F_sigma, so the traces are relative F_sigma sets. T may depend on Y: a Q-set needs nothing else (compare `existsQSetIn_of_splitsAlong`).
* The field `localizes` of `SplittingAlong` asks exactly for the bounds with prod_{t<i} b(t) <= C_i for almost all i in the last set T; `Bounding.prod_le` gives this for all earlier sets of the tower. As l_m is in T, h|l_m has at most C_{l_m} values, late.
* Between successive members of T there is no branching. For i the next member of T above j, the nodes of length i are as many as those of length j+1, and they decide h(j). Right.
* The fields used by the last theorem: `borelIn_of_tower` uses pic and `CapturesTower`; `towerIter_not_bounding` and `towerIter_not_splitting` use pic only; `avoiding` uses localization. As claimed. The field `splits` is replaced by the one-sided coding.

### 2.3 Theorem 2.5, selectivity at a+1: CORRECT
`selectiveAt` asks `Spaced`: at each tower stage there is no earlier tower stage, a last one, or they are cofinal. This fails at a+1, where there are cofinally many tower stages below a. Directly:
* In V[G_a], cf(a) = omega1. No countable set of stages is cofinal, so the members of the tower decide every sequence (`decides_of_not_countable`), and the coideal H_a is selective.
* Q * P adds no new omega-sequence of elements of V[G_a]. The tower at a+1 is the same family. The subsets of omega are the same, so H_{a+1} = H_a. The clauses `up`, `split`, `diag` quantify over subsets of omega and omega-sequences of them; these are the same. So `Coideal` holds in V[G_{a+1}].
* Later stages: a last tower set exists, or the tower stages are cofinal, so the proof of `selectiveAt` goes on by induction from the true statement at a+1. At a limit of cofinality omega a countable base is used, as before.
* `LocalizesBelow` names a last tower set at each stage outside the tower. At a there is none, but Q * P localizes for all bounds, being totally proper (`hasLaverProperty_of_totallyProper`).
The tower stages stay cofinal in omega2. So all four quoted theorems go through with this order of stages.

## 3. Section 3: 6B Q
### 3.1 3.2: CORRECT
In `MeasuredQSet/System`: a colour costs 1 unit (C_j colours), prescribing costs 2 (at most j/2 points, compatible with the fixed ones), removing costs 1. New fixed points at a node of level j are at most patt(j), so all slaloms are narrow (`Narrow` is closed under powers and products). For pairs, z contains the points for i in F n N n Y, so that these are prescribed in at the same time. New fixed points of T need no care for (ii): T changes a condition at finitely many levels only.

### 3.2 3.3: CORRECT
I read `Thread.lean`, the limit argument of `PointKept/Fusion` and `PointKept/Steps` with proofs, the statements of `PointKept/{Run,Threshold}`, and searched all of the four directories for the coded set.
* *Steps.* `exists_steps` (V) and `Readable.exists_good` (P) both come from `IsCond.exists_step_levels`. In `PointKept`, Y further occurs in the name of the set of conditions and in the formulas which say that a step is good; on paper this is harmless.
* *Limit, i in N.* In both proofs: i is in the finite set b_n for almost all n, and the labels of q at late levels are labels of a late stage (`big_right`, `exists_limit`). *One-sided:* for i in N \ Y let i be in b_n for n >= n_0. S_{n_0} is a condition, so each branch of q passes infinitely many nodes where S_{n_0} does not fix x_i in. At the late ones the labels of S_{n_0+1} have x_i(j) out, and all later stages are subsets of S_{n_0+1}. The label sets of q are not empty. So q has x_i(j) out at these nodes, and (ii) holds. That a later stage may fix x_i in somewhere *else* does no harm: only one n_0 is used.
* *Limit, i outside N.* (V): one slalom of width s' and (A). (P): `Run.avoid`, from the threshold function of `exists_threshold`. Both give "x_i(j) is not fixed at late levels", in either direction. This is more than (i) and (ii) ask.
* *The measure estimates.* `Run`, `Light`, `labs`, `rds`, `fixSet`, `slalom`, `encard_slalom_le`, `eventually_light` are statements about a tree, the sets decided at its nodes, `BigIn` and `fixedPts`. Y does not occur, and no estimate uses that the poset is two-sided.
*Precise form of the lemma, for later use:* in both one-step theorems replace "conditions" by L^m_Y and the clause "right" of a step by the changed clause 1 of the manuscript.

### 3.3 Theorem 3.4: CORRECT
`splitting_and_borel` asks for (V) and (P) at every stage, and that the iteration is an alternation with Laver forcing; it is stated for the library's poset, so the proof has to be repeated with L^m_Y, Q * P and R, which is what the text says. `exists_oneStepR_laver_base` and `oneStepR_point_pair` (hypothesis: Laver property and properness) are as quoted. `oneStepR_pair_of_totallyProper` serves Q * P and R for (V). The parameters contain a set H(l) of the current model; harmless.

## 4. Section 4: 10 Q
### 4.1 The poset and the facts quoted: CORRECT
4.1 agrees with `RandomGuess.IsCond`. `exists_catches`: for a submodel N there is a stage e < omega1 such that, for each sequence in N of sets of V with weights at most 2^{-l} and for finitely many i < e outside N, infinitely many terms are contained in S_e and contain no initial segment of these x_i. `Passes`: for i >= e, x_i avoids S_e at late levels. 4.2 is right.

### 4.2 Theorem 4.3: CORRECT AFTER REPAIR
*The proof in repaired form.* Let N, (a,b), d be as in the text, p_0 in N.

*Data.* For p in N fix in N a witness E(p): a light set *of V* which contains all late exceptions of p, together with the first j+1 strings of each level j outside it. Let S = S_e catch the sequences in N as in 4.1. Let N' be countable elementary with N, a, b, S in it, and S' = S_{e'} the same for N'. S and S' are in V. Let F be the set of the i which do not avoid S u S' at late levels, together with N n omega1. F is contained in max(e,e') u N, so it is countable. Let F_n increase to F, F_n finite.
*States.* (u,p), p in N, u a node of p, such that above u all exceptions of p are in E(p), and E(p) at levels >= |u| is contained in S. *Good for F_n:* above u,
 (g1) for i in F_n \ N no x_i[j] is in E(p);
 (g2) for i in F_n n N n Y, x_i[j] is not missing at a big node of p;
 (g3) for i in (F_n n N) \ Y, x_i[j] is not a single successor in p.
*Start.* The parts of E(p_0) at levels >= k_l, with k_l in N growing fast, are a sequence in N with weights at most 2^{-l}. Some part is contained in S. Take u of that level; (u,p_0) is good for the empty set.

*Step A.* (u,p) is a state. In N choose for each l a big node t_l of p above u of level >= l; the path from u to it takes, at non-big nodes, the single successor, and at big nodes an added string of E(p) which is no x_i[j] for i in F_n n N. Such a string exists at levels >= |F_n|. (For i in F_n \ N nothing can be asked in N, and nothing is needed: all strings of the path are in E(p), so (g1) keeps x_i away.) Let l be larger than |F_n| and than the number of `exists_avoid` for each i in (F_n n N) \ Y; then for each successor v of t_l the nodes above v without these x_i[j] form a condition. Below it take p_v in N, with v in p_v, in D and reading the first n names. The stem of p_v may be longer than v; its part above v belongs to the path below. Choose a big node s_v of p_v above v such that above s_v the exceptions of p_v are in E(p_v), (g2) and (g3) hold for F_n, and E(p_v) at levels >= |s_v| has weight at most 2^{-l} divided by the number of the v. R^l = all strings on the paths from the v to the s_v and these late parts. It is in V; the sequence is in N; the weights tend to 0, and after thinning they are at most 2^{-l}.
By 4.1 infinitely many R^l are contained in S and contain no x_i[j] for the i in F_n \ N with i < e. For the finitely many i in F_n with i >= e, x_i avoids S at late levels, so the same is true for late l. Use such an l. The new states (s_v,p_v) are good for F_n.

*Step B, directly after step A for the same n.* (u,p) is good for F_n, p reads W continuously; the task is k. Choose t_l as in step A, with l so late that for f = |F_n| every big node of p above t_l has more than 2f successors (the missing ones have small weight). Define "possible under z" and W'_v as in the text. For two families z, z' there is a branch above v which avoids both: single successors are in neither, and each big node has a successor outside z u z'. So W'_v is in N, and there is m >= k in a \ W'_v or in b n W'_v.
Let z_F consist of the x_i[j], **i in (F_n n N') \ Y**. By (g1) and (g3) they are not single successors above u. If m is in a \ W'_v, the value 1 is not possible under some z; some value is possible under z u z_F, and it is 0; so 0 is possible under z_F. If m is in b n W'_v, 1 is possible under z_F. Take a node with this value and extend it to a big node s_v, avoiding z_F. R^l = the strings on the paths from the v to the s_v: at most one string of each level > |t_l| for each v, so the weight is at most the sum over j > |t_l| of 2^{(|t_l|+1)^2 - (j+1)^2}.
Now F_n n N' is a finite subset of N', so it is in N', although F_n need not be. So z_F, the choices, and (R^l) are in N'. By 4.1 for N' infinitely many R^l are contained in S' and contain no x_i[j] for the i in F_n \ N' with i < e'; for i >= e' use that x_i avoids S' at late levels. Take such an l. *So the paths contain x_i[j] for no i in F_n \ Y.* They may contain x_i[j] for i in Y; this is allowed. The new states (s_v,p) are good, since they lie above u.

*Limit.* q = all initial segments of nodes of states. There are finitely many states at each stage (each level is finite), and each has its own l.
* The nodes of q with more than one successor are the t_l, with the same successors as in p. Above every node there is one.
* The single successors are on the paths, in S u S'. The missing successors at t_l are missing in p, so in E(p) and in S. S u S' is a light set of V.
* i outside F: x_i avoids S u S' at late levels, so both clauses hold.
* i in F: let i be in F_n from n_0 on, and take a state after the first step A for n_0. The levels reached before are bounded, as there are finitely many states; so what happens there gives finitely many exceptions, uniformly for all branches. *i in Y:* at a big node t_l, x_i[j] is not missing, by (g2) for i in N and by (g1) for i outside N. *i outside Y:* on the paths to t_l by the choice of the added strings and (g3), or by (g1); in step A by the removal, or by freeness; in step B by z_F and freeness.
So q is a condition. Every node of q lies in the cone of a state of each later stage, so q is N-generic and forces all tasks. QED

### 4.3 Theorem 4.4: CORRECT, given 4.2
The requirements for a further iterand are the fields of `IsCompanion`: pic, `SystemSteps` for all systems of the ground model, and the size of the names. `steps_totallyProper` (hypothesis `TotallyProper` only) gives the second for Q * P and R. The third belongs to the formal bookkeeping and holds on paper, as in check 10. `CodingGround.last_model` works for any companion and gives the Q-set, b = s = non(M) = cov(M) = aleph1 and c = 2^aleph1 = aleph2; it uses GCH in the ground, which is compatible with diamond on S. d > aleph1 by Miller reals; so ~Pa.

## 5. Search for a contradiction: none found
* *Tool* (`tools/universe_rows.py`, all four levels): each of the five assignments is exactly one row; with C2, J, SA it is consistent, and B is then forced. J is not forced by SA. A is not decided.
* *J is recorded as false* in other models of all five rows. Judging by their names and by the entries with UT, these are models in which a tower is uniformised or coded, and UT => ~J; I did not open their sources. The posets here do not separate: Z_Y, L_Y, L_{Y,T}, L^m_Y and also RG_Y decide membership in Y by "finite" against "infinite" ("the branch takes the value x_i[j] infinitely often exactly for i in Y"). So 4.3 is plausible for the library's own poset, and the observation of the manuscript, that 10 Q needs no new coding poset, is right.
* *The rows themselves* have Lean models with a Q-set and no Souslin tree. The cardinals are not in question.

## 6. Lean: what was opened
Statements, and proofs where they are named above. Below `lean/TopologyByExample/Forcing`:
`RandomGuess/{Tree,Catching,CodeCatch,CodeStep,Ground,CodeRead,Assembly,Model,Final,TotallyProperParam}`; `PartitionTight/{OneStep,TotallyProper,Wide,WideOrder}`; `PartitionQSet/{Walk,Stage,Limit,Preserve,Realised,Uniformity}`; `BoundedQSet/{Coding,Extend,Decide}`; `MeasuredQSet/{System,Poset,Step,Thread,Supply,Runs,Narrow,Combine}`; `MeasuredModel/{Rows,Param}`; `PointKept/{Fusion,Steps,Run,Threshold}`; `CreatureTower/{Assembly,Borel,Bounds,Spec,Selective,Decide,Coideal}`; `SuppliedRates/TotallyProper`; `RandomKept/Base`; `ProperPreservation/{Model,TotallyProper}`.
*Each fact marked READ or LEAN in the manuscript which I opened says what is used,* with two exceptions of wording: the freeness in `exists_catches` is for i below the stage only, and `hPure_decision` asks for a hereditary and joinable property. *Not read line by line:* the proofs in `PointKept/{Run,Threshold}` and `CreatureTower/Selective`, and the proofs of the estimates in `PointKept/{Prune,Measure,Cuts}` and `MeasuredQSet`; for these I checked that the coded set does not occur.

## 7. Verdicts
| Item | Verdict |
|---|---|
| 1.2 | CORRECT |
| 1.3, 12P Q and 11P Q | CORRECT |
| 2.1, 2.2, 2.3 | CORRECT |
| 2.4 | CORRECT AFTER REPAIR (2.1 above: pure decision) |
| 2.5, 2B Q | CORRECT, with 2.4 repaired |
| 3.1, 3.2 | CORRECT |
| 3.3 | CORRECT; the three places are roles, and occur in two proofs |
| 3.4, 6B Q | CORRECT |
| 4.1, 4.2 | CORRECT |
| 4.3 | CORRECT AFTER REPAIR (4.2 above) |
| 4.4, 10 Q | CORRECT, with 4.3 repaired |

| Row | Values |
|---|---|
| 12P Q | ~BN ~X D ~C ~Hu ~Me ~R ~M ~E ~Z ~Co O Pa |
| 11P Q | ~BN ~X D ~C ~Hu ~Me ~R M ~E ~Z ~Co O Pa |
| 2B Q | ~BN ~X ~D ~C Hu Me ~R M ~E Z ~Co O ~Pa |
| 6B Q | ~BN ~X D ~C Hu Me ~R M ~E Z ~Co O ~Pa |
| 10 Q | ~BN ~X D ~C ~Hu Me ~R ~M ~E ~Z ~Co O ~Pa |

*Entries added to* `values-B-proof.yaml`: `one-sided-lines-Q-noTree-B` (12P Q), `one-sided-lines-wide-Q-noTree-B` (11P Q), `mathias-tower-labels-Q-noTree-B` (2B Q), `measured-labels-laver-Q-noTree-B` (6B Q), `random-guess-miller-Q-noTree-B` (10 Q). With C2, J, SA, B; A is not known.

Times (`date`, UTC, 23 December 2026): start 04:47:26, report written 04:55:28.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
