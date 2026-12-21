/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Homeomorphisms preserving all open simplices of an order complex

A positive diagonal map followed by normalization acts transitively on each
open simplex. In particular we can move points to a finite set while
preserving the images of all the edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

variable {α : Type} [PartialOrder α] [Fintype α]

/-- Each open simplex is invariant. -/
def PreservesSupport (g : Realization α ≃ₜ Realization α) : Prop :=
  ∀ w : Realization α, ∀ a : α, 0 < (g w).weight a ↔ 0 < w.weight a

private def total (d : α → ℝ) (w : Realization α) := ∑ a, d a * w.weight a

private theorem total_pos {d : α → ℝ} (hd : ∀ a, 0 < d a) (w : Realization α) :
    0 < total d w := by
  obtain ⟨a, ha⟩ := w.exists_pos_weight
  exact Finset.sum_pos' (fun b _ ↦ mul_nonneg (hd b).le (w.weight_nonneg b))
    ⟨a, Finset.mem_univ _, mul_pos (hd a) ha⟩

private def diagonal (d : α → ℝ) (hd : ∀ a, 0 < d a) (w : Realization α) :
    Realization α := by
  have pos (a : α) : 0 < d a * w.weight a / total d w ↔ 0 < w.weight a := by
    rw [div_pos_iff_of_pos_right (total_pos hd w), mul_pos_iff_of_pos_left (hd a)]
  exact ⟨fun a ↦ d a * w.weight a / total d w,
    fun a ↦ div_nonneg (mul_nonneg (hd a).le (w.weight_nonneg a)) (total_pos hd w).le,
    by rw [← Finset.sum_div]; exact div_self (total_pos hd w).ne',
    fun _ _ ha hb ↦ w.weight_comparable ((pos _).mp ha) ((pos _).mp hb)⟩

private theorem continuous_diagonal (d : α → ℝ) (hd : ∀ a, 0 < d a) :
    Continuous (diagonal d hd) := by
  have h : Continuous (total d) :=
    continuous_finsetSum _ fun a _ ↦ continuous_const.mul (continuous_weight a)
  exact Continuous.subtype_mk (continuous_pi fun a ↦
    (continuous_const.mul (continuous_weight a)).div h fun w ↦ (total_pos hd w).ne') _

private theorem cancel_diagonal {d e : α → ℝ} (hd : ∀ a, 0 < d a) (he : ∀ a, 0 < e a)
    (h : ∀ a, e a * d a = 1) (w : Realization α) : diagonal e he (diagonal d hd w) = w := by
  have hm (a : α) : e a * (diagonal d hd w).weight a = w.weight a / total d w := by
    change e a * (d a * w.weight a / total d w) = _
    rw [← mul_div_assoc, ← mul_assoc, h, one_mul]
  have ht : total e (diagonal d hd w) = 1 / total d w := by
    rw [total]
    simp_rw [hm]
    rw [← Finset.sum_div, sum_weight]
  apply Subtype.ext
  funext a
  change e a * (diagonal d hd w).weight a / total e (diagonal d hd w) = w.weight a
  rw [hm, ht, div_div_div_cancel_right₀ (total_pos hd w).ne', div_one]

/-- Two points of the same open simplex can be interchanged in the orbit
relation even when all other simplices must be preserved setwise. -/
theorem move_same_support (v w : Realization α)
    (h : ∀ a, 0 < v.weight a ↔ 0 < w.weight a) :
    ∃ g, PreservesSupport g ∧ g v = w := by
  let d (a : α) := if 0 < v.weight a then w.weight a / v.weight a else 1
  have hd (a : α) : 0 < d a := by
    unfold d
    split
    · exact div_pos ((h _).mp ‹_›) ‹_›
    · exact one_pos
  have he (a : α) : 0 < (d a)⁻¹ := inv_pos.mpr (hd a)
  let g : Realization α ≃ₜ Realization α :=
    { toFun := diagonal d hd
      invFun := diagonal (fun a ↦ (d a)⁻¹) he
      left_inv := cancel_diagonal hd he fun a ↦ inv_mul_cancel₀ (hd a).ne'
      right_inv := cancel_diagonal he hd fun a ↦ mul_inv_cancel₀ (hd a).ne'
      continuous_toFun := continuous_diagonal _ hd
      continuous_invFun := continuous_diagonal _ he }
  refine ⟨g, fun u a ↦ ?_, ?_⟩
  · change 0 < d a * u.weight a / total d u ↔ _
    rw [div_pos_iff_of_pos_right (total_pos hd u), mul_pos_iff_of_pos_left (hd a)]
  have hm (a : α) : d a * v.weight a = w.weight a := by
    by_cases ha : 0 < v.weight a
    · rw [show d a = _ from ite_eq_left ha, div_mul_cancel₀ _ ha.ne']
    · rw [le_antisymm (le_of_not_gt ha) (v.weight_nonneg a), mul_zero]
      exact le_antisymm (w.weight_nonneg a) (le_of_not_gt (mt (h a).mpr ha))
  have ht : total d v = 1 := by unfold total; simp_rw [hm]; exact w.sum_weight
  apply Subtype.ext
  funext a
  change d a * v.weight a / total d v = w.weight a
  rw [hm, ht, div_one]

/-- There are only finitely many possible supports. -/
theorem finite_support_orbits (α : Type) [PartialOrder α] [Fintype α] :
    ∃ S : Set (Realization α), S.Finite ∧ ∀ w : Realization α,
      ∃ g, PreservesSupport g ∧ g w ∈ S := by
  classical
  let s (w : Realization α) : Set α := {a | 0 < w.weight a}
  choose r hr using fun p : Set.range s ↦ p.property
  refine ⟨Set.range r, Set.finite_range _, fun w ↦ ?_⟩
  let p : Set.range s := ⟨s w, w, rfl⟩
  have eq : s (r p) = s w := hr p
  obtain ⟨g, hg, hw⟩ := move_same_support w (r p) fun a ↦ Set.ext_iff.mp eq.symm a
  exact ⟨g, hg, p, hw.symm⟩

end TopologyByExample.McCord.Realization
