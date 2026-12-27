/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarStage
public import TopologyByExample.Spaces.CanjarIndex

/-!
# Adjoining all compact pieces

Centeredness at a limit follows by taking the last of finitely many relevant
stages. This argument does not require regularity of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CardinalCharacteristics

private theorem centered_union {f : Index → Set Bits} {s : Set Index}
    (h : ∀ i ∈ s, Centered (⋃₀ (f '' Iio i) ∪ f i)) : Centered (⋃₀ (f '' s)) := by
  classical
  apply centered_of_common
  intro t ht hts m
  rcases t.eq_empty_or_nonempty with he | hne
  · exact ⟨m, le_rfl, fun _ hx ↦ absurd (he ▸ hx) (notMem_empty _)⟩
  have hex (x : t) : ∃ i ∈ s, x.val ∈ f i := by
    obtain ⟨_, ⟨i, hi, rfl⟩, hx⟩ := hts x.property
    exact ⟨i, hi, hx⟩
  choose g hg hx using hex
  let _ : Fintype t := ht.fintype
  obtain ⟨a, ha⟩ := hne
  obtain ⟨z, -, hz⟩ := Finset.exists_max_image Finset.univ g
    ⟨⟨a, ha⟩, Finset.mem_univ _⟩
  obtain ⟨p, hp, hpc⟩ := h _ (hg z)
  apply common hp ht _ m
  intro x hxt
  let y : t := ⟨x, hxt⟩
  rcases (hz y (Finset.mem_univ _)).lt_or_eq with hlt | he
  · exact hpc (Or.inl ⟨_, ⟨g y, hlt, rfl⟩, hx y⟩)
  · exact hpc (Or.inr (show x ∈ f (g z) by rw [← he]; exact hx y))

/-- Under equality of the dominating number and the continuum one can
handle a continuum-sized sequence of arrays in one free ultrafilter. -/
theorem resolve_all (hd : dominatingNumber = 𝔠) (V : Index → Screens) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ ∀ i, Resolves (V i) (members p) := by
  let P (i : Index) (C : Set (Set Bits)) (K : Set Bits) : Prop :=
    (∀ L ∈ C, IsClosed L) → Centered (⋃₀ C) →
      IsClosed K ∧ Centered (⋃₀ C ∪ K) ∧ Resolves (V i) K
  have hs (i : Index) (C : Set (Set Bits)) (hC : #C < 𝔠) : ∃ K, P i C K := by
    by_cases hc : ∀ L ∈ C, IsClosed L
    · by_cases h : Centered (⋃₀ C)
      · obtain ⟨K, hK⟩ := extend (hC.trans_eq hd.symm) hc h (V i)
        exact ⟨K, fun _ _ ↦ hK⟩
      · exact ⟨∅, fun _ he ↦ (h he).elim⟩
    · exact ⟨∅, fun he ↦ (hc he).elim⟩
  obtain ⟨f, hf⟩ := by_steps P hs
  have h (i : Index) : IsClosed (f i) ∧ Centered (⋃₀ (f '' Iio i) ∪ f i) ∧
      Resolves (V i) (f i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine hf i ?_ (centered_union fun j hj ↦ (ih j hj).2.1)
      rintro _ ⟨j, hj, rfl⟩
      exact (ih j hj).1
  obtain ⟨p, hp, hpc⟩ := centered_union (s := univ) (f := f) fun i _ ↦ (h i).2.1
  have hmem (i) : f i ⊆ members p := fun _ hx ↦ hpc ⟨_, ⟨i, mem_univ _, rfl⟩, hx⟩
  refine ⟨p, hp, fun i ↦ ?_⟩
  rcases (h i).2.2 with ⟨x, hx, hx'⟩ | ⟨g, hg⟩
  · exact Or.inl ⟨x, hmem i hx, hx'⟩
  · exact Or.inr ⟨g, hg.trans (hmem i)⟩

end TopologyByExample.Canjar
