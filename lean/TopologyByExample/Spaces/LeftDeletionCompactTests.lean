/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCompact
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Compactness tests on the left deletion lines

Compact pieces see a right ray as open, yet the ray omits points
in every neighbourhood of its endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule}

/-- No compact set can be a neighbourhood, even at one point. -/
theorem nowhere (I : Rule) : NowhereLocallyCompactSpace (Line I) := by
  refine ⟨fun K hk ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hs⟩ := compact_gaps hk x (interior_subset hx)
  obtain ⟨y, hy, ht⟩ := left (mem_interior_iff_mem_nhds.mp hx) ha
  exact ht.2.not_ge (hs y hy ht.1)

theorem not_sigma (I : Rule) : ¬SigmaCompactSpace (Line I) := by
  intro h
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := Line I)
  have hc : (univ : Set (Line I)).Countable := he ▸ countable_iUnion (fun n ↦
    compact_countable (hk n))
  have hc' := hc.image (coord I)
  rw [image_univ, (coord I).surjective.range_eq] at hc'
  exact not_countable_univ hc'

theorem not_k1 (I : Rule) : ¬CompactlyCoherentSpace (Line I) := by
  intro h
  let A : Set (Line I) := val ⁻¹' Ici 0
  have ho : IsOpen A := by
    apply CompactlyCoherentSpace.isOpen_iff.mpr
    intro K hk
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨a, ha, hs⟩ := compact_gaps hk x x.property
    have hu := ((isOpen_Ioi.preimage continuous_val).preimage
      (continuous_subtypeVal (p := (· ∈ K)))).mem_nhds (show x.val.val ∈ Ioi a from ha)
    exact mem_of_superset hu fun y hy ↦ le_trans (show 0 ≤ x.val.val from hx)
      (hs y y.property hy)
  obtain ⟨y, hy, ht⟩ := left (ho.mem_nhds (show (⟨0⟩ : Line I) ∈ A from le_rfl))
    (show (-1 : ℝ) < 0 by norm_num)
  exact ht.2.not_ge hy

end Line

end TopologyByExample.LeftDeletion
