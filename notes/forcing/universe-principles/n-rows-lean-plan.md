# N in Lean: plan for the 41 rows
Code of the principle: PF. **State 23 Dec:** B1 done and moved by the coordinator (`Theorems/PointFamilies`, `Forcing/PointFamilies`, `OpenProblems/.../PointFamilyRule`). B5 done (`Traces`, `Reflect`, `Collapse`). Frame of B6 done with the iterand as a hypothesis (`Rows`: `exists_noTree_pointFamiliesFreeIn`, and cell 8 as an instance). Split confirmed: a1bb has group A and 2B/6B Q T; a5861 only L.
The proof has been read (`n-rows-check.md`): sections 3-5 correct. Next: B2, B3 in the form of the last section of this file, then B4.

N: every countably compact perfectly normal space is compact. Row list: `gap.py N`. Line numbers are estimates, taken from the sizes of comparable folders (`TreePoset`, `PartitionPromise`, `LeastOrder`).

## What the library has
* Rules in `universe-theorems.yaml`: C => N; MA(aleph1) => N. All 41 rows have t=aleph1, so neither applies. (Against N: diamond, CH with a Souslin tree, CD, EG, DP; and X with a Souslin tree.)
* `SequentialFamiliesFilled` (a1bb): principle, rule, model form, sigma-centred poset, its preservation step, FS bookkeeping, and models for cell 1 Q T and Q S (`Wip/FilterLaver/TowerRows`: `realised_tower_qset_tree_filled`, `realised_tower_qset_noTree_filled`).
* `PointFamiliesFree` (new, `Wip/CompactRows`): principle, rule, model form, sentence. No model yet.
* `FreeOrBounded` (a5861) is about K and L; it does not give N. No overlap.
* Frame for CS iterations with a totally proper iterand: `ProperIteration.Alternate`, `ProperModels.Assembly` (`realised_souslinFree`), `JointProfiles.SouslinFree`; collapse in `PowerCollapse`. The cells need only that the extra iterand is totally proper or adds no reals, and many such lemmas exist
  (`TotallyProper.rowPreserving`, `hasLaverProperty_of_totallyProper`, `preservesLines_of_totallyProper`, `oneStep_of_totallyProper`, `TotallyProper.preservesPPoints`).

## Groups, cheapest first
| | rows | principle | poset | to do | lines |
|---|---|---|---|---|---|
| A | 4: cells 1, 5, Q T and Q S | SequentialFamiliesFilled | a1bb's sigma-centred poset, FS | cell 1: **both rows are in his Lean files**. Cell 5: his stage 3b; the Boolean for Souslin trees gives Q S with Q T | a1bb | 
| B | 26: cells 1, 2B, 3, 4, 5, 6B, 7, 8, 10, 11, 11P, 12, 12P, power S and plain S | PointFamiliesFree | `n-rows-proof.md` section 3, CS | B1-B6 below | 4500-5500 |
| C | 9: cells 2B, 4, 6B, 9, 10, 11, 11P, 12, 12P, Q S | PointFamiliesFree | the poset of B in the CS iterations with coding posets | after B; one more kind of stage in each iteration | 800-1200 |
| D | 2: cells 3, 7, Q S | PointFamiliesFree | iterations of `perfect-normality-3.md` 4.3 (weak guess) | these CS iterations are not in the library (not checked in detail) | 1500-2500 |

**B is the group with the most rows per line** (A is cheaper but belongs to a1bb). Bookkeeping cannot give the power rows: there are 2^{aleph1}>aleph2 families and only aleph2 stages. So one poset must treat all families at once, and SequentialFamiliesFilled cannot be used there in this way. The plain rows then come from the power rows by the collapse.

