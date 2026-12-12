/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Cover.Pair
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Analysis.Matrix.Normed

/-!
# No small subgroups in the lifted matrix group

Close to the identity, squaring increases the norm of the difference from
the identity by a factor of at least three halves. A subgroup staying in
this neighborhood projects trivially to the matrix group. The remaining
real coordinate is then additive and bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Set Cover
open scoped MatrixGroups Matrix.Norms.Operator

private abbrev Mat := Matrix (Fin 2) (Fin 2) ℝ

private theorem square_growth (a : Mat) (ha : ‖a - 1‖ < (1 / 2 : ℝ)) :
    3 / 2 * ‖a - 1‖ ≤ ‖a * a - 1‖ := by
  have he : (2 : ℝ) • (a - 1) = a * a - 1 - (a - 1) * (a - 1) := by
    rw [two_smul]
    noncomm_ring
  have h := norm_sub_le (a * a - 1) ((a-1)*(a-1))
  rw [← he, norm_smul, Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 2)] at h
  nlinarith [norm_mul_le (a-1) (a-1), norm_nonneg (a-1)]

private theorem trivial_of_growth {H : Type} [One H] [Mul H] (f : H → ℝ)
    (h₀ : ∀ x, 0 ≤ f x) (hb : ∀ x, f x < 1)
    (hd : ∀ x, 3 / 2 * f x ≤ f (x * x)) (x : H) : f x = 0 := by
  have ne : (range f).Nonempty := ⟨_, mem_range_self (1 : H)⟩
  have b : BddAbove (range f) := ⟨1, by rintro _ ⟨z, rfl⟩; exact (hb z).le⟩
  have h : sSup (range f) ≤ (2 / 3) * sSup (range f) := by
    refine csSup_le ne ?_
    rintro _ ⟨z, rfl⟩
    linarith [(hd z).trans (le_csSup b (mem_range_self (z * z)))]
  linarith [h₀ x, le_csSup b (mem_range_self x)]

/-- The group with the lifted angle has no small subgroups. -/
public theorem cover_nss : RecentProgress3Part1.IsNssGroup Cover := by
  let A (x : Cover) : Mat := x.base.val
  let U := {x : Cover | ‖A x - 1‖ < (1 / 2 : ℝ)} ∩ {x | |x.angle| < 1}
  have ha : Continuous A := continuous_induced_dom.comp continuous_base
  refine ⟨U, (isOpen_lt (ha.sub continuous_const).norm continuous_const).inter
    (isOpen_lt continuous_angle.abs continuous_const), ?_, ?_⟩
  · have he : A 1 = 1 := rfl
    norm_num [U, he]
  intro H hh
  have hb (x : H) : x.val.base = 1 := by
    have ht := trivial_of_growth (H := H) (fun y ↦ ‖A y.val - 1‖) (fun _ ↦ norm_nonneg _)
      (fun y ↦ (hh y.property).1.trans (by norm_num))
      (fun y ↦ square_growth _ (hh y.property).1) x
    exact Subtype.ext (sub_eq_zero.mp (norm_eq_zero.mp ht))
  have hg (x : H) : x.val.angle = 0 := by
    apply abs_eq_zero.mp
    refine trivial_of_growth (H := H) (fun y ↦ |y.val.angle|) (fun _ ↦ abs_nonneg _)
      (fun y ↦ (hh y.property).2) ?_ x
    intro y
    rw [Subgroup.coe_mul, angle_mul, hb y, one_smul, lift_I, ← two_mul, abs_mul,
      abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith [abs_nonneg y.val.angle]
  exact Subset.antisymm (fun x hx ↦ show x = 1 from
    Cover.ext (hb ⟨x, hx⟩) (hg ⟨x, hx⟩)) (singleton_subset_iff.mpr H.one_mem)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
