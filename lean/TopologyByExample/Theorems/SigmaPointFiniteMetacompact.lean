/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.Metacompactness

/-!
# Metacompactness from a σ-point-finite basis

A point-finite refinement of the cover by the unions of the usable
members of each layer reduces the proof to point finiteness within
a single layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- A σ-point-finite base upgrades countable metacompactness to metacompactness. -/
theorem HasSigmaPointFiniteBase.metacompact {X : Type*} [TopologicalSpace X]
    [CountablyMetacompactSpace X] (h : HasSigmaPointFiniteBase X) : MetacompactSpace X := by
  obtain ⟨B, hb, hf⟩ := h
  refine ⟨fun U ho hu ↦ ?_⟩
  let C (n : ℕ) := {b ∈ B n | ∃ u ∈ U, b ⊆ u}
  let W (n : ℕ) := ⋃₀ C n
  have hw : ⋃₀ range W = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hmu, hx⟩ := mem_sUnion.mp (hu.symm.subset (mem_univ x))
    obtain ⟨b, hmb, hy, hs⟩ := hb.exists_subset_of_mem_open hx (ho _ hmu)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmb
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨b, ⟨hn, u, hmu, hs⟩, hy⟩⟩
  have hc (n) (b) (h : b ∈ C n) : IsOpen b := hb.isOpen (mem_iUnion.mpr ⟨n, h.1⟩)
  obtain ⟨V, hv, he, hp, hs⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range W) (countable_range W) (forall_mem_range.mpr fun n ↦ isOpen_sUnion (hc n)) hw
  have level (v : V) : ∃ n, v.val ⊆ W n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs _ v.property
    exact ⟨n, hn⟩
  choose k hk using level
  let R (v : V) (b : Set X) := v.val ∩ b
  refine ⟨⋃ v, R v '' C (k v), ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · intro s h
    obtain ⟨v, b, hmb, rfl⟩ := mem_iUnion.mp h
    exact (hv _ v.property).inter (hc _ _ hmb)
  · obtain ⟨v, hmv, hx⟩ := mem_sUnion.mp (he.symm.subset (mem_univ x))
    obtain ⟨b, hmb, hy⟩ := mem_sUnion.mp (hk ⟨v, hmv⟩ hx)
    exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨⟨v, hmv⟩, b, hmb, rfl⟩, hx, hy⟩
  · have ht := (hp x).biUnion fun v _ ↦ (hf (k v) x).image (R v)
    refine (ht.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨s, hs⟩ hx
    obtain ⟨v, b, hmb, rfl⟩ := mem_iUnion.mp hs
    exact mem_iUnion₂.mpr ⟨v, hx.1, b, ⟨hmb.1, hx.2⟩, rfl⟩
  · intro s hs
    obtain ⟨v, b, ⟨-, u, hmu, ht⟩, rfl⟩ := mem_iUnion.mp hs
    exact ⟨u, hmu, inter_subset_right.trans ht⟩

end TopologyByExample
