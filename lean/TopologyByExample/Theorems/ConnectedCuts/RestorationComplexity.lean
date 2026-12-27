/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RestorationFamily

/-!
# Descriptive bounds for the restoration alternative

If the family of nonsmall restorations is an ultrafilter, its
complement is the continuous inverse image under a flip, so the
family is Δ¹₂. In the free case it lacks the Baire property.
Consequently the Baire property forces the two-core alternative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory
open Conj5Restoration

open _root_.TopologyByExample.ConnectedCuts.Cube

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  {Y D : Set X} {U : Ultrafilter D}

theorem restorations_delta12 (hY : MeasurableSet[borel X] Y) (hD : D.Countable)
    (hDY : D ⊆ Y) (ht : IsTotallyDisconnected (Y \ D))
    (hU : ∀ A : Set D, A ∈ U ↔ ¬ Conj5Restoration.Small (restore Y D A)) :
    Delta12 (restorations Y D) := by
  have := hD.to_subtype
  have : PolishSpace (D → Bool) := by constructor
  have hp := restorations_pi12 hY hD hDY ht
  rw [restorations_eq_family hU] at hp ⊢
  have hc := hp.preimage (flip_continuous ∅)
  rw [flip_compl, Pi12, compl_compl] at hc
  exact ⟨hc, hp⟩

omit [PolishSpace X] [BiconnectedSpace X] in
theorem restorations_not_baire (hfree : (U : Filter D) ≤ Filter.cofinite)
    (hU : ∀ A : Set D, A ∈ U ↔ ¬ Conj5Restoration.Small (restore Y D A)) :
    ¬ BaireMeasurableSet (restorations Y D) := by
  rw [restorations_eq_family hU]
  exact not_baire_of_free hfree

theorem two_cores_of_baire (hY : Good Y) (hD : D.Countable) (hDY : D ⊆ Y)
    (ht : IsTotallyDisconnected (Y \ D)) (hb : BaireMeasurableSet (restorations Y D)) :
    TwoCores (X := X) := by
  by_contra hn
  obtain ⟨U, hf, hu⟩ := exists_restoration_ultrafilter hn hY hD hDY ht
  exact restorations_not_baire hf hu hb

/-- In the absence of two disjoint countable cores the restoration
family must be a Δ¹₂ free ultrafilter without the Baire property. -/
theorem restoration_alternative (hY : Good Y) (hD : D.Countable) (hDY : D ⊆ Y)
    (ht : IsTotallyDisconnected (Y \ D)) :
    TwoCores (X := X) ∨ (Delta12 (restorations Y D) ∧
      ¬ BaireMeasurableSet (restorations Y D) ∧
      ∃ U : Ultrafilter D, (U : Filter D) ≤ Filter.cofinite ∧
        ∀ A : Set D, A ∈ U ↔ ¬ Conj5Restoration.Small (restore Y D A)) := by
  by_cases hn : TwoCores (X := X)
  · exact .inl hn
  obtain ⟨U, hf, hu⟩ := exists_restoration_ultrafilter hn hY hD hDY ht
  have hm : MeasurableSet[borel X] Y := by
    let := borel X
    have : BorelSpace X := ⟨rfl⟩
    exact hY.1.measurableSet
  exact .inr ⟨restorations_delta12 hm hD hDY ht hu, restorations_not_baire hf hu, U, hf, hu⟩

end Components

end TopologyByExample.ConnectedCuts
