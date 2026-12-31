/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFan
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.CompactOpen

/-!
# Contractible neighbourhoods in a Cantor cube suspension

After deleting either pole, moving along each arm towards the remaining
pole contracts the entire subspace. The quotient description of the
suspension gives continuity including at the pole.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CantorFan

variable {J : Type}

/-- Read the height from the pole indexed by `b`. -/
def turn (b : Bool) (t : I) : I := if b then σ t else t

private theorem turn_continuous (b : Bool) : Continuous (turn b) := by
  cases b
  · exact continuous_id
  · exact unitInterval.continuous_symm

private theorem turn_turn (b : Bool) (t : I) : turn b (turn b t) = t := by
  cases b
  · rfl
  · exact unitInterval.symm_symm t

private theorem collapsed_turn (b : Bool) (t : I) :
    width true t = 0 ↔ turn b t = 0 ∨ turn b t = 1 := by
  cases b <;> simp only [width_zero, true_and, turn, Bool.false_eq_true,
    ite_false, ite_true, unitInterval.symm_eq_zero, unitInterval.symm_eq_one, or_comm]

/-- Delete the upper pole if `b` is false, and the lower pole if `b` is true. -/
def cap (J : Type) (b : Bool) : Set (Space J true) :=
  {x | turn b (height J true x) < 1}

private theorem cap_open (b : Bool) : IsOpen (cap J b) :=
  isOpen_lt ((turn_continuous b).comp (continuous_height J true)) continuous_const

private theorem arm_exists (x : Space J true) :
    ∃ a, join J true (a, height J true x) = x := by
  obtain ⟨⟨a, t⟩, rfl⟩ := surjective J true x
  exact ⟨a, rfl⟩

private def shrink (b : Bool) (s : I) (x : cap J b) : cap J b :=
  ⟨join J true ((arm_exists x.val).choose, turn b (σ s * turn b (height J true x.val))), by
    change turn b (height J true (join J true _)) < 1
    rw [height_join, turn_turn]
    exact lt_of_le_of_lt unitInterval.mul_le_right x.property⟩

private theorem shrink_arm (b : Bool) (s : I) (a : J → Bool) (t : I)
    (h : join J true (a, t) ∈ cap J b) :
    (shrink b s ⟨join J true (a, t), h⟩).val =
      join J true (a, turn b (σ s * turn b t)) := by
  unfold shrink
  by_cases hw : width true t = 0
  · apply collapse
    have ht := ((collapsed_turn b t).mp hw).resolve_right
      (ne_of_lt (show turn b t < 1 from h))
    exact (collapsed_turn b _).mpr (.inl (by rw [turn_turn, height_join, ht, mul_zero]))
  · have he := slice_injective J true hw (arm_exists (join J true (a, t))).choose_spec
    exact congrArg (fun x ↦ join J true (x, turn b (σ s * turn b t))) he

private theorem shrink_continuous (b : Bool) :
    Continuous fun z : I × cap J b ↦ shrink b z.1 z.2 := by
  refine IsInducing.subtypeVal.continuous_iff.mpr ?_
  apply ((quotient J true).restrictPreimage_isOpen (cap_open b)).continuous_lift_prod_right
  let D := ↥(join J true ⁻¹' cap J b)
  have hc : Continuous fun z : I × D ↦
      join J true (z.2.val.1, turn b (σ z.1 * turn b z.2.val.2)) := by
    have hp : Continuous fun z : I × D ↦ z.2.val := continuous_subtypeVal.comp continuous_snd
    exact (continuous_join J true).comp
      (hp.fst.prodMk ((turn_continuous b).comp
        ((unitInterval.continuous_symm.comp continuous_fst).mul ((turn_continuous b).comp hp.snd))))
  exact hc.congr fun z ↦ (shrink_arm b z.1 z.2.val.1 z.2.val.2 z.2.property).symm

/-- Either open cap contracts to the pole it contains. -/
theorem cap_contractible (J : Type) (b : Bool) : ContractibleSpace (cap J b) := by
  let pole : cap J b := ⟨axis J true (turn b 0), by
    change turn b (turn b 0) < 1
    rw [turn_turn]
    exact zero_lt_one⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨pole, ⟨{
    toFun z := shrink b z.1 z.2
    continuous_toFun := shrink_continuous b
    map_zero_left := fun x ↦ ?_
    map_one_left := fun x ↦ ?_ }⟩⟩
  · apply Subtype.ext
    simp only [shrink, unitInterval.symm_zero, one_mul, turn_turn, ContinuousMap.id_apply]
    exact (arm_exists x.val).choose_spec
  · apply Subtype.ext
    simp only [shrink, unitInterval.symm_one, zero_mul, ContinuousMap.const_apply]
    exact collapse J true _ _ ((collapsed_turn b _).mpr (.inl (turn_turn b 0)))

/-- The two contractible open caps cover a Cantor cube suspension. -/
theorem suspension_weaklyLocallyContractible (J : Type) :
    LocalHomotopy.WeakLocalContractible (Space J true) := by
  intro x
  by_cases h : height J true x < 1
  · exact ⟨_, (cap_open false).mem_nhds h, cap_contractible J false⟩
  have ht : height J true x = 1 := le_antisymm (height J true x).property.2 (le_of_not_gt h)
  refine ⟨_, (cap_open true).mem_nhds ?_, cap_contractible J true⟩
  change σ (height J true x) < 1
  rw [ht, unitInterval.symm_one]
  exact zero_lt_one

end TopologyByExample.CantorFan
