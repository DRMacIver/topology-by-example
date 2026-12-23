# B without Souslin trees in 12 Q, 11 Q, 9 Q, 4 Q: a plan for Lean

Mathematics: `property-B-check-20.md` (file 20), with one simplification found while planning (section 2; its Lean proof is complete, see section 6; no second reader for the rest of this plan).
Labels: LIB = read in the library; WIP = read in the files of another worker; PAPER; LEAN = compiled by me (state at the end).
Rows (12 Q, 11 Q, 9 Q, 4 Q): common ~BN ~X ~C ~Hu ~R ~E ~Z ~Co O ~Pa S; 12: D ~Me ~M; 11: D ~Me M; 9: D Me M; 4: ~D Me M.

## 1. Route
* B <= FP and J: `B_of_splittingFarHasFreeSequence` (WIP SequentialModels). FP gives SA there.
* **FP and no Souslin trees for any iterand A:** `withFree B (withTree B A)` (WIP FarRelationRows, FarRelationRows2). `splittingFarHasFreeSequenceIn_withFree` and `noSouslinTree_withTree` need only GCH, a `Book` (from diamond) and `Supplies A IsPicIn`. A is used, as a small copy (`copyChoice`), at the stages which are neither limits, nor their successors, nor `thirds`: `withFree_free`, `cofinally_withTree`.
* **J:** a9fd: `UnseparatedStepsIn`, `exists_stepFamily` (CH stage: a family F with `CatchesRows N omega (pairRows p) F`), `not_separatesSteps` (the same family in a larger model). So J holds in the last model if `CatchesRows` for `pairRows` is kept. This is the interface; no second notion of "unfilled" is introduced.
* `CatchesRows` is kept by countable support iterations of iterands with `RowHitting.RowPreserving` (LIB, `SouslinFree/Countable/Family`, `Iterand`).
* So the work is to choose A so that the last model has an uncountable Q-set and the right cardinals, with A row preserving.

## 2. The one-sided coding poset for bounding cells (12 Q, 11 Q)
Tower: that of `BoundedQSet` (LIB, `IsTower`, `exists_setting` from CH). There the gaps of some B_i exceed any given function from some point on, not only infinitely often as (U) in file 20; bounding extensions keep this (`IsTower.extend_of_dominated`).
Z_Y: partial f : omega -> 2 with (0) f free almost everywhere on some B_i; (1) for i in Y, f is 1 at only finitely many points of A_i; (2) for i not in Y, infinitely many points of A_i are not zeros of f.
**Theorem.** *Z_Y is `RowPreserving`: for all relations e on omega x omega, not only for `pairRows`.* It is also bounding.
Hence one theorem gives properness, J and non(M) = aleph1. The challenges, strings and test sets B_h of file 20, 3.1 are not needed.
Proof. N countable elementary, d its height, H meets each member of N which meets all rows.
(a) *Basic fusion*: for dense open E_n below p and finite F0 free in p there is q <= p, free on F0, such that for each n some m has: each s <= q defined on m is in E_n.
(b) *Reading along zeros.* Let D be a table in N for a set meeting all rows; K given. By (a), in N there is r <= p, with no new value at numbers <= K, which reads D continuously. For each of the finitely many functions v on the free places <= K let W_v be the set of the i put into the set by r, v and zeros on (K,m), for some m. W_v is in N and meets all rows. So H meets each W_v, and one m serves for all v.
(c) *Step.* Follow r by zeros on (K,m). For almost all K in B_d we can choose r free on B_d beyond K. (An index i and the bounds z(K) for r = r_K are in N; the gaps of some B_j', j' in N, exceed z.)
(d) m depends on H, so K -> m(K) is not in N. Choose j > d such that the gaps of B_j exceed m(K), for all steps with number <= K, and use only K in B_j. Then B_j stays free, and new values on B_d are zeros.
(e) All free places <= K stay free for ever. The next K' is chosen so large that A_l has a free point between K and K' for the first n of the l with d <= l < j. This gives (2) for these l without any new values; (1) for them holds since only zeros are added on B_d. For l < d a step defines f almost everywhere on A_l; for l >= j, f is free there.
*Where it uses that the coding is one-sided:* zeros are allowed on every A_l. The two-sided coding needs the values of the characteristic function of Y on A_l, d <= l < j; this function is not in N and W_v would not be in N.
*Why this does not contradict a9a9's `not_existsQSetIn_of_rowPreserving`:* that uses `IndexedRows.RowPreserving`, for relations with uncountably many rows. In (b) m depends on the row, and only the rows with index in N are read; for omega rows these are all.
**Q-set.** W = {k : f(k) = 1}: A_i meets W in a finite set iff i in Y. So {A_i : i in Y} is relatively F_sigma. The proof of `BoundedQSet.Setting.existsQSetIn` uses only: i in Y iff A_i is almost contained in P (P the complement of W).

