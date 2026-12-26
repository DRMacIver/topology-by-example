/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Row
import Mathlib.Topology.Order.IntermediateValue

/-!
# Fine maps on the row

Equal averages force equal summands in this particular product. A strict
comparison at one index implies the weak comparison everywhere else by the
defining order condition of the row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- The average of the first `n+1` reading maps. -/
def avg (n : ℕ) : C(Row, I) where
  toFun x := ⟨(∑ i ∈ Finset.range (n + 1), (read n (x.val i)).val) / ((n : ℝ) + 1), by
    constructor
    · exact div_nonneg (Finset.sum_nonneg fun _ _ ↦ (read _ _).property.1) (by positivity)
    · apply (div_le_one (by positivity : 0 < (n : ℝ) + 1)).mpr
      calc
        _ ≤ ∑ _i ∈ Finset.range (n + 1), (1 : ℝ) :=
          Finset.sum_le_sum fun _ _ ↦ (read _ _).property.2
        _ = _ := by simp⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.div_const
    exact continuous_finsetSum _ fun i _ ↦ continuous_subtypeVal.comp
      ((read n).continuous.comp ((continuous_apply i).comp continuous_subtypeVal))

@[simp] theorem avg_left (n : ℕ) : avg n left = 0 := by
  apply Subtype.ext
  simp [avg, left]

theorem avg_eq_one {x : Row} {n : ℕ} (h : ∀ i ≤ n, x.val i = one) : avg n x = 1 := by
  apply Subtype.ext
  change (∑ i ∈ Finset.range (n + 1), (read n (x.val i)).val) / ((n : ℝ) + 1) = 1
  apply (div_eq_one_iff_eq (by positivity)).mpr
  calc
    _ = ∑ _i ∈ Finset.range (n + 1), (1 : ℝ) := by
      refine Finset.sum_congr rfl (fun i hi ↦ ?_)
      rw [h i (Nat.le_of_lt_succ (Finset.mem_range.mp hi)), read_one]
      rfl
    _ = _ := by simp

@[simp] theorem avg_right (n : ℕ) : avg n right = 1 := avg_eq_one fun _ _ ↦ rfl

theorem avg_surjective (n : ℕ) : Surjective (avg n) := by
  have hl : left ∈ ⋃ i, range (slot i) := mem_iUnion.mpr ⟨0, zero, slot_zero⟩
  have hr : slot n one ∈ ⋃ i, range (slot i) := mem_iUnion.mpr ⟨n, one, rfl⟩
  have h : avg n (slot n one) = 1 := by
    apply avg_eq_one
    intro i hi
    simp only [slot]
    split_ifs <;> first | rfl | omega
  have hI := connected_slots.isPreconnected.intermediate_value hl hr
    (avg n).continuous.continuousOn
  rw [avg_left, h] at hI
  intro t
  obtain ⟨x, _, hx⟩ := hI (show t ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)
  exact ⟨x, hx⟩

theorem avg_lt {n i : ℕ} (hi : i ≤ n) {x y : Row}
    (h : read n (x.val i) < read n (y.val i)) : avg n x < avg n y := by
  have hx : x.val i ≠ one := by
    intro he
    rw [he, read_one] at h
    exact h.not_ge le_top
  have hy : y.val i ≠ zero := by
    intro he
    rw [he, read_zero] at h
    exact h.not_ge bot_le
  apply Subtype.mk_lt_mk.mpr
  apply div_lt_div_of_pos_right _ (by positivity)
  refine Finset.sum_lt_sum (fun j _ ↦ ?_) ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi), h⟩
  rcases lt_trichotomy j i with hj | rfl | hj
  · rw [(y.property j i hj).resolve_right hy, read_one]
    exact (read _ _).property.2
  · exact h.le
  · rw [(x.property i j hj).resolve_left hx, read_zero]
    exact (read _ _).property.1

theorem avg_read {n i : ℕ} (hi : i ≤ n) {x y : Row} (h : avg n x = avg n y) :
    read n (x.val i) = read n (y.val i) :=
  le_antisymm (le_of_not_gt (fun he ↦ (avg_lt hi he).ne h.symm))
    (le_of_not_gt (fun he ↦ (avg_lt hi he).ne h))

theorem avg_fine : letI := rowMetric
    Fine avg := by
  let := rowMetric
  let := blockMetric
  intro ε hε
  let p (i : ℕ) : C(Row, Block) :=
    ⟨fun x ↦ x.val i, (continuous_apply i).comp continuous_subtypeVal⟩
  obtain ⟨m, hm⟩ := finite_control p (fun _ _ h ↦ Subtype.ext (funext h)) hε
  obtain ⟨N, hN⟩ := read_fine (error m) (error_pos m)
  refine ⟨max m N, fun n hn x y he ↦ hm x y fun k hk ↦ ?_⟩
  exact (hN n ((le_max_right _ _).trans hn) _ _
    (avg_read (hk.trans ((le_max_left _ _).trans hn)) he)).le

end TopologyByExample.Krzempek
