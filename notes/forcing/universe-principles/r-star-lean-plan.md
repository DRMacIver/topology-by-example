# Lean plan: DP, ~A, ~N without Souslin trees in cells 10, 12, 12P (plain, power)

Mathematics: `property-B-check-18.md` (repairs T1-T4 of `property-B-check-21.md` entered). Folder: `Wip/RandomTrees/`. Line counts are guesses from the files to be ported.
W = the last model of the countable support iteration, N = W with omega1 random reals.

## 0. Decisions
**D1. No clause on the intersection, no new iteration theorem, no bookkeeping.** The coordinates of R* are the *ideals themselves*, not names of trees. `IsoPair` fixes every hereditarily countable set (`IsoPair.fix`). An ideal is a set of countable subsets of omega1. If I and h(I) are both in K1, they have the same elements in K1, so h(I) = I. **Proved: `IsoPair.apply_eq_self`, `eq_of_apply_mem`, `mem_inter_iff` in `Fix.lean`.** The library uses the same argument for `treePoset` (`TreePoset/Iso.lean`, `tree_eq`). So `IsPicIn` can stay as it is; instances to prove again: 0.
The other two ways are worse: a second predicate with the clause needs a second copy of the iteration theorem and of `AllPic`; one name at a time gives no power rows (there are aleph3 names).
**D2. R* of V is the poset for *all* good ideals of V** (directed for countable subfamilies, no uncountable orthogonal set). It has no parameter, so it can be an iterand by a uniform definition, as `treePoset` and `promisePoset`.
**D3. All probability is done over W, none over intermediate models.** Two independent halves:
* (H1) *W satisfies PI:* each good ideal of W has an uncountable X with all countable subsets in the ideal. No random real occurs here.
* (H2) *PI in W implies: no Souslin tree after adding any number of random reals to W.* No iteration occurs here.
**D4. `targetPoset` of `EightModels/Mixed` is not R*.** It needs `Thin V Q`: countably many filters over a countable submodel that serve densely many conditions of Q. Patterns have this; random forcing does not (uncountably many random reals over a countable model). Its promises are names over Q, ours are not. It serves only as a pattern for the files.

## 1. What exists (statements read)
| Needed | Library |
|---|---|
| no Souslin tree after random reals over MA | `RandomSouslin/{MeasureRep,Random,Cross,Destroy}`; `randomMeasureRep` for any kappa |
| **the hard half of [9] 4.4** | `IsForcedRelation.false_of_large` (`Cross`): f, g on omega1, a uniform ultrafilter U; for all xi in J and U-almost all eta the relation f(xi), g(eta) has measure >= 1/R. Contradiction |
| pic, moves, properness | `ProperIteration/Pic`, `moves_of_filter`, `TreePoset/{Iso,Model,Properness}` |
| iterands by uniform definition | `TreePoset/{Definable,Stage,Iterand}` (1033 lines), `PartitionPromise/{Definable,Iterand}` |
| totally proper => proper, slalom trivially, row preserving, lines | `RowHitting.TotallyProper`, `TotallyProper.rowPreserving`, `preservesLines_of_totallyProper`, `slalom_iteration_of_proper` |
| non(M) = aleph1 for Miller rows | `rowPreserving_miller`, `csIter_meagreUniformityEqAleph1In` |
| ~Pa in W, alternation of two iterands | `PromiseStages`, `PartitionPromise/{Avoid,SouslinFree}` |
| Pa from lines | `closedPartitionIn_of_covered`, `preservesLines_sacksPoset`, `exists_ground` |
| after random reals (any kappa containing omega1) | `randomPoset_not_existsQSetIn`, `randomPoset_existsSierpinskiSetIn`, `.._dominatingNumberEqAleph1In_iff`, `.._boundingNumberEqAleph1In_iff`, `.._not_borelIn` |
| DP | `randomPoset_splittingDiamondIn`, but **only for kappa > aleph1**; DP => ~A, ~N, D are rules in Lean |

