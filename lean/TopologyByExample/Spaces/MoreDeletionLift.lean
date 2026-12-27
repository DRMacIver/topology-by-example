/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionContinuous
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Lifting homeomorphisms through countable deletions

The inverse image of a countable set along an injection is countable.
For regular spaces with large open sets, preservation of maps into
regular spaces gives the converse for homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

theorem continuous_injective {Y : Type} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) :
    Continuous (fun x : CountableDeletion X ↦ mk (f (out x))) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpenIff.mpr
  intro x hx
  obtain ⟨V, hv, hm, C, hc, hs⟩ := isOpenIff.mp hu _ hx
  exact ⟨f ⁻¹' V, hv.preimage hf, hm, f ⁻¹' C, hc.preimage hi,
    fun y hy he ↦ hs (mk (f (out y))) hy he⟩

/-- Every original autohomeomorphism lifts to the countable-deletion
refinement. -/
def liftAut (e : X ≃ₜ X) : CountableDeletion X ≃ₜ CountableDeletion X where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_injective (X := X) (Y := X) e.continuous e.injective
  continuous_invFun := continuous_injective (X := X) (Y := X) e.symm.continuous e.symm.injective

theorem lift_injective : Injective (liftAut (X := X)) := by
  intro e f h
  ext x
  exact congrArg (fun g : CountableDeletion X ≃ₜ CountableDeletion X ↦ out (g (mk x))) h

variable (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)

/-- If original opens are large and the original is regular, the refinement
has no additional homeomorphisms. -/
theorem lift_surjective [RegularSpace X]
    (h : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable) :
    Surjective (liftAut (X := X)) := by
  intro e
  exact ⟨⟨e.toEquiv, (continuous_iff h).mp (continuousOut.comp e.continuous),
    (continuous_iff h).mp (continuousOut.comp e.symm.continuous)⟩, rfl⟩

include ho in
/-- The fixed point property transfers in the same situation. -/
theorem fixed_point [RegularSpace X] (h : FixedPointProperty X) :
    FixedPointProperty (CountableDeletion X) := by
  constructor
  intro f hf
  obtain ⟨x, hx⟩ := h.out _ ((continuous_iff ho).mp (continuousOut.comp hf))
  exact ⟨mk x, hx⟩

include ho in
theorem not_homogeneous [RegularSpace X] (h : ¬ HomogeneousSpace X) :
    ¬ HomogeneousSpace (CountableDeletion X) := by
  intro hh
  refine h ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := hh.out (mk x) (mk y)
  obtain ⟨g, rfl⟩ := lift_surjective ho e
  exact ⟨g, he⟩

end TopologyByExample.CountableDeletion
