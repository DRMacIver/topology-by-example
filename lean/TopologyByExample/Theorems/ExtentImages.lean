/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountablePSpace
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.NetworkExtent

/-!
# Real images of P-spaces of countable extent

The nonempty fibres of a locally constant map form a locally finite family.
In a T₁⁄₂ space of countable extent they are therefore countable in number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X]

/-- A locally constant map on a T₁⁄₂ space of countable extent has countable range. -/
theorem THalfSpace.countable_range_of_countableExtent (h : THalfSpace X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) {f : X → Y}
    (hf : IsLocallyConstant f) : (range f).Countable := by
  let U (y : range f) := f ⁻¹' {y.val}
  have hl : LocallyFinite U := by
    intro x
    refine ⟨f ⁻¹' {f x}, (IsLocallyConstant.iff_isOpen_fiber.mp hf _).mem_nhds rfl, ?_⟩
    apply (finite_singleton (⟨f x, x, rfl⟩ : range f)).subset
    rintro y ⟨z, hz, hx⟩
    exact Subtype.ext ((show f z = y.val from hz).symm.trans hx)
  refine countable_coe_iff.mp (countable_of_locallyFinite_of_countableExtent countable_empty
    (fun x ↦ ?_) he hl (fun y ↦ y.property))
  by_cases hx : IsClosed ({x} : Set X)
  · exact ⟨x, subset_closure (mem_singleton x), Or.inl hx⟩
  obtain ⟨y, hy, hne⟩ := not_subset.mp fun hs ↦ hx (isClosed_of_closure_subset hs)
  exact ⟨y, hy, Or.inl ((h y).resolve_left fun ho ↦
    hne ((specializes_iff_mem_closure.mpr hy).mem_open ho (mem_singleton y)).symm)⟩

/-- Continuous real functions on a T₁⁄₂ P-space of countable extent have countable range. -/
theorem FunctionallyCountable.of_pSpace_countableExtent [PSpace X] (h : THalfSpace X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : FunctionallyCountable X :=
  fun _ hf ↦ h.countable_range_of_countableExtent he (PSpace.locallyConstant IsGδ.singleton hf)

end TopologyByExample
