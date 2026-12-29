/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.SurfaceResolution
public import TopologyByExample.Theorems.TriangleGroups.Dual.LabelTrace
public import TopologyByExample.Theorems.TriangleGroups.Dual.ProductTrace

/-!
# Twisting the first surface factor

Use an automorphism in the first factor and leave the other fixed.
Read the rational trace on the orbit complex before summing over
the five possible total degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

open OrbitLefschetz

variable {t u : Signature} (K : Subgroup t.D) (J : Subgroup u.D)
  (hk : ∀ a ∈ K, AtCorner a → a = 1) (hj : ∀ b ∈ J, AtCorner b → b = 1)
  [K.FiniteIndex] [J.FiniteIndex] [Infinite t.W] [Infinite u.W]
  (α : K ≃* K)
  (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
  (F₂ : Module.End ℤ (Ch t.W))
  (ha : (aug _).comp F₀ = aug _)
  (h₁ : (d₁ t).comp F₁ = F₀.comp (d₁ t)) (h₂ : (d₂ t).comp F₂ = F₁.comp (d₂ t))
  (e₀ : ∀ g : K, F₀.comp (push (tr₀ g.val)) = (push (tr₀ (α g).val)).comp F₀)
  (e₁ : ∀ g : K, F₁.comp (push (tr₁ g.val)) = (push (tr₁ (α g).val)).comp F₁)
  (e₂ : ∀ g : K, F₂.comp (push (tr₂ g.val)) = (push (tr₂ (α g).val)).comp F₂)

/-- The twisted lift determined by a map of the first resolution. -/
def firstLift : Lift (resolution K J hk hj) (resolution K J hk hj)
    (α.toMonoidHom.prodMap (MonoidHom.id J)) where
  app := firstMap u F₀ F₁ F₂
  aug z := by
    rw [augmentation_eq]
    exact DFunLike.congr_fun (firstMap_aug u F₀ F₁ F₂ ha) z
  comm n z := DFunLike.congr_fun (firstMap_chain u F₀ F₁ F₂ h₁ h₂ n) z
  equiv n g z := by
    rw [translate_eq_push, translate_eq_push]
    exact DFunLike.congr_fun (firstMap_move u F₀ F₁ F₂ _ _ g.2.val
      (e₀ g.1) (e₁ g.1) (e₂ g.1) n) z

theorem firstLift_trace (n : ℕ) :
    LinearMap.trace ℚ _ ((firstLift K J hk hj α F₀ F₁ F₂ ha h₁ h₂ e₀ e₁ e₂).down n) =
      (degreeTrace K J F₀ F₁ F₂ n : ℚ) := by
  let := (independent K J hk hj).act n
  exact Labels.trace_rational (G := K × J) (S := Cells t u n)
    (productLabels K J n) (firstMap u F₀ F₁ F₂ n)

end TopologyByExample.TriangleGroups.Dual.Product
