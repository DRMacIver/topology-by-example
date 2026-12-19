/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitRefinements
import all TopologyByExample.Theorems.OrbitRefinements
public import TopologyByExample.Theorems.PseudoProperties
public import Mathlib.Topology.Separation.CompletelyRegular
import all TopologyByExample.Theorems.LeafBundle022

/-!
# Regularity from finite cover multiplicity along homeomorphism orbits

Translate a point so that all members of a refinement meeting a small neighbourhood
contain the translate, and only finitely many do so. In a cover by regular subspaces
one can then shrink a neighbourhood of the translate in all these subspaces at once.
Their relative closures suffice to bound the closure in the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OrbitRefinements

variable {X : Type*} [TopologicalSpace X]

/-- Regular neighbourhoods give global regularity under the orbit refinement condition. -/
theorem regular_of_good (hg : Good X) (hl : ∀ x : X, ∃ u ∈ 𝓝 x, RegularSpace u) :
    RegularSpace X := by
  let U := {u : Set X | IsOpen u ∧ RegularSpace u}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hreg⟩ := hl x
    exact mem_sUnion.mpr ⟨interior s, ⟨isOpen_interior,
      (IsEmbedding.inclusion (interior_subset : interior s ⊆ s)).isInducing.regularSpace⟩,
      mem_interior_iff_mem_nhds.mpr hs⟩
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x S hs ↦ ?_
  obtain ⟨e, V, W, hv, hw, hx, hf, hm⟩ := hg U (fun _ hu ↦ hu.1) hc x
  let T := {v ∈ V | e x ∈ v}
  have : Finite T := hf.to_subtype
  have he : e.symm ⁻¹' S ∈ 𝓝 (e x) :=
    e.symm.continuous.continuousAt.preimage_mem_nhds (by simpa using hs)
  have hrel (v : T) : ∃ A ∈ 𝓝 (e x), closure A ∩ v.val ⊆ e.symm ⁻¹' S := by
    obtain ⟨u, ⟨hu, hreg⟩, hsub⟩ := hv.refines v.val v.property.1
    obtain ⟨A, ha, ha'⟩ := SatK.locallyRegularOn_of_regularSpace hu (e x)
      (hsub v.property.2) _ he
    exact ⟨A, ha, (inter_subset_inter_right _ hsub).trans ha'⟩
  choose A ha ha' using hrel
  let B := W ∩ ⋂ v : T, A v
  have hb : B ∈ 𝓝 (e x) := inter_mem (hw.mem_nhds hx) (iInter_mem.mpr ha)
  have hb' : closure B ⊆ e.symm ⁻¹' S := by
    intro y hy
    obtain ⟨v, hv', hyv⟩ := mem_sUnion.mp (show y ∈ ⋃₀ V by rw [hv.cover]; trivial)
    obtain ⟨z, hzv, hzb⟩ := mem_closure_iff.mp hy _ (hv.isOpen v hv') hyv
    let t : T := ⟨v, hv', hm v hv' ⟨z, hzv, hzb.1⟩⟩
    exact ha' t ⟨closure_mono (inter_subset_right.trans (iInter_subset A t)) hy, hyv⟩
  refine ⟨e ⁻¹' closure B, e.continuous.continuousAt.preimage_mem_nhds
    (mem_of_superset hb subset_closure), isClosed_closure.preimage e.continuous, ?_⟩
  intro y hy
  simpa only [mem_preimage, e.symm_apply_apply] using hb' (show e y ∈ closure B from hy)

private theorem regular_of_local_pseudo [LocallyPseudoMetrizableSpace X] (hg : Good X) :
    RegularSpace X := by
  refine regular_of_good hg fun x ↦ ?_
  obtain ⟨u, hu, hm⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨u, hu, inferInstance⟩

/-- In a regular space complete regularity can be checked on neighbourhoods. -/
theorem completelyRegular_of_local [RegularSpace X]
    (hl : ∀ x : X, ∃ u ∈ 𝓝 x, CompletelyRegularSpace u) : CompletelyRegularSpace X := by
  classical
  apply completelyRegularSpace_iff_isOpen.mpr
  intro x V hv hx
  obtain ⟨u, hu, hr⟩ := hl x
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (hv.mem_nhds hx))
  have : CompletelyRegularSpace K :=
    (IsEmbedding.inclusion (hsub.trans inter_subset_left : K ⊆ u)).isInducing.completelyRegularSpace
  obtain ⟨f, hf, hfx, hfone⟩ := CompletelyRegularSpace.completely_regular_isOpen
    (⟨x, mem_of_mem_nhds hk⟩ : K) (Subtype.val ⁻¹' interior K)
    (isOpen_interior.preimage continuous_subtypeVal) (mem_interior_iff_mem_nhds.mpr hk)
  let g (y : X) := if h : y ∈ K then f ⟨y, h⟩ else (1 : I)
  have he (y : X) (hy : y ∈ K) : g y = f ⟨y, hy⟩ := dite_eq_left hy
  have hg : ContinuousOn g K := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr fun y ↦ (he y y.property).symm
  have hg' (y : X) (hy : y ∉ interior K) : g y = 1 := by
    by_cases h : y ∈ K
    · exact (he y h).trans (hfone (show (⟨y, h⟩ : K) ∉ Subtype.val ⁻¹' interior K from hy))
    exact dite_eq_right h
  have hg'' : ContinuousOn g (interior K)ᶜ := continuousOn_const.congr hg'
  have hcover : K ∪ (interior K)ᶜ = univ := eq_univ_of_forall fun y ↦
    or_iff_not_imp_right.mpr fun h ↦ interior_subset (not_not.mp h)
  refine ⟨g, continuousOn_univ.mp ?_, (he x (mem_of_mem_nhds hk)).trans hfx,
    fun y hy ↦ hg' y fun h ↦ hy (hsub (interior_subset h)).2⟩
  rw [← hcover]
  exact hg.union_of_isClosed hg'' hc isOpen_interior.isClosed_compl

/-- Regular locally pseudometrizable spaces are completely regular. -/
theorem completelyRegular_of_local_pseudo [RegularSpace X] [LocallyPseudoMetrizableSpace X] :
    CompletelyRegularSpace X := by
  refine completelyRegular_of_local fun x ↦ ?_
  obtain ⟨u, hu, hm⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨u, hu, inferInstance⟩

variable [OpenOrbitsSpace X] [LocallyPseudoMetrizableSpace X]

/-- A locally pseudometrizable submetacompact Baire space with open orbits is regular. -/
theorem regular_of_baire [BaireSpace X] [SubmetacompactSpace X] : RegularSpace X :=
  regular_of_local_pseudo good_of_baire

/-- A locally pseudometrizable paracompact space with open orbits is regular. -/
theorem regular_of_paracompact [ParacompactSpace X] : RegularSpace X :=
  regular_of_local_pseudo good_of_paracompact

end TopologyByExample.OrbitRefinements
