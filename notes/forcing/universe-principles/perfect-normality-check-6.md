# Referee's report on perfect-normality-4.md, sections 0-6

Read: the manuscript; parts 1 (sections 7, 12), 2, 3 and check-5; `notes/forcing/universe-combinations.{md,yaml}`; the part-4 entries of `values-perfect-normality.yaml`; the Lean statements named below. Sections 7-10 are outside this report, except the sentences of 9 which repeat 6.1.
Method: each proof was written out again. Nothing was compiled. The yaml was compared with the cells and rows by a script (section 5).
Notation: 𝒴 is a family of finite sets, of kind (I) (countable) or (II) (bounded size), as in the manuscript; "p, pl, Q" are the power, plain and Q-set rows; S means that there is no Souslin tree, T that there is one.

## 1. Errors, with repairs

**E1. Theorem 6.1, last sentence, and the same sentence under "Consequences": NOT SUPPORTED as stated.** It says that N has both values in all rows with SH other than t>aleph1, 6 p, pl and 9 p, pl. Two more rows must be excepted.
* 8 Q S: part 3, theorem 4.2, does not include it, and the yaml has only N false (`ostaszewski-qset-notree`).
* CH + SH: only N false is proved here (1.2). N true is quoted in part 1 as a lead and has no proof in the four parts.
*Repair:* add "8 Q and CH" to the exceptions. The narrower statement after 2.3, about the rows listed in 2.3, is supported. No yaml entry is affected.

**E2. Theorem 3.1, wide trees: GAP as written, for X only Ostaszewski.** In the step one needs one condition in N' for a whole finite front, and its values at all nodes of the front must lie outside K_n at the same time. This gives a finite set H(K) for each compact K. An Ostaszewski space controls single points: it does not say that some whole H(K) lies in the neighbourhood wanted.
*Repair.* Use fullness, which does say it. The space of part 2, 5.1 is full in V, for families with sets of all finite sizes: let 𝒴 be such a family, with every compact set missed by a member, and let F(s) be a member of 𝒴 which misses K_n. If F(s^δ|n) is contained in H_{n+1}, this member lies in K_{n+1}\K_n, so in Q_l for n∈A_l. Hence every point of level δ, and by induction on the level every later point, is a limit of 𝒴.
Then carry "X is full" as induction hypothesis, not "X is Ostaszewski". Wide trees keep it by 2.2(3), Q_Y by 4.1(4), Cohen, Sacks, Miller, the partition posets and R by 2.2, CS limits by 2.2(6). This is the remark after 4.1. The only guess still needed is the weak one (functions on w^{<w}). A totally proper poset keeps it, since it adds no function with a countable domain.
**This version is the one to use. It makes the notion "escapes the reals", and E3 and E4, unnecessary.**

**E3. Definition "escapes the reals of N": badly defined.** Φ∈N∩V is a function of reals, but r∈N may be a new real, which is not in the domain of Φ. *Repair:* let Φ be given by a partial function φ∈V∩N on 2^{<w}×Seq; Φ(r,s)=φ(r|m,s) for the least m for which it is defined; ask the condition for those r for which it is defined for all s.

**E4. Theorem 3.1, CS limits.** The real r* obtained by deciding longer and longer initial segments of ṙ need not belong to the set on which Φ_0 is defined for all s. *Repair:* in N[G_{γ_k}] take a countable elementary submodel N'' containing the tail condition, ṙ and φ_0. Let r'' code its elementary diagram. Put Φ'(r'',s)=the value found by the first pair (c,σ) with c∈N'' below the tail condition, c forces ṙ|m=σ, φ_0(σ,s) defined. This search always ends, and Φ' is given by a φ' in V.

