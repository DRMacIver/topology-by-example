/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.FirstLift
public import TopologyByExample.Theorems.OrbitLefschetz.Formula

/-!
# A Lefschetz formula for two surface groups

On a contractible cover with a product of triangle subgroups acting,
a lift with twist on just the first factor has Lefschetz number given
by the two surface traces. The first can be computed with any
twisted chain map lifting the augmentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

open OrbitLefschetz Product CWComplexes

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

include hk hj ha h₁ h₂ e₀ e₁ e₂ in
/-- Compute the Lefschetz number from a twist of the first surface action. -/
theorem surface_lefschetz {U X : Type} [TopologicalSpace U] [ContractibleSpace U]
    [MulAction (K × J) U] [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    {p : U → X} (hp : IsQuotientCoveringMap p (K × J)) (f : C(X, X)) (L : C(U, U))
    (hf : ∀ z, p (L z) = f (p z))
    (he : ∀ (g : K × J) z, L (g • z) = (α g.1, g.2) • L z) :
    Lefschetz.number f = ((surfaceTrace K F₀ F₁ F₂ *
      surfaceTrace J LinearMap.id LinearMap.id LinearMap.id : ℤ) : ℚ) := by
  have := hp.toContinuousConstSMul
  have : ∀ n, Finite ((resolution K J hk hj).C n) := Product.finite K J hk hj
  rw [formula hp (φ := α.toMonoidHom.prodMap (MonoidHom.id J)) L he f hf _
    (firstLift K J hk hj α F₀ F₁ F₂ ha h₁ h₂ e₀ e₁ e₂) 4 (Product.empty K J hk hj),
    ← product_trace K J F₀ F₁ F₂]
  simp only [alternating, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
    firstLift_trace, Int.cast_add, Int.cast_sub]
  ring

assert_standard_axioms surface_lefschetz

end TopologyByExample.TriangleGroups.Dual
