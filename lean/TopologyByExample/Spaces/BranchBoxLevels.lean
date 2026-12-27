/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxTightness
public import TopologyByExample.Theorems.GridProperties

/-!
# A clopen discrete subspace and the size of the power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open Cardinal TopologyByExample.Cardinals

variable (A : Set Branch)

/-- Letters with arbitrary data, all at level zero. -/
def base (t : Branch) : Space A := UniformFun.ofFun fun n ↦ ⟨0, 0, t n⟩

theorem base_injective : Injective (base A) :=
  fun _ _ h ↦ funext fun n ↦ congrArg (fun x : Space A ↦ (x.coord n).datum) h

/-- Level zero is clopen even when imposed at every position. -/
def floorSet := {x : Space A | ∀ n, (x.coord n).level = 0}

theorem floor_clopen : IsClopen (floorSet A) := by
  have he : floorSet A = {x | Space.agree 0 ∅ (base A 0) x} := by
    ext x
    exact ⟨fun h n ↦ ⟨(h n).symm, fun hn ↦ (Nat.not_lt_zero _ hn).elim,
      fun _ ha ↦ ha.elim⟩, fun h n ↦ (h n).1.symm⟩
  rw [he]
  exact Space.clopen _ _ finite_empty

theorem isolated {x : Space A} (h : x ∈ floorSet A) : IsOpen ({x} : Set (Space A)) := by
  have he : ({x} : Set (Space A)) = {y | Space.agree 1 ∅ x y} := by
    ext y
    refine ⟨fun hy ↦ (mem_singleton_iff.mp hy).symm ▸ Space.agree.refl _ _ _, fun hy ↦ ?_⟩
    exact (UniformFun.toFun.injective (funext fun n ↦
      Space.freeze hy n (by rw [h n]; exact Nat.zero_lt_one))).symm
  rw [he]
  exact (Space.clopen _ _ finite_empty).isOpen

theorem has_isolated : HasIsolatedPoint (Space A) :=
  ⟨base A 0, isolated A (fun _ ↦ rfl)⟩

theorem branches : #Branch = 𝔠 := by
  unfold Branch
  rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

theorem floor_large : 𝔠 ≤ #(floorSet A) := by
  rw [← branches]
  exact mk_le_of_injective (f := fun t ↦ (⟨base A t, fun _ ↦ rfl⟩ : floorSet A))
    (fun _ _ h ↦ base_injective A (congrArg Subtype.val h))

theorem extent : ∃ s : Set (Space A), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨floorSet A, (floor_clopen A).isClosed, ?_, floor_large A⟩
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨{y}, isolated A hy, inter_eq_left.mpr (singleton_subset_iff.mpr hy)⟩

theorem cardinal : #(Space A) = 𝔠 := by
  refine le_antisymm ?_ ((floor_large A).trans (mk_set_le _))
  rw [mk_congr (UniformFun.toFun : Space A ≃ (ℕ → Letter A)), mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right mk_le_aleph0).trans_eq aleph0_power_aleph0

theorem weight_bound : WeightAtMostContinuum (Space A) := by
  have h : #A ≤ 𝔠 := (mk_set_le A).trans_eq branches
  exact ⟨(weight_le_iff aleph0_le_continuum).mp
    ((weight_le_max_card_character _).trans (max_le
      ((card_le_iff aleph0_le_continuum).mpr (cardinal A).le)
      ((upper A).trans (max_le aleph0_le_continuum h))))⟩

end TopologyByExample.BranchBox
