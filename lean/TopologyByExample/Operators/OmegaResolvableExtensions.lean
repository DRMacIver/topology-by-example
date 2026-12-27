/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvableExamples
public import TopologyByExample.Operators.DenseSetExtensions
public import TopologyByExample.Operators.DenseSetOnePoint
public import TopologyByExample.Operators.NowhereDenseRefinementProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable resolvability in extensions by one point

Open extensions and one-point compactifications contain the initial
space as an open dense subspace unless the added point is isolated.
The nowhere dense refinement preserves the entire family of dense sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace OmegaResolvableSpace

/-- A product with an infinite indiscrete factor is ω-resolvable. -/
theorem prod_indiscrete {I : Type*} [TopologicalSpace I] [IndiscreteTopology I] [Infinite I] :
    OmegaResolvableSpace (X × I) :=
  of_isOpenMap isOpenMap_snd (of_indiscrete (not_finite_iff_infinite.mpr inferInstance))

/-- One-point compactifications preserve ω-resolvability precisely when
the added point is not isolated. -/
theorem onePoint_iff :
    OmegaResolvableSpace (OnePoint X) ↔ OmegaResolvableSpace X ∧ ¬ CompactSpace X := by
  refine ⟨fun h ↦ ⟨h.of_isOpenMap isOpenMap_coe,
    (ResolvableSpace.onePoint_iff.mp h.resolvable).2⟩, ?_⟩
  rintro ⟨h, hn⟩
  have := not_compactSpace_iff.mp hn
  exact h.map continuous_coe coe_injective denseRange_coe

end OmegaResolvableSpace

namespace OpenExtension

/-- Open extension of a nonempty space preserves and reflects ω-resolvability. -/
theorem omegaResolvable_iff [Nonempty X] :
    OmegaResolvableSpace (OpenExtension X) ↔ OmegaResolvableSpace X :=
  ⟨OmegaResolvableSpace.of_isOpenMap isOpenMap_some,
    OmegaResolvableSpace.map continuous_some some_injective denseRange_some⟩

end OpenExtension

namespace NowhereDenseRefinement

/-- The nowhere dense refinement has the same disjoint dense families. -/
theorem omegaResolvable_iff :
    OmegaResolvableSpace (NowhereDenseRefinement X) ↔ OmegaResolvableSpace X := by
  constructor
  · rintro ⟨A, ha, hd⟩
    exact ⟨fun n ↦ forget.symm ⁻¹' A n, fun n ↦ dense_iff.mp (ha n),
      fun _ _ h ↦ (hd h).preimage forget.symm⟩
  rintro ⟨A, ha, hd⟩
  exact ⟨fun n ↦ forget ⁻¹' A n, fun n ↦ dense_iff.mpr (ha n),
    fun _ _ h ↦ (hd h).preimage forget⟩

end NowhereDenseRefinement

end TopologyByExample
