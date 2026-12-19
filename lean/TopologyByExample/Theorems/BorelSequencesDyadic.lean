/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSequences
public import TopologyByExample.Theorems.BorelAgreement
import all TopologyByExample.Theorems.BorelAgreement
import Mathlib.Data.Nat.Log

/-!
# From nested finite partitions to Borel's conjecture

Use dyadic grids, repeating the same level until the allowed number of
labels can accommodate the next refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Cardinal

namespace TopologyByExample.SelectionPrinciples.BorelSequences

private def mesh (i : ℕ) := if i = 0 then 0 else 2 ^ Nat.log 2 i

private theorem mesh_le (i : ℕ) : mesh i ≤ i := by
  by_cases h : i = 0
  · simp [h, mesh]
  simpa only [mesh, ite_eq_right h] using Nat.pow_log_le_self 2 h

private theorem nested {i j : ℕ} (h : i ≤ j) {a b : ℝ}
    (he : ⌊(mesh j : ℝ) * a⌋₊ = ⌊(mesh j : ℝ) * b⌋₊) :
    ⌊(mesh i : ℝ) * a⌋₊ = ⌊(mesh i : ℝ) * b⌋₊ := by
  by_cases hi : i = 0
  · simp [hi, mesh]
  have hj := Nat.ne_of_gt (lt_of_lt_of_le (Nat.pos_of_ne_zero hi) h)
  let r := 2 ^ (Nat.log 2 j - Nat.log 2 i)
  have hmul : mesh j = r * mesh i := by
    rw [mesh, mesh, ite_eq_right hj, ite_eq_right hi,
      show r = 2 ^ _ by rfl, ← pow_add,
      Nat.sub_add_cancel (Nat.log_mono_right h)]
  have hr : r ≠ 0 := by unfold r; positivity
  rw [hmul, Nat.cast_mul, mul_assoc, mul_assoc] at he
  simpa only [Nat.cast_mul_floor_div_cancel hr] using congrArg (· / r) he

private theorem distinguish {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ i : ℕ, ⌊(mesh i : ℝ) * a⌋₊ ≠ ⌊(mesh i : ℝ) * b⌋₊ := by
  obtain ⟨k, hk⟩ := SparseAgreement.separated_cells ha hab
  have he : mesh (2 ^ k) = 2 ^ k := by
    rw [mesh, ite_eq_right (by positivity), Nat.log_pow (by decide : 1 < 2)]
  refine ⟨2 ^ k, ?_⟩
  rw [he]
  exact hk a b ha (ha.trans hab.le) rfl rfl _ (Nat.lt_two_pow_self).le

private theorem countable_piece (h : BorelSequences) {S : Set ℝ}
    (hs : StrongMeasureZero S) (z : ℝ) : (S ∩ Icc z (z + 1)).Countable := by
  by_contra hn
  let T := S ∩ Icc z (z + 1)
  have : Uncountable T := not_countable_iff.mp (fun e ↦ hn (countable_coe_iff.mp e))
  let I := (Ordinal.omega 1 : Ordinal.{0}).ToType
  have he : #I ≤ #T := by
    unfold I
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_iff.mpr aleph0_lt_mk
  obtain ⟨e⟩ := he
  let y (α : I) := (e α).val - z
  have hy (α : I) : 0 ≤ y α := sub_nonneg.mpr (e α).property.2.1
  have hy' (α : I) : y α ≤ 1 := by
    unfold y
    rw [sub_le_iff_le_add, add_comm]
    exact (e α).property.2.2
  let x (α : I) (i : ℕ) := ⌊(mesh i : ℝ) * y α⌋₊
  have hb (α : I) (i : ℕ) : x α i ≤ i := by
    refine le_trans ?_ (mesh_le i)
    simpa [x] using Nat.floor_le_floor
      (mul_le_mul_of_nonneg_left (hy' α) (Nat.cast_nonneg (α := ℝ) (mesh i)))
  refine h x hb (fun _ _ _ _ hij he ↦ nested hij he) ?_ ?_
  · intro f
    let r (n : ℕ) := 1 / (4 * ((mesh (f n) : ℝ) + 1))
    obtain ⟨c, hc⟩ := hs.frequently_mem r (fun _ ↦ by unfold r; positivity)
    let g (n : ℕ) := ⌊(mesh (f n) : ℝ) * (c n - z - r n)⌋₊
    exact ⟨g, fun n ↦ g n + 1, fun α ↦ (hc (e α).val (e α).property.1).mono fun n hm ↦
      SparseAgreement.floor_dichotomy (mesh (f n)) (e α).property.2.1 hm⟩
  intro α β he
  apply e.injective
  apply Subtype.ext
  suffices hy : y α = y β from sub_left_inj.mp hy
  rcases lt_trichotomy (y α) (y β) with hlt | h | hlt
  · obtain ⟨i, hi⟩ := distinguish (hy α) hlt
    exact (hi (congrFun he i)).elim
  · exact h
  obtain ⟨i, hi⟩ := distinguish (hy β) hlt
  exact (hi (congrFun he.symm i)).elim

/-- Nested finite partitions with the two-guess property suffice to imply
Borel's conjecture on subsets of the real line. -/
theorem borelConjecture (h : BorelSequences) : BorelConjecture := by
  intro S hs
  refine (countable_iUnion fun z : ℤ ↦ h.countable_piece hs z).mono fun t ht ↦ ?_
  exact mem_iUnion.mpr ⟨⌊t⌋, ht, Int.floor_le t, (Int.lt_floor_add_one t).le⟩

end TopologyByExample.SelectionPrinciples.BorelSequences
