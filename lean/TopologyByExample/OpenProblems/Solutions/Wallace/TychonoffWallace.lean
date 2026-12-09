/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.Main
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# The commutative Tychonoff Wallace semigroup

The original Wallace interface records Hausdorffness, countable compactness, cancellation and a
noninvertible element.  The paper's printed corollary also says that the witness is commutative
and Tychonoff.  This module makes both properties part of the public proposition.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/TychonoffWallace.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` (data) or `have` (propositional instances) in proofs;
no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess

namespace FullCharacterPackage

variable {G : Type*} [AddCommGroup G]

/-- The initial topology is Tychonoff (`T₃.₅` in mathlib), since evaluation embeds the group into
a product of circles. -/
theorem initial_t35Space (C : FullCharacterPackage G) :
    @T35Space G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t35Space

end FullCharacterPackage

namespace SeparationPackage

variable {I : Type*}

theorem initial_t35Space (C : SeparationPackage I) :
    @T35Space (I →₀ ℤ) C.initialTopology :=
  C.toFullCharacterPackage.initial_t35Space

end SeparationPackage

/-- The exact existential content of the paper's Wallace corollary.  The algebraic structure is
explicitly commutative and the separation property is explicitly Tychonoff. -/
def CommutativeTychonoffWallaceCounterexampleExists : Prop :=
  ∃ (S : Type) (topology : TopologicalSpace S) (monoid : AddCommMonoid S),
    @T35Space S topology ∧
      @IsWallaceSemigroup S topology monoid.toAddMonoid

/-- The concrete nonnegative cone, with all properties in the printed corollary visible. -/
theorem continuumPositiveCone_isCommutativeTychonoffWallace :
    ∃ topology : TopologicalSpace (positiveCone ContinuumIndex),
      @T35Space (positiveCone ContinuumIndex) topology ∧
        @IsWallaceSemigroup (positiveCone ContinuumIndex) topology _ := by
  let C : SeparationPackage ContinuumIndex := continuumFullSeparationPackage
  let ambientTopology : TopologicalSpace ContinuumFreeGroup := C.initialTopology
  let : TopologicalSpace ContinuumFreeGroup := ambientTopology
  have : IsTopologicalAddGroup ContinuumFreeGroup := C.initial_isTopologicalAddGroup
  have : T2Space ContinuumFreeGroup := C.initial_t2Space
  have : T35Space ContinuumFreeGroup := C.initial_t35Space
  have : Infinite ContinuumIndex := continuumIndex_infinite
  let coneTopology : TopologicalSpace (positiveCone ContinuumIndex) :=
    TopologicalSpace.induced
      (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup)) ambientTopology
  let : TopologicalSpace (positiveCone ContinuumIndex) := coneTopology
  let i : ContinuumIndex := Classical.choice inferInstance
  have hwallace : IsWallaceSemigroup (positiveCone ContinuumIndex) :=
    positiveCone_isWallace_of_limitProperty ContinuumIndex i
      C.positiveCone_hasWallaceLimitProperty
  exact ⟨coneTopology, inferInstance, hwallace⟩

/-- **Formal counterpart of the paper's Wallace corollary.**  There exists a commutative
Tychonoff countably compact topological semigroup with two-sided cancellation which is not a
group.  `Wallace.Audit` records the standard classical Lean foundations used by the proof. -/
theorem commutativeTychonoffWallaceCounterexampleExists :
    CommutativeTychonoffWallaceCounterexampleExists := by
  obtain ⟨topology, hT35, hwallace⟩ :=
    continuumPositiveCone_isCommutativeTychonoffWallace
  exact ⟨positiveCone ContinuumIndex, topology, inferInstance, hT35, hwallace⟩

end

end TopologyByExample.Wallace
