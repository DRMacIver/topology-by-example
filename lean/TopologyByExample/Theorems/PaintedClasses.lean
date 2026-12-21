/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PaintedCopies
public import TopologyByExample.Theorems.ClassSize
public import TopologyByExample.Theorems.SeparationVariants
import all TopologyByExample.Theorems.PaintedCopies

/-!
# Regular open sets and the sizes of classes of copies

The projection forgetting the copy index is open and continuous. Regular
open neighbourhoods therefore lift. For a T₀ base the multiplicities
can be recovered as the sizes of inseparability classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PaintedCopies

variable {Y : Type} [TopologicalSpace Y] {d : Y → ℕ}

theorem open_project : IsOpenMap (project (d := d)) := by
  intro U hu
  obtain ⟨V, hv, rfl⟩ := inducing.isOpen_iff.mp hu
  rwa [image_preimage_eq _ surjective]

/-- The projections of indistinguishable copies pull back a regular open basis. -/
theorem semiregular [SemiregularSpace Y] : SemiregularSpace (Space d) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
    fun x U hx hu ↦ ?_
  obtain ⟨V, hv, rfl⟩ := inducing.isOpen_iff.mp hu
  obtain ⟨W, hw, hxw, hwv⟩ :=
    (semiregularSpace_iff_isRegularOpen.mp
      (inferInstance : SemiregularSpace Y)).exists_subset_of_mem_open
      (show project x ∈ V from hx) hv
  exact ⟨project ⁻¹' W, IsRegularOpen.preimage inducing.continuous open_project hw, hxw,
    preimage_mono hwv⟩

variable [T0Space Y]

theorem class_card (x : Space d) :
    Nat.card ↥{z : Space d | Inseparable z x} = d (project x) + 1 := by
  have he : {z : Space d | Inseparable z x} = {z | project z = project x} :=
    Set.ext fun _ ↦ same_fibre.symm
  rw [he]
  exact (Nat.card_congr (fibre (d := d) (project x)).symm).trans (Nat.card_fin _)

theorem distinct (hd : Function.Injective d) : ClassSize.Distinct (Space d) := by
  rintro x y ⟨e⟩
  have h := Nat.card_congr e
  rw [class_card, class_card] at h
  exact same_fibre.mp (hd (Nat.add_right_cancel h))

theorem singleton_iff (x : Space d) :
    (∀ z, Inseparable z x → z = x) ↔ d (project x) = 0 := by
  have he : d (project x) = 0 ↔ Nat.card ↥{z : Space d | Inseparable z x} = 1 := by
    rw [class_card, Nat.succ_inj]
  rw [he, Nat.card_eq_one_iff_exists]
  refine ⟨fun h ↦ ⟨⟨x, .rfl⟩, fun y ↦ Subtype.ext (h _ y.property)⟩, ?_⟩
  rintro ⟨y, hy⟩ z hz
  exact congrArg Subtype.val ((hy ⟨z, hz⟩).trans (hy ⟨x, .rfl⟩).symm)

end TopologyByExample.PaintedCopies
