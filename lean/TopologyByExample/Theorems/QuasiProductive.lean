/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Theorems.ProductiveCH
public import TopologyByExample.Theorems.QuasiGDelta
public import TopologyByExample.Theorems.QuasiAnalytic

/-!
# Productive Lindelöfness of quasi-Polish spaces

Testing all quasi-Polish spaces is equivalent to testing just Baire space.
The continuum hypothesis gives a negative answer to both tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function TopologicalSpace

namespace TopologyByExample

universe u

/-- A positive answer for Baire space passes to every quasi-Polish space. -/
theorem QuasiPolishSpace.productivelyLindelof_of_baire {X : Type*} [TopologicalSpace X]
    (h : QuasiPolishSpace X) (hp : ProductivelyLindelof (ℕ → ℕ)) :
    ProductivelyLindelof X := by
  cases isEmpty_or_nonempty X
  · intro Y _ _
    infer_instance
  obtain ⟨g, hg, hs⟩ := h.exists_nat_nat_continuous_surjective
  exact hp.image hg hs

/-- Testing productive Lindelöfness on Baire space suffices in every universe. -/
theorem QuasiPolishSpace.all_productivelyLindelof_iff :
    (∀ (X : Type u) [TopologicalSpace X], QuasiPolishSpace X → ProductivelyLindelof X) ↔
      ProductivelyLindelof (ℕ → ℕ) := by
  refine ⟨fun h ↦ ?_, fun h _ _ hx ↦ hx.productivelyLindelof_of_baire h⟩
  let e := Homeomorph.ulift.{u} (X := ℕ → ℕ)
  have hq : QuasiPolishSpace (ℕ → ℕ) := .of_polish ⟨inferInstance, inferInstance⟩
  exact (ProductivelyLindelof.invariant e).mp (h _ ((QuasiPolishSpace.invariant e).mpr hq))

/-- The test in the order of factors used in Michael's product problem.
The Lindelöf partner may have arbitrary separation properties. -/
theorem QuasiPolishSpace.all_productivelyLindelof_iff_products :
    (∀ (X : Type u) [TopologicalSpace X], QuasiPolishSpace X → ProductivelyLindelof X) ↔
      ∀ (Y : Type) [TopologicalSpace Y] [LindelofSpace Y], LindelofSpace (Y × (ℕ → ℕ)) := by
  rw [all_productivelyLindelof_iff]
  constructor
  · intro h Y _ _
    have : LindelofSpace ((ℕ → ℕ) × Y) := h.prod_lindelof
    exact LindelofSpace.of_continuous_surjective (Homeomorph.prodComm _ _).continuous
      (Homeomorph.prodComm _ _).surjective
  · intro h Y _ _
    have := h Y
    exact LindelofSpace.of_continuous_surjective (Homeomorph.prodComm _ _).continuous
      (Homeomorph.prodComm _ _).surjective

open Cardinal

/-- Under CH every separable metrizable image of a productively Lindelöf space
is σ-compact, which rules out the identity on Baire space. -/
theorem BaireSpace.not_productivelyLindelof_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ProductivelyLindelof (ℕ → ℕ) :=
  fun h ↦ BaireSpace.not_sigmaCompactSpace
    (ProductivelyLindelof.projectivelySigmaCompact_of_ch hch h
      (ℕ → ℕ) id continuous_id surjective_id)

/-- Under CH the universal assertion for quasi-Polish spaces fails. -/
theorem QuasiPolishSpace.not_all_productivelyLindelof_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ (∀ (X : Type u) [TopologicalSpace X], QuasiPolishSpace X → ProductivelyLindelof X) :=
  all_productivelyLindelof_iff.not.mpr (BaireSpace.not_productivelyLindelof_of_ch hch)

end TopologyByExample