**E5. Theorem 4.1(1), good families: the library lemma is misquoted.** `FiniteNorm.exists_step` has the hypothesis `hdense`, which asks for extensions *with the same stem*. "To decide a member of 𝒴̇ missing K" is dense, but not with the same stem.
*Repair.* For a compact K (or an index ξ) let E_K be the open dense set of conditions which decide a member of 𝒴̇ missing K (decide Ḟ_ξ). By `FiniteNorm.dichotomy`, whose second alternative is excluded by density (compare `ev_allIn`), there is a pure extension C_K with stem t and `AllIn E_K C_K t`: all parts at nodes other than t are in E_K. Now one step with a window of norm i gives finitely many new nodes over t, and the parts there decide.
Only the nodes t∪x, t the stem, need this, as the old nodes other than t already force a member into U'. Let H(K) be the union of the decided values. It is in N' for K∈N', misses K, and in case (II) its size is bounded by (number of nodes)·(bound), with a number of nodes which is constant on an uncountable set of ξ. So (*) for N' gives H(K)⊆U' for some K∈N'. The rest of the proof stands. For big families Lemma A of part 1, section 12, is quoted correctly.

**Small repairs**
* *2.2(4), case (II).* "All but countably many points are forced limits" must refer to one countable subfamily. For each pair (s,k) take by (b) a countable unbounded subfamily {H_ξ : ξ∈Ξ(s,k)}, and use Ξ*=the union of these. In 2.2(2), D(c) should consist of the F for which some r≤c decides an index ξ with F=Ḟ_ξ.
* *4.1(2).* `exists_fusion_param` asks for a description for **every** condition S∈N, not only for S≤p. Change the names 𝒴̇ outside p to a fixed unbounded family of V, so that they are forced by 1 to be unbounded. The order of quantifiers is right: c is chosen before l, and it serves all l≥l_0, because β bounds countably many families at once.
* *4.1(3).* The Lean hypothesis has also `hRb` (the R_k are arithmetical in one real). It holds since the relation is on a countable set enumerated in W. The dense sets are treated together with the R_k by parity. The numbers i serve no purpose here, as the manuscript says.
* *4.2, 5.3, R in place of the Souslin trees as iterands.* "They hold trivially" is right, but three hypotheses of the library must be supplied for R; see section 4.
* *5.2(4).* The appeal to `CreatureQSet/Thin` is superfluous. `IsCond.right` restricts only almost all levels.

## 2. Verdicts

| Result | Verdict |
|---|---|
| 0 | CORRECT (given 1.1 and 4.1) |
| 1.1 (R keeps every Ostaszewski space) | **CORRECT** |
| 1.2 (CH + SH, N and K false) | CORRECT |
| 2, full spaces from diamond; 2.1; (*), (**) | CORRECT |
| 2.2 (1), (2), (3), (5), (6), sigma-centred | CORRECT |
| 2.2 (4) | CORRECT AFTER REPAIR (small) |
| 2.3 and its consequences | CORRECT |
| 3.1 | CORRECT AFTER REPAIR (E2-E4); wide trees a GAP as written |
| 3.2 | CORRECT AFTER REPAIR (by fullness and 4.1(4)) |
| 4.1 (1) | CORRECT AFTER REPAIR (E5) |
| 4.1 (2), (3) | CORRECT AFTER REPAIR (small; the library theorems do give what is claimed) |
| 4.1 (4) | CORRECT |
| 4.2 | CORRECT, with the repairs in 4.1 |
| 5.1, 5.2 (1)-(5) | CORRECT |
| 5.3 | CORRECT |
| 6.1, first sentence | CORRECT |
| 6.1, last sentence | NOT SUPPORTED for 8 Q S and for CH + SH (E1) |

No counterexample to a theorem about spaces or posets was found. E1 is the only claim which goes beyond what is proved.

## 3. Reconstructions, in brief

