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
| 10 | `Reflect` | a good ideal I of W: for some stage b of the set E, I n W_b is in W_b and good there | 450 | `PartitionPromise/Catch`; partly new |
| 11 | `PI` | (H1) from 8, 10; stages alternate with any second iterand | 150 | `PartitionPromise/SouslinFree` |
| 12 | `TreeIdeal` | the ideal of a forced Souslin relation (MeasureRep): directed (Borel-Cantelli with finite sums), no uncountable orthogonal set (`false_of_large`) | 550 | `RandomSouslin/{Cross,Destroy}` |
| 13 | `NoTree` | (H2) for a `MeasureRep` and for `randomPoset` | 200 | `RandomSouslin/Random` |
| 14 | `Aleph1Random` | DP for kappa = aleph1 (coordinates above h(d) in place of coordinates outside all names) | 350 | `OstaszewskiFull/RandomDiamond` |
| 15 | `Meagre` | non(M) = aleph1 goes from W to N, kappa = aleph1 (5.2) | 350 | `OneRandom/{Family,Lists}` may help; not read |
| 16 | `Partition` | 4.1: partition kept by a `MeasureRep`; all positive trees of W meet a covering line | 450 | `PartitionTight/{Cover,Iterate}` |
| 17 | `Rows` | the six rows | 350 | `OstaszewskiFull/RandomRows` |
| | **total to do** | | **about 5850** | |

## 3. Order
1. **12, 13 first** (with 3 in parallel). 12 is the only place where a proof on paper is replaced by another theorem. One check decides: `false_of_large` assumes that the relation is *Souslin*, and [9] 4.4 only *Aronszajn*. This is enough, since only Souslin trees must be excluded, but then the ideal is good only for Souslin relations, and (H2) must be a proof by contradiction. How the hypothesis arises: let S be uncountable and orthogonal. For fixed m, e the inequality "sum over j < m of mu[s < b(d,j)] >= e" holds for almost all d and all s in S below d outside a finite set. U chooses j(s); J is an uncountable set with one j; f lists S on J, g(d) = b(d,j).
2. 3-8: the poset. Until 7 is done nothing is known in Lean about properness; the paper proof has two readers.
3. 14, 15, 16 are independent of the poset and of each other; three workers.
4. 9, 10, 11, 17.
Rows in the order in which they become possible: 10 (no 16), 12 (no 16), 12P. Plain and power need the same files.

## 4. Risks
* **10 is the least certain size.** W has CH false, so a good ideal I of W has size up to aleph2 and is in no W_b. Needed: a club of stages b of cofinality omega1 with I n W_b in W_b, closed under bounds of countable subfamilies and under "S in W_b uncountable has an infinite subset in I n W_b". *Way out if this is long:* only ideals of trees are needed. Such an ideal is defined from a name of size aleph1, in some W_b, by a measure statement; `rndMeas` is a real number of the universe, the same for W_b and W. Then 10 becomes a statement on the absoluteness of 12.
* In 4 a promise is a pair (F, Y) with Y a set of countable subsets of J x omega1. These are not hereditarily countable, so `fix` does not apply to them; only their traces on finitely many coordinates are moved by h. `Fix.lean` covers the coordinates, not the promises.
* In 5-8 submodels must contain b3FinSubsetsIn V X and the set of good ideals. `IsPicIn` gives only the poset and its order in K1. Port `TreePoset/Params` (recover the parameters from the set of conditions; about 150 lines, included in 7).
* 14: only the case kappa > aleph1 is in the library; the proof there uses that names of aleph1 coordinates leave fresh ones. For kappa = aleph1 the choice of the coordinates depends on F_d. Hence a new proof, not a change of the hypothesis.

## 5. By-products
(H1), (H2) with aleph2 random reals give the values of `random-over-promises-noTree-power` and of the Laver rows of `property-B-9.md` 4.6 without Hirschorn's poset; for the Laver rows Borel's conjecture after random reals is still missing in Lean.

## 6. State
`Ideals.lean`, `Fix.lean`: built with `lake build --wfail` of the module alone; no `sorry`. Everything else is not started. `lake lint` not run.

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
