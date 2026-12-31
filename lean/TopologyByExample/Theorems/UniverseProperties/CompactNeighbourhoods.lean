/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.LocalToGlobal

/-!
# A closed subspace without compact hereditarily separable neighbourhoods

Assume every hereditarily separable compact Hausdorff space is perfectly normal.
In a countably compact perfectly normal Hausdorff space the points with a compact hereditarily
separable neighbourhood form a Lindelöf hereditarily separable open subspace. Removing this
subspace preserves noncompactness. In the remainder even a single compact hereditarily
separable neighbourhood would extend to one in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.CompactNeighbourhoods

open Set TopologicalSpace Topology

variable {X : Type u} [TopologicalSpace X]

/-- A countably compact perfectly normal Hausdorff space has countable spread. -/
theorem countableSpread [T1Space X] [PerfectlyNormalSpace X] [CountablyCompactSpace X] :
    CountableSpread X := by
  refine ⟨fun D hD ↦ ?_⟩
  obtain ⟨U, F, ho, hc, he⟩ := hD.isLocallyClosed
  obtain ⟨V, hV, hv⟩ := ho.isClosed_compl.isGδ.eq_iInter_nat
  have hu : U = ⋃ n, (V n)ᶜ := by rw [← compl_iInter, ← hv, compl_compl]
  rw [hu, iUnion_inter] at he
  have hf (n : ℕ) : ((V n)ᶜ ∩ F).Finite := by
    by_contra hi
    have hd := hD.mono (show (V n)ᶜ ∩ F ⊆ D by
      rw [he]
      exact subset_iUnion (fun i ↦ (V i)ᶜ ∩ F) n)
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) hi
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp
      ⟨(hV n).isClosed_compl.inter hc, hd⟩ x hx
  rw [he]
  exact countable_iUnion fun n ↦ (hf n).countable

/-- In a space of countable spread, local hereditary separability implies hereditary
separability. The neighbourhoods may lie in the ambient space. -/
theorem hereditarilySeparable_of_local [CountableSpread X] {Y : Set X}
    (h : ∀ x ∈ Y, ∃ K ∈ 𝓝 x, HereditarilySeparableSpace K) :
    HereditarilySeparableSpace Y := by
  refine ⟨fun S ↦ ?_⟩
  let f : S → X := fun x ↦ x.val.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have : CountableSpread S := countableSpread_of_embedding hf
  have : WeaklyLindelofSpace S := WeaklyLindelofSpace.of_ccc ccc_of_countableSpread
  have : LocallySeparableSpace S := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K, hn, hK⟩ := h (f x) x.val.property
    refine ⟨f ⁻¹' K, hf.continuous.continuousAt hn, ?_⟩
    let e := (hf.restrict (mapsTo_preimage f K)).toHomeomorph.symm
    have := hK.out (range (mapsTo_preimage f K).restrict)
    exact e.surjective.denseRange.separableSpace e.continuous
  exact LocallySeparableSpace.separable

private theorem union_cover {A B C : Set X}
    [HereditarilySeparableSpace A] [HereditarilySeparableSpace B] (hc : C ⊆ A ∪ B) :
    HereditarilySeparableSpace C := by
  let P (b : Bool) := if b then A else B
  apply hereditarilySeparableSpace_of_iUnion (K := fun b ↦ (Subtype.val : C → X) ⁻¹' P b)
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases hc x.property with h | h
    · exact mem_iUnion.mpr ⟨true, h⟩
    · exact mem_iUnion.mpr ⟨false, h⟩
  · intro b
    have : HereditarilySeparableSpace (P b) := by
      cases b
      · exact ‹HereditarilySeparableSpace B›
      · exact ‹HereditarilySeparableSpace A›
    exact Factors.hereditarilySeparable
      (IsEmbedding.subtypeVal.restrict (mapsTo_preimage _ (P b)))

private theorem locallyCompact [RegularSpace X] {Y : Set X} (ho : IsOpen Y)
    (h : ∀ x ∈ Y, ∃ K ∈ 𝓝 x, IsCompact K) : WeaklyLocallyCompactSpace Y := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hn, hc⟩ := h _ x.property
  obtain ⟨F, hm, hf, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds x.property)
  have hi := IsEmbedding.subtypeVal (p := fun x ↦ x ∈ Y)
  refine ⟨Subtype.val ⁻¹' (K ∩ F), ?_, hi.continuous.continuousAt (Filter.inter_mem hn hm)⟩
  refine hi.isInducing.isCompact_preimage' (hc.inter_right hf) ?_
  rw [Subtype.range_val]
  exact inter_subset_right.trans hs

