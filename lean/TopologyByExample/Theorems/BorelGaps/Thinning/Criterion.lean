/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Parameters

/-!
# Countable containment and diagonal unions

For a bipolar family I presented on Baire space, consider a second
ideal H containing every singleton. The members of the orthogonal
can be covered individually by a countable list from H exactly when
no ultrafilter avoiding H admits diagonal unions for the orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} [Countable X] {I : Set (Set X)} {H : Order.Ideal (Set X)}

/-- Pass from infinitely many hits to containment in one term.
Singletons make the containment exact even for finite sets. -/
private theorem cover_of_hits (hs : ∀ x : X, ({x} : Set X) ∈ H)
    {L : Set (Set X)} (hl : L.Countable) (hm : ∀ V ∈ L, V ∈ H)
    (hit : ∀ A ∈ orth I, A.Infinite → ∃ V ∈ L, (A ∩ V).Infinite) :
    ∃ E : ℕ → Set X, Monotone E ∧ (∀ n, E n ∈ H) ∧ ∀ A ∈ orth I, ∃ n, A ⊆ E n := by
  let S := insert (∅ : Set X) (L ∪ range fun x : X ↦ ({x} : Set X))
  have hc : S.Countable := (hl.union (countable_range _)).insert _
  obtain ⟨e, he⟩ := hc.exists_eq_range (insert_nonempty _ _)
  have hsub (n) : e n ∈ H := by
    have hv : e n ∈ S := he ▸ mem_range_self n
    rcases hv with h | h | ⟨x, h⟩
    · rw [h]
      exact H.bot_mem
    · exact hm _ h
    · exact h ▸ hs x
  let E (n : ℕ) := ⋃ j ≤ n, e j
  have hmono : Monotone E := fun _ _ hij ↦ iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩
  have hE (V : Set X) (hv : V ∈ S) : ∃ n, V ⊆ E n := by
    obtain ⟨n, rfl⟩ := he.subset hv
    exact ⟨n, subset_iUnion₂_of_subset n le_rfl Subset.rfl⟩
  have hf (B : Set X) (hb : B.Finite) : ∃ n, B ⊆ E n := by
    induction B, hb using Set.Finite.induction_on with
    | empty => exact ⟨0, empty_subset _⟩
    | @insert x B _ _ ih =>
      obtain ⟨m, hm⟩ := hE {x} (Or.inr (Or.inr (mem_range_self _)))
      obtain ⟨n, hn⟩ := ih
      exact ⟨max m n, insert_subset (hmono (le_max_left _ _) (hm rfl))
        (hn.trans (hmono (le_max_right _ _)))⟩
  refine ⟨E, hmono, fun n ↦ ?_, fun A ha ↦ ?_⟩
  · exact (Order.Ideal.biSup_mem_iff (f := e) (finite_Iic n)).mpr fun j _ ↦ hsub j
  by_contra! hn
  choose a ha' ho using fun n ↦ not_subset.mp (hn n)
  have hi : (range a).Infinite := by
    intro hr
    obtain ⟨n, h⟩ := hf _ hr
    exact ho n (h (mem_range_self n))
  have hr : range a ∈ orth I := fun B hb ↦
    (ha B hb).subset (inter_subset_inter (range_subset_iff.mpr ha') Subset.rfl)
  obtain ⟨V, hv, hi⟩ := hit _ hr hi
  obtain ⟨m, hV⟩ := hE V (Or.inr (Or.inl hv))
  apply hi
  refine ((finite_Iio m).image a).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hx⟩
  exact ⟨n, lt_of_not_ge fun h ↦ ho n (hmono h (hV hx)), rfl⟩

/-- The orthogonal of a parametrised bipolar family is countably
generated in H if and only if it admits no diagonal unions along
any ultrafilter avoiding H. -/
public theorem Bipolar.cover_iff (hi : Bipolar I)
    (hc : ∃ g : (ℕ → ℕ) → Set X, range g = I ∧ ∀ x : X, IsClopen {p | x ∈ g p})
    (H : Order.Ideal (Set X)) (hs : ∀ x : X, ({x} : Set X) ∈ H) :
    (∃ E : ℕ → Set X, Monotone E ∧ (∀ n, E n ∈ H) ∧ ∀ A ∈ orth I, ∃ n, A ⊆ E n) ↔
      ∀ μ : Ultrafilter X, (∀ V ∈ μ, V ∉ H) → ¬DiagonalAt (orth I) μ := by
  constructor
  · rintro ⟨E, -, he, hcov⟩ μ hμ ⟨D, hd, -, hu⟩
    have hex (n) : ∃ x ∈ D n, x ∉ E n :=
      not_subset.mp fun h ↦ hμ _ (hd n) (H.lower h (he n))
    choose a ha hn using hex
    have hm := hu (fun n ↦ {a n}) (fun _ ↦ (bipolar_orth I).finite_mem (finite_singleton _))
      fun n ↦ singleton_subset_iff.mpr (ha n)
    obtain ⟨n, h⟩ := hcov _ hm
    exact hn n (h (mem_iUnion_of_mem n rfl))
  intro h
  obtain ⟨g, rfl, hg⟩ := hc
  have hd (μ : Ultrafilter X) (hμ : ∀ V ∈ μ, V ∉ H) : DiagonalAt (range g) μ :=
    (hi.diagonal_or_orth μ ⟨g, rfl, fun x ↦ (hg x).isOpen⟩).resolve_right (h μ hμ)
  obtain ⟨L, hl, hm, hit⟩ := Thinning.remainders hi (fun x ↦ (hg x).isClosed) hd
  exact cover_of_hits hs hl hm hit

end TopologyByExample.Alpha.Transversal.Separation
