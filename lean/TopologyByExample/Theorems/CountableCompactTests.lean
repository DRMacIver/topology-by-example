/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.CompactTestTightness
import Mathlib.Tactic.TypeStar

/-!
# Countability properties from countable compact subsets

Compact tests suffice for countable tightness when every compact set is
countable. With pointwise countable type and the T₁ axiom each point is
a Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactSetsCountable

variable {X : Type*} [TopologicalSpace X]

/-- A compactly coherent space with only countable compact sets has countable tightness. -/
theorem countablyTight [CompactlyCoherentSpace X] (h : CompactSetsCountable X) :
    CountablyTightSpace X := by
  apply CompactRadialLayers.tight_of_closed
  intro A ha
  refine (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦ ?_
  have hc : (K ∩ A).Countable := (h K hk).mono inter_subset_left
  have he : (Subtype.val : K → X) ⁻¹' A = Subtype.val ⁻¹' closure (K ∩ A) :=
    Subset.antisymm (fun x hx ↦ subset_closure ⟨x.property, hx⟩)
      (preimage_mono (ha _ inter_subset_right hc))
  rw [he]
  exact isClosed_closure.preimage continuous_subtypeVal

/-- Intersecting the outer base at a compact set and removing countably many other points
gives a Gδ singleton. -/
theorem gdeltaPoints [T1Space X] (h : CompactSetsCountable X) (ht : PointwiseCountableType X)
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨K, hx, hk, hb⟩ := ht x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have he : K = ⋂ n, B n := by
    refine Subset.antisymm (subset_iInter fun n ↦ (ho n).2) ?_
    intro y hy
    by_contra hn
    have hm : ({y} : Set X)ᶜ ∈ 𝓝ˢ K :=
      isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hn)
    obtain ⟨n, hs⟩ := hh.mem_iff.mp hm
    exact hs (mem_iInter.mp hy n) rfl
  have hg : IsGδ K := he.symm ▸ IsGδ.iInter_of_isOpen (fun n ↦ (ho n).1)
  have hs : ({x} : Set X) = K ∩ ⋂ y ∈ K \ {x}, ({y} : Set X)ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_iInter, Set.mem_sdiff, mem_compl_iff]
    grind
  rw [hs]
  exact hg.inter (IsGδ.biInter_of_isOpen ((h K hk).mono sdiff_subset) fun _ _ ↦
    isClosed_singleton.isOpen_compl)

end TopologyByExample.CompactSetsCountable
