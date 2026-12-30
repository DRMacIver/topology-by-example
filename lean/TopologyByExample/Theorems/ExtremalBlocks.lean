/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Open blocks around the nonisolated points of a space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- A countable set of isolated points supplies an open neighbourhood
of each adherent point. Remove the other nonisolated points. -/
theorem small [CountablyTightSpace X] [ExtremallyDisconnected X]
    (hd : DenseIsolatedPoints X) (hn : NodecSpace X) : LocallyCountableSpace X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  have hi : Dense I := hd
  have hm : IsNowhereDense Iᶜ := hd.nowhereDense_compl hi
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨A, hs, hc, hx⟩ := CountablyTightSpace.out I x (hi x)
  have ho : IsOpen A := isOpen_iff_mem_nhds.mpr fun y hy ↦
    mem_of_superset ((show IsOpen ({y} : Set X) from hs hy).mem_nhds rfl)
      (singleton_subset_iff.mpr hy)
  have he : IsClosed (Iᶜ \ {x}) := hn _ (hm.mono sdiff_subset)
  refine ⟨_, ((ExtremallyDisconnected.open_closure A ho).sdiff he).mem_nhds
    ⟨hx, fun h ↦ h.2 rfl⟩, (hc.insert x).mono ?_⟩
  rintro y ⟨hy, hn⟩
  by_cases hyx : y = x
  · exact .inl hyx
  have hiy : y ∈ I := by_contra fun h ↦ hn ⟨h, hyx⟩
  obtain ⟨z, hz, hza⟩ := mem_closure_iff.mp hy _ hiy rfl
  exact .inr ((show z = y from hz) ▸ hza)

/-- Expand the nonisolated points disjointly, refine the cover there
and use open singletons elsewhere. No separation axiom is needed in
addition to the disjoint expansion hypothesis. -/
theorem ultra [CollectionwiseHausdorffSpace X] (hd : DenseIsolatedPoints X)
    (hn : NodecSpace X) : UltraparacompactSpace X := by
  classical
  let D := {x : X | IsOpen ({x} : Set X)}ᶜ
  have hm : IsNowhereDense D := hd.nowhereDense_compl hd
  obtain ⟨W, hw, hx, hdw⟩ := CollectionwiseHausdorffSpace.expand D (hn D hm)
    (NodecSpace.iff_discrete.mp hn D hm)
  constructor
  intro U ho hc
  choose A ha hxa using fun x ↦ Refinements.member hc x
  let V (d : D) := W d ∩ A d.val
  let R := (⋃ d, V d)ᶜ
  have hi (x : X) (hr : x ∈ R) : IsOpen ({x} : Set X) := by
    by_contra h
    exact hr (mem_iUnion.mpr ⟨⟨x, h⟩, hx _, hxa x⟩)
  let B := range V ∪ (fun x ↦ ({x} : Set X)) '' R
  refine ⟨fun _ ↦ B, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ (⟨d, rfl⟩ | ⟨y, hy, rfl⟩)
    · exact (hw d).inter (ho _ (ha _))
    exact hi y hy
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ ⋃ d, V d
    · obtain ⟨d, h⟩ := mem_iUnion.mp hy
      exact ⟨_, .inl (mem_range_self d), h⟩
    exact ⟨_, .inr ⟨y, hy, rfl⟩, rfl⟩
  · rintro _ (⟨d, rfl⟩ | ⟨y, -, rfl⟩)
    · exact ⟨_, ha d.val, inter_subset_right⟩
    exact ⟨_, ha y, singleton_subset_iff.mpr (hxa y)⟩
  · rintro _ ⟨(⟨d, rfl⟩ | ⟨y, hy, rfl⟩), h⟩ _ ⟨(⟨e, rfl⟩ | ⟨z, hz, rfl⟩), k⟩
    · exact congrArg V (by_contra fun ne ↦ disjoint_left.mp (hdw ne) h.1 k.1)
    · exact (hz (mem_iUnion.mpr ⟨d, mem_singleton_iff.mp k ▸ h⟩)).elim
    · exact (hy (mem_iUnion.mpr ⟨e, mem_singleton_iff.mp h ▸ k⟩)).elim
    exact congrArg singleton ((mem_singleton_iff.mp h).symm.trans (mem_singleton_iff.mp k))

end

end TopologyByExample.ExtremalFan