**1.1.** Let p force Ẏ to be unbounded, K∋p,Ẏ,X, δ=K∩w1, b a finite set of branches of length δ, free for p, and U a neighbourhood of a point of index ≥δ. Wanted: r≤p in K, with b still free, which puts a point of U into Ẏ. For a tuple c of nodes of one level let D(c) be the set of v such that some r≤p with all new nodes incomparable with c forces v∈Ẏ. If c' is above c, then D(c)⊆D(c'). So the set B of the free tuples c with D(c) bounded is closed downwards.
*B is countable.* Otherwise the set B' of those c∈B with extensions in B at all higher levels has nonempty levels. For δ in a club take K_δ∋p,Ẏ,B' of height δ. For a finite set e of members of B'_δ and a compact open C⊆X_δ (it is in K_δ, as a finite union of basic sets) R1 gives r∈K_δ and v∈X_δ\C with r forcing v∈Ẏ and all coordinates of e free. The levels of the nodes of r are bounded below δ, so v∈D(c|(β+1))⊆D(c) for all c∈e, with some β<δ.
The sets of these v are directed in (e,C), and their closures lie in the compact sets cl D(c). So there is a point x_δ≥δ in cl D(c) for all c∈B'_δ at once. By hereditary separability {x_δ : δ<γ} is unbounded for some γ. But for c∈B'_γ it is contained in the compact set cl D(c), as c|δ∈B'_δ and D(c|δ)⊆D(c). Contradiction.
*The task.* B is countable and in K, so for some β<δ the tuple b|β is in K and not in B. Then D(b|β)∈K is unbounded, a countable part of it in K is unbounded, and all points of index ≥δ are limits of that part. So some v∈D(b|β)∩K∩U exists, and its witness r can be taken in K. The nodes of r are incomparable with b|β, so b stays free.
Treat the countably many pairs (name, U) in the construction of the master condition. Then cl Ẏ contains the block at δ, and by the block property all later points. R adds no countable sets, so X stays countably compact. Only the two facts R1, R2 about R are used, both in Lean.

**2.** *(\*)*: if N'∈N and 𝒴∈N' is unbounded, then every point x'≥N'∩w1 is a limit of 𝒴∩N'. For kind (II) this uses (b). *(\*\*)* takes x' in the given neighbourhood U of x above N'∩w1, and U'∈N between them. In 2.2 the pattern is always: the family H of the values decided at a finite front is in N' and unbounded; apply (*).
For R in 2.2(2) the sets F_i converge along a subsequence, since X is sequentially compact, to a finite set which misses X_δ; then 1.1 is repeated for this set.
*Limits (2.2(6)).* The set 𝒴* of all F forced into 𝒴̇ by some extension of the current tail condition is unbounded in N[G_{γ_k}], where X is full. So a member of 𝒴* lies in the neighbourhood, and one extension of the tail condition is taken. No name is transferred from one model to another.

**2.3.** b=aleph1 in row 3 p: with M(U) and Cohen forcing the family of the f_δ stays unbounded, successors by the promises, limits by the value forced by an extension of the tail. M(U) is built under CH, at stages <w2 only.

**4.1(2)-(4).** The families H_l(K), l≥l_0, form one sequence in N. By (**) one U'∈N serves for all l. So the description (𝒴̇,U') is in N, although x and U are not. In (3) the property K(F) is "F∈A", A∈N the set of conditions forcing a member into U'; it is definable in N, dense below each of the countably many nodes, and implies R_k. In (4) Φ(s) is a finite set of indices, so Φ∈N because 𝒴̇, U', N'∈N; one infinite set of n suffices.

**5.1.** For ν_n with countable supports and mass tending away from every compact set, the guess is applied to finite supports with rational masses and error 2^{-n}. The sum over n∈A_l of the parts in K_{n+1}\K_n shows that a subsequence converges to the point of level δ with mass 1. Points of later levels follow from the block property. Reduction of "measured" to "full for all finite sizes" is right.

**5.2.** Laver forcing: rank argument on the front, then thinning along a convergent sequence, with errors ε2^{-i-2}, total ε/2. Mathias forcing with a coideal: for all stems t of a stage at once one takes a decreasing sequence of sets in the coideal along which the averages converge; the diagonal set is in the coideal (`Coideal.diag`).
*Limits of cofinality w1, the point of the warning:* a coideal is new there, but the pair (averages h, set A) is a countable object and appears at an earlier stage. A later member g of the tower is generic over that stage, so h converges along a set almost containing g, and A∩g is positive for the tower. That the limit is a measure of mass 1 concentrated near the point is absolute. So the argument is sound there.
(4): the average measure of U' exceeds 1-ε/(2r), so for each of the r tasks the good part has measure above 1/2, which is more than the 1/8 needed by `MeasuredQSet.exists_thin_tree`.

