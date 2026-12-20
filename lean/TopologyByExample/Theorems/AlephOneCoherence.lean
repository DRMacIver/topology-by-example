/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilteredCompactSequences
public import TopologyByExample.Theorems.CompactRemainders
public import TopologyByExample.Theorems.GDeltaDiagonalCompact
public import TopologyByExample.Theorems.SubparacompactPairs
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Compact intersections at cardinality ℵ₁

Uniqueness of sequential limits gives countable compactness of the intersection.
Countable pseudocharacter upgrades it to compactness. For a subparacompact space
we instead separate points off the diagonal from the diagonal in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactRemainders

/-- At cardinality ℵ₁, Gδ points and unique sequential limits imply coherence. -/
theorem coherent {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    CoherentSpace X := by
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  apply compact hsize hg ha.isLindelof inter_subset_left
  exact (CompactSequenceTests.inter (seqCompact_of_alephOne hsize A ha)
    (seqCompact_of_alephOne hsize B hb)).isCountablyCompact

/-- Subparacompactness suffices in place of Gδ points by working in the square. -/
theorem coherent_of_subparacompact {X : Type*} [TopologicalSpace X]
    [UniqueSequentialLimitsSpace X] [SubparacompactSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) : CoherentSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  have hsq : Cardinal.mk (X × X) = Cardinal.aleph 1 := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hsize, Cardinal.aleph_mul_aleph, max_self]
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  let d (x : X) := (x, x)
  have hi := CompactSequenceTests.inter (seqCompact_of_alephOne hsize A ha)
    (seqCompact_of_alephOne hsize B hb)
  have hs : d '' (A ∩ B) ⊆ A ×ˢ B := image_subset_iff.mpr fun _ hx ↦ hx
  have hc : IsCompact (d '' (A ∩ B)) := by
    refine compact_of_separated hsq ?_ (ha.prod hb).isLindelof hs
      (hi.isCountablyCompact.image (continuous_id.prodMk continuous_id))
    rintro ⟨x, y⟩ ⟨hx, hy⟩ hn
    have hne : x ≠ y := by
      rintro rfl
      exact hn ⟨x, ⟨hx, hy⟩, rfl⟩
    obtain ⟨G, ho, hm, he⟩ := pair_gdelta hne
    refine ⟨G, ho, hm, ?_⟩
    rintro _ ⟨z, _, rfl⟩
    exact he z
  simpa only [image_image, d, image_id'] using hc.image continuous_fst

end TopologyByExample.CompactRemainders
