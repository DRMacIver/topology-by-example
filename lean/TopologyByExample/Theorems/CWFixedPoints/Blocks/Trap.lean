/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Subedge

/-!
# Finitely many new cuts from one attaching map

Suppose the image lies in the graph and a previously covered closed
set, or is a singleton. Within an exposed gap, two parameters missing
from the image cut out a part of the attaching sphere that is both open
and closed. This gives the interval trapping condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Skeleton

variable {X S : Type} [TopologicalSpace X] [T2Space X] [TopologicalSpace S]
  [PreconnectedSpace S] (G : Skeleton X) (e : G.E) {w : C(S, X)} {A : Set X}

theorem traps (ha : IsClosed A) (hw : (range w).Nontrivial → range w ⊆ G.space ∪ A)
    {l r : ℝ} (hs : Ioo l r ⊆ Ioo (0 : ℝ) 1) (hd : Disjoint (Ioo l r) (G.edge e ⁻¹' A)) :
    Traps (Ioo l r) (G.edge e ⁻¹' (A ∪ range w)) := by
  intro a ha' han b hb' hbn hit
  obtain ⟨t, ht, hm⟩ := hit
  have hs' : Ioo a b ⊆ Ioo l r := Ioo_subset_Ioo ha'.1.le hb'.2.le
  have hmem {u : ℝ} (hu : u ∈ Ioo l r) (he : G.edge e u ∈ A ∪ range w) :
      G.edge e u ∈ range w := he.resolve_left (disjoint_left.mp hd hu)
  obtain ⟨s, he⟩ := hmem (hs' hm) ht
  let U := G.edge e '' Ioo a b
  have hu : w s ∈ U := ⟨_, hm, he.symm⟩
  have hall : range w ⊆ U := by
    by_cases hn : (range w).Nontrivial
    · have ho := G.open_lift e ha (hw hn) isOpen_Ioo (hs'.trans hs) (hd.mono_left hs')
      have hc : IsClosed (w ⁻¹' U) := by
        have he' : w ⁻¹' U = w ⁻¹' (G.edge e '' Icc a b) := by
          ext z
          constructor
          · exact fun h ↦ image_mono Ioo_subset_Icc_self h
          rintro ⟨v, hv, he⟩
          exact ⟨v, ⟨hv.1.lt_of_ne fun h ↦ han (Or.inr ⟨z, h.symm ▸ he.symm⟩),
            hv.2.lt_of_ne fun h ↦ hbn (Or.inr ⟨z, h ▸ he.symm⟩)⟩, he⟩
        rw [he']
        exact ((isCompact_Icc.image (G.edge e).continuous).isClosed).preimage w.continuous
      have he' := (show IsClopen (w ⁻¹' U) from ⟨hc, ho⟩).eq_univ ⟨s, hu⟩
      exact range_subset_iff.mpr fun z ↦ (show z ∈ w ⁻¹' U by rw [he']; trivial)
    intro x hx
    have he' := not_nontrivial_iff.mp hn hx (mem_range_self s)
    exact he'.symm ▸ hu
  rintro v ⟨hv, hv'⟩
  obtain ⟨u, hu, he'⟩ := hall (hmem hv hv')
  exact G.inj e (hs (hs' hu)) (hs hv) he' ▸ hu

theorem finite_new_frontier [CompactSpace S] (ha : IsClosed A)
    (hw : (range w).Nontrivial → range w ⊆ G.space ∪ A)
    (hf : (Ioo 0 1 ∩ frontier (G.edge e ⁻¹' A)).Finite) :
    (Ioo 0 1 ∩ frontier (G.edge e ⁻¹' (A ∪ range w))).Finite :=
  finite_frontier_extension (ha.preimage (G.edge e).continuous)
    ((ha.union (isCompact_range w.continuous).isClosed).preimage (G.edge e).continuous)
    (preimage_mono subset_union_left) hf (fun _ _ ↦ G.traps e ha hw)

end TopologyByExample.FixedPointIndex.Skeleton
