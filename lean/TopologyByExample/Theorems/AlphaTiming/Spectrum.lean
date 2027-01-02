/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Universal
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Simultaneous spectra of infinite-intersection rules

A least ideal determines success for arbitrary rules, without any
definability or monotonicity condition. For positive sets of ideals,
each spectrum of the resulting models is the complement of a principal
Katětov upper set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

variable {I J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}

/-- On the universal model, a rule P works for infinite intersections
exactly when every map sends some P-set into the distinguished ideal. -/
theorem Universal.rule_iff (h : Universal x I) (P : Set ℕ → Prop) :
    InfiniteHits x P ↔ ∀ f : ℕ → ℕ, ∃ H, P H ∧ f '' H ∈ I := by
  constructor
  · intro hp f
    obtain ⟨s, hs, -, -, he⟩ := h.witness
    obtain ⟨H, ⟨A, ha, hm⟩, ht⟩ := hp _ (hs.reindex f)
    refine ⟨H, ht, ?_⟩
    rw [← he]
    refine ⟨A, ha, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact hm n hn
  intro hp s hs
  obtain ⟨f, hf⟩ := h.least s hs
  obtain ⟨H, hh, he⟩ := hp f
  exact ⟨H, rowIdeal.lower (subset_preimage_image f H) (hf _ he), hh⟩

/-- The ideal rule with a final factor of Fin is governed exactly
by nonreducibility from the distinguished ideal. -/
theorem Universal.static_iff (h : Universal x I) (hi : Law I) (hj : Law J) :
    Static x (· ∉ fubini J) ↔ ¬ Below I J := by
  rw [static_fubini hj, h.rule_iff, not_below_iff hi hj]

/-- For each I there is one countable model whose successful rules,
simultaneously for all J, exclude exactly the ideals above I. -/
theorem spectrum (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .four X ∧
      ∀ J, Law J → ((∀ y : X, Static y (· ∉ fubini J)) ↔ ¬ Below I J) := by
  obtain ⟨Y, t, y, hy, h₄, hu⟩ := universal h hi
  refine ⟨Y, t, y, hy, h₄, fun J hj ↦ ?_⟩
  exact (hy.static_iff (law_fubini hj)).trans (hu.static_iff hi hj)

/-- An arbitrary conjunction of infinite-intersection principles
forces another only if a single premise already does so. There is no
restriction on the cardinality of the index type. -/
theorem fubini_implies_iff {ι : Type*} {F : ι → Set (Set ℕ)}
    (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (hf : ∀ i, Law (F i)) :
    (∀ (Y : Type) (_ : TopologicalSpace Y),
      (∀ i, ∀ y : Y, Static y (· ∉ fubini (F i))) → ∀ y : Y, Static y (· ∉ fubini I)) ↔
      ∃ i, Below I (F i) := by
  constructor
  · intro he
    by_contra! hn
    obtain ⟨Y, t, y, -, -, hs⟩ := spectrum h hi
    exact (hs I hi).mp (he Y t fun i ↦ (hs _ (hf i)).mpr (hn i)) (Below.refl I)
  rintro ⟨i, hb⟩ Y t hs y
  exact static_of_below (law_fubini hi) (law_fubini (hf i)) hb.fubini (hs i y)

end TopologyByExample.Alpha.Timing
