/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Derived
public import TopologyByExample.Theorems.TriangleGroups.Normal

/-!
# The marked subgroup does not preserve a line

The commutator subgroup of a group preserving a line fixes every
vector on the line, so it is abelian by the centralizer calculation
for the triangle representation. Here the commutator subgroup maps
onto the nonabelian alternating group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup
open scoped commutatorElement

namespace TopologyByExample.TriangleGroups.Marked

open Signature

private theorem line_derived {t : Signature} {A : Subgroup t.D} {v : Coord}
    (h : ∀ x ∈ A, ∃ c : ℝ, t.act x.val v = c • v) :
    ∀ x ∈ ⁅A, A⁆, t.act x.val v = v := by
  let S : Subgroup t.D := {
    carrier := {x | t.act x.val v = v}
    one_mem' := t.act_one _
    mul_mem' := fun {x y} hx hy ↦ by
      change t.act (x.val * y.val) v = v
      rw [act_mul, show t.act y.val v = v from hy, show t.act x.val v = v from hx]
    inv_mem' := fun {x} hx ↦ by
      have he := t.act_cancel' x.val v
      rw [show t.act x.val v = v from hx] at he
      exact he }
  suffices ⁅A, A⁆ ≤ S from fun _ hx ↦ this hx
  apply commutator_le.mpr
  intro x hx y hy
  obtain ⟨a, ha⟩ := h _ (A.inv_mem hx)
  obtain ⟨b, hb⟩ := h _ (A.inv_mem hy)
  rw [Subgroup.coe_inv] at ha hb
  have he : t.act x.val⁻¹ (t.act y.val⁻¹ v) = t.act y.val⁻¹ (t.act x.val⁻¹ v) := by
    rw [ha, hb, map_smul, map_smul, ha, hb, smul_comm]
  change t.act (⁅x, y⁆ : t.D).val v = _
  rw [commutatorElement_def, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_mul,
    Subgroup.coe_inv, Subgroup.coe_inv, act_mul, act_mul, act_mul, he, act_cancel, act_cancel]

theorem no_line {v : Coord} (hv : v ≠ 0)
    (h : ∀ x ∈ H, ∃ c : ℝ, first.act x.val v = c • v) : False := by
  have := stabilizer_commutes hv (line_derived h)
  have he : (⁅H, H⁆ : Subgroup first.D).map labels = Letters.G := by
    rw [← derived_image markedLabels range_marked, markedLabels, ← Subgroup.map_map,
      map_commutator_eq, range_subtype]
  obtain ⟨x, hx, ex⟩ := (show Letters.a ∈ (⁅H, H⁆ : Subgroup first.D).map labels by
    rw [he]; exact Letters.a_mem)
  obtain ⟨y, hy, ey⟩ := (show Letters.b ∈ (⁅H, H⁆ : Subgroup first.D).map labels by
    rw [he]; exact Letters.b_mem)
  have eq : x * y = y * x := congrArg Subtype.val
    (mul_comm' (⟨x, hx⟩ : ↥(⁅H, H⁆ : Subgroup first.D)) ⟨y, hy⟩)
  have hc := congrArg labels eq
  rw [map_mul, map_mul, ex, ey] at hc
  exact (by decide +kernel : (Letters.a * Letters.b) 0 ≠ (Letters.b * Letters.a) 0)
    (DFunLike.congr_fun hc 0)

end TopologyByExample.TriangleGroups.Marked
