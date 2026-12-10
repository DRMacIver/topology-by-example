/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Model
import Mathlib.Tactic

/-!
# Seams, angular gaps and the mesh of the winding space

The panels fill each of their boundary circles. Inside a strip the margin leaves a gap between
consecutive panels. Both the heights and the angular diameters of the panels tend to zero.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

/-- Each seam point is attained by a boundary point of at least one panel of the strip. -/
theorem seam_coverage (n : ℕ) (v : I) (hv : v = 0 ∨ v = 1) (a : Angle) :
    ∃ (i : Fin (n + 1)) (z : I), (point n i (v, z)).2 = a := by
  let b : ℝ := 2 * (v : ℝ) / ((n : ℝ) + 1)
  let u := AddCircle.equivIco (1 : ℝ) 0 (a - (b : Angle))
  let r := (u : ℝ) * ((n : ℝ) + 1)
  have hn : 0 < (n : ℝ) + 1 := by positivity
  have hr : 0 ≤ r := mul_nonneg u.property.1 hn.le
  have hl : r < (n + 1 : ℕ) := by
    push_cast
    exact (mul_lt_mul_of_pos_right (by simpa using u.property.2 : (u : ℝ) < 1) hn).trans_eq
      (one_mul _)
  let i : Fin (n + 1) := ⟨⌊r⌋₊, (Nat.floor_lt hr).2 hl⟩
  let z : I := ⟨r - ⌊r⌋₊, sub_nonneg.mpr (Nat.floor_le hr), (Nat.self_sub_floor_lt_one r).le⟩
  have hoff : offset v z = (z : ℝ) := by rcases hv with rfl | rfl <;> simp [offset, margin]
  refine ⟨i, z, ?_⟩
  change ((((i.val : ℝ) + 2 * v + offset v z) / ((n : ℝ) + 1) : ℝ) : Angle) = a
  rw [hoff]
  have he : ((i.val : ℝ) + 2 * v + z) / ((n : ℝ) + 1) = (u : ℝ) + b := by
    dsimp [b, i, z, r]
    field_simp
    ring
  rw [he, AddCircle.coe_add, show ((u : ℝ) : Angle) = a - (b : Angle) from AddCircle.coe_equivIco]
  abel

private theorem seam_pos (n : ℕ) : (0 : I) < seam n := by
  change (0 : ℝ) < 1 / ((n : ℝ) + 1 + 0)
  positivity

/-- The panels of a strip cover every point of the space between its two boundary heights. -/
theorem slab_coverage {n : ℕ} {p : I × Angle} (hp : p ∈ spaceSet)
    (hlo : seam (n + 1) ≤ p.1) (hhi : p.1 ≤ seam n) : ∃ i, p ∈ panel n i := by
  have boundary (v : I) (hv : v = 0 ∨ v = 1) (he : height n v = p.1) :
      ∃ i, p ∈ panel n i := by
    obtain ⟨i, z, hz⟩ := seam_coverage n v hv p.2
    exact ⟨i, (v, z), Prod.ext he hz⟩
  rcases hlo.eq_or_lt with he | hlo
  · exact boundary 1 (Or.inr rfl) ((height_one n).trans he)
  rcases hhi.eq_or_lt with he | hhi
  · exact boundary 0 (Or.inl rfl) he.symm
  rcases hp with he | ⟨m, i, hi⟩
  · exact False.elim (by simpa [he] using (seam_pos (n + 1)).trans hlo)
  obtain ⟨hm₁, hm₂⟩ := panel_height hi
  obtain h | rfl | h := lt_trichotomy m n
  · exact False.elim ((strictAnti_seam.antitone (Nat.succ_le_of_lt h)).not_gt (hm₁.trans_lt hhi))
  · exact ⟨i, hi⟩
  · exact False.elim ((strictAnti_seam.antitone (Nat.succ_le_of_lt h)).not_gt (hlo.trans_le hm₂))

/-- In the open part of the strip the winding angle, in units of the mesh, avoids integers
after subtracting the prescribed rotation. -/
theorem interior_angle {n : ℕ} {v : I} {a : Angle} (hv : 0 < v) (hv' : v < 1)
    (hp : (height n v, a) ∈ spaceSet) :
    ∃ k : ℤ, ∃ w : ℝ, 0 < w ∧ w < 1 ∧
      a = ((((k : ℝ) + 2 * v + w) / ((n : ℝ) + 1) : ℝ) : Angle) := by
  obtain ⟨i, ⟨u, z⟩, he⟩ := slab_coverage hp
    (height_one n ▸ (strictAnti_height n).antitone hv'.le) ((strictAnti_height n).antitone hv.le)
  obtain rfl : u = v := (strictAnti_height n).injective (congrArg Prod.fst he)
  have hmar : 0 < margin u := by
    exact div_pos (mul_pos hv (sub_pos.mpr hv')) (by norm_num)
  obtain ⟨hl, hr⟩ := offset_bounds u z
  exact ⟨i.val, offset u z, hmar.trans_le hl, by linarith, by simpa [point] using
    (congrArg Prod.snd he).symm⟩

private theorem offset_unit (v z : I) : 0 ≤ offset v z ∧ offset v z ≤ 1 := by
  have hm : 0 ≤ margin v := by
    exact div_nonneg (mul_nonneg v.property.1 (sub_nonneg.mpr v.property.2)) (by norm_num)
  obtain ⟨h, h'⟩ := offset_bounds v z
  exact ⟨hm.trans h, by linarith⟩

/-- Uniformly over their angular indices the panels of the tail have arbitrarily small diameter. -/
theorem panels_small {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ i, ∀ p ∈ panel n i, ∀ q ∈ panel n i, dist p q < ε := by
  have ht := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const
    (show 0 < ε / 4 by positivity)
  filter_upwards [ht] with n hn
  intro i p hp q hq
  obtain ⟨⟨v, z⟩, rfl⟩ := hp
  obtain ⟨⟨v', z'⟩, rfl⟩ := hq
  apply max_lt
  · change |(height n v : ℝ) - (height n v' : ℝ)| < ε
    have h1 : (height n v : ℝ) ≤ (seam n : ℝ) := (strictAnti_height n).antitone v.property.1
    have h2 : (height n v' : ℝ) ≤ (seam n : ℝ) := (strictAnti_height n).antitone v'.property.1
    have hs : (seam n : ℝ) < ε / 4 := by simpa [seam, height] using hn
    exact abs_lt.mpr ⟨by linarith [(height n v).property.1], by linarith [(height n v').property.1]⟩
  · let f (x y : I) := ((i.val : ℝ) + 2 * x + offset x y) / ((n : ℝ) + 1)
    change dist ((f v z : ℝ) : Angle) ((f v' z' : ℝ) : Angle) < ε
    rw [dist_eq_norm, ← AddCircle.coe_sub]
    apply lt_of_le_of_lt QuotientAddGroup.norm_mk_le_norm
    change |f v z - f v' z'| < ε
    have hden : 0 < (n : ℝ) + 1 := by positivity
    have hmul := (div_lt_iff₀ hden).mp hn
    dsimp [f]
    rw [← sub_div, abs_div, abs_of_pos hden, div_lt_iff₀ hden]
    obtain ⟨hz₀, hz₁⟩ := offset_unit v z
    obtain ⟨hz₀', hz₁'⟩ := offset_unit v' z'
    rw [abs_lt]
    constructor <;> nlinarith [v.property.1, v.property.2, v'.property.1, v'.property.2]

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
