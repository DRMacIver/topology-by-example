/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Invariant
public import TopologyByExample.Theorems.TriangleGroups.Dual.Balance

/-!
# Solving the prism equations

The signed primitive of the dual weights is invariant under a
perfect group. Undoing the chamber orientations turns the difference
across each wall into the sum of the two incident coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

variable {t u : Signature} {A : Type*} [AddCommGroup A]
  {G : Type} [Group G] [Group.IsPerfect G] (R : Diagram t u G)

/-- Integrate the incidence equations with arbitrary abelian coefficients. -/
theorem prisms (F : Balance t u A)
    (hf : ∀ g e y, F.fst (tr₁ (R.a g) e) ((R.b g).val * y) = F.fst e y)
    (hs : ∀ g x e, F.snd ((R.a g).val * x) (tr₁ (R.b g) e) = F.snd x e) :
    ∃ f : t.W × u.W → A,
      (∀ g x y, f ((R.a g).val * x, (R.b g).val * y) = f (x, y)) ∧
      (∀ x y i, f (x, y) + f (x * t.s i, y) = F.fst (edge x i) y) ∧
      (∀ x y j, f (x, y) + f (x, y * u.s j) = F.snd x (edge y j)) := by
  obtain ⟨p, h, k⟩ := F.potential
  have inv (g : G) (x y) : p ((R.a g).val * x) ((R.b g).val * y) = p x y := by
    refine R.invariant p ?_ ?_ g x y
    · intro a b c i
      rw [← mul_assoc, h, h, ← tr₁_edge, hf]
      simp only [phase, sign_translate]
    · intro a b c j
      rw [← mul_assoc, k, k, ← tr₁_edge, hs]
      simp only [phase, sign_translate]
  refine ⟨fun xy ↦ phase xy.1 xy.2 • p xy.1 xy.2, ?_, ?_, ?_⟩
  · intro g x y
    simp only [phase, sign_translate, inv]
  · intro x y i
    dsimp only
    rw [phase_left, neg_smul, ← sub_eq_add_neg, ← smul_sub, h, phase_cancel]
  · intro x y j
    dsimp only
    rw [phase_right, neg_smul, ← sub_eq_add_neg, ← smul_sub, k, phase_cancel]

end TopologyByExample.TriangleGroups.Dual.Diagram
