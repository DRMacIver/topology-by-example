/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Phase

/-!
# Parametrizing the compact winding ray

A unit interval on each block traces the ray, including its limiting circle.
The height formula avoids inversion at zero, and the angular coordinate is
defined directly in terms of the edge label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L

private def height (b : Block) (u : unitInterval) : ℝ :=
  R b / (R b + step * (1 - R b + R b * u))

private theorem den_pos (b : Block) (u : unitInterval) :
    0 < R b + step * (1 - R b + R b * u) := by
  have h0 : 0 ≤ R b := b.val.1.property.1
  have h1 : R b ≤ 1 := b.val.1.property.2
  have h2 := mul_nonneg h0 u.property.1
  by_cases h : R b = 0
  · simpa [h] using step_pos
  exact add_pos_of_pos_of_nonneg (lt_of_le_of_ne h0 (Ne.symm h))
    (mul_nonneg step_pos.le (add_nonneg (sub_nonneg.mpr h1) h2))

private theorem height_mem (b : Block) (u : unitInterval) : height b u ∈ unitInterval := by
  have h0 : 0 ≤ R b := b.val.1.property.1
  have h1 : R b ≤ 1 := b.val.1.property.2
  exact ⟨div_nonneg h0 (den_pos b u).le, (div_le_one (den_pos b u)).mpr
    (le_add_of_nonneg_right (mul_nonneg step_pos.le (add_nonneg (sub_nonneg.mpr h1)
      (mul_nonneg h0 u.property.1))))⟩

private theorem height_block (k : ℕ) (u : unitInterval) :
    height (block k) u = z (step * ((k : ℝ) + u)) := by
  have hp := den_pos (block k) u
  rw [height, div_eq_iff hp.ne', R_block, z, z]
  have hstep := step_pos
  have hu := u.property.1
  field_simp
  ring

/-- Map a point on the compact family of blocks into the winding ray. -/
@[no_expose] def dir (b : Block) (u : unitInterval) : S :=
  ⟨(⟨_, height_mem b u⟩, phase (I b) u), by
    change height b u = 0 ∨ phase (I b) u = (((height b u)⁻¹ - 1 : ℝ) : Phase)
    rcases block_cases b with hb | ⟨k, rfl⟩
    · left
      simp [height, hb]
    · right
      rw [I_block, height_block, phase_nat]
      simp [z]⟩

theorem dir_c : Continuous (uncurry dir) := by
  apply Continuous.subtype_mk
  apply Continuous.prodMk
  · apply Continuous.subtype_mk
    have cr := R_c.comp (continuous_fst (Y := unitInterval))
    exact cr.div (cr.add (continuous_const.mul
      ((continuous_const.sub cr).add (cr.mul continuous_snd.subtypeVal)))) fun p =>
        (den_pos p.1 p.2).ne'
  · have hi : Continuous (fun b => ((I b).val : ℝ)) :=
      (continuous_of_discreteTopology (f := fun i : L => (i.val : ℝ))).comp I_c
    exact (AddCircle.continuous_mk' _).comp (continuous_const.mul
      ((hi.comp continuous_fst).add continuous_snd.subtypeVal))

theorem dir_block (k : ℕ) (u : unitInterval) :
    dir (block k) u = ray (step * ((k : ℝ) + u))
      (mul_nonneg step_pos.le (add_nonneg (Nat.cast_nonneg _) u.property.1)) :=
  Subtype.ext (Prod.ext (Subtype.ext (height_block k u)) (phase_nat k u))

theorem dir_rim {b : Block} (h : R b = 0) (u : unitInterval) :
    dir b u = edge (phase (I b) u) :=
  Subtype.ext (Prod.ext (Subtype.ext (show height b u = 0 by simp [height, h])) rfl)

theorem dir_rim_iff (b : Block) (u : unitInterval) : H (dir b u) = 0 ↔ R b = 0 := by
  change height b u = 0 ↔ _
  rw [height, div_eq_zero_iff]
  simp [(den_pos b u).ne']

private theorem param {t : ℝ} (ht : 0 ≤ t) :
    ∃ (k : ℕ) (u : unitInterval), t = step * ((k : ℝ) + u) := by
  let s := t / step
  have hs : 0 ≤ s := div_nonneg ht step_pos.le
  refine ⟨⌊s⌋₊, ⟨s - ⌊s⌋₊, sub_nonneg.mpr (Nat.floor_le hs),
    by linarith [Nat.lt_floor_add_one s]⟩, ?_⟩
  change t = step * (↑⌊s⌋₊ + (s - ↑⌊s⌋₊))
  rw [add_sub_cancel, mul_div_cancel₀ _ step_pos.ne']

theorem dir_surj : Surjective (uncurry dir) := by
  intro x
  rcases casesS x with ⟨a, rfl⟩ | ⟨t, ht, rfl⟩
  · have : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
    let t := AddCircle.equivIco (2 * Real.pi) 0 a
    obtain ⟨k, u, he⟩ := param t.property.1
    refine ⟨(rim k, u), ?_⟩
    change dir (rim k) u = _
    rw [dir_rim (R_rim _), I_rim, phase_nat, ← he]
    exact congrArg edge AddCircle.coe_equivIco
  · obtain ⟨k, u, rfl⟩ := param ht
    exact ⟨(block k, u), dir_block k u⟩

theorem dir_eq_iff (b d : Block) (u v : unitInterval) :
    dir b u = dir d v ↔
      ((R b = 0 ∧ R d = 0 ∧ weights (I b) u = weights (I d) v) ∨
        ∃ k l : ℕ, b = block k ∧ d = block l ∧ (k : ℝ) + u = (l : ℝ) + v) := by
  constructor
  · intro h
    have h0 : R b = 0 ↔ R d = 0 := by rw [← dir_rim_iff b u, h, dir_rim_iff]
    rcases block_cases b with hb | ⟨k, rfl⟩
    · exact Or.inl ⟨hb, h0.mp hb, (phase_eq_iff ..).mp (congrArg θ h)⟩
    · have hn : R d ≠ 0 := mt h0.mpr (z_pos (Nat.cast_nonneg k)).ne'
      obtain ⟨l, rfl⟩ := (block_cases d).resolve_left hn
      refine Or.inr ⟨k, l, rfl, rfl, ?_⟩
      rw [dir_block, dir_block] at h
      exact mul_left_cancel₀ step_pos.ne' (ray_inj _ _ h)
  · rintro (⟨hb, hd, hw⟩ | ⟨k, l, rfl, rfl, h⟩)
    · rw [dir_rim hb, dir_rim hd, (phase_eq_iff ..).mpr hw]
    · rw [dir_block, dir_block]
      congr 1
      rw [h]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
