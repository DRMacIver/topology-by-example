/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.SpaceProperties.DeletedPlankRadial
import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest

/-!
# Thin wrapper for TBE-OP-4932
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4932

/-- Resolution of TbeOp4932 via `TopologyByExample.SpaceProperties.DeletedPlankRadial`. -/
theorem disproved : ¬ FrontierMined.TransferOnePointRadial := by
  classical
  intro h
  have hrad := h DeletedTychonoffPlank
    TopologyByExample.SpaceProperties.DeletedPlankRadial.radial_deletedPlank
  let corner : OnePoint OmegaOne × OnePoint ℕ := (OnePoint.infty, OnePoint.infty)
  let eqv : OnePoint DeletedTychonoffPlank ≃ OnePoint OmegaOne × OnePoint ℕ :=
    { toFun := fun x ↦ match x with
        | OnePoint.infty => corner
        | (y : DeletedTychonoffPlank) => y.val
      invFun := fun x ↦
        if hx : x = corner then OnePoint.infty else (⟨x, hx⟩ : DeletedTychonoffPlank)
      left_inv := fun x ↦ by cases x with
        | infty => simp
        | coe y =>
          have hy : (y : OnePoint OmegaOne × OnePoint ℕ) ≠ corner := y.property
          simp [hy]
      right_inv := fun x ↦ by by_cases hx : x = corner <;> simp [hx] }
  have hcont : Continuous eqv := by
    rw [continuous_def]
    intro U hU
    by_cases hc : corner ∈ U
    · rw [OnePoint.isOpen_iff_of_mem hc]
      refine ⟨hU.isClosed_compl.preimage continuous_subtypeVal, ?_⟩
      have hcomp : IsCompact Uᶜ := hU.isClosed_compl.isCompact
      have hsub : Subtype.val '' (Subtype.val ⁻¹' Uᶜ : Set DeletedTychonoffPlank) = Uᶜ := by
        ext x; constructor
        · rintro ⟨y, hy, rfl⟩; exact hy
        · intro hx
          exact ⟨⟨x, fun hxc ↦ hx (hxc ▸ hc)⟩, hx, rfl⟩
      exact Topology.IsInducing.subtypeVal.isCompact_iff.2 (hsub ▸ hcomp)
    · rw [OnePoint.isOpen_iff_of_notMem hc]
      exact hU.preimage continuous_subtypeVal
  let e : OnePoint DeletedTychonoffPlank ≃ₜ OnePoint OmegaOne × OnePoint ℕ :=
    hcont.homeoOfEquivCompactToT2
  exact TopologyByExample.CompactHausdorff.tychonoffPlank_not_radial
    ((Homeomorph.radialSpace_iff (e.trans TychonoffPlank.onePointHomeomorph)).1 hrad)

end TopologyByExample.OpenProblems.Solutions.TbeOp4932
