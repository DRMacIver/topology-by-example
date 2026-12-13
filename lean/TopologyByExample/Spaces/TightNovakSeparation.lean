/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Theorems.Connectedness

/-!
# Regularity of the countable tightness modification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableModification

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X]

omit [SeparableSpace X] in
/-- Countable dense traces determine all closures of open sets. -/
theorem closure_trace {U : Set (CountableModification X)} (hu : IsOpen U)
    {D : Set X} (hd : D.Countable) (he : Dense D) :
    of ⁻¹' closure U = closure (D ∩ of ⁻¹' U) := by
  have hden : Dense (of '' D) := by
    rintro y
    obtain ⟨x, rfl⟩ := of.surjective y
    exact (mem_closure_countable hd).mpr (he x)
  have h : U ⊆ closure (of '' (D ∩ of ⁻¹' U)) := by
    rw [image_inter_preimage]
    exact fun y hy ↦ hu.closure_inter ⟨hden y, hy⟩
  ext x
  change of x ∈ closure U ↔ _
  rw [← mem_closure_countable (hd.mono (inter_subset_left (t := of ⁻¹' U)))]
  exact ⟨fun hx ↦ closure_minimal h isClosed_closure hx,
    fun hx ↦ closure_mono (image_subset_iff.mpr inter_subset_right) hx⟩

/-- A regular countable modification of a separable space has the original topology. -/
theorem continuous_of_regular [RegularSpace (CountableModification X)] :
    Continuous (of : X → CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  rw [continuous_def]
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨F, hf, hfc, hfU⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds (show of x ∈ U from hx))
  obtain ⟨V, hvf, hv, hxv⟩ := mem_nhds_iff.mp hf
  let W := (closure (D \ of ⁻¹' V))ᶜ
  have hxo : x ∈ W := fun h ↦
    (isClosed_iff.mp hv.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' V)) h) hxv
  have hwo : IsOpen W := isClosed_closure.isOpen_compl
  refine Filter.mem_of_superset (hwo.mem_nhds hxo) ?_
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' V := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have hW : W ⊆ closure (D ∩ of ⁻¹' V) :=
    fun y hy ↦ closure_mono hsub (hwo.closure_inter ⟨he y, hy⟩)
  rw [← closure_trace hv hd he] at hW
  exact hW.trans (preimage_mono ((closure_minimal hvf hfc).trans hfU))

/-- Regularity forces the original space to have countable tightness. -/
theorem tight_of_regular [RegularSpace (CountableModification X)] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have h : of x ∈ closure (of '' A) :=
    closure_minimal (show A ⊆ of ⁻¹' closure (of '' A) from
      image_subset_iff.mp (show of '' A ⊆ closure (of '' A) from subset_closure))
      (isClosed_closure.preimage continuous_of_regular) hx
  rw [mem_closure_iff, preimage_image_eq _ of.injective] at h
  exact h

/-- A countable dense set is still dense after the modification. -/
theorem separableSpace : SeparableSpace (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  refine ⟨of '' D, hd.image _, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := of.surjective y
  exact (mem_closure_countable hd).mpr (he x)

/-- In a separable extremally disconnected space the modification preserves open closures. -/
theorem extremallyDisconnected [ExtremallyDisconnected X] :
    ExtremallyDisconnected (CountableModification X) := by
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  constructor
  intro U hu
  let W := (closure (D \ of ⁻¹' U))ᶜ
  have ho : IsOpen W := isClosed_closure.isOpen_compl
  have huW : of ⁻¹' U ⊆ W := fun x hx h ↦
    (isClosed_iff.mp hu.isClosed_compl _ (hd.mono sdiff_subset)
      (sdiff_subset_compl _ (of ⁻¹' U)) h) hx
  have hsub : D ∩ W ⊆ D ∩ of ⁻¹' U := by
    rintro y ⟨hy, hw⟩
    exact ⟨hy, by_contra fun hn ↦ hw (subset_closure ⟨hy, hn⟩)⟩
  have heq : of ⁻¹' closure U = closure W := by
    rw [closure_trace hu hd he]
    exact le_antisymm (closure_mono (inter_subset_right.trans huW))
      (closure_minimal (fun y hy ↦ closure_mono hsub (ho.closure_inter ⟨he y, hy⟩))
        isClosed_closure)
  have h := (ExtremallyDisconnected.open_closure W ho).preimage continuous_symm
  rw [← heq, preimage_preimage] at h
  exact h

end TopologyByExample.CountableModification

namespace TopologyByExample.TightNovak

open CountableModification

/-- The countable refinement separates distinct points by clopens. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  exact totallySeparatedSpace_of_injective (continuous_subtypeVal.comp continuous_symm)
    (Subtype.val_injective.comp of.symm.injective)

/-- Novák's original topology is separable and has uncountable tightness. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro h
  have := NovakSpace.separableSpace
  exact NovakSpace.not_countablyTightSpace tight_of_regular

/-- The principal ultrafilters remain dense. -/
theorem separableSpace : SeparableSpace Space :=
  have := NovakSpace.separableSpace
  CountableModification.separableSpace

/-- The modified space is still extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  have := NovakSpace.separableSpace
  have := NovakSpace.extremallyDisconnected
  CountableModification.extremallyDisconnected

/-- Principal ultrafilters remain isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨of (NovakSpace.nat 0), ?_⟩
  exact
    (NovakSpace.isOpen_singleton_nat 0).preimage continuous_symm

open Cardinal

/-- The modification does not change the cardinality. -/
theorem cardinality : #Space = 2 ^ 𝔠 :=
  (mk_congr (of (X := NovakSpace.Carrier)).symm).trans NovakSpace.cardinal_carrier

/-- The cardinality exceeds the continuum. -/
theorem not_cardinalityAtMostContinuum : ¬ #Space ≤ 𝔠 :=
  not_le.mpr (cardinality.symm ▸ cantor 𝔠)

end TopologyByExample.TightNovak
