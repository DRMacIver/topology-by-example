/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraceSelection
import all TopologyByExample.Theorems.CompactTraceSelection
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Open tests for a countable part of an ultrafilter

The k-Menger property makes it possible to miss a prescribed countable
family of large sets simultaneously, while still covering every compact
set by one open set of a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Bisequential

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem select_blocks (h : Wins .compact .fin .sequence X) (A : ℕ → Set X)
    (hn : ∀ n, ¬ ∃ K : Set X, IsCompact K ∧ A n ⊆ K) :
    ∃ D : ℕ → Set X, (∀ n, (D n).Finite) ∧ (∀ n, D n ⊆ A n) ∧
      ¬ ∃ K : Set X, IsCompact K ∧ (⋃ n, D n) ⊆ K := by
  classical
  let U n := avoiding (A n)
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw U fun n ↦ legal_avoiding (hn n)
  have missed (n) (V : F U n) : ∃ x ∈ A n, x ∉ V.val :=
    not_subset.mp ((hr n).1 V.property).2
  choose a ha hm using missed
  refine ⟨fun n ↦ range (a n), fun n ↦ ?_, fun n ↦ range_subset_iff.mpr (ha n), ?_⟩
  · have := (show (F U n).Finite from (hr n).2).to_subtype
    exact finite_range _
  rintro ⟨K, hk, hs⟩
  obtain ⟨V, hv, hV⟩ := hc K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hm n ⟨V, hn⟩ (hV (hs (mem_iUnion.mpr ⟨n, mem_range_self _⟩)))

private theorem open_cover (h : CountableSubcover .compact X) (D : ℕ → Set X)
    (hf : ∀ n, (D n).Finite) (hn : ¬ ∃ K : Set X, IsCompact K ∧ (⋃ n, D n) ⊆ K) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
      ∀ n b, ∃ j ≥ b, ¬ D j ⊆ U n := by
  classical
  let A := {U : Set X | IsOpen U ∧ ∀ b, ∃ j ≥ b, ¬ D j ⊆ U}
  have ha : Covers .compact A := by
    intro C hc
    have he : ¬∀ U : Set X, IsOpen U → C ⊆ U → ∃ b, ∀ n ≥ b, D n ⊆ U := by
      intro hU
      refine hn ⟨C ∪ ⋃ n, D n, ?_, subset_union_right⟩
      refine isCompact_of_finite_subcover fun W hw hcov ↦ ?_
      obtain ⟨s, hs⟩ := (show IsCompact C from hc).elim_finite_subcover W hw
        (subset_union_left.trans hcov)
      obtain ⟨b, hb⟩ := hU _ (isOpen_biUnion fun i _ ↦ hw i) hs
      have hf' : (⋃ n ∈ Iio b, D n).Finite :=
        (finite_Iio b).biUnion fun n _ ↦ hf n
      obtain ⟨t, ht⟩ := hf'.isCompact.elim_finite_subcover W hw
        ((iUnion₂_subset fun n _ ↦ subset_iUnion D n).trans (subset_union_right.trans hcov))
      refine ⟨s ∪ t, ?_⟩
      rw [Finset.set_biUnion_union]
      refine union_subset (hs.trans subset_union_left) (iUnion_subset fun n ↦ ?_)
      rcases lt_or_ge n b with h | h
      · exact (subset_iUnion₂ (s := fun n _ ↦ D n) n h).trans (ht.trans subset_union_right)
      exact (hb n h).trans subset_union_left
    push Not at he
    obtain ⟨U, ho, hC, hu⟩ := he
    exact ⟨U, ⟨ho, hu⟩, hC⟩
  obtain ⟨W, hw, -⟩ := ha _ isCompact_empty
  have hl : Legal .compact A := by
    refine ⟨⟨W, hw⟩, fun _ h ↦ h.1, fun _ h ↦ ?_, ha⟩
    obtain ⟨j, -, hj⟩ := h.2 0
    exact hj (subset_univ _)
  obtain ⟨V, hv, hc, hd⟩ := h.out _ hl
  obtain ⟨W, hw, -⟩ := hd _ isCompact_empty
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  refine ⟨U, fun n ↦ (hv (mem_range_self n)).1, fun K hk ↦ ?_,
    fun n ↦ (hv (mem_range_self n)).2⟩
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hd _ hk
  exact ⟨n, hs⟩

/-- Finite samples without a common compact bound suffice for simultaneous
open tests, even when the finite selections are available only at this filter. -/
theorem tests_of_selections (h : CountableSubcover .compact X) (q : Ultrafilter X)
    (pick : Set X → Set X) (sel : ∀ E : ℕ → Set X, (∀ n, E n ∈ q) →
      ∃ D : ℕ → Set X, (∀ n, (D n).Finite) ∧ (∀ n, D n ⊆ E n ∩ pick (E n)) ∧
        ¬ ∃ K : Set X, IsCompact K ∧ (⋃ n, D n) ⊆ K)
    (F : Set (Set X)) (hf : F.Countable) (hq : F ⊆ {A | A ∈ q})
    (hi : ∀ E ⊆ F, E.Finite → ⋂₀ E ∈ F) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
      ∀ A ∈ F, ∀ n, ((U n)ᶜ ∩ (A ∩ ⋃ B ∈ F, pick B)).Nonempty := by
  obtain ⟨a, ha⟩ := hf.exists_eq_range ⟨_, hi ∅ (empty_subset _) finite_empty⟩
  let E (n : ℕ) := ⋂₀ (a '' Iic n)
  have he (n) : E n ∈ F :=
    hi _ (by rw [ha]; exact image_subset_range _ _) ((finite_Iic n).image a)
  obtain ⟨D, hd, hs, hu⟩ := sel E fun n ↦ hq (he n)
  obtain ⟨U, ho, hc, hm⟩ := open_cover h D hd hu
  refine ⟨U, ho, hc, fun A hA n ↦ ?_⟩
  rw [ha] at hA
  obtain ⟨b, rfl⟩ := hA
  obtain ⟨j, hj, hn⟩ := hm n b
  obtain ⟨x, hx, hnot⟩ := not_subset.mp hn
  obtain ⟨h₁, h₂⟩ := hs j hx
  exact ⟨x, hnot, mem_sInter.mp h₁ (a b) (mem_image_of_mem a hj),
    mem_iUnion₂.mpr ⟨_, he j, h₂⟩⟩

/-- Any countable family of ultrafilter sets closed under finite intersections
can be missed simultaneously by the members of a countable k-cover. The
witnesses can all be chosen within the specified sample sets. -/
theorem open_tests (h : Wins .compact .fin .sequence X) (q : Ultrafilter X)
    (pick : Set X → Set X) (hn : ∀ A ∈ q, ¬∃ K : Set X, IsCompact K ∧ A ∩ pick A ⊆ K)
    (F : Set (Set X)) (hf : F.Countable) (hq : F ⊆ {A | A ∈ q})
    (hi : ∀ E ⊆ F, E.Finite → ⋂₀ E ∈ F) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
      ∀ A ∈ F, ∀ n, ((U n)ᶜ ∩ (A ∩ ⋃ B ∈ F, pick B)).Nonempty :=
  tests_of_selections h.countable q pick
    (fun _ he ↦ select_blocks h _ (fun n ↦ hn _ (he n))) F hf hq hi

end TopologyByExample.Bisequential
