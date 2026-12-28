/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClosedRefinements
public import TopologyByExample.Theorems.AlsterRothberger
public import TopologyByExample.Theorems.CompactBoundedImages
import all TopologyByExample.Theorems.RothbergerGDelta
import TopologyByExample.Theorems.DeltaSetSpaceLocal

/-!
# Gδ covers of compact Δ-spaces and σ-discrete spaces

Given a Gδ cover, apply the closed refinement theorem to closed sets
which admit no countable subcover. This also treats Alster spaces
and real images of compact-bounded spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CompactRefinements

open GDeltaCover

variable {X : Type*} [TopologicalSpace X]

/-- Compactness suffices to reduce Gδ covers to countable subcovers. -/
theorem modification [CompactSpace X] (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) :
    LindelofGDeltaModification X := by
  refine LindelofGDeltaModification.iff_countablyCovered.mpr fun G ho he ↦ ?_
  by_contra hn
  let I := {A : Set X // IsClosed A ∧ ¬CountablyCovered G A}
  have : Nonempty I := ⟨⟨univ, isClosed_univ, hn⟩⟩
  refine no_family (fun i : I ↦ i.val) h (fun i ↦ i.property.1) (fun i ↦ ?_) fun i x ↦ ?_
  · exact ne_empty_iff_nonempty.mp fun he ↦ i.property.2
      ⟨∅, empty_subset _, countable_empty, by rw [he]; simp⟩
  obtain ⟨U, hu, hx, ha⟩ := next_open ho he i.property.2 x
  exact ⟨⟨i.val \ U, i.property.1.sdiff hu, ha⟩, sdiff_subset, fun h ↦ h.2 hx⟩

private theorem compact_modification (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (K : Set X) (hk : IsCompact K) : LindelofGDeltaModification K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  apply modification
  rcases h with h | h
  · exact .inl (h.subtype K)
  · exact .inr (SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)

/-- The Alster condition extends the compact case. -/
theorem alster (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (ha : Alster X) : LindelofGDeltaModification X :=
  LindelofGDeltaModification.of_alster_compact ha (compact_modification h)

/-- All continuous real images of compact-bounded spaces of either kind are countable. -/
theorem functionallyCountable (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X)
    (hc : CompactBoundedSpace X) : FunctionallyCountable X :=
  hc.functionallyCountable fun K hk ↦
    LindelofGDeltaModification.functionallyCountable (compact_modification h K hk)

end TopologyByExample.CompactRefinements
