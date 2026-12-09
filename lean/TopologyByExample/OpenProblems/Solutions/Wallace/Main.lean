/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.FullTopologyMain

/-!
# The concrete Wallace counterexample

This file closes the construction.  All numerical parameters, subsequences, filters,
ultrafilters, finite character approximations, countable fusions, transfinite extensions, and
the final topology have been constructed in the imported modules.  The theorem below has no
mathematical hypothesis.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/Main.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs; no
statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- A closed, witness-level form of the main construction.

There is a Hausdorff group topology on the canonical free Abelian group of rank continuum for
which the nonnegative cone, with its induced topology, is countably compact and is a Wallace
semigroup.  The explicit `CountablyCompactSpace` conjunct records the principal topological
conclusion separately, although it is also contained in `IsWallaceSemigroup`. -/
theorem continuumFreeGroup_positiveCone_isWallace :
    ∃ topology : TopologicalSpace ContinuumFreeGroup,
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) ∧
      @IsWallaceSemigroup (positiveCone ContinuumIndex)
        (TopologicalSpace.induced
          (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) topology) _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let topology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := topology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  refine ⟨topology, C.initial_isTopologicalAddGroup, C.initial_t2Space, ?_, hwallace⟩
  exact hwallace.2.2.2.1

/-- There exists a Hausdorff countably compact cancellative topological additive monoid which is
not a group.  The stronger public theorem in `TychonoffWallace.lean` also exposes commutativity
and Tychonoffness in its proposition. -/
theorem wallaceCounterexampleExists : WallaceCounterexampleExists :=
  by
    have : Infinite ContinuumIndex := continuumIndex_infinite
    exact continuumFullSeparationPackage.wallaceCounterexampleExists

end TopologyByExample.Wallace
