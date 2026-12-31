/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Permutation
public import TopologyByExample.Theorems.TriangleGroups.Classification

/-!
# Centre and commuting images of the triangle fibre product

A central element projects to central elements in both triangle groups.
No nontrivial endomorphism of the fibre product can have image commuting
with the image of another nontrivial endomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup Function

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

private theorem centre_trivial {t : Signature} (w : t.D) (h : ∀ z, Commute w z) : w = 1 := by
  have hp : Group.IsPerfect (⊤ : Subgroup t.D) :=
    Group.IsPerfect.top_iff.mpr inferInstance
  have hh := t.no_commuting ⊤ hp w (mem_top _) w (mem_top _)
    (fun _ _ ↦ (h _).symm)
  exact hh.elim id id

theorem central {w : Gamma} (h : ∀ z, Commute w z) : w = 1 := by
  have hr := Letters.range_first.trans Letters.range_second.symm
  apply fibre.ext
  · apply centre_trivial
    intro y
    obtain ⟨z, rfl⟩ := fibre.left_surj hr.le y
    exact (h z).map (fibre.left _ _)
  · apply centre_trivial
    intro y
    obtain ⟨z, rfl⟩ := fibre.right_surj hr.ge y
    exact (h z).map (fibre.right _ _)

theorem nonidentity : ∃ x : Gamma, x ≠ 1 := by
  obtain ⟨x, hx⟩ := lift_label Letters.b_mem
  refine ⟨x, fun he ↦ ?_⟩
  have h := Letters.order_b
  rw [← hx, he, map_one, orderOf_one] at h
  contradiction

theorem onto {f : Gamma →* Gamma} (hf : f ≠ 1) : Surjective f := by
  obtain ⟨u, hu⟩ := (Letters.trivial_or_inner f).resolve_left hf
  exact fun z ↦ ⟨u⁻¹ * z * u, by rw [hu, ← mul_assoc u, mul_inv_cancel_left, mul_inv_cancel_right]⟩

theorem impossible {f g : Gamma →* Gamma} (hf : f ≠ 1) (hg : g ≠ 1)
    (hc : ∀ x y, Commute (f x) (g y)) : False := by
  obtain ⟨x, hx⟩ := nonidentity
  obtain ⟨y, rfl⟩ := onto hf x
  apply hx
  apply central
  intro z
  obtain ⟨v, rfl⟩ := onto hg z
  exact hc _ _

end PermutedPower

end TopologyByExample.TriangleGroups
