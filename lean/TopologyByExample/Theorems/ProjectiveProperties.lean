/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.FunctionallyCountable
public import TopologyByExample.Theorems.HurewiczPowers

/-!
# Testing a property on separable metrizable images

One common quantifier handles five projective properties. It suffices to
use targets in the first universe, since separable metrizable spaces embed
in the countable cube. No separation assumption is made on the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open CoverGames SelectionPrinciples

/-- All separable metrizable continuous images have property P. -/
@[expose] def Projectively (P : ∀ Y : Type, [TopologicalSpace Y] → Prop)
    (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [SeparableSpace Y] [MetrizableSpace Y],
    ∀ f : X → Y, Continuous f → Surjective f → P Y

/-- All separable metrizable images are σ-compact. -/
abbrev ProjectivelySigmaCompact := Projectively @SigmaCompactSpace

/-- All separable metrizable images are Menger. -/
abbrev ProjectivelyMenger :=
  Projectively (fun Y _ ↦ Wins .point .fin .sequence Y)

/-- All separable metrizable images are Rothberger. -/
abbrev ProjectivelyRothberger :=
  Projectively (fun Y _ ↦ Wins .point .one .sequence Y)

/-- All separable metrizable images are Hurewicz. -/
abbrev ProjectivelyHurewicz := Projectively @Hurewicz

/-- All separable metrizable images have the Gerlits–Nagy γ property. -/
abbrev ProjectivelyGamma := Projectively @OmegaGamma

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Projectively

variable {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- Continuous surjections preserve projective properties. -/
theorem image (h : Projectively P X) {p : X → Y}
    (hc : Continuous p) (hs : Surjective p) : Projectively P Y :=
  fun Z _ _ _ f hf hsf ↦ h Z (f ∘ p) (hf.comp hc) (hsf.comp hs)

/-- A projective property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : Projectively P X ↔ Projectively P Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- Test a map with its image as codomain. -/
theorem range_image (h : Projectively P X) {Z : Type} [TopologicalSpace Z]
    [SeparableSpace Z] [MetrizableSpace Z] {f : X → Z} (hf : Continuous f) :
    P (range f) := by
  let := metrizableSpaceMetric Z
  exact h _ _ hf.rangeFactorization rangeFactorization_surjective

/-- An inducing surjection does not change the separable metrizable images. -/
theorem induced_iff {p : X → Y} (hp : IsInducing p) (hs : Surjective p) :
    Projectively P X ↔ Projectively P Y := by
  refine ⟨fun h ↦ h.image hp.continuous hs, fun h Z _ _ _ f hf hsf ↦ ?_⟩
  obtain ⟨g, hg, rfl⟩ := factor_through_inducing hp hs hf
  exact h Z g hg (Surjective.of_comp hsf)

/-- Passing to the Kolmogorov quotient retains exactly the same test spaces. -/
theorem quotient_iff : Projectively P (SeparationQuotient X) ↔ Projectively P X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- A nonempty second factor allows projection onto the first. -/
theorem factor [Nonempty Y] (h : Projectively P (X × Y)) : Projectively P X :=
  h.image continuous_fst Prod.fst_surjective

/-- Constant functions witness surjectivity of evaluation. -/
theorem target [Nonempty X] (h : Projectively P (PointwiseFunctionSpace X Y)) :
    Projectively P Y :=
  h.image ((continuous_apply (Classical.arbitrary X)).comp
    PointwiseFunctionSpace.isEmbedding_toFun.continuous)
    fun y ↦ ⟨⟨ContinuousMap.const X y⟩, rfl⟩

/-- Restricting the countable power to coordinate zero preserves every projective property. -/
theorem of_power (h : Projectively P (ℕ → X)) : Projectively P X :=
  h.image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

end Projectively

end TopologyByExample
