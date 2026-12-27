/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceInitial
public import TopologyByExample.Theorems.SmallPseudocompactTower
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# When there is a hitting extension

The cardinal threshold applies to every ordinal trace extension. It is
attained by the initial part of the Franklin–Rajagopalan space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology Cardinal
open scoped TopologyByExample

theorem OrdinalData.tower (M : OrdinalData) (h : M.Hitting) : 𝔱 = ℵ₁ := by
  have := M.clopen_basis
  have := M.pseudocompact_iff.mpr h
  exact by_contra fun ht ↦ M.noncompact (SmallPseudocompact.compact_of_size ht
    countableChainCondition_of_separableSpace M.cardinality)

theorem countably_compact_example (ht : 𝔱 = ℵ₁) :
    ∃ M : OrdinalData, CountablyCompactSpace M.Space := by
  obtain ⟨M, h, _, he⟩ := initial_extension
  exact ⟨M, M.countably_compact_iff.mpr ⟨h ▸ usual_ordinary, he.mpr ht⟩⟩

theorem hitting_iff : (∃ M : OrdinalData, M.Hitting) ↔ 𝔱 = ℵ₁ := by
  constructor
  · rintro ⟨M, hm⟩
    exact M.tower hm
  intro ht
  obtain ⟨M, hm⟩ := countably_compact_example ht
  exact ⟨M, (M.countably_compact_iff.mp hm).2⟩

theorem countably_compact_iff : (∃ M : OrdinalData, CountablyCompactSpace M.Space) ↔
    𝔱 = ℵ₁ := by
  refine ⟨?_, countably_compact_example⟩
  rintro ⟨M, hm⟩
  exact M.tower (M.countably_compact_iff.mp hm).2

theorem threshold : (∀ (X : Type) [TopologicalSpace X],
    CompletelyRegularSpace X → PseudocompactSpace X →
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) → #X ≤ ℵ₁ → CompactSpace X) ↔ 𝔱 ≠ ℵ₁ := by
  constructor
  · intro h ht
    obtain ⟨M, hm⟩ := hitting_iff.mpr ht
    have hc : CompletelyRegularSpace M.Space :=
      completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
    exact M.noncompact (h M.Space hc (M.pseudocompact_iff.mpr hm)
      countableChainCondition_of_separableSpace M.cardinality.le)
  intro ht X _ _ _
  exact SmallPseudocompact.compact_of_tower_ne ht

end TopologyByExample.CompactTraces
