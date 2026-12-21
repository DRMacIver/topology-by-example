/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleBasic
public import TopologyByExample.Theorems.PathPieces
import all TopologyByExample.Theorems.PathPieces
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Paths in the triple incidence space

A path meeting any isolated edge stays there. Each marker has an open
neighbourhood containing only that marker and edges. Its trace on a path
starting at the marker is therefore the preimage of a singleton, both closed
and open. Thus all path components outside the original space are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X] [T1Space X]

/-- The path components outside the original space are singletons. -/
theorem eq_of_joined {z w : Space X} (hz : z ∉ range old) (h : Joined z w) : w = z := by
  obtain ⟨p⟩ := h
  obtain ⟨U, ho, hU, hs⟩ := neighbourhood hz
  have he : p ⁻¹' U = p ⁻¹' {z} := by
    refine Subset.antisymm (fun t ht ↦ ?_) (preimage_mono (singleton_subset_iff.mpr hU))
    rcases hs ht with hp | ⟨a, ha⟩
    · exact hp
    have hc : IsClopen (p ⁻¹' {edge a}) :=
      ⟨isClosed_singleton.preimage p.continuous, (open_edge a).preimage p.continuous⟩
    have h0 : p 0 = edge a :=
      (show (0 : I) ∈ p ⁻¹' {edge a} from (hc.eq_univ ⟨t, ha.symm⟩).symm ▸ mem_univ _)
    exact ha.symm.trans (h0.symm.trans p.source)
  have hc : IsClopen (p ⁻¹' {z}) :=
    ⟨isClosed_singleton.preimage p.continuous, by rw [← he]; exact ho.preimage p.continuous⟩
  have h1 : p 1 = z :=
    (show (1 : I) ∈ p ⁻¹' {z} from (hc.eq_univ ⟨0, p.source⟩).symm ▸ mem_univ _)
  exact p.target.symm.trans h1

/-- The original copy is a union of path components. -/
theorem path_mem {z w : Space X} (h : Joined z w) : z ∈ range old ↔ w ∈ range old := by
  apply not_iff_not.mp
  exact ⟨fun hz ↦ (eq_of_joined hz h).symm ▸ hz, fun hw ↦ (eq_of_joined hw h.symm).symm ▸ hw⟩

/-- Based cubes stay in the original copy or inside a singleton. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (Space X) := by
  constructor
  intro z n hn
  by_cases hz : z ∈ range old
  · have : AsphericalSpace (range (old (X := X))) :=
      asphericalSpace_of_homeomorph old_embedding.isEmbedding.toHomeomorph
    exact PathPieces.subsingleton_at hz (fun _ h ↦ (path_mem h).mp hz) n hn
  have : AsphericalSpace ({z} : Set (Space X)) := CWComplexes.subsingleton_aspherical
  exact PathPieces.subsingleton_at (mem_singleton z) (fun _ h ↦ eq_of_joined hz h) n hn

/-- Torsion-freeness of the fundamental groups restricts to the original space. -/
theorem torsionFree [TorsionFreeFundamentalGroupSpace (Space X)] :
    TorsionFreeFundamentalGroupSpace X :=
  PathPieces.torsionFree old_embedding.isEmbedding (fun _ _ ↦ path_mem)

end TopologyByExample.TripleSpace
