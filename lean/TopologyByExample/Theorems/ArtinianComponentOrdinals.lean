/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Theorems.ArtinianHomotopy
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.ArtinianCoversBase
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.Compactness

/-!
# Components with a prescribed ordinal type

An extremally disconnected Artinian T₀ space has a generic point in
each component. Complete normality makes the closure of each such point
a well-order. With no closed point the order must have limit type.
Local size conditions can then determine this type exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.ArtinianSpace

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
    [CompletelyNormalSpace X] [ExtremallyDisconnected X]

/-- Each component is a well-order with the lower set topology. -/
theorem component_ordinal (x : X) :
    ∃ a : Ordinal.{u}, Nonempty (LowerOrdinal a ≃ₜ connectedComponent x) := by
  have := alexandrov (X := X)
  have := quasiSober (X := X)
  obtain ⟨q, hq⟩ :=
    genericPoint_connectedComponent_of_quasiSober LocalHomotopy.components_of_local x
  have ht (y z : connectedComponent x) : y ⤳ z ∨ z ⤳ y := by
    rw [← IsInducing.subtypeVal.specializes_iff, ← IsInducing.subtypeVal.specializes_iff]
    exact SatQ.specializes_total (hq.specializes y.property) (hq.specializes z.property)
  have : HereditarilyConnectedSpace (connectedComponent x) := by
    apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
    intro U hu V hv _
    by_cases h : U ⊆ V
    · exact Or.inl h
    obtain ⟨y, hy, hn⟩ := not_subset.mp h
    refine Or.inr fun z hz ↦ ?_
    exact ((ht z y).resolve_right fun he ↦ hn (he.mem_open hv hz)).mem_open hu hy
  have : ArtinianSpace (connectedComponent x) := of_isInducing IsInducing.subtypeVal
  have := scattered (X := connectedComponent x)
  obtain ⟨a, ⟨e⟩⟩ := LowerOrdinal.exists_homeomorph (connectedComponent x)
  exact ⟨a, ⟨e.symm⟩⟩

omit [ArtinianSpace X] [CompletelyNormalSpace X] [ExtremallyDisconnected X] in
private theorem not_compact_component (hn : ¬ HasClosedPoint X) (x : X) :
    ¬ CompactSpace (connectedComponent x) := by
  intro hc
  have : Nonempty (connectedComponent x) := ⟨⟨x, mem_connectedComponent⟩⟩
  obtain ⟨y, hy⟩ := (hasClosedPoint_of_compactSpace_t0Space
    (X := connectedComponent x)).exists_isClosed
  exact hn ⟨y.val, by simpa using
    isClosed_connectedComponent.isClosedEmbedding_subtypeVal.isClosedMap _ hy⟩

/-- Without closed points, local finiteness specifies the order type ω. -/
theorem component_omega [LocallyFiniteSpace X] (hn : ¬ HasClosedPoint X) (x : X) :
    Nonempty (LowerOrdinal.{u} ω ≃ₜ connectedComponent x) := by
  obtain ⟨a, ⟨e⟩⟩ := component_ordinal x
  have h : a ≤ ω := (LowerOrdinal.locallyFinite_iff a).mp
    (LocallyFiniteSpace.of_embedding (IsEmbedding.subtypeVal.comp e.isEmbedding))
  have hco : ℵ₀ ≤ a.cof := not_lt.mp fun k ↦ not_compact_component hn x
    ((Homeomorph.compactSpace_iff e).mp ((LowerOrdinal.compact_iff a).mpr k))
  obtain rfl : a = ω := h.antisymm (by
    rw [← ord_aleph0, ord_le]
    exact hco.trans (cof_le_card a))
  exact ⟨e⟩

/-- Without closed points, local countability and countable compactness
specify the order type ω₁. -/
theorem component_omega_one [LocallyCountableSpace X] [CountablyCompactSpace X]
    (hn : ¬ HasClosedPoint X) (x : X) :
    Nonempty (LowerOrdinal.{u} ω₁ ≃ₜ connectedComponent x) := by
  obtain ⟨a, ⟨e⟩⟩ := component_ordinal x
  have h : a ≤ ω₁ := (LowerOrdinal.locallyCountable_iff a).mp
    (LocallyCountableSpace.of_embedding (IsEmbedding.subtypeVal.comp e.isEmbedding))
  have hco : ℵ₀ < a.cof := by
    refine lt_of_not_ge fun k ↦ not_compact_component hn x ?_
    have : CountablyCompactSpace (connectedComponent x) :=
      isCountablyCompact_iff_countablyCompactSpace.mp isClosed_connectedComponent.isCountablyCompact
    have := (Homeomorph.lindelofSpace_iff e).mp ((LowerOrdinal.lindelof_iff a).mpr k)
    exact LindelofSpace.compactSpace
  obtain rfl : a = ω₁ := h.antisymm (by
    rw [← ord_aleph 1, ord_le]
    exact (aleph_one_le_iff.mpr hco).trans (cof_le_card a))
  exact ⟨e⟩

end TopologyByExample.ArtinianSpace
