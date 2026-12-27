/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Tactic.TypeStar

/-!
# Dense compact witnesses and recurring points

A finite dense subset provides convergent selections and countable
pracompactness. When the open sets form a chain the saturation of any
point plays the same role.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable pracompactness follows from the presence of a dense compact set. -/
theorem CountablyPracompactSpace.of_compact_dense {D : Set X}
    (hc : IsCompact D) (hd : Dense D) : CountablyPracompactSpace X := by
  refine ⟨D, hd, fun u hu ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := hc.exists_mapClusterPt_of_frequently (l := atTop)
    (f := u) (Eventually.of_forall hu).frequently
  exact ⟨x, hx⟩

/-- Finite dense sets allow point selections with constant subsequences. -/
theorem SelectivelySequentiallyPseudocompactSpace.of_finite_dense {D : Set X}
    (hf : D.Finite) (hd : Dense D) : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  choose u hu hd' using fun n ↦ hd.inter_open_nonempty _ (ho n) (hn n)
  have h : ∃ᶠ n in atTop, ∃ x ∈ D, u n = x :=
    (Eventually.of_forall fun n ↦ ⟨_, hd' n, rfl⟩).frequently
  obtain ⟨x, -, hx⟩ := hf.frequently_exists.mp h
  obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hx
  exact ⟨u, hu, x, φ, hφ, tendsto_const_nhds.congr fun n ↦ (he n).symm⟩

namespace ArtinianSpace

/-- Artinian spaces have finite dense sets, hence are countably pracompact. -/
theorem countablyPracompact [ArtinianSpace X] : CountablyPracompactSpace X := by
  obtain ⟨D, -, hf, hd⟩ := finite_dense (univ : Set X)
  exact .of_compact_dense hf.isCompact fun x ↦ hd (mem_univ x)

/-- Artinian spaces admit convergent selections. -/
theorem selectivelySequentially [ArtinianSpace X] :
    SelectivelySequentiallyPseudocompactSpace X := by
  obtain ⟨D, -, hf, hd⟩ := finite_dense (univ : Set X)
  exact .of_finite_dense hf fun x ↦ hd (mem_univ x)

end ArtinianSpace

namespace HasGenericPoint

/-- The dense singleton witnesses countable pracompactness. -/
theorem countablyPracompact [h : HasGenericPoint X] : CountablyPracompactSpace X := by
  obtain ⟨p, hp⟩ := iff_dense.mp h
  exact .of_compact_dense isCompact_singleton hp

/-- Use the generic point as each selection. -/
theorem selectivelySequentially [h : HasGenericPoint X] :
    SelectivelySequentiallyPseudocompactSpace X := by
  obtain ⟨p, hp⟩ := iff_dense.mp h
  exact .of_finite_dense (finite_singleton p) hp

end HasGenericPoint

namespace HereditarilyConnectedSpace

/-- In a space whose opens form a chain the saturation of each singleton is dense. -/
theorem dense_saturation [h : HereditarilyConnectedSpace X] (x : X) :
    Dense (saturation ({x} : Set X)) := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_cases hx : x ∈ U
  · exact ⟨x, hx, subset_saturation _ rfl⟩
  obtain ⟨y, hy⟩ := hn
  refine ⟨y, hy, fun V hv ↦ ?_⟩
  have hx' : x ∈ V := hv.2 rfl
  have hne : U ≠ V := fun e ↦ hx (e.symm ▸ hx')
  rcases hereditarilyConnectedSpace_iff_isChain_isOpen.mp h hu hv.1 hne with hs | hs
  · exact hs hy
  exact (hx (hs hx')).elim

/-- Countable pracompactness in a hereditarily connected space. -/
theorem countablyPracompact [HereditarilyConnectedSpace X] : CountablyPracompactSpace X := by
  rcases isEmpty_or_nonempty X with h | ⟨⟨x⟩⟩
  · exact .of_countablyCompact
  exact .of_compact_dense (IsCompact.saturation isCompact_singleton) (dense_saturation x)

/-- Every sequence in the dense saturation converges to the specified point. -/
theorem selectivelySequentially [HereditarilyConnectedSpace X] :
    SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨x, -⟩ := hn 0
  choose u hu hm using fun n ↦ (dense_saturation x).inter_open_nonempty _ (ho n) (hn n)
  refine ⟨u, hu, x, id, strictMono_id, tendsto_nhds.mpr fun V hv hx ↦ ?_⟩
  exact Eventually.of_forall fun n ↦ hm n V ⟨hv, singleton_subset_iff.mpr hx⟩

end HereditarilyConnectedSpace

/-- If countable subsets are closed, the cluster point of a selection recurs infinitely. -/
theorem SelectivelyPseudocompactSpace.weaklyCompactBounded [hc : CountableSetsClosed X]
    (h : SelectivelyPseudocompactSpace X) : WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨u, hu, x, hx⟩ := h U ho hn
  let A := range u \ {x}
  have hA : IsClosed A := hc.out _ ((countable_range u).mono sdiff_subset)
  have hv : Aᶜ ∈ 𝓝 x := hA.isOpen_compl.mem_nhds fun he ↦ he.2 rfl
  refine ⟨{x}, isCompact_singleton, (mapClusterPt_iff_frequently.mp hx _ hv).mono fun n hm ↦ ?_⟩
  exact ⟨u n, hu n, Classical.byContradiction fun he ↦ hm ⟨mem_range_self n, he⟩⟩

end TopologyByExample
