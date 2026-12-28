/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalProducts
public import TopologyByExample.Theorems.SmallDiagonalPieces
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Small diagonals of uniform-height cones

The deleted cone is the product of the base and a half-open interval.
This detects the separation condition on the base. The vertex is a
closed Gδ, so adjoining it preserves the small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- Both smallness and the T₁ property of the base are necessary and sufficient. -/
theorem smallDiagonal_iff :
    SmallDiagonal (UniformCone X) ↔ SmallDiagonal X ∧ T1Space X := by
  constructor
  · intro h
    have hp := SmallDiagonal.of_injective continuous_of of_injective h
    refine ⟨SmallDiagonal.of_injective continuous_base isEmbedding_base.injective h,
      (SmallDiagonal.t1_or_countable hp).resolve_right ?_⟩
    intro hc
    exact zero_lt_one.not_ge (Cardinal.Real.Ioc_countable_iff.mp (countable_coe_iff.mp hc))
  rintro ⟨hs, ht⟩
  have hh : SmallDiagonal ConeHeight := SmallDiagonal.of_gdelta isClosed_diagonal.isGδ
  have hp := hs.prod hh (.inl ht) (.inl inferInstance)
  have he : ({apex} : Set (UniformCone X)) = height ⁻¹' {0} := by
    ext p
    cases p with
    | none => exact iff_of_true rfl rfl
    | some q => exact iff_of_false (of_ne_apex q) q.2.property.1.ne'
  have hc : IsClosed ({apex} : Set (UniformCone X)) := he ▸
    isClosed_singleton.preimage continuous_height
  have hg : IsGδ ({apex} : Set (UniformCone X)) := he ▸
    isClosed_singleton.isGδ.preimage continuous_height
  refine SmallDiagonal.of_closed_gdelta hc hg SmallDiagonal.of_countable ?_
  have hr : range (of : X × ConeHeight → UniformCone X) = {apex}ᶜ := by
    ext p
    cases p with
    | none => exact iff_of_false (fun ⟨q, hq⟩ ↦ of_ne_apex q hq) (fun h ↦ h rfl)
    | some q => exact iff_of_true (mem_range_self q) (of_ne_apex q)
  rw [← hr]
  exact (SmallDiagonal.invariant isOpenEmbedding_of.isEmbedding.toHomeomorph).mp hp

end TopologyByExample.UniformCone