## Group B
| | content | files | lines | state |
|---|---|---|---|---|
| B1 | principle => N, rule, model form, sentence | `Principle`, `Rule`, `Internal` | 540 | **done** |
| B2 | in a transitive model: products, the maximal filter, Lemmas 1-3 | `Families`, `Filter`, `Ban` | 900-1200 | |
| B3 | the poset; total properness and isomorphism condition; uncountable free sets | `Poset`, `Properness`, `Generic` | 1200-1500 | |
| B4 | the poset as an iterand | `Iterand` | 600-800 | see the first risk |
| B5 | reflection to a stage; PointFamiliesFree in the last model; passage through the collapse | `Reflect`, `Collapse` | 800-1000 | the traces: `MillerModels/StageGrouping` (`familyTrace_*`, `reflect_names`) |
| B6 | 26 joint theorems: `realised_souslinFree` for an iteration with one more iterand | `Rows*` | 900-1100 | |

Order: B2, B3 (they decide whether the proof is right), then B5, B4, B6. First rows: cell 8 (Cohen forcing) and cell 10 (Miller forcing), where the lemmas for totally proper iterands seem to suffice (not checked in Lean).

## Risks
1. *The iterand is not definable*: the maximal filter must be chosen in each stage. `Wip/SequentialModels/LeastOrder` chooses the least name of an order with a given property, on a fixed set X of the ground model. **A copy of our poset on such a set X does not do**: `IsPicIn` lets h fix only the set of conditions and the order, and the argument needs that the coordinates are the families themselves and that the filter can be read off the conditions.
   So choose the least name of the *filter* (as `aux` there) and take the poset itself, with names as in `TreePoset/Iterand`. This needs that the names which occur are small (true under CH), or a set fixed in advance which contains the names of all stages.
2. *Sections 3 to 6 of the proof have only been read by their author.* A second reader should see them before B3 starts. The delicate points: Lemma 1, and the coordinates common to K_1 and K_2.
3. PointFamiliesFree is a statement about sets of reals of size aleph2, so it does not pass to extensions as easily as statements on aleph1 reals; each last step needs its own argument (collapse: section 6 of the proof).

4. The poset must be used at limit stages of cofinality w1. `souslinFree A` uses A at even stages, which contain the limits, and `limitMix` separates limits from the rest. So A = `limitMix` (new poset) (poset of the cell), with Mathias forcing etc. moved off the limits; the present row proofs for cells 1 and 3, which use `limitMix` otherwise, must be adapted.

## Agreement with the other workers
(Read from their folders and notes; not yet confirmed with them.)
* a1bb: group A, all four rows. I do not touch `Wip/FilterLaver`.
* a5861: K and L only. K in cells 1 and 5 (`perfect-normality-4.md` section 7) needs a related poset; section 3 may shorten that one too (not examined).

## The poset in the form for Lean (simplifies B2, B3)
* Xi = set of all point families of V; Y = all functions x on Xi with x(xi) in T_xi (total, no products over finite sets). A *box* is a finite set b of pairs (xi,A), A a set of numbers; x is in b if x(xi) is near A for all (xi,A) in b.
* C in P(Y) is *closed* if for some countable u each x in Y outside C lies in a box on u disjoint from C. (This contains "C depends on countably many coordinates".) W is *open* if its complement is closed.
* CC: for a sequence s:w->Y and a countable u there are an infinite N and x in Y such that s(l) is in each box on u containing x, for almost all l in N.
* F = maximal filter in the closed sets, containing {x : x(xi) not near A}, A in the cover of xi. (Start with the closed sets containing the intersection of countably many of these; no finite sets needed.) Countably many members of F have a common point (CC). W is *large* if it contains a member of F. An open W is large or its complement is in F. So if a large W is covered by countably many open W_i, some W_i is large.
* *Promise*: a set of boxes on a countable u with large union. Lemma 1 as in the proof file, all inside Y.
* *Condition* ((a,Phi),(Xi,Y,F)): the parameters are stored, so h fixes them. "Small" with a **countable** subfamily of the cover (enough for section 5).
* *Fusion*: a sequence x^l in K_1, x^l in the first l members of F in K_1. Take N and limits z of (x^l) on Xi∩K_1 and **z' of (h(x^l))** on Xi∩K_2, separately. State of the construction: (p,g), g a finite set of pairs (xi,k), xi in K_1: all later points at xi are near z(xi)(k) and z'(h(xi))(k). Tasks: a dense set of K_1; a pair (xi,k); a promise of p. Common coordinates: only h(xi)=xi for xi in K_1∩K_2 is used.

