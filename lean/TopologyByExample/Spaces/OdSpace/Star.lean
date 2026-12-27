/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# A finite star

A simple od is the union of the coordinate axes in a finite cube. We measure the position
on each leg on a scale from zero to two. The points of radius at least one are the outer
marks used in the Ingram construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

/-- The coordinate star with `m` legs. -/
abbrev Star (m : ℕ) : Type :=
  {x : Fin m → unitInterval // ∀ i j : Fin m, x i ≠ 0 → x j ≠ 0 → i = j}

/-- The common endpoint of all the legs. -/
def origin (m : ℕ) : Star m := ⟨fun _ ↦ 0, by simp⟩

variable {m : ℕ}

@[simp] theorem origin_apply (i : Fin m) : (origin m).val i = 0 := rfl

/-- The point at radius `r` on the specified leg. The map is constant outside each end. -/
def leg (i : Fin m) (r : ℝ) : Star m :=
  ⟨fun j ↦ if j = i then projIcc (0 : ℝ) 1 zero_le_one (r / 2) else 0, by
    intro j k hj hk
    have he (l : Fin m) (h : (if l = i then projIcc (0 : ℝ) 1 zero_le_one (r / 2)
        else (0 : unitInterval)) ≠ 0) : l = i := by
      by_contra hne
      exact h (ite_eq_right hne)
    exact (he j hj).trans (he k hk).symm⟩

@[simp] theorem leg_zero (i : Fin m) : leg i 0 = origin m := by
  apply Subtype.ext
  funext j
  simp [leg, origin]

@[fun_prop]
theorem continuous_leg (i : Fin m) : Continuous (leg i) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simp only [h, ↓reduceIte]
    fun_prop
  · simp only [h, ↓reduceIte]
    exact continuous_const

theorem leg_apply (i j : Fin m) {r : ℝ} (hr : r ∈ Icc 0 2) :
    ((leg i r).val j : ℝ) = if j = i then r / 2 else 0 := by
  have h : r / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hr.1], by linarith [hr.2]⟩
  by_cases hj : j = i <;> simp [leg, hj, projIcc_of_mem _ h]

/-- The radial coordinate in the direction `i`, zero on the other legs. -/
def coord (i : Fin m) (x : Star m) : ℝ := 2 * x.val i

@[fun_prop] theorem continuous_coord (i : Fin m) : Continuous (coord i) := by
  exact continuous_const.mul (continuous_subtypeVal.comp
    ((continuous_apply i).comp continuous_subtypeVal))

theorem coord_mem (i : Fin m) (x : Star m) : coord i x ∈ Icc 0 2 := by
  unfold coord
  exact ⟨by linarith [(x.val i).property.1], by linarith [(x.val i).property.2]⟩

@[simp] theorem coord_origin (i : Fin m) : coord i (origin m) = 0 := by simp [coord]

theorem coord_leg (i : Fin m) {r : ℝ} (hr : r ∈ Icc 0 2) : coord i (leg i r) = r := by
  simp [coord, leg_apply i i hr]
  linarith

theorem coord_leg_of_ne {i j : Fin m} (hne : i ≠ j) (r : ℝ) :
    coord i (leg j r) = 0 := by simp [coord, leg, hne]

theorem injOn_leg (i : Fin m) : InjOn (leg i) (Icc 0 2) :=
  fun _ hr _ hs he ↦ (coord_leg i hr).symm.trans ((congrArg (coord i) he).trans (coord_leg i hs))

theorem eq_leg_of_ne {x : Star m} {i : Fin m} (h : coord i x ≠ 0) :
    x = leg i (coord i x) := by
  apply Subtype.ext
  funext j
  apply Subtype.ext
  rw [leg_apply i j (coord_mem _ _)]
  split_ifs with hj
  · simp [hj, coord]
  · have hz : x.val j = 0 := by
      by_contra hn
      exact hj (x.property _ _ hn (fun he ↦ h (by simp [coord, he])))
    simp [hz]

theorem exists_coord_ne {x : Star m} (h : x ≠ origin m) : ∃ i, coord i x ≠ 0 := by
  by_contra! hn
  apply h
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change (x.val i : ℝ) = 0
  have he := hn i
  unfold coord at he
  linarith

theorem exists_leg [NeZero m] (x : Star m) :
    ∃ (i : Fin m) (r : ℝ), r ∈ Icc 0 2 ∧ x = leg i r := by
  by_cases hx : x = origin m
  · exact ⟨0, 0, left_mem_Icc.mpr (by norm_num), hx.trans (leg_zero _).symm⟩
  obtain ⟨i, hi⟩ := exists_coord_ne hx
  exact ⟨i, coord i x, coord_mem _ _, eq_leg_of_ne hi⟩

instance : Nonempty (Star m) := ⟨origin m⟩

instance [NeZero m] : CompactSpace (Star m) := by
  rw [← isCompact_univ_iff]
  have he : (univ : Set (Star m)) = ⋃ i : Fin m, leg i '' Icc 0 2 := by
    refine eq_univ_of_forall (s := ⋃ i : Fin m, leg i '' Icc 0 2) ?_ |>.symm
    intro x
    obtain ⟨i, r, hr, rfl⟩ := exists_leg x
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hr⟩
  rw [he]
  exact isCompact_iUnion fun i ↦ isCompact_Icc.image (continuous_leg i)

theorem joined_origin [NeZero m] (x : Star m) : Joined (origin m) x := by
  obtain ⟨i, r, _, rfl⟩ := exists_leg x
  exact ⟨⟨⟨fun t ↦ leg i (t.val * r), by fun_prop⟩, by simp, by simp⟩⟩

instance [NeZero m] : PathConnectedSpace (Star m) where
  nonempty := inferInstance
  joined x y := (joined_origin x).symm.trans (joined_origin y)

instance [NeZero m] : Nontrivial (Star m) := by
  refine ⟨origin m, leg 0 2, fun h ↦ ?_⟩
  have he := congrArg (coord 0) h
  rw [coord_origin, coord_leg 0 (right_mem_Icc.mpr (by norm_num))] at he
  norm_num at he

end TopologyByExample.OdSpace
