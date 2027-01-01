/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Selector.Choice

/-!
# A Borel transversal of the occupied columns

Selecting at most one point of each column preserves the whole support.
This is useful when a finite support condition is the only obstruction
to membership in an ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

/-- Choose a point of each nonempty section measurably. Neither the individual
columns nor the set of occupied columns has to be nonempty. -/
theorem exists_measurable_transversal {ι : Type} (X : ι → Type) [∀ i, Countable (X i)] :
    ∃ F : ((Σ i, X i) → Bool) → (Σ i, X i) → Bool, Measurable F ∧
      ∀ u, codeSet (F u) ⊆ codeSet u ∧
        (∀ i, (Sigma.mk i ⁻¹' codeSet (F u)).Subsingleton) ∧
        Sigma.fst '' codeSet (F u) = Sigma.fst '' codeSet u := by
  have hm (i) (x : X i) : Measurable fun u : X i → Bool ↦ x ∈ codeSet u :=
    (show Measurable fun u : X i → Bool ↦ u x from measurable_pi_apply x).eq_const true
  choose T ht hp using fun i ↦ exists_measurable_first (s := codeSet) (hm i)
  let A (u : (Σ i, X i) → Bool) := {z : Σ i, X i | z.2 ∈ T z.1 (u ∘ Sigma.mk z.1)}
  have ha (z) : Measurable fun u ↦ z ∈ A u :=
    (ht z.1 z.2).comp (measurable_code_precomp _)
  obtain ⟨F, hf, he⟩ := exists_measurable_code ha
  refine ⟨F, hf, fun u ↦ ?_⟩
  rw [he]
  have hs : A u ⊆ codeSet u := fun z hz ↦ (hp z.1 (u ∘ Sigma.mk z.1)).1 hz
  refine ⟨hs, fun i ↦ (hp i (u ∘ Sigma.mk i)).2.1, (image_mono hs).antisymm ?_⟩
  rintro _ ⟨⟨i, x⟩, hx, rfl⟩
  obtain ⟨y, hy⟩ := (hp i (u ∘ Sigma.mk i)).2.2 ⟨x, hx⟩
  exact ⟨⟨i, y⟩, hy, rfl⟩

end TopologyByExample.Alpha.Transversal.Separation
