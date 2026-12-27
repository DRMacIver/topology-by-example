/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Difference

/-!
# Splitting projections and the third difference

Splitting projections can be moved between arguments of a third
difference. This implies that two such projections commute if the third
differences separate directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- A linear projection splitting a function into a sum on its two components. -/
structure Splits (F : E → ℝ) (P : E →ₗ[ℝ] E) : Prop where
  idem : ∀ x, P (P x) = P x
  split : ∀ x, F x = F (P x) + F (x - P x)

namespace Splits

variable {F : E → ℝ} {P Q : E →ₗ[ℝ] E}

theorem zero (hF : F 0 = 0) : Splits F 0 :=
  ⟨fun _ ↦ rfl, fun x ↦ by simp [hF]⟩

theorem compl (h : Splits F P) : Splits F (1 - P) := by
  refine ⟨fun x ↦ ?_, fun x ↦ ?_⟩
  · simp [h.idem]
  · simp only [LinearMap.sub_apply, one_apply_eq_self, sub_sub_cancel]
    exact (h.split x).trans (add_comm _ _)

theorem mixed_eq (h : Splits F P) (x y : E) :
    mixed F x (P y) = mixed F (P x) (P y) := by
  have he := h.split (x + P y)
  rw [map_add, h.idem, add_sub_add_right_eq_sub] at he
  unfold mixed
  rw [he, h.split x]
  abel

theorem paired (h : Splits F P) : Paired F P P := by
  intro x y
  rw [h.mixed_eq, mixed_comm, ← h.mixed_eq y x, mixed_comm]

theorem third_eq (h : Splits F P) (x y z : E) :
    third F x y (P z) = third F (P x) (P y) (P z) := by
  simpa only [h.idem] using h.paired.transfer x y (P z)

theorem shift (h : Splits F P) (x y z : E) :
    third F x y (P z) = third F (P x) y z := by
  rw [h.third_eq, third_cycle F (P x) (P y), third_cycle F (P x) y, h.third_eq y z]

theorem commute (h : Splits F P) (k : Splits F Q)
    (hsep : ∀ u v, (∀ x y, third F x y u = third F x y v) → u = v) (z : E) :
    P (Q z) = Q (P z) := by
  apply hsep
  intro x y
  calc
    _ = third F (P x) y (Q z) := h.shift _ _ _
    _ = third F y (P x) (Q z) := third_swap _ _ _ _
    _ = third F (Q y) (P x) z := k.shift _ _ _
    _ = third F (P x) (Q y) z := third_swap _ _ _ _
    _ = third F x (Q y) (P z) := (h.shift _ _ _).symm
    _ = third F (Q y) x (P z) := third_swap _ _ _ _
    _ = third F y x (Q (P z)) := (k.shift _ _ _).symm
    _ = _ := third_swap _ _ _ _

end Splits

end TopologyByExample.Banach.Rotation
