/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CopiesDensity
public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.SingletonSaturations
import Mathlib.Tactic.TypeStar

/-!
# Dense Gδ sets in clopen copies

Each Gδ set in one copy can be repeated in all the copies at once. This
allows detection of even the weak Volterra property in a single copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CocountableCopyFamily

variable {X N Y ι : Type*} [TopologicalSpace X] [TopologicalSpace N] [TopologicalSpace Y]
variable {b : X → Y} {f : ι → N → Y}

/-- Repeat a Gδ set in every copy, using the same sequence of open sets in all copies. -/
theorem repeat_isGδ (h : CocountableCopyFamily b f) {A : Set N} (ha : IsGδ A) :
    IsGδ (repeatSet f A) := by
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  have he : repeatSet f (⋂ n, U n) = ⋂ n, repeatSet f (U n) := by
    ext y
    rcases h.cover y with ⟨x, rfl⟩ | ⟨i, z, rfl⟩
    · exact iff_of_false (h.outside _ x) fun hx ↦ h.outside _ x (mem_iInter.mp hx 0)
    have hm (A : Set N) : f i z ∈ repeatSet f A ↔ z ∈ A :=
      Set.ext_iff.mp (h.trace i A) z
    simp only [hm, mem_iInter]
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun i ↦ (h.opened i).isOpenMap _ (hu n)

variable [Nonempty N] [Nonempty X]

/-- The almost P condition agrees with that of any one of the copies. -/
theorem almostP_iff (h : CocountableCopyFamily b f) : AlmostPSpace Y ↔ AlmostPSpace N := by
  refine ⟨AlmostPSpace.of_isOpenEmbedding (h.opened h.inhabited.some), ?_⟩
  rintro hp G hg ⟨y, hy⟩
  rcases h.cover y with ⟨x, rfl⟩ | ⟨i, z, rfl⟩
  · obtain ⟨i, hi⟩ := h.whole G hg x hy
    have hs : range (f i) ⊆ G := range_subset_iff.mpr hi
    exact (range_nonempty (f i)).mono (interior_maximal hs (h.opened i).isOpen_range)
  exact hp.interior_of_mem_image (h.opened i).continuous (h.opened i).isOpenMap hg hy

/-- Volterra is detected on a single copy. -/
theorem volterra_iff (h : CocountableCopyFamily b f) : VolterraSpace Y ↔ VolterraSpace N := by
  refine ⟨VolterraSpace.of_isOpenEmbedding (h.opened h.inhabited.some), ?_⟩
  intro hv A B da ga db gb
  apply h.dense
  intro i
  have ho := h.opened i
  exact hv _ _ (da.preimage ho.isOpenMap) (ga.preimage ho.continuous)
    (db.preimage ho.isOpenMap) (gb.preimage ho.continuous)

/-- Weakly Volterra is detected on a single copy. -/
theorem weaklyVolterra_iff (h : CocountableCopyFamily b f) :
    WeaklyVolterraSpace Y ↔ WeaklyVolterraSpace N := by
  have ho := h.opened h.inhabited.some
  refine ⟨?_, WeaklyVolterraSpace.map ho.continuous ho.isOpenMap⟩
  intro hw A B da ga db gb
  by_contra hn
  have hd := h.repeat_disjoint (disjoint_iff_inter_eq_empty.mpr
    (not_nonempty_iff_eq_empty.mp hn))
  exact (hw _ _ (h.repeat_dense da) (h.repeat_isGδ ga) (h.repeat_dense db)
    (h.repeat_isGδ gb)).ne_empty (disjoint_iff_inter_eq_empty.mp hd)

/-- No sigma-locally finite π-base is possible. -/
theorem no_piBase (h : CocountableCopyFamily b f) : ¬ SigmaLocallyFinitePiBase Y := by
  intro hp
  let x := Classical.arbitrary X
  have he : (interior (saturation ({b x} : Set Y))).Nonempty := by
    apply hp.interior_saturation
    intro G hg hx
    obtain ⟨i, hi⟩ := h.whole G hg x hx
    have hs : range (f i) ⊆ G := range_subset_iff.mpr hi
    exact (range_nonempty (f i)).mono (interior_maximal hs (h.opened i).isOpen_range)
  obtain ⟨i, n, hn⟩ := h.meets isOpen_interior he
  have hx : b x ∉ range (f i) := by
    rintro ⟨z, hz⟩
    exact h.apart x i z hz.symm
  have hn' : f i n ∈ saturation ({b x} : Set Y) := interior_subset hn
  exact hn' _ ⟨(h.closed i).isClosed_range.isOpen_compl,
    singleton_subset_iff.mpr hx⟩ (mem_range_self _)

end TopologyByExample.CocountableCopyFamily
