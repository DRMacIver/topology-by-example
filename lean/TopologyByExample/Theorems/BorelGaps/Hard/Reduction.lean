/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Complexity
public import TopologyByExample.Theorems.BorelGaps.Hard.Witness
public import TopologyByExample.Theorems.BorelGaps.Hard.Trace

/-!
# Coanalytic hardness from a refinement

Apply the finite-to-one labelling to a continuously varying tree testing
membership in an analytic set. A branch prevents orthogonality. In its
absence the diagonal union condition ensures orthogonality, so this
reduces the complement of the analytic set to the orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

open Direct.Hard

private abbrev Code := ℕ → ℕ

private theorem trees_of_analytic {A : Set Code} (ha : AnalyticSet A) :
    ∃ T : Code → Set (List ℕ), (∀ s, IsClopen {u | s ∈ T u}) ∧
      (∀ u s m, m :: s ∈ T u → s ∈ T u) ∧
      ∀ u, u ∈ A ↔ ∃ p, ∀ n, node p n ∈ T u := by
  obtain ⟨Y, t, hp, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  rw [← he]
  cases isEmpty_or_nonempty Y
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isClopen_empty, by simp, by simp⟩
  obtain ⟨h, hh, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  have hr : range (g ∘ h) = range g := by rw [range_comp, hs.range_eq, image_univ]
  rw [← hr]
  exact trees_of_continuous (hg.comp hh)

/-- Each label requires only the tests at its finitely many occurrences. -/
private theorem continuous_labels {X : Type} {d : List ℕ → X}
    (hd : ∀ x, (d ⁻¹' {x}).Finite) {T : Code → Set (List ℕ)}
    (ht : ∀ s, IsClopen {u | s ∈ T u}) :
    ∃ v : Code → X → Bool, Continuous v ∧ ∀ u, {x | v u x = true} = d '' T u := by
  classical
  let v (u : Code) (x : X) := decide (x ∈ d '' T u)
  refine ⟨v, ?_, fun u ↦ by ext; simp [v]⟩
  refine continuous_pi fun x ↦ ?_
  rw [continuous_bool_rng true]
  have he : (fun u ↦ v u x) ⁻¹' {true} = ⋃ s ∈ d ⁻¹' {x}, {u | s ∈ T u} := by
    ext u
    simp [v, mem_image, and_comm]
  rw [he]
  exact (hd x).isClopen_biUnion fun s _ ↦ ht s

/-- A tree witness makes the orthogonal coanalytic-hard. This direction
uses no definability hypothesis on either family. -/
public theorem TreeWitness.hard {X : Type} {I : Set (Set X)} (h : TreeWitness I) :
    ∀ A : Set (ℕ → ℕ), AnalyticSet Aᶜ → Control.Reduces A (incidence (orth I)) := by
  obtain ⟨d, hi, -, hl⟩ := h
  have hd (x) : (d ⁻¹' {x}).Finite := (finite_singleton x).preimage hi.injOn
  intro A ha
  obtain ⟨T, ht, hp, hb⟩ := trees_of_analytic ha
  obtain ⟨v, hv, he⟩ := continuous_labels hd ht
  refine ⟨v, hv, ?_⟩
  ext u
  change u ∈ A ↔ {x | v u x = true} ∈ orth I
  rw [he, hl _ (hp u), ← hb u, mem_compl_iff, not_not]

end TopologyByExample.Alpha.Transversal.Separation