`Forcing/NoNewReals` (iterations without new reals) is not needed: only the single step adds no reals.

## 2. What is missing
| # | File | Content | Lines | Port of |
|---|---|---|---|---|
| 1 | `Ideals` | ideals, `Cofinal`, `Room`; removal of a finite set; new promise (T1); bad points | 240 | **DONE** |
| 2 | `Fix` | D1 | 100 | **DONE** |
| 3 | `Product` | the ideal I_F on F x omega1 for a finite set F of good ideals is a directed ideal; restriction to F' in F | 250 | new |
| 4 | `Poset` | conditions (x, S), order, adding a promise, adding a point (from `Room.finite_bad`) | 450 | `TreePoset/Poset` |
| 5 | `Step` | 3.2 with T1: meeting a dense set inside x_p u K | 250 | `TreePoset/Main` |
| 6 | `Run` | 3.3: descending sequence for one submodel or for K1 with its image; lower bound | 450 | `TreePoset/Fusion` |
| 7 | `Proper` | totally proper; `IsPicIn` | 350 | `TreePoset/Properness` |
| 8 | `Generic` | X_I uncountable, countable subsets in I (T2) | 250 | `TreePoset/Generic` |
| 9 | `Definable`, `Stage`, `Iterand` | R* as iterand | 1000 | same names in `TreePoset` |
| 10 | `Early` | section 7, step 1: a relation R in N on omega1 is in W_b[G_b] for some stage b, G_b = the trace of the random filter on the random poset of W_b, generic over W_b | 400 | names of size aleph1: `ProperIteration/Stages`; new for the trace |
| 11 | `NoTreeLater` | section 7, steps 2-4 | 250 | `NoTree` (`not_forall_finite`) |
| 12 | `Small`, `TreeIdeal`, `TreeOrthogonal` | the ideal of a forced Souslin relation (MeasureRep): directed (`isDirectedIdeal_treeIdeal`), infinite member in each uncountable set (`exists_infinite_mem_treeIdeal`) | 970 | **DONE** |
| 13 | `Principle`, `NoTree` | `IdealPrincipleIn` (the statement of (H1)); (H2) for a `MeasureRep` and for `randomPoset`, any kappa containing omega | 210 | **DONE** |
| 14 | `Aleph1Random` | DP for kappa = aleph1 (coordinates above h(d) in place of coordinates outside all names) | 350 | `OstaszewskiFull/RandomDiamond` |
| 15 | `Meagre` | non(M) = aleph1 goes from W to N, kappa = aleph1 (5.2) | 350 | `OneRandom/{Family,Lists}` may help; not read |
| 16 | `Partition` | 4.1: partition kept by a `MeasureRep`; all positive trees of W meet a covering line | 450 | `PartitionTight/{Cover,Iterate}` |
| 17 | `Rows` | the six rows | 350 | `OstaszewskiFull/RandomRows` |
| | **total to do** | | **about 5100**, of which 1150 (14-16) in `Wip/OmegaOneRandom` by another worker | |

## 3. Order
1. **12, 13: done.** `IsForcedTransitive.exists_types` (library) gives the countably many points that represent all predecessor sets below delta. So the relation on omega1 is enough, no tree with levels is needed. `false_of_large` was used as it stands. (H2) asks nothing of the model but `IdealPrincipleIn`.
2. 3-8: the poset. Until 7 is done nothing is known in Lean about properness; the paper proof has two readers.
3. 14, 15, 16 are independent of the poset and of each other; three workers.
4. 9, 10, 11, 17.
Rows in the order in which they become possible: 10 (no 16), 12 (no 16), 12P. Plain and power need the same files.

## 4. Risks
* 10 as first planned has a gap; see section 7. The new form needs no reflection of ideals of W.
* In 4 a promise is a pair (F, Y) with Y a set of countable subsets of J x omega1. These are not hereditarily countable, so `fix` does not apply to them; only their traces on finitely many coordinates are moved by h. `Fix.lean` covers the coordinates, not the promises.
* In 5-8 submodels must contain b3FinSubsetsIn V X and the set of good ideals. `IsPicIn` gives only the poset and its order in K1. Port `TreePoset/Params` (recover the parameters from the set of conditions; about 150 lines, included in 7).
* 14: only the case kappa > aleph1 is in the library; the proof there uses that names of aleph1 coordinates leave fresh ones. For kappa = aleph1 the choice of the coordinates depends on F_d. Hence a new proof, not a change of the hypothesis.

