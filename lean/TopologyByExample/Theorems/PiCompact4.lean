/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial

/-!
# Compactness, spread and copies of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter Order SeparationQuotient

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace ZeroSetFSpace

variable [CompactSpace X] [T2Space X] [ZeroSetFSpace X]

private theorem beta (h : ¬Finite X) : ∃ f : Ultrafilter ℕ → X, IsEmbedding f := by
  have : FSpace X := zeroSetF_fSpace
  exact (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out

/-- A copy of the ultrafilter space gives the lower bound. -/
theorem large (h : ¬Finite X) : ¬(#X < 2 ^ 𝔠) := by
  obtain ⟨f, hf⟩ := beta h
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨f, hf.injective⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact not_lt.mpr hle

/-- Novák's noncompact countably compact subspace obstructs hereditary realcompactness. -/
theorem not_hereditarilyRealcompact (h : ¬Finite X) : ¬HereditarilyRealcompactSpace X := by
  intro hh
  obtain ⟨f, hf⟩ := beta h
  exact NovakSpace.not_hereditaryRealcompact_ultrafilters (hereditaryRealcompact_of_embedding hf)

end ZeroSetFSpace

private theorem tight_compact [CompactSpace X] [RegularSpace X] [CountableSpread X] :
    CountablyTightSpace (SeparationQuotient X) := by
  have : CompactSpace (SeparationQuotient X) :=
    Function.Surjective.compactSpace continuous_mk surjective_mk
  by_contra hn
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hn
  choose y hy using fun i ↦ surjective_mk (x i)
  let U (i : OmegaOne) := (closure (x '' Iio i))ᶜ ∩ (closure (x '' Ici (succ i)))ᶜ
  apply not_countable (α := OmegaOne)
  refine CountableSpread.countable_index y (fun i ↦ SeparationQuotient.mk ⁻¹' U i)
    (fun _ ↦ (isClosed_closure.isOpen_compl.inter
      isClosed_closure.isOpen_compl).preimage continuous_mk) fun i j ↦ ?_
  rw [mem_preimage, hy]
  constructor
  · intro h
    exact le_antisymm (le_of_not_gt fun h' ↦ h.1 (subset_closure (mem_image_of_mem x h')))
      (le_of_not_gt fun h' ↦ h.2 (subset_closure (mem_image_of_mem x (succ_le_iff.mpr h'))))
  rintro rfl
  exact ⟨fun h ↦ disjoint_left.mp (hx i) h (subset_closure (mem_image_of_mem x (self_mem_Ici))),
    fun h ↦ disjoint_left.mp (hx (succ i)) (subset_closure (mem_image_of_mem x (lt_succ i))) h⟩

/-- A compact neighbourhood suffices to reduce tightness to the compact Hausdorff case. -/
theorem CountableSpread.tight [WeaklyLocallyCompactSpace X] [RegularSpace X]
    [CountableSpread X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨K, hk, hn⟩ := WeaklyLocallyCompactSpace.exists_compact_mem_nhds x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableSpread K := countableSpread_of_embedding IsEmbedding.subtypeVal
  have := tight_compact (X := K)
  let p : K := ⟨x, mem_of_mem_nhds hn⟩
  let S := (Subtype.val : K → X) ⁻¹' A
  have hp : p ∈ closure S := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply mem_closure_iff_nhds.mpr
    intro W hw
    obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hn)
    exact ⟨y, hy, ⟨⟨y, hy'⟩, ha, rfl⟩⟩
  rw [isInducing_mk.closure_eq_preimage_closure_image] at hp
  obtain ⟨T, ht, hc, hp'⟩ := CountablyTightSpace.out _ _ hp
  choose g hg he using fun t : T ↦ ht t.property
  have hm : p ∈ closure (range g) := by
    rw [isInducing_mk.closure_eq_preimage_closure_image]
    exact closure_mono (s := T) (t := SeparationQuotient.mk '' range g)
      (fun y hy ↦ ⟨g ⟨y, hy⟩, mem_range_self _, he _⟩) hp'
  have := hc.to_subtype
  refine ⟨Subtype.val '' range g, image_subset_iff.mpr ?_, (countable_range g).image _, ?_⟩
  · rintro _ ⟨t, rfl⟩
    exact hg t
  exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hm)

end TopologyByExample
