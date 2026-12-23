# Lean plan: trivial automorphisms in cells 12 and 12P with the splitting-tree poset SP

Mathematics: axioms-13.md, read in axioms-check-24.md. Files: `lean/TopologyByExample/Wip/SplittingTrees12/`.

## 1. The weaker hypothesis on the second iterand

`Separable` (Forcing/TrivialGluing/Separable.lean) gives countably many candidates that are right for *all* generic
filters. SP has no such property. It is replaced by

* `Catches Q x`, `Catching W Q` (Catching.lean): `x` names a real, and for each name `e` of a sequence of reals and
  each condition `p` there is a sequence `h` in `W` of one-to-one partial functions such that each `X` in `W` that is
  not almost contained in some `h k` has *some* generic filter containing `p` (depending on `X`) for which rows of `e`
  do not copy `x` both along `X` and along its inverse. `Separable.catching`: the old hypothesis implies the new one.
* `Untied Q x F`: densely many conditions `p` have a number `n` such that for different `l, l' >= n` some generic
  filter containing `p` has exactly one of `l, l'` in `x` (axioms-13, 1.1). The order cannot be prescribed: a tree may
  force that `l` in `x` implies `l'` in `x`.
* `Meeting V Q`: countably many sets dense in `Q` inside a countable elementary submodel, forming a sequence in `V`
  but not in the submodel, are predense below some condition (axioms-13, 1.4). `FinitelyDecisive.meeting`.
* `Untied.catching`: `Untied` and `Meeting` give `Catching`. One tree serves both directions; the cases (A) and (B)
  of axioms-13 section 3 are not separated.

## 2. The step at a reaching stage

* Tail.lean, `exists_candidates_of_catches`: `exists_candidates_of_tail` with `Catches`. Order of choices: submodel
  `N`; master condition for the stage `xi + 1`; its value `f0` in the iterand; one name for all reals of `N[J]`
  (`exists_nameRel`); candidates for this name and `f0`; only then `X` and a generic filter containing `f0`.
* Names.lean, `exists_candidates_of_name_of_catching`: the version for names of lifted automorphisms.
* Cover.lean: `exists_cover`, `automorphismsInducedIn_of_stages`, `automorphismsInducedIn_silverMix` with `Catching`.
  Their old proofs use `Separable` only through `exists_candidates_of_name`.
* On integration, change the hypotheses in the library files in place and delete these copies: `Separable.catching`
  keeps all present uses valid.

## 3. SP as an iterand

1. Splitting.lean (pure combinatorics of `Set (List Bool)`): `IsSplitting`, `Family` (closed under cones and under
   replacing the part above a node), `Family.exists_step` (axioms-13, 1.3, with the disjoint gaps),
   `IsSplitting.of_fusion` (1.2, limits), `IsSplitting.exists_ne` (1.1). The bounds `K_T(s)` are not named: the step
   keeps every bound that is valid for a node.
2. Poset.lean, next: SP as a `BoundedPoset`. A condition is the subset of `omega` that codes the *complement* of the
   tree (`Coded (List Bool)` is needed), so the empty set is the largest condition and the order is reverse inclusion.
   Then `BoundedPoset.spec` gives the iteration and `BoundedPoset.isPicIn_poset` the isomorphism condition.
   The parameters of the formula are the coded relations "initial part" and "one step longer".
3. The conditions in a countable elementary submodel `N` form a `Family`. The coded relation "initial part" need not be
   assumed in `N`: `w` is an initial part of `t` if and only if every condition that contains (removes) `w` contains
   `t`, which is bounded in the parameter `Q.P`.
4. `FinitelyMeeting`: `FinitelyDecisive` with "finite" in place of `2 ^ n` (the bound fails for SP). Fusion inside the
   model by `partial_sequence`, with a finite subset of `N` as second coordinate. It gives `Meeting` and the
   existing `Reflecting` (PartitionForcing/Different/Reflect.lean), hence bounding. From `Meeting`: proper,
   `RowPreserving` (so `KeepsEscape`), Souslin trees preserved; the present proofs for `FinitelyDecisive` use only the
   predense sets.
5. `Untied` for the generic branch, from `IsSplitting.exists_ne`; so `Catching`. The branch is not in the model before.

## 4. Rows

* Cell 12 power, T and S: `silverMix` with SP in the reaching set, the promise poset at the other even stages, and at
  the odd stages the promise poset again (T) or the poset destroying Souslin trees (S). Invariants: `d = aleph1` by
  bounding, `non(M) = aleph1` by `RowPreserving`, `c = aleph2` by the pic, and the promise poset destroys the partitions.
  Pattern: Wip/TrivialInPowerRows2/Iterand.lean, Forcing/PartitionPromise.
* Cell 12 plain: `exists_collapse_automorphismsInduced`.
* Cell 12P power and plain: `Fusing` for SP (axioms-13, 1.5) and `preservesLines_of_fusing`, no promise poset.
* The Q rows of both cells are not in this parcel.

## 5. State (23 December 2026)

Built with `--wfail`, no `sorry`: Catching.lean, Tail.lean, Names.lean, Cover.lean (sections 1 and 2 complete) and
Splitting.lean (3.1). Not written: 3.2 to 3.5, section 4.

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