## 5. By-products
(H1), (H2) with aleph2 random reals give the values of `random-over-promises-noTree-power` and of the Laver rows of `property-B-9.md` 4.6 without Hirschorn's poset; for the Laver rows Borel's conjecture after random reals is still missing in Lean.

## 6. State
`Ideals`, `Fix`, `Small`, `TreeIdeal`, `TreeOrthogonal`, `Principle`, `NoTree`: built with `lake build --wfail` of these modules alone; no `sorry`. The poset (3-8), 9, 10, 11, 17 are not started. `lake lint` not run.

## 7. Part 10 on paper: the ideal of W need not reflect; what to do instead
**The gap.** Let I be a good ideal of W, |I| = aleph2 (CH fails in W). At a club of stages b of cofinality omega1 the trace I_b = I n W_b is in W_b, contains the finite sets, is closed under subsets and directed: a countable C in W_b is in an earlier stage, where CH leaves aleph1 many of them, and their bounds are caught by closing off. But "no uncountable orthogonal set" is not caught. An uncountable S in W_b can be new at b; it has an infinite subset in I, but maybe only in a later model. There are too many S in W_b to close off, and a name of S of size aleph1 is not bounded below b, so pressing down does not help. I have no proof that W satisfies `IdealPrincipleIn` for ideals of size aleph2, and no counterexample. So (H1) is given up in this generality. (If CH holds in W, I has size aleph1 and is in some W_b; there (H1) is fine.)
**The way round** (PROVED HERE, no further reader). Only ideals of trees are needed, and for them goodness goes *down* to W_b, because it follows from "Souslin" by theorems of ZFC in W_b.
1. Let T be a Souslin tree of N = W[G], R its order on omega1, transitive. R has a name of size aleph1 (ccc), made of random conditions; this name is in some W_b, and we may take b in E, the set of stages with R*. Let G_b be the trace of G on the random poset of W_b. It is generic over W_b: a maximal antichain of W_b is countable there, "the finite unions have measure tending to 1" is absolute, so it is maximal in W. So R is in W_b[G_b].
2. R is a Souslin relation in W_b[G_b]: every clause of `IsSouslinRelation` speaks of all unbounded Y in the model and of finite sequences, so it goes down to a smaller model with the same omega1. So some p in G_b forces over W_b that the name is a transitive Souslin relation.
3. By `isDirectedIdeal_treeIdeal` and `exists_infinite_mem_treeIdeal`, *applied in W_b*, the ideal I of this name in W_b is good in W_b. R* at stage b gives in W_{b+1} an unbounded X with X n d in I for each d < omega1.
4. For d in X the set {c in X n d : c R d} is finite in W_b[G_b], as X n d is in I and p is in G_b. So in N every member of X has finitely many predecessors in X. This contradicts `not_forall_finite` in N. QED
**Consequences.** The iteration keeps its shape: R* at a cofinal set of stages, any second iterand; no closure of stages, no cofinality, no bookkeeping. All seven finished files are used, except the last two theorems of `NoTree`. (H2) stays true, but its hypothesis is not known in W. The proof uses of R* only the ideals of trees, so nothing depends on ideals of size aleph2.
**Lean.** W_b, W are countable transitive models, so step 1 is a statement on `randomPoset` for two models M, M' with the same omega1; needed are absoluteness of "maximal antichain" through the measure representation (`randomMeasureRep` has the same X, mu, c in all models: the space is outside the model, so this is short), and that the random poset of W_b is the trace of that of W. A version of `exists_forced_transitive_relation` for a given R and with p in the given filter is also needed; its proof gives this already.

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
