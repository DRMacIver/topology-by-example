/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Complexity
public import TopologyByExample.Theorems.BorelGaps.Hard.Labels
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

namespace TopologyByExample.Alpha.Transversal.Separation.Direct

open Hard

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

/-- If admissible pairs can always be refined by fixing a fresh label
and the next digit, with diagonal unions on the resulting sequence of
ground sets, every coanalytic set on Baire space continuously reduces
to the orthogonal of the presented family. -/
public theorem hard_of_refinement {X : Type} [Countable X] {f : (ℕ → ℕ) → Set X}
    (hf : ∀ x, IsClosed {a | x ∈ f a}) (P : Set (ℕ → ℕ) → Set X → Prop)
    (h₀ : ∃ U K, P U K) (hn : ∀ U K, P U K → U.Nonempty)
    (hs : ∀ U K, P U K → ∀ L : Set X, L.Finite → ∀ n : ℕ,
      ∃ d ∈ K, d ∉ L ∧ ∃ (k : ℕ) (D : ℕ → Set X),
        (∀ m, D m ⊆ K ∧ P {a ∈ U | a n = k ∧ d ∈ f a} (D m)) ∧
        ∀ B : ℕ → Set X, (∀ m, B m ∈ orth (range f)) → (∀ m, B m ⊆ D m) →
          insert d (⋃ m, B m) ∈ orth (range f)) :
    ∀ A : Set (ℕ → ℕ), MeasureTheory.AnalyticSet Aᶜ →
      Control.Reduces A (incidence (orth (range f))) := by
  obtain ⟨d, hd, hl⟩ := exists_labels hf P h₀ hn hs
  intro A ha
  obtain ⟨T, ht, hp, hb⟩ := trees_of_analytic ha
  obtain ⟨v, hv, he⟩ := continuous_labels hd ht
  refine ⟨v, hv, ?_⟩
  ext u
  change u ∈ A ↔ {x | v u x = true} ∈ orth (range f)
  rw [he, hl _ (hp u), ← hb u, mem_compl_iff, not_not]

end TopologyByExample.Alpha.Transversal.Separation.Direct
