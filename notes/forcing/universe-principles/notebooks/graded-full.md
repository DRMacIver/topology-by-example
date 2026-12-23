# Graded fullness in Lean: notebook

Start of writing: 23 December 2026 (see `date` lines below).

## The two guesses
- `IsBackdrop.small` for `treePoset`: FALSE as stated. `TreePoset.pool` contains all names and a condition may
  contain promises, subsets of `ω₁ × [nodes]^{<ω}`; these have no names of size `≤ ℵ₁`. Way out: the poset for one decoded
  Souslin tree (rows without Souslin trees come later).
- `souslinFree` in the mixed iteration: the general theorem in `ProperIteration/Souslin.lean` applies, but it is
  not needed once the first point fails.

## Correction to the paper plan
Stage by stage preservation of "graded full for every N" is not safe for proper posets. Fix one good countable `N`
in the ground model and extend master conditions so that `N[G]` stays good.

## Design (03:50)
- `Rows.lean`: rows `J`, index set `I`, relation `e ⊆ J × I`, all in `N`; hits `H ⊆ ω × (I ∩ N)`. `Guard` at `q`: every
  table in `N` meeting all rows is hit in each column of `H` densely below `q`. (`ConvergenceModels/Rows` does this for
  `I = ω`, one column, and relations named at a stage.)
- `Limit.lean`: by `RandomGuess.Rules.exists_fusion`, no new fusion.
- `Successor.lean`: adapted from `ConvergenceModels/Rows/Successor*`.
- one-step hypothesis: over each `N[K]` which is good, below each condition there is a guarded generic condition.
- topology: `I = ω × ω₁ × ω × finSets`, `J = ω × codes`.
Wed Dec 23 03:52:06 UTC 2026
Rows, Projection, Limit, Successor built: exists_guarded (iteration theorem) has no sorry.

## State at the hand-back (2026-12-23 04:25 UTC)
LEAN, built with --wfail, axioms propext/choice/Quot.sound only:
Rows, Projection, Limit, Successor, Fusion, Tuples, CodeStep, OneStep (preservation);
Keep (`Good`, `Guesses`, `isFullIn_iteration`: guessing systems stay full in proper iterations with OneStep iterands);
Families (`exists_system`: system for given families, countably many indices per stage);
Guess (`exists_guesses`: diamond-star + tower gives a dense system which guesses);
Row (`existsCompactDenseSystemIn_of_stages`, `exists_qSet_noPartition_compact`, `exists_qSet_partition_compact`).
Plain diamond is replaced by diamond-star, which holds in the same constructible ground model.
Guess 1 (small field of IsBackdrop for treePoset): false; guess 2 (souslinFree, mixed): essentially true, not needed.
Next: to use another iterand, prove `Supplies T (KeepsGuesses D)`; `Supplies` also needs IsBackdrop.
- uniformity rows: the same for wideSpec (paper section 7); not a MeetsDense case, own one-step proof.
- rows without Souslin trees: small poset R_S for one decoded Souslin tree S, IsBackdrop.small, and OneStep for R_S.

## GradedFull2: wide trees (2026-12-23 04:43 UTC)
Files Wip/GradedFull2/{Wide,Copy,Row}.lean, all built with --wfail; axioms propext, Classical.choice, Quot.sound.
- Wide: oneStep_wide (fusion with reductions; union of the tuples forced at the finitely many nodes of a level).
- Copy: OneStep.of_copy (isomorphism in the submodel), oneStep_code_wide (needs the node code in the submodel).
- Row: KeepsFrom D w (weaker than KeepsGuesses: same aleph1, extra parameter w), supplies_wide_keepsFrom,
  existsCompactDenseSystemIn_of_stages_param, exists_qSet_(no)partition_uniformity_compact.
Next (2), rows without Souslin trees: treePoset promises of size 2^aleph1 break IsBackdrop.small, so a small
poset for one decoded tree S is needed (IsBackdrop.small, proper, bounding, kills S, KeepsFrom with w = its code).
First read Wip/NarrowRows, Forcing/CanjarQSet, Forcing/NoNewReals for an existing one.

