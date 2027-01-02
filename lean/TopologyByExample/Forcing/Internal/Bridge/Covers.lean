/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Topology
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Compactness and countable compactness in the full universe

A cover is a set of opens. Passing to the range removes the indexing in
an indexed cover. Only a finite set of indices has to be recovered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Internal

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)

/-- Translate the assertion that a family covers the space. -/
theorem covers_iff {S : Set (Set α)} :
    Covers X (c.pow.subsetCode S) ↔ (univ : Set α) ⊆ ⋃ U ∈ S, U := by
  simp only [Covers, c.all_iff, c.pow.ex_subset_iff, c.pow_enc, c.enc_mem, Set.subset_def,
    mem_univ, true_implies, Set.mem_iUnion₂, exists_prop]

private theorem finite_indices {ι : Type} {U : ι → Set α} {S : Set (Set α)}
    (hs : S ⊆ range U) (hf : S.Finite) (hc : univ ⊆ ⋃ V ∈ S, V) :
    ∃ t : Finset ι, univ ⊆ ⋃ i ∈ t, U i := by
  classical
  have h (V : S) : ∃ i, U i = V := hs V.property
  choose f h using h
  let := hf.fintype
  refine ⟨Finset.univ.image f, fun x hx ↦ ?_⟩
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.mp (hc hx)
  refine mem_iUnion₂.mpr ⟨f ⟨V, hV⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _), ?_⟩
  rwa [h]

private theorem range_cover {ι : Type} {U : ι → Set α} (h : univ ⊆ ⋃ i, U i) :
    univ ⊆ ⋃ V ∈ range U, V := by
  simpa only [biUnion_range] using h

variable [TopologicalSpace α]

/-- Internal compactness recovers compactness. -/
theorem compact_iff : Compact univ X c.opens ↔ CompactSpace α := by
  simp only [Compact, c.all_families, c.covers_iff, c.pow.ex_finite_below, ← isCompact_univ_iff]
  constructor
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨S, hs, hf, hS⟩ := h (range U) (by simpa) (range_cover hc)
    exact finite_indices hs hf hS
  · exact fun h _ ho hc ↦ h.elim_finite_subcover_image (c := id) ho hc

/-- Internal countable compactness recovers countable compactness, with no separation axiom. -/
theorem countablyCompact_iff : CountablyCompact univ X c.opens ↔ CountablyCompactSpace α := by
  simp only [CountablyCompact, c.all_families, c.covers_iff, c.pow.ex_finite_below,
    c.pow.isCountable_iff, ← isCountablyCompact_univ_iff]
  constructor
  · intro h
    apply isCountablyCompact_iff_countable_open_cover.mpr
    intro U ho hc
    obtain ⟨S, hs, hf, hS⟩ := h (range U) (by simpa) (countable_range U) (range_cover hc)
    exact finite_indices hs hf hS
  · exact fun h _ ho hn hc ↦ h.elim_finite_subcover_image (U := id) hn ho hc

end TopologyByExample.Forcing.UniverseCode
