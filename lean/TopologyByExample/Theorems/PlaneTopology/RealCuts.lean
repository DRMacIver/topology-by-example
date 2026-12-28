/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.ReflectedHulls
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Theorems.CompactConnections
import Mathlib.Topology.Constructions

/-!
# Real cut points of symmetric plane sets

A locally connected plane continuum with connected complement which
is invariant under complex conjugation has a cut at each real boundary
point with real points of the set on both sides. The compactness assumption
may be weakened to local compactness and the condition of having no
bounded complementary component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TauCeti
open scoped ComplexConjugate

namespace TopologyByExample

/-- Removing a closed set leaves the subspace topology on the remaining
points as an open subspace of the original subspace. -/
theorem isOpenEmbedding_sdiff {X : Type*} [TopologicalSpace X]
    {K S : Set X} (hs : IsClosed S) :
    IsOpenEmbedding (Set.inclusion (sdiff_subset (s := K) (t := S))) := by
  apply IsOpenEmbedding.inclusion
  convert hs.isOpen_compl.preimage (continuous_subtypeVal (p := (· ∈ K))) using 1
  ext x
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨x.property, h⟩⟩

/-- Two real points on opposite sides of a real boundary point cannot
belong to the same component of its complement in the given set. -/
theorem notMem_connectedComponentIn_sdiff_real
    {K : Set ℂ} [LocallyCompactSpace K] [LocallyConnectedSpace K]
    (hf : filledHull K ⊆ K) (hr : MapsTo conj K K) {a b t : ℝ}
    (ha : (a : ℂ) ∈ K) (ht : t ∈ Ioo a b)
    (hfr : (t : ℂ) ∈ frontier K) :
    (b : ℂ) ∉ connectedComponentIn (K \ {(t : ℂ)}) (a : ℂ) := by
  let D := K \ {(t : ℂ)}
  have hD := isOpenEmbedding_sdiff (K := K) (isClosed_singleton (x := (t : ℂ)))
  have : LocallyConnectedSpace D := hD.locallyConnectedSpace
  have : LocallyCompactSpace D := hD.locallyCompactSpace
  have ha' : (a : ℂ) ∈ D := ⟨ha, fun h ↦ ht.1.ne (Complex.ofReal_injective h)⟩
  intro h
  rw [connectedComponentIn_eq_image ha'] at h
  obtain ⟨y, hy, he⟩ := h
  obtain ⟨S, hs, hc, hx, hy'⟩ := mem_connectedComponent_iff_exists_compact_connected.mp hy
  have hsub : Subtype.val '' S ⊆ D := image_subset_iff.mpr fun z _ ↦ z.property
  have ht' := real_frontier_mem_of_isCompact_isPreconnected hf hr (hs.image continuous_subtypeVal)
    (hc.isPreconnected.image _ continuous_subtypeVal.continuousOn) (hsub.trans sdiff_subset)
    ⟨_, hx, rfl⟩ ⟨_, hy', he⟩ (Ioo_subset_Icc_self ht) hfr
  exact (hsub ht').2 rfl

/-- Real boundary points strictly between real points are cut points. -/
theorem not_isPreconnected_sdiff_real
    {K : Set ℂ} [LocallyCompactSpace K] [LocallyConnectedSpace K]
    (hf : filledHull K ⊆ K) (hr : MapsTo conj K K) {a b t : ℝ}
    (ha : (a : ℂ) ∈ K) (hb : (b : ℂ) ∈ K) (ht : t ∈ Ioo a b)
    (hfr : (t : ℂ) ∈ frontier K) :
    ¬IsPreconnected (K \ {(t : ℂ)}) := by
  intro h
  apply notMem_connectedComponentIn_sdiff_real hf hr ha ht hfr
  rw [h.connectedComponentIn ⟨ha, fun he ↦ ht.1.ne (Complex.ofReal_injective he)⟩]
  exact ⟨hb, fun he ↦ ht.2.ne' (Complex.ofReal_injective he)⟩

end TopologyByExample