**5.3.** The last sections of `CreatureTower` accept every `Params` D with a `SplittingAlong D`; `treeFacts` and `TreeFacts.nonempty_splittingAlong` give this for all D, and `exists_measuredParams` gives a D with measured creatures. So changing D in `realised_qSet_borel_of` is legitimate.

### The four dangers named in the task
* *Isomorphism of countable models.* In sections 0-6 the isomorphism condition is used only for the aleph2-c.c. and for CH at the stages. No step moves a name from one model to its copy and uses it there. The argument which failed in the sister paper does not occur.
* *New sets at cofinality w1.* They matter only for the coideals in 5.2 (above) and for the unbounded sets Ẏ, where countably many names are treated in a master condition of the whole iteration; no reflection to an earlier stage is used.
* *Iterands which exist only under CH.* M(U), Q_Y, `CodePoset` and the creature posets are used at stages below w2, where CH holds. Laver, Miller, Sacks forcing and R need no CH. R has size 2^{aleph1}; the aleph2-c.c. comes from the isomorphism condition (`isPicIn_treePoset`).
* *The 13 values.* The preserving properties in the models of 4.2 and 5.3 were compared with what R gives (section 4). For 3.2, a line of `PartitionTight/Ground` needs only, at each step, a mark z above two bounds, taken from an infinite set, and then a bound B above finitely many numbers (`PartitionTight.Advance`; `exists_isStage` allows marks from any given infinite set). Every larger mark and every larger B is allowed, so these demands can be met together with those of the guess, as 3.2 claims.

## 4. What R must satisfy in the library's iterations
| Model | Hypothesis on the partner iterand | For R |
|---|---|---|
| `CreatureTower.IsPartner` | `pic`; `localizes`; `small` | `isPicIn_treePoset`; `slalom_of_totallyProper` with `CreatureModel.localizesIn_of_slalom`; `small` is new (conditions are coded by subsets of w1, names are small by the aleph2-c.c.) |
| `CreatureModel.IsPartner` | the localising part; `rows` | as above; `rowPreserving_of_totallyProper` |
| `FiniteNorm.IsCompanion` | the localising part; `AlmostBounding` | as above; new but immediate, no new reals |
| `RandomGuess` | one step for tests; masters | `oneStep_of_totallyProper`, `oneStep_pair_of_totallyProper`, `hasMasters_of_totallyProper` |
| partition cells | lines, slaloms | `preservesLines_of_totallyProper`, `slalom_of_totallyProper` |
| `MeasuredModel` | keeps the values and the points (`SplittingKeeps` for the splitting posets) | new for R; no new reals, and the families concerned are in the ground model |

The final statements then need "no Souslin tree" from R (`supplies_treePoset_destroys`) in place of the trees as iterands, so the theorems `realised_..._noSouslin` cannot be quoted, only their proofs repeated.

## 5. values-perfect-normality.yaml
37 entries come from part 4, sections 1-5: 31 for S (rows p, pl and Q), 5 for T (cells 2B, 4, 6B, 9, 10, Q), and `full-ch-notree`.
A script compared each entry with the cell and row in `universe-combinations.yaml` (13 values), with N, K false, and with L false in the T rows: **no difference, no missing code, no repeated id.** Each cell and row is in the list of realised profiles. L is not claimed in any S entry outside 12, 12P and CH, which is right.
* All 37 stand after the repairs. The four `full-qset-(no)partition-nosouslin(-uniformity)` depend on E2, the two entries `full-qset-unsplit-*` (4 Q) on E5.
* They have no `checked` field yet.
* The names `full-mathias-*`, `full-laver-*`, `full-hechler-*` in rows with b>aleph1 are misleading where the proof only keeps X Ostaszewski. This concerns names only.
* No entry asserts what E1 refutes.

