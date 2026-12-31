/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Periods

/-!
# Lifting prism coefficients

A three-cycle in the orbit complex modulo an integer comes from a
potential on the chamber graph. The signs of adjacent chambers
are opposite, so a lift of the periods makes the sums of the two
incident coefficients invariant over the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open Product

variable {t u : Signature}

/-- Sum a function over the two chambers incident to each prism. -/
def wall (f : t.W → u.W → ℤ) : C₃ t u → ℤ
  | .inl (x, e) => f x e.pos.val + f x (e.pos.val * u.s e.index)
  | .inr (e, y) => f e.pos.val y + f (e.pos.val * t.s e.index) y

theorem wall_left (f : t.W → u.W → ℤ) (x y i) :
    wall f (i12 (edge x i) y) = f x y + f (x * t.s i) y := by
  change f (pos x i).val y + f ((pos x i).val * t.s i) y = _
  rcases pos_cases x i with h | h
  · rw [h]
  · rw [h, t.cancel', add_comm]

theorem wall_right (f : t.W → u.W → ℤ) (x y j) :
    wall f (i21 x (edge y j)) = f x y + f x (y * u.s j) := by
  change f x (pos y j).val + f x ((pos y j).val * u.s j) = _
  rcases pos_cases y j with h | h
  · rw [h]
  · rw [h, u.cancel', add_comm]

namespace Diagram

variable {G : Type} [Group G] (R : Diagram t u G) {m : ℕ}

theorem lift_walls (lift : LiftsPeriods G) (F : Balance t u (ZMod m))
    (hf : ∀ g e y, F.fst (tr₁ (R.a g) e) ((R.b g).val * y) = F.fst e y)
    (hs : ∀ g x e, F.snd ((R.a g).val * x) (tr₁ (R.b g) e) = F.snd x e) :
    ∃ f : t.W → u.W → ℤ,
      (∀ g v, wall f (move (R.a g) (R.b g) 3 v) = wall f v) ∧
      (∀ e y, (wall f (i12 e y) : ZMod m) = F.fst e y) ∧
      (∀ x e, (wall f (i21 x e) : ZMod m) = F.snd x e) := by
  obtain ⟨p, h, k⟩ := F.potential
  have p₁ (g x y i) : p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * (x * t.s i)) ((R.b g).val * y) = p x y - p (x * t.s i) y := by
    rw [← mul_assoc, h, h, ← tr₁_edge, hf]
    simp only [phase, sign_translate]
  have p₂ (g x y j) : p ((R.a g).val * x) ((R.b g).val * y) -
      p ((R.a g).val * x) ((R.b g).val * (y * u.s j)) = p x y - p x (y * u.s j) := by
    rw [← mul_assoc, k, k, ← tr₁_edge, hs]
    simp only [phase, sign_translate]
  obtain ⟨c, hc⟩ := R.periods p p₁ p₂
  let _ := R.act 4
  have := R.free_action 4
  obtain ⟨P, hp, s⟩ := lift_periods (S := Cells t u 4) lift (fun q ↦ p q.1 q.2) c
    (fun g q ↦ hc g q.1 q.2)
  have s' (g x y w z) :
      P ((R.a g).val * x, (R.b g).val * y) - P ((R.a g).val * w, (R.b g).val * z) =
        P (x, y) - P (w, z) := s g (x, y) (w, z)
  refine ⟨fun x y ↦ phase x y • P (x, y), ?_, ?_, ?_⟩
  · rintro g (⟨x, e⟩ | ⟨e, y⟩)
    · change wall _ (i21 ((R.a g).val * x) (tr₁ (R.b g) e)) = wall _ (i21 x e)
      induction e using edge_cases with
      | h d i =>
        rw [tr₁_edge, wall_right, wall_right, phase_right, phase_right, neg_smul, neg_smul,
          ← sub_eq_add_neg, ← sub_eq_add_neg, ← smul_sub, ← smul_sub, mul_assoc, s']
        simp only [phase, sign_translate]
    · change wall _ (i12 (tr₁ (R.a g) e) ((R.b g).val * y)) = wall _ (i12 e y)
      induction e using edge_cases with
      | h d i =>
        rw [tr₁_edge, wall_left, wall_left, phase_left, phase_left, neg_smul, neg_smul,
          ← sub_eq_add_neg, ← sub_eq_add_neg, ← smul_sub, ← smul_sub, mul_assoc, s']
        simp only [phase, sign_translate]
  · intro e y
    induction e using edge_cases with
    | h d i =>
      rw [wall_left, phase_left, neg_smul, ← sub_eq_add_neg, ← smul_sub, smul_eq_mul,
        Int.cast_mul, Int.cast_sub, hp, hp, h, ← zsmul_eq_mul, phase_cancel]
  · intro x e
    induction e using edge_cases with
    | h d i =>
      rw [wall_right, phase_right, neg_smul, ← sub_eq_add_neg, ← smul_sub, smul_eq_mul,
        Int.cast_mul, Int.cast_sub, hp, hp, k, ← zsmul_eq_mul, phase_cancel]

end Diagram

end TopologyByExample.TriangleGroups.Dual
