/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Dual
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Almost decreasing families in the ultrafilter construction

A finite intersection of members of an almost decreasing sequence
of infinite sets is infinite. For a short sequence we obtain an
infinite pseudointersection, and for a sequence of any length we
can choose a free ultrafilter containing it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter TallIdeal
open Cardinal hiding univ
open scoped TopologyByExample

namespace TopologyByExample.Alpha.Timing.Ultra

open SetTheory CardinalCharacteristics

variable {ι : Type} [LinearOrder ι]

/-- Extend an almost decreasing sequence of infinite sets to a free ultrafilter. -/
theorem extend_chain (s : ι → Set ℕ) (hi : ∀ i, (s i).Infinite)
    (hd : ∀ i j, i < j → s j ⊆* s i) :
    ∃ q, IsFreeUltrafilter q ∧ ∀ i, s i ∈ q := by
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨hyperfilter ℕ, hyperfilter_le_cofinite, isEmptyElim⟩
  | inr h =>
    obtain ⟨i₀⟩ := h
    let I := {A : Set ℕ | ∃ i, (A ∩ s i).Finite}
    have hm {A : Set ℕ} {i j : ι} (h : (A ∩ s i).Finite) (he : i ≤ j) :
        (A ∩ s j).Finite := by
      rcases he.eq_or_lt with rfl | ht
      · exact h
      apply (h.union (almostSubset_iff.mp (hd i j ht))).subset
      intro k hk
      by_cases hm : k ∈ s i
      · exact .inl ⟨hk.1, hm⟩
      exact .inr ⟨hk.2, hm⟩
    have hl : Law I := by
      refine ⟨?_, ?_, ?_, fun hf ↦ ⟨i₀, hf.inter_of_left _⟩⟩
      · rintro ⟨i, h⟩
        exact hi i (by rwa [univ_inter] at h)
      · rintro _ _ hs ⟨i, h⟩
        exact ⟨i, h.subset (inter_subset_inter hs Subset.rfl)⟩
      rintro _ _ ⟨i, hi⟩ ⟨j, hj⟩
      refine ⟨max i j, ?_⟩
      rw [union_inter_distrib_right]
      exact (hm hi (le_max_left _ _)).union (hm hj (le_max_right _ _))
    obtain ⟨q, hq, he⟩ := extend hl
    refine ⟨q, hq, fun i ↦ Ultrafilter.compl_notMem_iff.mp (he ?_)⟩
    exact ⟨i, by simp⟩

/-- A chain shorter than the pseudointersection number admits an infinite
pseudointersection. -/
theorem short_chain (s : ι → Set ℕ) (hi : ∀ i, (s i).Infinite)
    (hd : ∀ i j, i < j → s j ⊆* s i) (hc : #ι < pseudoIntersectionNumber) :
    HasPseudoIntersection (range s) := by
  obtain ⟨q, hq, hs⟩ := extend_chain s hi hd
  have hf : HasSFIP (range s) := by
    intro G he
    apply hasSFIP_ultrafilter_sets hq G
    exact he.trans (range_subset_iff.mpr hs)
  by_contra hn
  exact hc.not_ge ((pseudoIntersectionNumber_le_of_witness hf hn).trans mk_range_le)

end TopologyByExample.Alpha.Timing.Ultra
