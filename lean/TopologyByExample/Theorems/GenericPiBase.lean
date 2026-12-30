/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.SmallClasses

/-!
# Generic points from category and small π-bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GenericPiBase

noncomputable section

variable {X : Type*} [TopologicalSpace X]

private theorem avoid (hg : ¬HasGenericPoint X) (x : X) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ x ∉ U := by
  by_contra! h
  exact hg (HasGenericPoint.iff_dense.mpr ⟨x, dense_iff_inter_open.mpr
    fun U ho hn ↦ ⟨x, h U ho hn, rfl⟩⟩)

/-- In a hyperconnected space, countably many π-basic open sets suffice to test
whether a point is generic. Each failure is nowhere dense. -/
theorem generic [PreirreducibleSpace X] [h : CountablePiWeight X]
    (hc : ¬IsMeagre (univ : Set X)) : HasGenericPoint X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := h.out
  have hm : IsMeagre (⋃ U ∈ B, Uᶜ) := by
    apply isMeagre_biUnion hb
    intro U hu
    obtain ⟨op, ne⟩ := ho U hu
    exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨op, op.dense ne⟩).2.isMeagre
  by_contra hg
  apply hc
  refine hm.mono fun x _ ↦ ?_
  obtain ⟨U, op, ne, hx⟩ := avoid hg x
  obtain ⟨V, hv, hs⟩ := hr U op ne
  exact mem_iUnion₂.mpr ⟨V, hv, fun h ↦ hx (hs h)⟩

/-- When opens form a chain, choosing one nonempty open set missing each member
of a countable dense set gives a countable π-base. -/
theorem small [h : HereditarilyConnectedSpace X] [SeparableSpace X]
    (hg : ¬HasGenericPoint X) : CountablePiWeight X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  choose V ho hn hv using avoid hg
  refine ⟨V '' D, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨x, _, rfl⟩
    exact ⟨ho x, hn x⟩
  intro U hu ne
  obtain ⟨x, hx, hxd⟩ := hd.inter_open_nonempty U hu ne
  have hnot : ¬U ⊆ V x := fun hs ↦ hv x (hs hx)
  refine ⟨V x, mem_image_of_mem _ hxd, ?_⟩
  exact (hereditarilyConnectedSpace_iff_isChain_isOpen.mp h hu (ho x)
    (fun e ↦ hnot (subset_of_eq e))).resolve_left hnot

end

end TopologyByExample.GenericPiBase
