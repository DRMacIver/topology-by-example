/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Limits

/-!
# A closed stationary subspace of an uncountable W-group subspace

The assignment of left limits to cuts is automatically continuous.
Every accumulation point of such limits is itself the left limit
at the supremum of some family of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

/-- The order topology on the countable ordinals. -/
local instance : TopologicalSpace Index := Preorder.topology Index

local instance : OrderTopology Index := ⟨rfl⟩

variable {X : Type*} [TopologicalSpace X]

namespace ReflectedFamily

variable (F : ReflectedFamily X)

/-- The assignment of a left limit to each cut. -/
def map : F.cuts → X := F.p ∘ Subtype.val

/-- Continuity follows by trapping a whole tail in a closed neighbourhood
of a limit, which therefore contains the limits on that tail. -/
theorem continuous [RegularSpace X] : Continuous F.map := by
  refine continuous_iff_continuousAt.mpr fun c ↦ ?_
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨V,hv,hc,hvu⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨b,hb,hV⟩ := F.limit c c.property _ hv
  refine mem_of_superset ((isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds
    (show c ∈ Subtype.val ⁻¹' Ioo b (next c) from ⟨hb,lt_next c⟩)) ?_
  intro d hd
  have hdc : d.val ≤ c.val := (lt_next_iff _ _).mp hd.2
  refine hvu (closure_minimal ?_ hc (F.approach d d.property b hd.1))
  rintro _ ⟨z,hz,rfl⟩
  exact hV z ⟨hz.1,lt_of_lt_of_le hz.2 hdc⟩

/-- A cluster point of a collection of left limits is approached by
the original sequence at a cut in the closure of that collection. -/
theorem closed [T1Space X] [LocallyCountableSpace X] : IsClosedMap F.map := by
  intro K hk
  let B := Subtype.val '' K
  have hb : B ⊆ F.cuts := by
    rintro _ ⟨z,_,rfl⟩
    exact z.property
  rw [map, image_comp, isClosed_iff_accPt]
  intro x hx
  obtain ⟨d,hn,hl,hm⟩ := cluster_cut (F.inj.mono hb) hx
  have hd := F.club.isLUB_mem (inter_subset_left.trans (hb.trans F.subset)) hn hl
  have hdx (b : Index) (hbd : b < d) : x ∈ closure (F.a '' Ioo b d) := by
    refine mem_closure_iff.mpr fun U hu hux ↦ ?_
    obtain ⟨_,hv,⟨c,⟨h1,h2,h3⟩,rfl⟩⟩ := mem_closure_iff.mp (hm b hbd) U hu hux
    obtain ⟨_,hw,⟨z,hz,rfl⟩⟩ := mem_closure_iff.mp (F.approach c (hb h1) b h2) U hu hv
    exact ⟨_,hw,z,⟨hz.1,lt_trans hz.2 h3⟩,rfl⟩
  obtain ⟨hd',hx'⟩ := F.complete d hd x hdx
  refine ⟨d,⟨⟨d,hd'⟩,hk.closure_subset ?_,rfl⟩,hx'⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact closure_mono inter_subset_left (hl.mem_closure hn)

end ReflectedFamily

/-- An uncountable locally countable T₁ subspace of a W-group where
every two uncountable closed sets meet contains a closed copy of
a stationary subset of the first uncountable ordinal. -/
theorem ClosedIntersection.stationary_copy [T1Space X] [LocallyCountableSpace X]
    [Uncountable X] [EmbedsInWGroup X] (h : ClosedIntersection X) :
    ∃ S : Set Index, IsStationary S ∧ ∃ f : S → X, IsClosedEmbedding f := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  obtain ⟨F⟩ := h.family
  exact ⟨F.cuts,F.stationary,F.map,
     .of_continuous_injective_isClosedMap F.continuous
      (fun x y he ↦ Subtype.ext (F.inj x.property y.property he)) F.closed⟩

end TopologyByExample.ChartOrdinal
