/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacterDuality
import Mathlib.Algebra.Category.Grp.Injective

/-!
# Lifting the exponential through an infinite-order character

An infinite-order character of a compact abelian group generates a copy of the integers
in the discrete dual. Extend its integer coordinate to a real homomorphism by divisibility.
The exponentials of multiples of that homomorphism define the required curve by duality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.TorusRigidity

private theorem real_coordinate {D : Type*} [CommGroup D] {a : D}
    (ha : Injective fun k : ℤ ↦ a ^ k) :
    ∃ ℓ : Additive D →+ ℝ, ℓ (Additive.ofMul a) = 1 := by
  let i : ℤ →+ Additive D := {
    toFun k := Additive.ofMul (a ^ k)
    map_zero' := congrArg Additive.ofMul (zpow_zero a)
    map_add' m n := congrArg Additive.ofMul (zpow_add a m n) }
  have hi : Injective i := fun m n h ↦ ha (congrArg Additive.toMul h)
  obtain ⟨ℓ, hℓ⟩ := (Module.Baer.of_divisible ℝ).extension_property_addMonoidHom
    i hi (Int.castRingHom ℝ).toAddMonoidHom
  refine ⟨ℓ, ?_⟩
  have he := DFunLike.congr_fun hℓ 1
  change ℓ (Additive.ofMul (a ^ (1 : ℤ))) = ((1 : ℤ) : ℝ) at he
  simpa using he

variable {A : Type*} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
    [CompactSpace A] [T2Space A]

private theorem eval_embed :
    IsEmbedding (fun a : A ↦ fun χ : A →ₜ* Circle ↦ χ a) := by
  refine (Continuous.isClosedEmbedding (continuous_pi fun χ ↦ χ.continuous) ?_).isEmbedding
  intro a b h
  apply CompactAbelian.evaluation_bijective.injective
  exact PontryaginDual.ext fun χ ↦ congrFun h χ

/-- An infinite-order character lifts the real exponential along a curve through the identity. -/
theorem exists_character_curve {α : A →ₜ* Circle} (hα : Injective fun k : ℤ ↦ α ^ k) :
    ∃ s : C(ℝ, A), s 0 = 1 ∧ ∀ t, α (s t) = Circle.exp t := by
  obtain ⟨ℓ, hℓ⟩ := real_coordinate hα
  let p (t : ℝ) : (A →ₜ* Circle) →* Circle := {
    toFun β := Circle.exp (t * ℓ (Additive.ofMul β))
    map_one' := by
      change Circle.exp (t * ℓ 0) = 1
      simp
    map_mul' β γ := by
      change Circle.exp (t * ℓ (Additive.ofMul β + Additive.ofMul γ)) = _
      rw [map_add, mul_add, Circle.exp_add] }
  choose s hs using fun t ↦ CompactAbelian.exists_evaluation (p t)
  have h (t : ℝ) (β : A →ₜ* Circle) :
      β (s t) = Circle.exp (t * ℓ (Additive.ofMul β)) := (hs t β).symm
  have hc : Continuous s := by
    rw [eval_embed.continuous_iff]
    apply continuous_pi
    intro β
    change Continuous (fun t ↦ β (s t))
    simp_rw [h]
    fun_prop
  refine ⟨⟨s, hc⟩, eval_embed.injective ?_, fun t ↦ ?_⟩
  · funext β
    change β (s 0) = β 1
    simp [h]
  · change α (s t) = _
    rw [h, hℓ, mul_one]

end TopologyByExample.TorusRigidity
