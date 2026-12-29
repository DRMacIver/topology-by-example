/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.BoxPaths
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Bending a diagonal while fixing both tails

A shear constant along anti-diagonals has the requested two straight
segments as the image of the diagonal. Truncate it in an arbitrary
neighbourhood of the filling box.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

open Sweep

/-- The two straight lines continued away from their respective endpoints. -/
def tails : Set Pt :=
  {x | x 0 ≤ 0 ∧ x 1 = 0 ∧ x 2 = 0} ∪ {x | 1 ≤ x 0 ∧ x 1 = 1 ∧ x 2 = 0}

theorem tails_closed : IsClosed tails := by
  unfold tails
  exact ((isClosed_le (continuous_apply _) continuous_const).inter
    ((isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_eq (continuous_apply _) continuous_const))).union
    ((isClosed_le continuous_const (continuous_apply _)).inter
      ((isClosed_eq (continuous_apply _) continuous_const).inter
        (isClosed_eq (continuous_apply _) continuous_const)))

theorem tails_ends (hx : x ∈ block.region) (ht : x ∈ tails) : x = start ∨ x = finish := by
  rcases (mem_block.mp hx).1 with ⟨ha, hb⟩
  rcases ht with ⟨h, h₁, h₂⟩ | ⟨h, h₁, h₂⟩
  · exact .inl (eq (h.antisymm ha) h₁ h₂)
  · exact .inr (eq (hb.antisymm h) h₁ h₂)

/-- Speed constant on anti-diagonals. -/
def speed (x : Pt) := peak (1 / 2 * (x 0 + x 1))

theorem speed_continuous : Continuous speed :=
  peak_continuous.comp (by fun_prop : Continuous (fun x : Pt ↦ 1 / 2 * (x 0 + x 1)))

theorem speed_rules : Rules univ speed := by
  have h := Rules.identity (univ : Set Pt)
  have h' := ((h.evaluate 0).plus (h.evaluate 1)).mul (1 / 2)
  exact (Rules.const _ 0).maximum (h'.minimum ((Rules.const _ 1).sub h'))

theorem speed_invariant (x : Pt) (t : ℝ) : speed (x + t • vec 1 (-1) 0) = speed x := by
  simp only [speed, Pi.add_apply, Pi.smul_apply, smul_eq_mul, vec_zero, vec_one]
  congr 1
  ring

theorem speed_zero (hx : x ∈ tails) : speed x = 0 := by
  rcases hx with ⟨ha, hb, -⟩ | ⟨ha, hb, -⟩
  · exact peak_le (by linarith)
  exact peak_ge (by linarith)

/-- The diagonal before the bend. -/
def diag (t : ℝ) := vec t t 0

theorem diag_continuous : Continuous diag :=
  continuous_vec continuous_id' continuous_id' continuous_const

theorem speed_diag (t) : speed (diag t) = peak t := by
  change peak (1 / 2 * (t + t)) = peak t
  congr 1
  ring

theorem along (t u : ℝ) : diag t + u • vec 1 (-1) 0 = vec (t + u) (t - u) 0 := by
  apply eq <;> simp [diag, sub_eq_add_neg]

theorem bend_inside (ht : t ∈ Icc (0 : ℝ) 1) (hu : u ∈ Icc 0 (speed (diag t))) :
    diag t + u • vec 1 (-1) 0 ∈ block.region := by
  rw [speed_diag] at hu
  rw [along, mem_block]
  obtain ⟨⟨-, hh⟩, ⟨hl, -⟩, -⟩ := peak_spec ht
  simp only [vec_zero, vec_one, vec_two, mem_Icc]
  obtain ⟨hu, hu'⟩ := hu
  exact ⟨⟨by linarith [ht.1], by linarith⟩, ⟨by linarith, by linarith [ht.2]⟩,
    by linarith, by linarith⟩

theorem bend (ho : IsOpen O) (hs : block.region ⊆ O) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧ EqOn g id tails ∧
      ∀ t ∈ Icc (0 : ℝ) 1, g (diag t) = lower t := by
  obtain ⟨g, hg, hh⟩ := Adjustment.shear speed_continuous speed_rules (fun _ ↦ peak_nonneg _)
    speed_invariant (isCompact_Icc.image diag_continuous) ho (by
      rintro _ ⟨t, ht, rfl⟩ u hu
      exact hs (bend_inside ht hu))
  refine ⟨g, hg, fun x hx ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨u, ⟨hl, hr⟩, he, -⟩ := hh x
    rw [speed_zero hx] at hr
    rw [he, hr.antisymm hl, zero_smul, add_zero]
    rfl
  obtain ⟨u, -, he, hu⟩ := hh (diag t)
  rw [he, hu (mem_image_of_mem diag ht), speed_diag, along]
  rfl

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
