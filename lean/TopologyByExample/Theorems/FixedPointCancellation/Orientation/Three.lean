/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Side
public import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Plane
import Mathlib.LinearAlgebra.Pi

/-!
# Diagonal paths in three dimensions

The first entry records the side of the fixed point. A simultaneous
sign change on the last two coordinates makes the last one positive.
Thus a single sign remains to be determined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cancellation

private theorem side_regular (d : Side) : Regular (scalar d.ratio) := by
  cases d <;> apply scalar_regular <;> norm_num [Side.ratio]

private theorem join_pair (d : Side) {a b a' b' : ℝ}
    (h : Connects ((scalar a).prodMap (scalar b)) ((scalar a').prodMap (scalar b'))) :
    Connects ((d.diagonal a).prodMap (scalar b)) ((d.diagonal a').prodMap (scalar b')) :=
  (Connects.prod_right (side_regular d) h).change (LinearEquiv.prodAssoc ℝ ℝ ℝ ℝ).symm

private theorem signs (d : Side) {a b : ℝ} (ha : a = 1 / 2 ∨ a = -(1 / 2))
    (hb : b = 1 / 2 ∨ b = -(1 / 2)) :
    ∃ a' : ℝ, (a' = 1 / 2 ∨ a' = -(1 / 2)) ∧
      Connects ((d.diagonal a).prodMap (scalar b)) ((d.diagonal a').prodMap (scalar (1 / 2))) := by
  rcases hb with rfl | rfl
  · exact ⟨a, ha, (((side_regular d).prod (half_regular ha)).prod
      (half_regular (Or.inl rfl))).stay⟩
  rcases ha with rfl | rfl
  · exact ⟨_, Or.inr rfl, join_pair d (turn_negative (Or.inl rfl)).symm⟩
  have h := turn_negative (Or.inr rfl)
  rw [neg_neg] at h
  exact ⟨_, Or.inl rfl, join_pair d h⟩

private def unpack : D 1 ≃ₗ[ℝ] (ℝ × ℝ) × ℝ :=
  (LinearEquiv.refl ℝ (ℝ × ℝ)).prodCongr (LinearEquiv.funUnique (Fin 1) ℝ ℝ)

private theorem unpack_diag (d : Side) (a b : ℝ) :
    recoordinate unpack.symm ((d.diagonal a).prodMap (scalar b)) =
      (d.diagonal a).prodMap (b • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1)) := by
  apply LinearMap.ext
  intro x
  refine Prod.ext rfl ?_
  funext i
  have hi : i = default := Subsingleton.elim _ _
  rw [hi]
  rfl

/-- Normal form in three dimensions with one remaining transverse sign. -/
theorem Regular.three {A : D 1 →ₗ[ℝ] D 1} (h : Regular A) :
    ∃ (d : Side) (a : ℝ), (a = 1 / 2 ∨ a = -(1 / 2)) ∧
      Connects A ((d.diagonal a).prodMap
        ((1 / 2 : ℝ) • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1))) := by
  obtain ⟨P, b, hp, hb, h₁⟩ := (h.change unpack).peel
  obtain ⟨d, a, ha, h₂⟩ := hp.two
  obtain ⟨c, hc, h₃⟩ := signs d ha hb
  have ht := (h₁.trans ((h₂.prod_left (half_regular hb)).trans h₃)).change unpack.symm
  rw [recoordinate_back, unpack_diag] at ht
  exact ⟨d, c, hc, ht⟩

/-- Change the two positive transverse entries to match the principal entry. -/
theorem Side.radial_path (d : Side) :
    Connects ((d.diagonal (1 / 2)).prodMap
      ((1 / 2 : ℝ) • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1)))
      (d.ratio • LinearMap.id) := by
  have hp : Connects ((scalar (1 / 2)).prodMap (scalar (1 / 2)))
      ((scalar d.ratio).prodMap (scalar d.ratio)) := by
    cases d
    · exact plane_half_double
    · exact ((half_regular (Or.inl rfl)).prod (half_regular (Or.inl rfl))).stay
  have ht := (join_pair d hp).change unpack.symm
  rw [unpack_diag, unpack_diag] at ht
  exact ht

end TopologyByExample.FixedPointIndex.Cancellation
