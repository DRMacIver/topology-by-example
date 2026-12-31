/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.NoLine

/-!
# Commuting normal subgroups in the marked subgroup

Commuting with all the conjugates of a nonidentity element
would give an invariant line, either through the centre of
an involution or by the skew operator of a noninvolution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature

/-- Two elements commuting under all conjugacies cannot both be nontrivial. -/
@[expose] def Separated (G : Type) [Group G] : Prop :=
  ∀ x y : G, (∀ z, Commute (z * x * z⁻¹) y) → x = 1 ∨ y = 1

theorem second_separated : Separated second.D := by
  intro x y hc
  exact second.no_commuting ⊤ inferInstance _ (Subgroup.mem_top x) _ (Subgroup.mem_top y)
    (fun z _ ↦ hc z)

private theorem marked_separated {x y : first.D} (hx : x ≠ 1) (hy : y ≠ 1)
    (hc : ∀ z ∈ H, Commute (z * x * z⁻¹) y) : False := by
  have hxy : Commute x y := by simpa using hc 1 H.one_mem
  by_cases he : y ^ 2 = 1
  · obtain ⟨p, hp, hf⟩ := involution_fixed he
    have hh := centralizer_fixed hp hy hf hxy.symm
    refine no_line (v := p) (fun h ↦ by simpa [h] using unit_of_mem hp) ?_
    intro z hz
    have ha := centralizer_fixed hp hy hf (hc z⁻¹ (H.inv_mem hz)).symm
    rw [inv_inv, Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, act_mul, act_mul] at ha
    have hb := congrArg (first.act z.val) ha
    rw [act_cancel] at hb
    exact ⟨1, by rw [one_smul]; exact unique_fixed hx (first.act_mem _ hp) hp hb hh⟩
  obtain ⟨v, hv, hf⟩ := centralizer_point hx
  obtain ⟨a, ha⟩ := span_of_fix y he (hf y hxy)
  have hn : a ≠ 0 := fun h ↦ hv (ha.trans (by rw [h, zero_smul]))
  refine no_line hv ?_
  intro z hz
  have hb := hf _ (inverse_commute (hc z hz))
  rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, act_mul, act_mul] at hb
  have hd := congrArg (first.act z.val) hb
  rw [act_cancel] at hd
  obtain ⟨b, hb⟩ := span_of_fix y he hd
  exact ⟨b / a, by rw [hb, ha, smul_smul, div_mul_cancel₀ b hn]⟩

theorem first_separated : Separated H := by
  intro x y h
  by_contra! hn
  exact marked_separated (x := x.val) (y := y.val) (fun e ↦ hn.1 (Subtype.ext e))
    (fun e ↦ hn.2 (Subtype.ext e)) (fun z hz ↦ congrArg Subtype.val (h ⟨z, hz⟩).eq)

end TopologyByExample.TriangleGroups.Marked
