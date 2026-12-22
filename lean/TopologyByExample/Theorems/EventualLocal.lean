/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualLabels
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LabelCover
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local contractibility of the eventual label space

The contraction fixing prescribed labels agrees with its target on a tail at
each positive time. It therefore restricts to eventually alternating labels.
Inside a covering chart this gives open contractible neighbourhoods downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.EventualLabels

variable {G : Type*} [Group G]

private theorem contractible_trace (x : Total G) {S : Set (LabelCover.Total G)} (F : Set ℕ)
    (hs : ∀ y, y ∈ S ↔ ∀ n ∈ F, y.val n = x.val.val n) :
    ContractibleSpace ↥(Subtype.val ⁻¹' S : Set (Total G)) := by
  let V : Set (Total G) := Subtype.val ⁻¹' S
  let f : I × V → S := fun z ↦ LabelCover.move x.val F hs (z.1, ⟨z.2.val.val, z.2.property⟩)
  have hf : Continuous f :=
    (LabelCover.continuous_move x.val F hs).comp
      (continuous_fst.prodMk ((continuous_subtypeVal.comp
        (continuous_subtypeVal.comp continuous_snd)).subtype_mk fun z ↦ z.2.property))
  have hzero (y : V) : (f (0, y)).val = y.val.val :=
    LabelCover.Total.ext (funext (LabelCover.entry_zero x.val F hs ⟨_, y.property⟩))
  have htail (z : I × V) : ∃ g : G, ∀ᶠ n in atTop,
      (f z).val.val n = (g • LabelCover.first G).val n := by
    obtain ⟨t, y⟩ := z
    rcases t.property.1.eq_or_lt with ht | ht
    · have he : t = 0 := Subtype.ext ht.symm
      rw [he, hzero]
      exact y.val.property
    obtain ⟨g, hg⟩ := x.property
    refine ⟨g, ?_⟩
    filter_upwards [LabelCover.eventually_cut_lt ht, hg] with n hn he
    simp [f, LabelCover.move, LabelCover.entry, hn, not_lt.mpr hn.le, he]
  have hx : x ∈ V := (hs _).mpr fun _ _ ↦ rfl
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨x, hx⟩, ⟨{
    toFun := fun z ↦ ⟨⟨(f z).val, htail z⟩, (f z).property⟩
    continuous_toFun := ((continuous_subtypeVal.comp hf).subtype_mk htail).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (Subtype.ext (hzero y))
    map_one_left := ?_
  }⟩⟩
  intro y
  refine Subtype.ext (Subtype.ext (LabelCover.Total.ext (funext fun n ↦ ?_)))
  change (f (1, y)).val.val n = x.val.val n
  simp [f, LabelCover.move, LabelCover.entry, LabelCover.cut_lt_one,
    not_lt.mpr (LabelCover.cut_lt_one _).le]

/-- Each neighbourhood of an orbit contains an open contractible neighbourhood
obtained by restricting a chart to finitely many label conditions. -/
theorem localContractible : LocalHomotopy.LocalContractible (Space G) := by
  intro y U hU
  obtain ⟨x, rfl⟩ := quotient_covering.surjective y
  obtain ⟨e, hx, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph x
  have hn := inter_mem (e.open_source.mem_nhds hx)
    (quotient_covering.continuous.continuousAt.preimage_mem_nhds hU)
  have hi : IsInducing (Subtype.val : Total G → LabelCover.Total G) := ⟨rfl⟩
  rw [hi.nhds_eq_comap x] at hn
  obtain ⟨W, hW, hsub⟩ := Filter.mem_comap.mp hn
  have ht : (inferInstance : TopologicalSpace (LabelCover.Total G)) =
      generateFrom {V | ∃ n a, V = LabelCover.slice n a} := rfl
  have hb := isTopologicalBasis_of_subbasis ht
  obtain ⟨V, hV, hxV, hVW⟩ := hb.mem_nhds_iff.mp hW
  have hop : IsOpen (Subtype.val ⁻¹' V : Set (Total G)) :=
    (hb.isOpen hV).preimage continuous_subtypeVal
  have ho := quotient_covering.isCoveringMap.isOpenMap _ hop
  have h := (preimage_mono (f := (Subtype.val : Total G → _)) hVW).trans hsub
  refine ⟨_, ho.mem_nhds ⟨x, hxV, rfl⟩, ho,
    image_subset_iff.mpr (h.trans inter_subset_right), ?_⟩
  have hhome := e.homeomorphOfImageSubsetSource (h.trans inter_subset_left)
    (show e '' _ = project '' (Subtype.val ⁻¹' V) by rw [he])
  apply hhome.contractibleSpace_iff.mp
  obtain ⟨S, ⟨_, hs⟩, rfl⟩ := hV
  apply contractible_trace x {n | ∃ a, LabelCover.slice n a ∈ S}
  intro z
  constructor
  · rintro hz n ⟨a, ha⟩
    have hn : z.val n = some a := hz _ ha
    exact hn.trans (show x.val.val n = some a from hxV _ ha).symm
  · intro hz V hV
    obtain ⟨n, a, rfl⟩ := hs hV
    exact (hz n ⟨a, hV⟩).trans (hxV _ hV)

end TopologyByExample.EventualLabels
