/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Cube
public import TopologyByExample.Theorems.CountableSupportCoarse
public import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# A regular space omitting two consecutive uncountable cardinals

Goldstern, Judah and Shelah, *A regular topological space having no closed subsets
of cardinality ℵ₂*, first corollary. The Stone–Čech compactification of the natural
numbers suffices when its cardinality exceeds ℵ₂. In the other case we use ranked
branches with a zero-dimensional topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- If the Stone–Čech example is too small, the two cardinal arithmetic assumptions of
the branch construction follow from Cantor's theorem. -/
theorem small_stone_cech (h : (2 : Cardinal.{0}) ^ 𝔠 ≤ aleph 2) :
    (𝔠 : Cardinal.{0}) = ℵ₁ ∧ (2 : Cardinal.{0}) ^ ℵ₁ = aleph 2 := by
  have hch := (Order.lt_succ_iff.mp (((cantor _).trans_le h).trans_eq
    succ_aleph_one.symm)).antisymm aleph_one_le_continuum
  rw [hch] at h
  exact ⟨hch, h.antisymm (succ_aleph_one.symm.trans_le (Order.succ_le_iff.mpr (cantor _)))⟩

/-- In ZFC there is a regular `T₁` space of size greater than `ℵ₂` in which every
uncountable closed set has the full cardinality of the space. -/
theorem exists_omitting :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧ aleph 2 < #X ∧
      ∀ s : Set X, IsClosed s → ¬s.Countable → #s = #X := by
  rcases lt_or_ge (aleph.{0} 2) (2 ^ 𝔠) with h | h
  · refine ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance, ?_, fun s hs hc ↦ ?_⟩
    · rwa [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
    · exact (mk_set_le _).antisymm
        (CountableSupportCoarse.mk_ultrafilter_le_of_isCompact hs.isCompact
          (fun hf ↦ hc hf.countable))
  · obtain ⟨hch, hpow⟩ := small_stone_cech h
    obtain ⟨X, τ, hr, ht, hm, _, hl⟩ := exists_gap hch hpow
    refine ⟨X, τ, hr, ht, (cantor _).trans_eq hm.symm, fun s hs hc ↦ ?_⟩
    exact hs.closure_eq ▸ hl s hc

/-- The closed-set spectrum omits `ℵ₁` and `ℵ₂` simultaneously. -/
theorem exists_omitting_both :
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧ aleph 2 < #X ∧
      ∀ s : Set X, IsClosed s → #s ≠ ℵ₁ ∧ #s ≠ aleph 2 := by
  obtain ⟨X, τ, hr, ht, hm, hl⟩ := exists_omitting
  refine ⟨X, τ, hr, ht, hm, fun s hs ↦ ?_⟩
  by_cases hc : s.Countable
  · have ht := lt_aleph_one_iff.mpr (le_aleph0_iff_set_countable.mpr hc)
    exact ⟨ht.ne, (ht.trans one_lt_two).ne⟩
  · rw [hl s hs hc]
    exact ⟨(one_lt_two.trans hm).ne', hm.ne'⟩

end TopologyByExample.OmittingAlephTwo
