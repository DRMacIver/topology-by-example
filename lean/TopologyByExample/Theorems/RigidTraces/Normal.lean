/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Perfect
public import TopologyByExample.Theorems.RigidTraces.Hereditary
import TopologyByExample.Theorems.TinyBundle009

/-!
# Normal subspaces omit every large Borel piece

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X]

/-- The part captured by the closure of any countable set in a
normal subspace cannot contain a closed discrete set of size continuum. -/
private theorem jones {D : Set X} (hc : D.Countable) [NormalSpace X]
    {K : Set X} (hs : K ⊆ closure D) (hk : IsClosed K) (hd : IsDiscrete K) :
    #K < 𝔠 := by
  have : NormalSpace (closure D) :=
    (isClosed_closure (s := D)).isClosedEmbedding_subtypeVal.normalSpace
  let f := (Subtype.val : closure D → X)
  have : SeparableSpace (closure D) := by
    refine ⟨⟨_, hc.preimage (Subtype.val_injective (p := (· ∈ closure D))), fun z ↦ ?_⟩⟩
    rw [closure_subtype, image_preimage_eq_of_subset
      (show D ⊆ range f by simp only [f, Subtype.range_val]; exact subset_closure)]
    exact z.property
  by_contra! h
  refine not_normalSpace_of_exists_closed_discrete_continuum_le (X := closure D)
    ⟨f ⁻¹' K, hk.preimage continuous_subtypeVal,
      hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective, ?_⟩ inferInstance
  have he : K ⊆ range f := by simpa only [f, Subtype.range_val] using hs
  rwa [← mk_image_eq (show Injective f from Subtype.val_injective), image_preimage_eq_of_subset he]

/-- Every subset with the property of Baire contained in a normal
subspace is meagre in the ambient space. -/
theorem inner_meagre [NormalSpace X] {e : X → Full} (he : IsEmbedding e)
    {B : Set Full} (hs : B ⊆ range e) (hb : BaireMeasurableSet B) : IsMeagre B := by
  have := pi_weight dense_univ
  obtain ⟨D, hd, hc, hn⟩ := dense_modulo (range e)
  by_contra h
  have hm : ¬ IsMeagre (B ∩ closure D) := fun hm ↦ h ((hm.union hn.isMeagre).mono
    fun x hx ↦ or_iff_not_imp_left.mpr fun ht ↦ ⟨hs hx, fun hx' ↦ ht ⟨hx, hx'⟩⟩)
  have hB : BaireMeasurableSet (B ∩ closure D) :=
    hb.inter isClosed_closure.isOpen_compl.baireMeasurableSet.of_compl
  obtain ⟨K, hk, hcl, hd', hcard⟩ := thin_discrete hB hm
  have he' : K ⊆ range e := hk.trans (inter_subset_left.trans hs)
  have hsub : e ⁻¹' K ⊆ closure (e ⁻¹' D) := by
    rw [he.isInducing.closure_eq_preimage_closure_image, image_preimage_eq_of_subset hd]
    exact preimage_mono (hk.trans inter_subset_right)
  have hlt := jones (hc.preimage he.injective) hsub (hcl.preimage he.continuous)
    (hd'.preimage he.continuous.continuousOn he.injective)
  rw [← mk_image_eq he.injective, image_preimage_eq_of_subset he', hcard] at hlt
  exact lt_irrefl _ hlt

/-- A normal Borel subspace must be meagre. -/
theorem meagre_of_normal {A : Set Full} [NormalSpace A]
    (ha : @MeasurableSet _ (borel Full) A) : IsMeagre A :=
  inner_meagre (IsEmbedding.subtypeVal (p := (· ∈ A)))
    Subtype.range_val.symm.subset ((borel_nodec (nodec dense_univ) A).mpr ha)

end TopologyByExample.RigidTraces