variable [T2Space X]

private theorem lindelof
    (hk : ∀ (Z : Type u) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
      [HereditarilySeparableSpace Z], PerfectlyNormalSpace Z)
    [WeaklyLocallyCompactSpace X] [HereditarilySeparableSpace X] : LindelofSpace X := by
  have : HereditarilySeparableSpace (OnePoint X) :=
    CompactHausdorff.onePoint_hereditarilySeparable_iff.mpr inferInstance
  by_contra hn
  exact CompactHausdorff.onePoint_not_perfectlyNormal_of_not_lindelof hn (hk (OnePoint X))

/-- Under the compact hereditary separability principle, any noncompact countably compact
perfectly normal Hausdorff space has a noncompact closed subspace none of whose points has a
compact hereditarily separable neighbourhood. -/
theorem exists_closed [CountablyCompactSpace X] [PerfectlyNormalSpace X]
    (hk : ∀ (Z : Type u) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
      [HereditarilySeparableSpace Z], PerfectlyNormalSpace Z)
    (hnc : ¬CompactSpace X) :
    ∃ F : Set X, IsClosed F ∧ ¬IsCompact F ∧
      ∀ x : F, ∀ K ∈ 𝓝 x, IsCompact K → ¬HereditarilySeparableSpace K := by
  classical
  let Y := {x : X | ∃ K ∈ 𝓝 x, IsCompact K ∧ HereditarilySeparableSpace K}
  have ho : IsOpen Y := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hn, hK⟩
    exact Filter.mem_of_superset (eventually_eventually_nhds.mpr hn) fun y hy ↦ ⟨K, hy, hK⟩
  have : CountableSpread X := countableSpread
  have : HereditarilySeparableSpace Y := hereditarilySeparable_of_local (by
    rintro _ ⟨K, hn, -, hK⟩
    exact ⟨K, hn, hK⟩)
  have : WeaklyLocallyCompactSpace Y := locallyCompact ho (by
    rintro _ ⟨K, hn, hK, -⟩
    exact ⟨K, hn, hK⟩)
  have hl : IsLindelof Y := isLindelof_iff_lindelofSpace.mpr (lindelof hk)
  refine ⟨Yᶜ, ho.isClosed_compl, fun hc ↦ ?_, fun x K hn hc hs ↦ ?_⟩
  · have hu : IsLindelof (univ : Set X) := by
      simpa only [union_compl_self] using hl.union hc.isLindelof
    exact hnc (isCompact_univ_iff.mp (hu.isCompact CountablyCompactSpace.isCountablyCompact_univ))
  · obtain ⟨U, hu, hU⟩ := (mem_nhds_subtype _ _ _).mp hn
    obtain ⟨D, hd, hD, hdu⟩ := exists_mem_nhds_isClosed_subset hu
    let A := Subtype.val '' K
    have ha : IsCompact A := hc.image continuous_subtypeVal
    have : HereditarilySeparableSpace A :=
      Factors.hereditarilySeparable (IsEmbedding.subtypeVal.homeomorphImage K).symm.isEmbedding
    have hsub : D ⊆ Y ∪ A := by
      intro z hz
      by_cases hy : z ∈ Y
      · exact Or.inl hy
      · exact Or.inr ⟨⟨z, hy⟩, hU (hdu hz), rfl⟩
    have hL := (hl.union ha.isLindelof).of_isClosed_subset hD hsub
    exact x.property ⟨D, hd, hL.isCompact hD.isCountablyCompact, union_cover hsub⟩

end TopologyByExample.CompactNeighbourhoods
