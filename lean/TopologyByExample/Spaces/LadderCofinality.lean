/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionExample
public import TopologyByExample.Spaces.PoolExample
public import TopologyByExample.Theorems.EventualCofinality

/-!
# The bounding number is attained by labelled ladders

The lower bound from eventual selection and the upper bound from finite
unions of ladder pieces agree whenever groupability fails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped Cardinal

namespace TopologyByExample.LabelledLadders

open CardinalCharacteristics CoverGames SelectionPrinciples OrdinalCombinatorics

/-- A labelled ladder space with an ungroupable cover attains the lower bound. -/
theorem sharp_cofinality (d : System) (hn : ¬OmegaChooseGroupable (Point d)) :
    ∃ (ι : Type) (C : ι → Set (Point d)), #ι = boundingNumber ∧
      (∀ i, IsCompact (C i)) ∧ ∀ K, IsCompact K → ∃ i, K ⊆ C i := by
  obtain ⟨ι, C, hι, hc, hco⟩ := compact_cofinality d
  exact ⟨ι, C, (hι.trans aleph_one_le_boundingNumber).antisymm
    (bounding_le_of_not_groupable (kLindelof d) hn C hc hco), hc, hco⟩

/-- Under either diamond or stationary escape the strict cofinality
inequality for groupable subcovers cannot be weakened to a weak one. -/
theorem exists_sharp (h : Diamond ∨ StationaryEscape) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactlyCoherentSpace X ∧
      CountableSubcover .compact X ∧ ¬OmegaChooseGroupable X ∧
      (∃ (ι : Type) (C : ι → Set X), #ι = boundingNumber ∧
        (∀ i, IsCompact (C i)) ∧ ∀ K, IsCompact K → ∃ i, K ⊆ C i) ∧
      (boundingNumber < dominatingNumber → Wins .compact .fin .sequence X) := by
  have aux : ∃ d : System, ¬OmegaChooseGroupable (Point d) := by
    rcases h with h | h
    · exact ⟨(exists_system h).choose, not_groupable_of_diamond h⟩
    obtain ⟨o, hp⟩ := h.predictor
    obtain ⟨_, _, hl⟩ := o.exists_labels
    obtain ⟨d, hf, hg⟩ := Pools.exists_system hp hl
    exact ⟨d, not_groupable hf hg⟩
  obtain ⟨d, hn⟩ := aux
  exact ⟨Point d, inferInstance, inferInstance, kLindelof d, hn, sharp_cofinality d hn,
    fun hd ↦ kMenger d (aleph_one_le_boundingNumber.trans_lt hd)⟩

end TopologyByExample.LabelledLadders