## 3. Files
`Wip/OneSidedCoding/`: 1 `Coding` (poset), 2 `Extend` (finite changes, filling with zeros, deciding a row), 3 `Step` (c), 4 `Fusion` (d), (e), 5 `Rows` ((a), (b), `RowPreserving`, bounding), 6 `QSet` (generic set, Q-set).
Then: 7 `Tasks`: the formula: `MixOn` of `BoundedQSet/Mixed` with the new clause in place of the last clause of `CodingOn`; `Described`, `spec`, `tasks`, small names, as in `Mixed`, `Spec`, `Tasks`, `Backdrop` (LIB); the partition tasks are unchanged and row preserving by `rowPreserving_of_finitelyDecisive`. 8 `Copies`: `RowPreserving` and `GivesBounding` pass to copies (`IsCopy`); a9a9 has this only for countable and totally proper posets. The parameters (tower, copy map) need not lie in the submodel: `rowPreservingOn_of_param` (LIB, `ProperModels/TraceReflect`) removes them; it is used in `Rows` already and should give the copies too. 9 `Models`: section 4.

## 4. The rows
**12 Q.** A = tasks (one-sided coding, partitions; else Cohen-free filler: the coding for Y empty). All iterands of `withFree B (withTree B A)` are row preserving (inf, free and tree iterands are totally proper: WIP). So J, and non(M) = aleph1 by `csIter_meagreUniformityEqAleph1In`; d = aleph1 by `bounding_iteration`. c = 2^aleph1 = aleph2: `continuumEqAleph2In`, and small conditions (`small_withFree`). Not Pa: `avoiding_of_tasks`. Bookkeeping: each subset of omega1 of a stage model must be a task at a later stage of the free kind; for this the function b must hit those stages cofinally for each small set (`exists_book` with a filter on stages; compare `exists_nearBook`).
**11 Q.** Add wide trees at stages without task (`wideSpec`, `supplies_wide_makesMeagre`): non(M) > aleph1. They are not row preserving. Needed: `RowPreservingFor V Q (pairRows p)` for wide trees (each row has two elements, so a step splits; PAPER, not checked). The iteration theorem `CatchesRows.preserved` is stated for one fixed e (LIB), so this is enough for J.
**9 Q, 4 Q.** d > aleph1, so no tower with dominating gaps, and other posets: trees of labels, file 20, section 3 (3.3 fusion, 3.4 pure decision, 3.6(b)), on Miller trees (9 Q) and on `FiniteNorm` (4 Q). J by `RowPreservingFor` for `pairRows` again; the class of all rows is false there since non(M) > aleph1. Order: only after 12 Q and 11 Q; first a paper pass which tries the simplification of section 2 (read along pure zeros, then choose the bound outside N).

## 5. Order and risk
1-6 are done. Next 8 and 7, 12 Q first. Risks: bookkeeping at free stages; for 9 Q and 4 Q the repairs of file 20 have had no second reader.

## 6. State (LEAN; each module built with `lake build --wfail`, no sorry, standard axioms only)
In `lean/TopologyByExample/Wip/OneSidedCoding/`, namespace `Forcing.OneSidedCoding`. Files 1 to 4 and 6 as in section 3; file 5 is split into `Reading` and `Rows`.
* `codePoset_rowPreserving : RowPreserving V (codePoset V aleph1In_mem hB hA he hY)`, for all data (if they form no tower, the poset is trivial); `codePoset_isProper`.
* `codePoset_bounding`, `codePoset_givesBounding`.
* `Setting.exists_codes`: the generic object codes Y on one side; `existsQSetIn_of_codes`: if all index sets in the model are coded, there is an uncountable Q-set.
* `Setting.fusion`, `Setting.exists_read`: fusion and continuous reading, for later use.
* `Tasks`, `LastModel`, `Copies`, `FreeTasks`: the iterand for the tasks, its last model (`CodesOccur` suffices for the Q-set), copies, and the iteration with free sequences (`UsesTaskSpec.last_model`).
* `WideGood`, `WideRows`: `widePoset_rowPreservingFor`, `supplies_wide_rowPreservingFor`, `supplies_wide_small` (check 23, section 4).
* `Row`: 12 Q `exists_qSet_freeSequences`, 11 Q `exists_qSet_freeSequences_uniformity`, with consistency certificates for the universe; `RowRule`: J, SA, B from the common hypotheses.
Not done: 9 Q and 4 Q (label trees; check 23, sections 3 and 5). ~Pa is only in the profiles of the models, not in the certificates.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
