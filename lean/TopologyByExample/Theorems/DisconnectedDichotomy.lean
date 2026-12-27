/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallyDisconnectedPatches
public import TopologyByExample.Theorems.TotallyDisconnectedInterior
public import Mathlib.Topology.Perfect

/-!
# Local alternatives on a connected set

When a subset is locally either everything or totally disconnected,
connectedness propagates one of these alternatives throughout
the region. For a closed subset of a locally compact Hausdorff space
this gives control of its connected components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [PerfectSpace X]
  {D S : Set X}

/-- Suppose that near each point of a connected set a subset
either fills a neighbourhood or is totally disconnected. If one
point is missed, the second alternative holds throughout. -/
theorem exists_totallyDisconnected_patch_of_local_alternatives (hd : IsPreconnected D)
    (he : (D \ S).Nonempty)
    (h : ∀ x ∈ D, ∃ U, IsOpen U ∧ x ∈ U ∧ (U ⊆ S ∨ IsTotallyDisconnected (U ∩ S))) :
    ∀ x ∈ D, ∃ U, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected (U ∩ S) := by
  obtain ⟨a, ha, hn⟩ := he
  have hloc (x) (hx : x ∈ D) : ∀ᶠ y in 𝓝[D] x, x ∈ interior S ↔ y ∈ interior S := by
    obtain ⟨U, hu, hxu, hs⟩ := h x hx
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hxu)] with y hy
    rcases hs with hs | hs
    · exact iff_of_true (interior_maximal hs hu hxu) (interior_maximal hs hu hy)
    have h₀ := interior_eq_empty_of_isTotallyDisconnected hs
    rw [interior_inter, hu.interior_eq] at h₀
    have hh (z) (hz : z ∈ U) : z ∉ interior S := fun hi ↦
      (show (U ∩ interior S).Nonempty from ⟨z, hz, hi⟩).ne_empty h₀
    exact iff_of_false (hh x hxu) (hh y hy)
  intro x hx
  obtain ⟨U, hu, hxu, hs⟩ := h x hx
  refine ⟨U, hu, hxu, hs.resolve_left fun h' ↦ hn (interior_subset ?_)⟩
  exact (hd.induction₂ (fun u v ↦ u ∈ interior S ↔ v ∈ interior S) hloc
    (fun _ _ _ _ _ _ hab hbc ↦ hab.trans hbc) (fun _ _ _ _ hab ↦ hab.symm) hx ha).mp
    (interior_maximal h' hu hxu)

/-- Any nontrivial connected subset of a closed set avoids a
connected region with the local alternatives and a missed point. -/
theorem subset_compl_of_local_alternatives [LocallyCompactSpace X] [T2Space X]
    (hd : IsPreconnected D) (he : (D \ S).Nonempty) (hs : IsClosed S)
    (h : ∀ x ∈ D, ∃ U, IsOpen U ∧ x ∈ U ∧ (U ⊆ S ∨ IsTotallyDisconnected (U ∩ S)))
    {A : Set X} (ha : IsPreconnected A) (hne : A.Nontrivial) (has : A ⊆ S) :
    A ⊆ Dᶜ := by
  intro x hx hx'
  obtain ⟨U, hu, hxu, ht⟩ :=
    exists_totallyDisconnected_patch_of_local_alternatives hd he h x hx'
  exact hne.not_subsingleton (subsingleton_of_meets_totallyDisconnected_patch
    hs hu ht ha has ⟨x, hx, hxu⟩)

end TopologyByExample
