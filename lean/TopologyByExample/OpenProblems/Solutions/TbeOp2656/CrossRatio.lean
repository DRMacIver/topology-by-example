/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Patterns

/-!
# Recovering a coordinate map from three evaluations

A fractional linear transformation preserves the cross-ratio identity in cleared
form, even when the variable point is one of the three reference points. Solving for
its image uses a denominator which cannot vanish. This provides joint continuity
of a fourth evaluation, also when inputs and outputs are interchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- The cross-ratio equation with denominators cleared. -/
def Balanced (a b c x A B C y : ℂ) : Prop :=
  (x - a) * (b - c) * (B - A) * (y - C) = (x - c) * (b - a) * (B - C) * (y - A)

/-- A triple of pairwise distinct values. -/
def Triple (a b c : ℂ) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c

variable {a b c x A B C y : ℂ}

theorem Balanced.symm (h : Balanced a b c x A B C y) : Balanced A B C y a b c x := by
  unfold Balanced at *
  linear_combination -h

theorem frac_sub {g : Motion} {i : Bool} (hx : den g i x ≠ 0) (ha : den g i a ≠ 0) :
    frac g i x - frac g i a =
    (((g.1 i).val 0 0 * (g.1 i).val 1 1 - (g.1 i).val 0 1 * (g.1 i).val 1 0) *
      (x - a)) / (den g i x * den g i a) := by
  unfold frac
  field_simp
  unfold num den
  ring

theorem balanced_frac {g : Motion} {i : Bool} (ha : den g i a ≠ 0) (hb : den g i b ≠ 0)
    (hc : den g i c ≠ 0) (hx : den g i x ≠ 0) :
    Balanced a b c x (frac g i a) (frac g i b) (frac g i c) (frac g i x) := by
  rw [Balanced, frac_sub hb ha, frac_sub hx hc, frac_sub hb hc, frac_sub hx ha]
  field_simp

theorem Balanced.den_ne (h : Balanced a b c x A B C y) (ht : Triple a b c)
    (ht' : Triple A B C) :
    (x - a) * (b - c) * (B - A) - (x - c) * (b - a) * (B - C) ≠ 0 := by
  intro hz
  have he := sub_eq_zero.mp hz
  unfold Balanced at h
  rw [← he] at h
  have h₀ : (x - a) * (b - c) * (B - A) = 0 := by
    by_contra hne
    exact ht'.2.1 (sub_right_inj.mp (mul_left_cancel₀ hne h)).symm
  have h₁ := he.symm.trans h₀
  have hxa : x = a := sub_eq_zero.mp (of_not_not (fun hne ↦
    mul_ne_zero (mul_ne_zero hne (sub_ne_zero.mpr ht.2.2)) (sub_ne_zero.mpr ht'.1.symm) h₀))
  have hxc : x = c := sub_eq_zero.mp (of_not_not (fun hne ↦
    mul_ne_zero (mul_ne_zero hne (sub_ne_zero.mpr ht.1.symm)) (sub_ne_zero.mpr ht'.2.2) h₁))
  exact ht.2.1 (hxa.symm.trans hxc)

theorem Balanced.recover (h : Balanced a b c x A B C y) (ht : Triple a b c)
    (ht' : Triple A B C) :
    y = ((x - a) * (b - c) * (B - A) * C - (x - c) * (b - a) * (B - C) * A) /
      ((x - a) * (b - c) * (B - A) - (x - c) * (b - a) * (B - C)) := by
  apply (eq_div_iff (h.den_ne ht ht')).mpr
  unfold Balanced at h
  linear_combination h

theorem continuous_fourth {Z : Type} [TopologicalSpace Z]
    {a b c x A B C y : Z → ℂ} (ha : Continuous a) (hb : Continuous b)
    (hc : Continuous c) (hx : Continuous x) (hA : Continuous A) (hB : Continuous B)
    (hC : Continuous C) (ht : ∀ z, Triple (a z) (b z) (c z))
    (ht' : ∀ z, Triple (A z) (B z) (C z))
    (h : ∀ z, Balanced (a z) (b z) (c z) (x z) (A z) (B z) (C z) (y z)) :
    Continuous y := by
  let u := (x - a) * (b - c) * (B - A)
  let v := (x - c) * (b - a) * (B - C)
  have hu : Continuous u := ((hx.sub ha).mul (hb.sub hc)).mul (hB.sub hA)
  have hv : Continuous v := ((hx.sub hc).mul (hb.sub ha)).mul (hB.sub hC)
  have he : y = (u * C - v * A) / (u - v) :=
    funext fun z ↦ (h z).recover (ht z) (ht' z)
  rw [he]
  exact ((hu.mul hC).sub (hv.mul hA)).div (hu.sub hv) fun z ↦ (h z).den_ne (ht z) (ht' z)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
