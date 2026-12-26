/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubicalHouseData
import TopologyByExample.OpenProblems.Resolved.CubicalHouseChecks
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.SplitIfs

/-!
# A collapsed box without free edges: local data

We extract the local data at a point of the complex from the finite checks.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

theorem memT_eq {x y z : ℤ} (hx : -1 ≤ x ∧ x ≤ 9) (hy : -1 ≤ y ∧ y ≤ 7) (hz : -1 ≤ z ∧ z ≤ 5) :
    memT (x, y, z) = mem (x, y, z) := by
  have h := checkTable_eq
  simp only [checkTable, List.all_eq_true, List.mem_range, beq_iff_eq] at h
  have h1 := h (x + 1).toNat (by omega) (y + 1).toNat (by omega) (z + 1).toNat (by omega)
  rwa [show ((x + 1).toNat : ℤ) - 1 = x by omega, show ((y + 1).toNat : ℤ) - 1 = y by omega,
    show ((z + 1).toNat : ℤ) - 1 = z by omega] at h1

theorem shift_mem {n : ℤ} {h s : ℤ} (hh : 0 ≤ h ∧ h ≤ n) (hs : -1 ≤ s ∧ s ≤ 1) :
    -1 ≤ shift h s ∧ shift h s ≤ n + 1 := by
  unfold shift
  split_ifs <;> omega

theorem join_bounds {s t : ℤ} (hs : -1 ≤ s ∧ s ≤ 1) (ht : -1 ≤ t ∧ t ≤ 1) :
    -1 ≤ (if s = 0 then t else s) ∧ (if s = 0 then t else s) ≤ 1 := by
  split_ifs <;> assumption

/-- The local data at a code of the complex: six directions into the complex such that neighbours
span sectors in the complex, and a piecewise linear map to the plane which takes the directions to
the vertices of a hexagon and has no zero in the complex. -/
public theorem exists_local_data {h : Z3} (hh : mem h = true) : ∃ c : Cfg,
    (∀ j < 6, isSign (c.dir.getD j (0, 0, 0)) = true ∧
      isSign (c.dir.getD ((j + 1) % 6) (0, 0, 0)) = true ∧
      noCancel (c.dir.getD j (0, 0, 0)) (c.dir.getD ((j + 1) % 6) (0, 0, 0)) = true ∧
      val c (c.dir.getD j (0, 0, 0)) = hex.getD j 0 ∧
      val c (c.dir.getD ((j + 1) % 6) (0, 0, 0)) = hex.getD ((j + 1) % 6) 0 ∧
      mem (shift3 h (c.dir.getD j (0, 0, 0))) = true ∧
      mem (shift3 h (c.dir.getD ((j + 1) % 6) (0, 0, 0))) = true ∧
      mem (shift3 h (join (c.dir.getD j (0, 0, 0)) (c.dir.getD ((j + 1) % 6) (0, 0, 0)))) = true) ∧
    ∀ s : Z3, isSign s = true → s ≠ (0, 0, 0) → mem (shift3 h s) = true →
      ∃ l : ℤ × ℤ, posOn c l 0 s.1 = true ∧ posOn c l 1 s.2.1 = true ∧
        posOn c l 2 s.2.2 = true := by
  obtain ⟨x, y, z⟩ := h
  have hb := hh
  rw [mem, memAfter, Bool.and_eq_true] at hb
  have hb1 := hb.1
  simp only [inBox, Bool.and_eq_true, decide_eq_true_eq] at hb1
  obtain ⟨hx, hy, hz⟩ := hb1
  have hT : ∀ s : Z3, isSign s = true → memT (shift3 (x, y, z) s) = mem (shift3 (x, y, z) s) := by
    intro s hs
    simp only [isSign, Bool.and_eq_true, decide_eq_true_eq] at hs
    exact memT_eq (shift_mem hx hs.1) (shift_mem hy hs.2.1) (shift_mem hz hs.2.2)
  have hc : check (x, y, z) = true := by
    have hl : checkLayer z.toNat = true := by
      have h4 : z.toNat < 5 := by omega
      generalize z.toNat = n at h4
      interval_cases n
      exacts [checkLayer_zero, checkLayer_one, checkLayer_two, checkLayer_three, checkLayer_four]
    simp only [checkLayer, List.all_eq_true, List.mem_range] at hl
    have h1 := hl x.toNat (by omega) y.toNat (by omega)
    rwa [show (x.toNat : ℤ) = x by omega, show (y.toNat : ℤ) = y by omega,
      show (z.toNat : ℤ) = z by omega] at h1
  have hm : memT (x, y, z) = true := by
    rw [memT_eq (by omega) (by omega) (by omega)]
    exact hh
  simp only [check, hm, Bool.not_true, Bool.false_or, Bool.and_eq_true, List.all_eq_true,
    List.mem_range] at hc
  refine ⟨cfg (x, y, z), fun j hj ↦ ?_, fun s hs hs0 hsm ↦ ?_⟩
  · have h1 := hc.1 j hj
    simp only [checkSide, Bool.and_eq_true, decide_eq_true_eq] at h1
    obtain ⟨h2, h3, h4, h5, h6, h7, h8, h9⟩ := h1
    refine ⟨h2, h3, h4, h5, h6, by rwa [← hT _ h2], by rwa [← hT _ h3], ?_⟩
    rwa [← hT]
    simp only [isSign, Bool.and_eq_true, decide_eq_true_eq] at h2 h3 ⊢
    exact ⟨join_bounds h2.1 h3.1, join_bounds h2.2.1 h3.2.1, join_bounds h2.2.2 h3.2.2⟩
  · have hsg : ∀ t : ℤ, -1 ≤ t ∧ t ≤ 1 → t ∈ signs := fun t ht ↦ by
      simp only [signs, List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hs' := hs
    simp only [isSign, Bool.and_eq_true, decide_eq_true_eq] at hs'
    have h1 := hc.2 s.1 (hsg _ hs'.1) s.2.1 (hsg _ hs'.2.1) s.2.2 (hsg _ hs'.2.2)
    simp only [checkSign, hT _ hs, hsm, Bool.not_true, Bool.false_or, Bool.or_eq_true,
      decide_eq_true_eq, List.any_eq_true, Bool.and_eq_true] at h1
    obtain h1 | ⟨u, -, v, -, h2, h3, h4⟩ := h1
    · exact absurd h1 hs0
    · exact ⟨(u, v), h2, h3, h4⟩

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
