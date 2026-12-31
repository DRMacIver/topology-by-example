/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakRows
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# Finite intersections of convergent rows with compact sets

Weak Hausdorffness of the compactification suffices. With unique
sequential limits we can use either coherence of the compactification
or pseudoradiality of the ordinary subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha RadialMore

variable {X : Type*} [TopologicalSpace X]

/-- A convergent set gives a continuous map from the one-point
compactification of its discrete copy. -/
private theorem tendsto_subtype {S : Set (OnePoint X)} (hs : Converges ∞ S) :
    Tendsto (Subtype.val : S → OnePoint X) cofinite (𝓝 ∞) := by
  intro U hu
  exact mem_cofinite.mpr (((hs U hu).preimage Subtype.val_injective.injOn).subset
    fun z hz ↦ ⟨z.property, hz⟩)

/-- Under weak Hausdorffness each row is closed in the ordinary subspace. -/
theorem closed_row_of_weak [WeakHausdorffSpace (OnePoint X)]
    {S : Set (OnePoint X)} (hs : Converges ∞ S) :
    IsClosed (((↑) : X → OnePoint X) ⁻¹' S) := by
  let : TopologicalSpace S := ⊥
  let : DiscreteTopology S := ⟨rfl⟩
  let f : OnePoint S → OnePoint X := OnePoint.rec ∞ Subtype.val
  have hf : Continuous f := (continuous_iff_from_discrete _).mpr (tendsto_subtype hs)
  let j : X → OnePoint X := (↑)
  have he : j ⁻¹' S = j ⁻¹' range f := by
    ext x
    refine ⟨fun hx ↦ ⟨↑(⟨j x, hx⟩ : S), rfl⟩, ?_⟩
    rintro ⟨(_ | y), he⟩
    · exact (coe_ne_infty x he.symm).elim
    change j x ∈ S
    rw [← (show (y : OnePoint X) = j x from he)]
    exact y.property
  rw [he]
  exact (WeakHausdorffSpace.isClosed_range hf).preimage OnePoint.continuous_coe

/-- Intersect the closed row with each compact subset of the ordinary part. -/
theorem avoids_weakHausdorff [WeakHausdorffSpace (OnePoint X)] : AvoidsCompacts X := by
  have : WeakHausdorffSpace X := weak_of_onePoint
  have : KTwoHausdorff (OnePoint X) := two_of_weak
  have : UniqueSequentialLimitsSpace (OnePoint X) := k2h_us
  apply avoids_of_inter
  intro S _ hs K hk
  rw [← image_preimage_inter]
  exact (hk.inter_left (closed_row_of_weak hs)).image OnePoint.continuous_coe

variable [UniqueSequentialLimitsSpace (OnePoint X)]

/-- The compact row with infinity adjoined may be intersected with any
compact subset of the open part by coherence. -/
theorem avoids_coherent [h : CoherentSpace (OnePoint X)] : AvoidsCompacts X := by
  have : T1Space (OnePoint X) := t1Space_of_uniqueSequentialLimitsSpace
  apply avoids_of_inter
  intro S _ hs K hk
  have hc : IsCompact (insert ∞ S) := by
    simpa only [Subtype.range_coe] using (tendsto_subtype hs).isCompact_insert_range_of_cofinite
  have he : S ∩ ((↑) : X → OnePoint X) '' K = insert ∞ S ∩ ((↑) : X → OnePoint X) '' K := by
    refine subset_antisymm (inter_subset_inter_left _ (subset_insert _ _)) ?_
    rintro _ ⟨rfl | hm, hk⟩
    · exact (infty_notMem_image_coe hk).elim
    exact ⟨hm, hk⟩
  rw [he]
  exact h.isCompact_inter _ _ hc (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (hk.image OnePoint.continuous_coe) (CoherentTotallyDisconnected.isSaturated_of_t1 _)

/-- A countable row is sequentially closed in the open copy of X.
Pseudoradiality then supplies closedness. -/
theorem avoids_pseudo [h : Pseudo X] : AvoidsCompacts X := by
  have : T1Space (OnePoint X) := t1Space_of_uniqueSequentialLimitsSpace
  apply avoids_of_inter
  intro S hS hs K hk
  let j : X → OnePoint X := (↑)
  have hc : IsClosed (j ⁻¹' S) := by
    apply h.out
    apply RadialMore.countable_closed (hS.preimage OnePoint.coe_injective)
    intro u x hu ht
    by_contra hx
    have ht' : Tendsto (j ∘ u) atTop (𝓝 (j x)) := (OnePoint.continuous_coe.tendsto x).comp ht
    have hi : Tendsto (j ∘ u) atTop (𝓝 ∞) := by
      intro U hU
      have ho := (hs U hU).isClosed.isOpen_compl
      exact (ht'.eventually (ho.mem_nhds (show j x ∈ (S \ U)ᶜ from fun hz ↦ hx hz.1))).mono
        fun n hn ↦ by_contra fun hm ↦ hn ⟨hu n, hm⟩
    exact coe_ne_infty x (UniqueSequentialLimitsSpace.eq_of_tendsto ht' hi)
  rw [← image_preimage_inter]
  exact (hk.inter_left hc).image OnePoint.continuous_coe

end TopologyByExample.OnePointTests