## 6. Order of lemmas for Lean
The files of `Wip/OstaszewskiPreservation` have moved to `Forcing/OstaszewskiPreservation` (Keep, Cut, Antichain, Stages, Escape, FiniteSets, Discrete, KeepBook, LargeTower, Consistent). They treat finite supports and ccc posets, so they give nothing for R; `Escape` has useful facts on dense systems (`cpt_cov`, `Cpt.exists_cov`, `exists_escape`).

**A. 1.1 and 1.2 (one new value, CH + SH without N and K; shortest).**
1. Inside a transitive model: "countably compact dense system", with block property and hereditary separability as statements about `IsDenseSystemIn` (`SubOstaszewski/Internal`); a totally proper extension keeps countable compactness.
2. D(c): increasing in c; countability of a level; the contradiction from hereditary separability. Input: `TreePoset.exists_free_extension`.
3. `exists_master` (`TreePoset/Properness`) with countably many further tasks, each a function from stages (p,B) to stronger stages. Prove the variant with a parameter for the tasks, and get the present one from it.
4. X stays Ostaszewski under R; countable-support limits (part 3, 2.2), by the pattern of `ProperIteration.exists_master`.
5. The model of `NoNewReals/Main`; bridge by `ExistsDenseSystem.existsSubOstaszewskiSpace` and its countably compact form.

**B. Full spaces.**
1. `Full` in a model, for families of finite sets of all sizes. Construct it from `EscapingGuess` / `ExistsGuessIn` (`existsGuessIn_of_diamondIn`): the proof in `OstaszewskiModels/Guess` with F(s) a member of the family in place of one point.
2. 2.1, (*), (**).
3. The same spaces are measured (5.1): do it here, as the construction is the same.

**C. The T rows 4, 9, 10 Q (no R needed, so before the S rows).**
1. Limits, 2.2(6). Miller forcing, 2.2(1).
2. 4.1(2): from `CreatureQSet.Params.exists_fusion_param`, `IsCond.exists_step_decide`, `finite_level`.
3. 4.1(1), good families: `FiniteNorm.dichotomy`, `AllIn.mono`, `exists_step`, in this order (E5).
4. 4.1(3): `RandomGuess.exists_fusion`.
5. Repeat the assembly of `realised_qSet_unsplit`, `realised_qSet_splitting`, `realised_qSet_coding` with a further invariant "X is full".

**D. The S rows of 2.3 and 4.2.** 2.2(2)-(5): R as in A with finite sets; posets with `FinitelyDecisive` (`promisePoset_finitelyDecisive`); wide trees; the posets with narrow sets; then the big families of 4.1(1); property K (the ccc part follows the pattern of `IsBad.false`, `IsDenseSystemIn.extend_of_propertyK`). Then the table in section 4, and the models of `JointProfiles/SouslinFree` (`exists_*_noTree`), which give ground model, iteration, filter and last model together, so that the invariant can be added.

**E. 2B and 6B Q.** 5.2 in the order Miller, Laver, `Coideal` Mathias at a stage with countable base, then at cofinality w1 (`CreatureTower/Tower`: `positive`, `Decides`), then (4) by `MeasuredQSet.exists_thin_tree`. 5.3 by `exists_measuredParams`, `treeFacts`, `TreeFacts.nonempty_splittingAlong`, first for T.

**F. 3.2 and 3 Q S, last.** 4.1(4) for Q_Y; the weak guess; a ground model with lines and guess together (a version of `PartitionTight.exists_system` whose marks come from the guess, using the second conclusion of `exists_isStage`). For 3 Q S the iteration theorem is needed relative to submodels which the guess weakly escapes (check-5, E1). `Book.kept_extend`, `Tame` and `tame_of_clustered` are for finite supports; only the form of their statements (`Kept`, runs) can be reused.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