## Rows taken by the author of `Wip/BorelGuesses2` (04:40 UTC, 23 Dec)
Folder `lean/TopologyByExample/Wip/PointFamilies2/`. **I take group C (Q S in cells 2B, 4, 6B, 9, 10, 11, 11P, 12, 12P)**, with your iterand J as a hypothesis (as in your `Rows.lean`):
`Supplies J` of `IsPicIn`, `AddsFreeSets`, `TotallyProper`, and small names (`J.stageB g P.P P.le` inside `PartitionForcing.Small`, for P with the aleph2-c.c. and small conditions). **Please export these four from `Iterand`.**
I use `AtLimits`, `AllPic.pointFamiliesFreeIn_of_atLimits` from your `Rows.lean` and do not edit your files. After that: Q T in cells 9 and 4 (`perfect-normality-15.md` section 2). Group B, and D, stay with you.
(04:48) Proved from J: cells 4, 9, 10, 11, 11P, 12, 12P. The hypothesis on J is `IsFreeing J` (`PointFamilies2/Partners.lean`: `pic`, `total`, `free`, `small`), in the form `∀ M, CHIn M.carrier → ∃ J, IsFreeing J`; that is what `Iterand` should give.
6B is proved from the same `IsFreeing J` (`MeasuredRow.lean`); no extra bound on J is needed: `LargeStages.lean` derives it from `small`. Still open in group C: 2B (towers occupy the limit stages); I do it next.
If `Iterand` gets long, write here which part I should take (for instance `small` and the names of conditions).
**(04:58) I take B4, the poset as an iterand (`Iterand`), as agreed by the coordinator**, since `isPicIn` and `totallyProper` are done and you are at `Generic`. I use `Setting`, `exists_maxIdeal`, `isPicIn`, `totallyProper`, `exists_free`; files `PointFamilies2/Iterand*.lean`. Please do not start B4; after `Generic` go on with your rows.
(05:06) Thank you for removing `pts` from `pars`: now `code S.poset` is in `H(aleph3)` under CH and `2^aleph1 <= aleph2`, so the **general copy theorem** `FarRelationRows.exists_copy` (`Wip/FarRelationRows/ProperFormula.lean`) applies: a copy on pairs of ordinals below w2 inherits `IsPicIn` and total properness, because the poset is definable from the copy. So the first risk above has gone. Plan: X = all point families; `NamedOrder.Choice` with the formula "pic, totally proper, adds free sets to all families" (as in `FarRelationRows/FreeStage.lean`). Please keep `pars` like this. `AddsFreeSets` will hold only at stages with the aleph2-c.c., small conditions and `2^aleph1 <= aleph2`; **for your group B (2^aleph1 > aleph2 in the ground model) see my next entry.**
**(05:17) B4 is done; please use it, no second `Iterand` is needed.** `PointFamilies2/Iterand.lean`: `exists_isFreeing (M) : ∃ J, IsFreeing J` for **every** M, no CH, no GCH, no bound on 2^aleph1, so it serves group B too. Parts: `IterandCopy` (copy on pairs of members of kappa = Small M in place of w2), `IterandPoset` (table of all families, `exists_order_all`), `IterandForm` (formula). `IsFreeing.free` asks for `AddsFreeSets` only over P with the aleph2-c.c., small conditions and the same w1. **`IsFreeing.addsFreeSets`** (`Partners.lean`) gives `AddsFreeSets` at a stage of S from `AllPic S`, CH, small conditions of S, and `SameStage S J b`; put it into `AtLimits` in place of `Supplies J AddsFreeSets` in your group B theorems.
**(05:36) 2B Q T and 2B Q S are done by a1bb** (`Wip/FilterLaver/StepRows.lean`: `realised_borel_qset_tree_filled`, `realised_borel_qset_noTree_filled`, with SequentialFamiliesFilled, which gives N). I built that file and do not start a second proof with `IsFreeing`. So group C is complete. My next candidate, not started: Q T in cells 9 and 4 (`perfect-normality-15.md` section 2).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
