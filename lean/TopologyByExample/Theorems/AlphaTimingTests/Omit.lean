/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Selective
public import TopologyByExample.Theorems.AlphaTimingTests.First
public import TopologyByExample.Theorems.AlphaTimingTests.Detect
public import TopologyByExample.Theorems.AlphaTimingTests.Descriptive

/-!
# Omitting small families of ideal timing tests

The same selective ultrafilter yields spaces in the first and third
gaps passing any given family of fewer than 2^𝔠 ideal rules. We can
also include every nonmaximal timing ideal for tails and every
analytic or coanalytic timing ideal for point replies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal MeasureTheory
open scoped Cardinal

namespace TopologyByExample.Alpha.Timing.Ultra

open SetTheory CardinalCharacteristics UltrafilterProperties Triple Choice

variable {F : Set (Set (Set ℕ))}

/-- Every small family misses a maximal ideal even after closing
downwards under Katětov reductions. We may take the corresponding
ultrafilter selective. -/
theorem escapes (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J)
    (hc : #F < 2 ^ 𝔠) :
    ∃ q, IsFreeUltrafilter q ∧ IsSelective q ∧ ∀ J ∈ F, ¬ Below (dual q) J := by
  let r (i : F) (f : ℕ → ℕ) (q : Ultrafilter ℕ) := dual q = {A | f ⁻¹' A ∈ i.val}
  have hr (i f) : Set.Subsingleton {q | r i f q} := by
    intro p hp q hq
    exact dual_injective (Eq.trans hp (Eq.symm hq))
  obtain ⟨q, hq, hs, hn⟩ := avoids h hc r hr
  refine ⟨q, hq, hs, ?_⟩
  rintro J hj ⟨f, he⟩
  exact hn ⟨J, hj⟩ f (reduction_eq (hf J hj) he)

/-- In the first gap every small family of ideal tail rules can hold
together with every nonmaximal ideal tail rule. -/
theorem omit_first (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J)
    (hc : #F < 2 ^ 𝔠) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .half Y ∧
      ¬ Space .one Y ∧ ∀ J, Law J → (J ∈ F ∨ ∀ p, J ≠ dual p) → StaticTails y (· ∉ J) := by
  obtain ⟨q, hq, hs, hn⟩ := escapes h hf hc
  obtain ⟨Y, t, y, hm, hh, ho, hx⟩ := first_model h hq
  refine ⟨Y, t, y, hm, hh, ho, fun J hj he ↦ (first_tails hx hj).mpr ?_⟩
  rintro ⟨p, rfl, hr⟩
  have hj' := he.resolve_right fun h ↦ h p rfl
  exact hn _ hj' (below_iff.mpr (map_back hs (free_of_law hj) hr))

/-- In the third gap every small family of ideal rules can hold together
with every analytic and coanalytic ideal rule. This works for both
point replies and infinite intersections. -/
theorem omit_third (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ J ∈ F, Law J)
    (hc : #F < 2 ^ 𝔠) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .three Y ∧
      ¬ Space .two Y ∧ ∀ J, Law J →
        (J ∈ F ∨ AnalyticSet (codes J) ∨ AnalyticSet (codes J)ᶜ) →
          Static y (· ∉ J) ∧ InfiniteHits y (· ∉ J) := by
  obtain ⟨q, hq, -, hn⟩ := escapes h hf hc
  obtain ⟨Y, t, y, hm, h₃, h₂, ho⟩ := third_model h hq
  refine ⟨Y, t, y, hm, h₃, h₂, fun J hj he ↦ ?_⟩
  rcases he with he | he
  · have ht := third_iff hq ho hj
    exact ⟨ht.1.mpr (hn J he), ht.2.mpr (hn J he)⟩
  exact third_analytic hq ho hj he

end TopologyByExample.Alpha.Timing.Ultra
