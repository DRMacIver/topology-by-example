/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleFinitePowerImages
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Operators.Product

/-!
# The finite-power Hurewicz theorem for bounding scales

The Cantor subspace consisting of a bounding scale and all finite-support
points has the Hurewicz property in every finite power. The continuous-image
proof and the zero-dimensional Lindelöf characterization give the actual
covering property. The previously constructed ZFC scale supplies a witness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Every finite power of the bounding scale plus finite supports is Hurewicz. -/
theorem hurewicz_finite_power {ι : Type} [Finite ι]
    (f : BoundingIndex → ℕ → ℕ) (hf : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : IsUnbounded (range f)) : Hurewicz (ι → withFiniteSupport f) := by
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  exact finite_power_images_bounded f hf hinc hunbounded Ψ hΨ

/-- ZFC supplies an actual increasing scale whose finite-support extension has Hurewicz powers. -/
theorem exists_scale_hurewicz_finite_powers :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) ∧
      ∀ n : ℕ, Hurewicz (Fin n → withFiniteSupport f) := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨f, hf, hi, hu, fun _ ↦ hurewicz_finite_power f hf hi hu⟩

end TopologyByExample.ScaleSets