## GradedFull3: the first row without Souslin trees (2026-12-23 05:33 UTC)
Files Wip/GradedFull3/{Small,Free,Move,Fuse,Master,Code,Coded,Spec,Full,Stages,Row}.lean; uses Wip/HitSystems4/Generic.lean
(another worker: generic for codedPoset = generic for treePoset, destroysSouslinTrees_codedPoset, isFullIn_codedPoset).
- Conditions of treePoset with promises of size <= aleph1, coded by subsets of (w1 x w1) u w1; so nice names are small.
- Code relation: extensional, unique; hat D is in each submodel (HTheta-definable), so submodels decode.
- Full: a full system has limits for ALL unbounded families, not only Small ones. Proof: for F in Y take the trace
  E = F n K; traces form a family inside a countable ordinal; then Usable.reflect for {G in Y : |G| <= |F|}.
  So a graded set meeting all rows has a countable subset doing so, which a totally proper poset cannot add.
- Stages: hits for a list of all late points give fullness at the stage, so KeepsLists (weaker than KeepsFrom) suffices.
- Row: exists_qSet_noPartition_noTree_compact.
Next: the same with codes for the partition row (preservesLines_of_totallyProper) and with wide trees (mix of three kinds).

## GradedFull4: the other three no-tree rows (2026-12-23, 05:42 UTC) — finished, LEAN
- `Wip/GradedFull4/PartitionRow.lean`: 12P without trees. Backdrop = `smallTreeSpec M`; totally proper, so lines are kept.
- `Wip/GradedFull4/UniformityRows.lean`: 11 and 11P without trees. Backdrop `wideOrSmall hb` = wide trees at the stages
  tagged by the bookkeeping (value `{tag}`), poset of codes elsewhere (value `∅` is neither task, code nor tagged), so
  both kinds occur cofinally. No new forcing was needed.
- Axioms propext, Classical.choice, Quot.sound. Imports still point to `Wip/GradedFull2`, `Wip/GradedFull3`, (via Stages) `Wip/HitSystems4/Generic`.

## CountableTightness5: `local_pibase` (2026-12-23, 06:06 UTC) — finished, LEAN
Files `Wip/CountableTightness5/{Closure,PiBase,Hull}.lean`; axioms propext, Classical.choice, Quot.sound.
- The sketch in k-lean-plan.md 6 is mathematically sound as a proof about compact spaces, but it needs coded closures, free
  sequences of points of the product and Malykhin's theorem in V. Replaced by a proof with points of L only:
  1. no countable local pi-base at t => neighbourhoods O_b (b in an unbounded D) such that each neighbourhood of t has a point of L
     outside finitely many late O_b (`exists_spread`; closure points instead of a recursion);
  2. index by index the point can be taken near t (`spread_insert`), else there is a free system at this index; in the end it is in O_b.
- Hypothesis on the factors (`TightBase`): no uncountable free system of related basic neighbourhoods of a point. It follows (`Hull`)
  if the points lie in compact regular families which are not left-separated (predicates of `Forcing/CountableTightness/Families`),
  so the family X of (B') itself serves; closures need not be coded.
- Some compactness is needed: countable compactness + HS + regular of the factors does not suffice (hereditarily separable countably
  compact dense subgroups of 2^omega1 under CH, Hajnal-Juhasz; from memory, not read).

## K: relevant spaces from compact families (CountableTightness5; stopped for the pull request)
Done, LEAN: Closure, PiBase, Hull, Separable, Codes, Escape, Trace, SpaceCode.
Clause (A) at a stage V1 of the iteration, from a counterexample X in W (compact regular, not left-separated, not pointed):
1. (missing) Reflection: the relations Inner, disjoint, contained of X (three subsets of omega1^2), and a point in each nonempty basic set, are in V1 (`exists_stage_of_subset`); so `Traced V1 W X R D T`, and Y = part V1 X is compact regular in V1, not left-separated, and not pointed by `Traced.pointed`.
2. (missing) E: list omega2 points of X in W, closed under limits along the last ultrafilter, meeting all nonempty basic sets; E = the first alpha of them, alpha of cofinality omega1 with [alpha]^omega of V1 bounded below alpha. `LimitsIn`; `BoundedIn` from b > aleph1 in W and closing off at alpha. 
3. `exists_relevantCode` gives a relevant code; the iterand (a3fd) gives `SeparatedAt`; `CodeOf.leftSeparatedIn` contradicts X.
No cardinal arithmetic (2^aleph1) is needed: `exists_unlisted` diagonalises against a list of length omega1.
Clause (B'): additionally the poset P(I) for P-ideals; nothing begun.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
