/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupSquareProduct
public import TopologyByExample.Spaces.CWFrameNumbers
import all TopologyByExample.Spaces.CWFrameLift

/-!
# Four cup-square evaluations and their transport

Use the product maps into the four-square complex to evaluate the natural
square operation. For a second space mapping to this one by a homology
equivalence, lift the four product classes in homology. All evaluations
hold on the lifted classes and yield the quadratic identities for every
self-map of this second space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder McCord SquareTrace Topology CupPower

attribute [local instance] positive_nonempty

/-- The chosen directions evaluate cup squares on four simultaneous test classes. -/
theorem square_values (z : SingularHomology ℚ S 2) :
    ∃ w : Fin 4 → SingularHomology ℚ Positive 4,
      ∀ (l : SingularHomology ℚ Positive 2 →ₗ[ℚ] ℚ) i,
        power even_two l 2 (w i) = 2 * l (liftV z i) ^ 2 := by
  have := simpleS
  have : PathConnectedSpace (Realization S) := Realization.weakComparison.pathConnectedSpace_iff.mpr
    (IsUpperSet.WithUpperSetHomeomorph.symm.surjective.pathConnectedSpace
      IsUpperSet.WithUpperSetHomeomorph.symm.continuous)
  have := vanishS ℚ 1 le_rfl (by decide)
  have h₁ : Subsingleton (SingularHomology ℚ (Realization S) 1) :=
    (toModel_bijective (P := S) 1).injective.subsingleton
  obtain ⟨x, hx⟩ := (toModel_bijective (P := S) 2).surjective z
  let b := Realization.vertex o
  choose k hk using lift_square
  have he (i : Fin 4) :
      singularHomologyMap ℚ ((k i).comp (alongSecond b)) 2 =
        singularHomologyMap ℚ ((k i).comp (alongFirst b)) 2 := by
    ext y
    exact (hk i y).2.trans (hk i y).1.symm
  obtain ⟨w, hw⟩ := square_product h₁ b x
  refine ⟨fun i ↦ singularHomologyMap ℚ (k i) 4 w, fun l i ↦ ?_⟩
  rw [hw Positive (k i) (he i), (hk i x).1, hx]

variable {X : Type} [TopologicalSpace X] [Nonempty X]
  (p : C(X, Positive)) (e : SingularHomology ℚ X 2 ≃ₗ[ℚ] SingularHomology ℚ Positive 2)
  (he : ∀ x, e x = singularHomologyMap ℚ p 2 x)
  (hs : Function.Surjective (singularHomologyMap ℚ p 4))

include he hs

/-- Transfer the cup-square evaluations to lifted homology classes. -/
theorem pullback_values (z : SingularHomology ℚ S 2) :
    ∃ w : Fin 4 → SingularHomology ℚ X 4, ∀ (l : SingularHomology ℚ X 2 →ₗ[ℚ] ℚ) i,
      power even_two l 2 (w i) = 2 * l (e.symm (liftV z i)) ^ 2 := by
  obtain ⟨w, hw⟩ := square_values z
  choose v hv using fun i ↦ hs (w i)
  refine ⟨v, fun l i ↦ ?_⟩
  let a := l.comp e.symm.toLinearMap
  have ha : a.comp (singularHomologyMap ℚ p 2).hom = l := by
    refine LinearMap.ext fun y ↦ ?_
    change l (e.symm (singularHomologyMap ℚ p 2 y)) = _
    rw [← he, e.symm_apply_apply]
  have h := power_natural even_two a 2 p (v i)
  change power even_two a 2 (singularHomologyMap ℚ p 4 (v i)) = _ at h
  rw [hv, ha, hw] at h
  exact h.symm

/-- The same degree-four functional tests the four classes both before and
after applying the self-map. -/
theorem pullback_eval (z : SingularHomology ℚ S 2) (f : C(X, X)) :
    ∃ w : Fin 4 → SingularHomology ℚ X 4, ∀ l : SingularHomology ℚ X 2 →ₗ[ℚ] ℚ,
      ∃ m : SingularHomology ℚ X 4 →ₗ[ℚ] ℚ,
        (∀ i, m (w i) = 2 * l (e.symm (liftV z i)) ^ 2) ∧
        (∀ i, m (singularHomologyMap ℚ f 4 (w i)) =
          2 * l (singularHomologyMap ℚ f 2 (e.symm (liftV z i))) ^ 2) := by
  obtain ⟨w, hw⟩ := pullback_values p e he hs z
  exact ⟨w, fun l ↦ ⟨power even_two l 2, hw l, fun i ↦
    (power_natural even_two l 2 f (w i)).trans (hw _ i)⟩⟩

end TopologyByExample.CWFrame
