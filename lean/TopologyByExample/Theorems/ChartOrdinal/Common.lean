/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Fixed
public import TopologyByExample.Theorems.ChartOrdinal.Cluster

/-!
# Common fixed points in refinements of the ordinal topology

For an ordinal enumeration with clopen initial segments, an accumulation
point at an ordinal cut is necessarily the point with that index.
Countable extent now gives a stationary set of such points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

variable {X : Type*} [TopologicalSpace X] [T1Space X] (a : Index ≃ X)
  (hc : ∀ c, IsClopen (a '' Iic c))
  (extent : ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A))

include hc extent

/-- For a topology finer than the ordinal topology, countable extent
forces a stationary set of points in the closure of their predecessors. -/
theorem stationary_nonisolated : IsStationary {c | a c ∈ closure (a '' Iio c)} := by
  have : LocallyCountableSpace X := by
    refine ⟨fun x ↦ ⟨a '' Iic (a.symm x), (hc _).isOpen.mem_nhds ?_, ?_⟩⟩
    · exact ⟨_,mem_Iic.mpr le_rfl,a.apply_symm_apply x⟩
    have hb : (Iio (next (a.symm x))).Countable := countable_coe_iff.mp inferInstance
    exact (hb.mono (Iic_subset_Iio.mpr (lt_next _))).image a
  have hs := stationary_cluster extent a.injective
  refine (isStationary_inter_club hs (isClub_Ioi zero)).mono ?_
  rintro c ⟨⟨x,hx⟩,hpos⟩
  have hm : x ∈ closure (a '' Iio c) :=
    closure_mono (image_mono Ioo_subset_Iio_self) (hx zero hpos)
  obtain ⟨z,hz,rfl⟩ := closure_minimal (image_mono Iio_subset_Iic_self)
    (hc c).isClosed hm
  have he : z = c := by
    refine (show z ≤ c from hz).eq_of_not_lt fun hn ↦ ?_
    obtain ⟨_,⟨t,ht,het⟩,⟨w,hw,rfl⟩⟩ := mem_closure_iff.mp (hx z hn)
      _ (hc z).isOpen ⟨z,mem_Iic.mpr le_rfl,rfl⟩
    exact hw.1.not_ge ((a.injective het).symm.trans_le ht)
  exact he ▸ hm

/-- In a refinement of the countable ordinals of countable extent,
every countable family of continuous self-injections fixes every
point of a common stationary set. -/
theorem common_fixed {ι : Type*} [Countable ι] (f : ι → X → X)
    (hf : ∀ i, Continuous (f i)) (hi : ∀ i, Injective (f i)) :
    IsStationary {c | ∀ i, f i (a c) = a c} :=
  stationary_fixed a (fun c ↦ (hc c).isClosed) (stationary_nonisolated a hc extent) f hf hi

end TopologyByExample.ChartOrdinal
