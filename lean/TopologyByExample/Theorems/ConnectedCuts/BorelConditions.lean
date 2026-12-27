/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Projective

/-!
# Pointwise Borel conditions

Countably many Borel conditions still give a Borel condition. Requiring
a joint Borel predicate to hold at every point of a Polish space gives
a coanalytic condition on its parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

open MeasureTheory TopologicalSpace

namespace TopologyByExample.DescriptiveSetTheory

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem borel_preimage {A : Set X} (h : MeasurableSet[borel X] A) {f : Y → X}
    (hf : Continuous f) : MeasurableSet[borel Y] (f ⁻¹' A) := by
  let := borel X
  let := borel Y
  have : BorelSpace X := ⟨rfl⟩
  have : BorelSpace Y := ⟨rfl⟩
  exact h.preimage hf.measurable

theorem borel_closed {A : Set X} (h : IsClosed A) : MeasurableSet[borel X] A := by
  let := borel X
  have : BorelSpace X := ⟨rfl⟩
  exact h.measurableSet

theorem borel_forall [Countable ι] {P : X → ι → Prop}
    (h : ∀ i, MeasurableSet[borel X] {x | P x i}) :
    MeasurableSet[borel X] {x | ∀ i, P x i} := by
  rw [ofPred_forall]
  exact MeasurableSet.iInter h

theorem borel_exists [Countable ι] {P : X → ι → Prop}
    (h : ∀ i, MeasurableSet[borel X] {x | P x i}) :
    MeasurableSet[borel X] {x | ∃ i, P x i} := by
  rw [ofPred_exists]
  exact MeasurableSet.iUnion h

variable [PolishSpace X] [PolishSpace Y]

theorem borel_coanalytic {A : Set X} (h : MeasurableSet[borel X] A) : AnalyticSet Aᶜ := by
  let := borel X
  have : BorelSpace X := ⟨rfl⟩
  exact h.compl.analyticSet

theorem coanalytic_forall {P : X → Y → Prop}
    (h : MeasurableSet[borel (X × Y)] {p : X × Y | P p.1 p.2}) :
    AnalyticSet {x | ∀ y, P x y}ᶜ := by
  have he : {x | ∀ y, P x y}ᶜ = Prod.fst '' {p : X × Y | P p.1 p.2}ᶜ := by
    ext x
    simp
  rw [he]
  exact (borel_coanalytic h).image_of_continuous continuous_fst

theorem Pi12.of_coanalytic {A : Set X} (h : AnalyticSet Aᶜ) : Pi12 A := by
  obtain ⟨P, t, hp, f, hf, hr⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  refine ⟨P, t, {z | f z.2 = z.1}, hp, borel_coanalytic (borel_closed
    (isClosed_eq (hf.comp continuous_snd) continuous_fst)), ?_⟩
  intro x
  rw [← hr]
  rfl

end TopologyByExample.DescriptiveSetTheory
