/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
import Mathlib.Tactic.TypeStar

/-!
# Pairs of maps inducing inverse bijections of open sets

A space and its Kolmogorov quotient have the same open sets: the quotient map and a section of it
pull open sets back and forth, and the two operations are inverse to each other. `SameOpens f g`
records this symmetric situation. A property that passes along one such pair passes back along the
swapped pair, so a single one-directional argument proves that it is a property of the Kolmogorov
quotient (`SameOpens.iff_quotient`).

We also record that the indiscrete products and the single-point blow-ups have the same Kolmogorov
quotient as the original space, which is the original space itself when that is T₀.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

universe u

namespace TopologyByExample

/-- The continuous maps `f` and `g` pull open sets back and forth, inversely to each other. -/
structure SameOpens {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (g : Y → X) : Prop where
  /-- The first map is continuous. -/
  left : Continuous f
  /-- The second map is continuous. -/
  right : Continuous g
  /-- Going to `X` and back fixes the open sets of `Y`. -/
  preimage_right : ∀ U : Set Y, IsOpen U → g ⁻¹' (f ⁻¹' U) = U
  /-- Going to `Y` and back fixes the open sets of `X`. -/
  preimage_left : ∀ U : Set X, IsOpen U → f ⁻¹' (g ⁻¹' U) = U

namespace SameOpens

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}

theorem symm (h : SameOpens f g) : SameOpens g f :=
  ⟨h.right, h.left, h.preimage_left, h.preimage_right⟩

/-- Going to `X` and back fixes the closed sets of `Y`. -/
theorem preimage_closed (h : SameOpens f g) {C : Set Y} (hC : IsClosed C) :
    g ⁻¹' (f ⁻¹' C) = C :=
  compl_injective (h.preimage_right Cᶜ hC.isOpen_compl)

/-- A point is topologically indistinguishable from its image under the composite. -/
theorem inseparable (h : SameOpens f g) (y : Y) : Inseparable (f (g y)) y :=
  inseparable_iff_forall_isOpen.mpr fun U hU ↦ Set.ext_iff.mp (h.preimage_right U hU) y

theorem isInducing (h : SameOpens f g) : IsInducing f :=
  ⟨TopologicalSpace.ext_iff.mpr fun U ↦
    ⟨fun hU ↦ ⟨g ⁻¹' U, hU.preimage h.right, h.preimage_left U hU⟩,
      fun ⟨_, hV, he⟩ ↦ he ▸ hV.preimage h.left⟩⟩

/-- Openness can be tested after pulling back a saturated set. -/
theorem isOpen_preimage_iff (h : SameOpens f g) {V : Set Y} (hV : g ⁻¹' (f ⁻¹' V) = V) :
    IsOpen (f ⁻¹' V) ↔ IsOpen V :=
  ⟨fun ho ↦ hV ▸ ho.preimage h.right, fun ho ↦ ho.preimage h.left⟩

theorem closure_preimage (h : SameOpens f g) (A : Set Y) :
    closure (g '' A) = f ⁻¹' closure A := by
  apply subset_antisymm
  · refine closure_minimal ?_ (isClosed_closure.preimage h.left)
    rintro _ ⟨a, ha, rfl⟩
    exact ((h.inseparable a).mem_closed_iff isClosed_closure).mpr (subset_closure ha)
  · have hc : IsClosed (g ⁻¹' closure (g '' A)) := isClosed_closure.preimage h.right
    have hs : closure A ⊆ g ⁻¹' closure (g '' A) :=
      closure_minimal (fun a ha ↦ subset_closure (mem_image_of_mem g ha)) hc
    exact (preimage_mono hs).trans (h.symm.preimage_closed isClosed_closure).subset

/-- The quotient map onto the Kolmogorov quotient and a section of it. -/
theorem quotient (X : Type*) [TopologicalSpace X] :
    SameOpens (SeparationQuotient.mk : X → SeparationQuotient X)
      KolmogorovQuotient.mkSection where
  left := SeparationQuotient.continuous_mk
  right := KolmogorovQuotient.continuous_mkSection
  preimage_right U _ := by
    ext a
    simp only [mem_preimage, KolmogorovQuotient.mk_mkSection]
  preimage_left U hU := by
    rw [KolmogorovQuotient.preimage_mkSection_open hU, SeparationQuotient.preimage_image_mk_open hU]

/-- A property passing along every pair of maps with the same open sets holds for a space exactly
when it holds for its Kolmogorov quotient. -/
theorem iff_quotient {P : ∀ (X : Type u) [TopologicalSpace X], Prop}
    (hP : ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X},
      SameOpens f g → P X → P Y) (X : Type u) [TopologicalSpace X] :
    P (SeparationQuotient X) ↔ P X :=
  ⟨hP (quotient X).symm, hP (quotient X)⟩

end SameOpens

/-- The indiscrete products and the single-point blow-ups have the same Kolmogorov quotient as the
original space. -/
theorem blowUps_separationQuotient (X : Type u) [TopologicalSpace X] :
    Nonempty (SeparationQuotient (IndiscreteDouble X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (IndiscreteCountableProd X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (IndiscreteContinuumProd X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (IndiscretePowerProd X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (IndiscreteSuperProd X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (SinglePointBlowUp X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (SinglePointCountableBlowUp X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (SinglePointContinuumBlowUp X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (SinglePointPowerBlowUp X) ≃ₜ SeparationQuotient X) ∧
    Nonempty (SeparationQuotient (SinglePointSuperBlowUp X) ≃ₜ SeparationQuotient X) :=
  ⟨⟨IndiscreteDouble.separationQuotientEquiv X⟩, ⟨separationQuotientProdIndiscreteEquiv X _⟩,
    ⟨separationQuotientProdIndiscreteEquiv X _⟩, ⟨separationQuotientProdIndiscreteEquiv X _⟩,
    ⟨separationQuotientProdIndiscreteEquiv X _⟩, ⟨SinglePointBlowUp.separationQuotientEquiv X⟩,
    ⟨SinglePointBlowUpBy.separationQuotientEquiv X _⟩,
    ⟨SinglePointBlowUpBy.separationQuotientEquiv X _⟩,
    ⟨SinglePointBlowUpBy.separationQuotientEquiv X _⟩,
    ⟨SinglePointBlowUpBy.separationQuotientEquiv X _⟩⟩

end TopologyByExample
