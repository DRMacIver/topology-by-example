/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FineTarget
public import TopologyByExample.OpenProblems.Resolved.SharpCompactOpen

/-!
# Graphs of additive functions

We specialise the diagonal construction to the zero quadratic function. The resulting spaces are
uniquely homogeneous, and their homeomorphism groups are topological groups in the compact-open
topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace unitInterval Cardinal

namespace TopologyByExample.SharpGraphs

variable (F : Type) [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  (D : Type) [TopologicalSpace D] [DiscreteTopology D] [Countable D]
  (U : Type) [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U]
  [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U]

instance (E : Type) [TopologicalSpace E] [AddCommGroup E] [Module F E] [PathConnectedSpace E] :
    PathConnectedSpace (⊤ : Submodule F E) :=
  (Homeomorph.Set.univ E).symm.surjective.pathConnectedSpace (Homeomorph.Set.univ E).symm.continuous

/-- The zero quadratic function on all families. -/
noncomputable abbrev zeroForm : Quadratic F (⊤ : Submodule F (Grid F D)) U := Quadratic.zero

/-- The outcome of the diagonal construction for the zero quadratic function. -/
abbrev ZeroSkeleton : Type :=
  Skeleton (⊤ : Submodule F (Grid F D)) Unit () U (zeroForm F D U).Q
    (A := fun _ ↦ Empty) (fun _ ↦ Empty.elim) Empty.elim

omit [CompleteSpace F] [IsTopologicalAddGroup U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
omit [TrivialNorm F] [DiscreteTopology D] in
theorem nonempty_zeroSkeleton (hU : #U ≤ 𝔠) : Nonempty (ZeroSkeleton F D U) :=
  nonempty_skeleton mk_grid_le hU _ _ (fun _ ↦ linearIndependent_empty_type) _

variable {F D U}

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [DiscreteTopology D] [Countable D]
  [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
theorem compatible_zero (refl : Unit → Prop) : Compatible (zeroForm F D U) refl () :=
  fun _ ↦ ⟨fun _ ↦ rfl, fun _ _ ↦ rfl⟩

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [DiscreteTopology D] [Countable D]
  [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
theorem anchored_true (S : ZeroSkeleton F D U) : Anchored S fun _ ↦ True :=
  fun _ ↦ .inl trivial

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [DiscreteTopology D] [Countable D]
  [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
theorem anchored_false (S : ZeroSkeleton F D U) (h : ∀ t : F, t ≠ 0 → t = 1) :
    Anchored S fun _ ↦ False :=
  fun _ ↦ .inr (.inl h)

omit [Countable F] [CompleteSpace F] [Countable D] in
theorem not_separable_top [Infinite D] : ¬ SeparableSpace (⊤ : Submodule F (Grid F D)) := by
  intro h
  refine not_separableSpace_grid (F := F) (D := D) ?_
  exact (Homeomorph.Set.univ (Grid F D)).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ (Grid F D)).continuous

instance [Finite D] : SeparableSpace (⊤ : Submodule F (Grid F D)) :=
  (Homeomorph.Set.univ (Grid F D)).symm.surjective.denseRange.separableSpace
    (Homeomorph.Set.univ (Grid F D)).symm.continuous

instance {M' : Type} [TopologicalSpace M'] [AddCommGroup M'] [Module F M']
    [IsCompletelyMetrizableSpace M'] (M : Submodule F M') : MetrizableSpace M := by
  let := upgradeIsCompletelyMetrizable M'
  infer_instance

omit [TrivialNorm F] [CompleteSpace F] in
/-- A graph in a separable metrizable ambient space is separable. -/
theorem separable_graph {M' : Type} [TopologicalSpace M'] [AddCommGroup M'] [Module F M']
    [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [SeparableSpace M] {K V : Type}
    [Countable K] [TopologicalSpace V] [MetrizableSpace V] [SeparableSpace V]
    (s : Set (Ambient F M K V)) : SeparableSpace s := by
  let := metrizableSpaceMetric M
  let := metrizableSpaceMetric V
  have := UniformSpace.secondCountable_of_separable M
  have := UniformSpace.secondCountable_of_separable V
  infer_instance

end TopologyByExample.SharpGraphs
