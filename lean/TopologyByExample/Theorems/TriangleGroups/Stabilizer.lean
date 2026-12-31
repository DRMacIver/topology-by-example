/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Cyclic
public import TopologyByExample.Theorems.TriangleGroups.Pole

/-!
# Stabilizers of vectors and lines

The pointwise stabilizer of any line in the even triangle group is
abelian. If it contains a noninvolution, it centralizes a cyclic
operator. A perfect subgroup stabilizing a line must fix it pointwise
and hence be trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups

namespace Signature

variable {t : Signature} {H : Subgroup t.D} {v : Coord}

theorem stabilizer_commutes (hv : v ≠ 0) (h : ∀ x ∈ H, t.act x.val v = v) :
    IsMulCommutative H := by
  by_cases he : ∀ w ∈ H, w ^ 2 = 1
  · have hi (w : H) : w = w⁻¹ := by
      apply eq_inv_of_mul_eq_one_left
      exact Subtype.ext ((sq w.val).symm.trans (he _ w.property))
    refine ⟨⟨fun x y ↦ ?_⟩⟩
    exact (hi (x * y)).trans (by rw [mul_inv_rev, ← hi x, ← hi y])
  push Not at he
  obtain ⟨w, hw, hn⟩ := he
  obtain ⟨c, hc⟩ := span_of_fix w hn (h w hw)
  have hnz : c ≠ 0 := by rintro rfl; exact hv (hc.trans (zero_smul _ _))
  have hp (x : H) : t.act x.val.val (pole w) = pole w := by
    have hh := h x.val x.property
    rw [hc, map_smul] at hh
    exact smul_right_injective _ hnz hh
  obtain ⟨z, hz, he, hd⟩ := axis_transverse hn
  exact ⟨⟨fun x y ↦ Subtype.ext (cyclic_commute w (cyclic w hz he hd) x.val y.val
    (commute_skew (hp x)) (commute_skew (hp y))).eq⟩⟩

/-- A perfect group preserving a one-dimensional subspace fixes each
of its vectors. -/
theorem fixed_of_line [Group.IsPerfect H] (h : ∀ x ∈ H, ∃ c : ℝ, t.act x.val v = c • v) :
    ∀ x ∈ H, t.act x.val v = v := by
  let K : Subgroup t.D := {
    carrier := {x | t.act x.val v = v}
    one_mem' := t.act_one _
    mul_mem' := fun {x y} hx hy ↦ by
      change t.act (x.val * y.val) v = v
      rw [act_mul, show t.act y.val v = v from hy, show t.act x.val v = v from hx]
    inv_mem' := fun {x} hx ↦ by
      have he := t.act_cancel' x.val v
      rw [show t.act x.val v = v from hx] at he
      exact he }
  suffices H ≤ K from fun _ hx ↦ this hx
  rw [← H.commutator_eq_self]
  apply commutator_le.mpr
  intro x hx y hy
  obtain ⟨a, ha⟩ := h _ (H.inv_mem hx)
  obtain ⟨b, hb⟩ := h _ (H.inv_mem hy)
  rw [Subgroup.coe_inv] at ha hb
  have he : t.act x.val⁻¹ (t.act y.val⁻¹ v) = t.act y.val⁻¹ (t.act x.val⁻¹ v) := by
    rw [ha, hb, map_smul, map_smul, ha, hb, smul_comm]
  change t.act (⁅x, y⁆ : t.D).val v = _
  rw [commutatorElement_def, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul,
    Subgroup.coe_inv, Subgroup.coe_inv, act_mul, act_mul, act_mul, he, act_cancel, act_cancel]

theorem trivial_of_line [Group.IsPerfect H] (hv : v ≠ 0)
    (h : ∀ x ∈ H, ∃ c : ℝ, t.act x.val v = c • v) (x) (hx : x ∈ H) : x = 1 := by
  have := stabilizer_commutes hv (fixed_of_line h)
  have : Subsingleton H := Group.IsPerfect.subsingleton_of_isMulCommutative
  exact congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : H) 1)

end Signature

end TopologyByExample.TriangleGroups
