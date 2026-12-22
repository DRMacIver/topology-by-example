/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Theorems.CoarseningGlobal
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Spaces.CantorSetPerfect
import TopologyByExample.Theorems.SparseTwin004
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Inversion on the cocountable coarsening of Cantor space

For finitely many forward compact-open tests at the identity, first move the
specified point locally into the intersection of the nonempty target opens.
There one can move freely into an ordinary clopen set missing the point,
violating an inverse test.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CocountableCantorInversion

open HomeoGroups Solutions.ClopenTranslationSwap

private abbrev D := ℕ → Bool
private abbrev X := CocountableOpens D
private abbrev j : D ≃ X := CocountableOpens.of

private theorem lift_cont (e : D ≃ₜ D) :
    Continuous (fun x : X ↦ j (e (j.symm x))) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨(show IsOpen (j ⁻¹' U) from hu.1).preimage e.continuous, ?_⟩
  rintro ⟨x, hx⟩
  exact (hu.2 ⟨_, hx⟩).preimage (j.injective.comp (e.injective.comp j.symm.injective))

private def lift (e : D ≃ₜ D) : X ≃ₜ X where
  toEquiv := (j.symm.trans e.toEquiv).trans j
  continuous_toFun := lift_cont e
  continuous_invFun := lift_cont e.symm

private theorem move {U : Set D} (hu : IsOpen U) {a b : D} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ e : D ≃ₜ D, e a = b ∧ ∀ z ∉ U, e z = z := by
  by_cases h : a = b
  · exact ⟨Homeomorph.refl _, h, fun _ _ ↦ rfl⟩
  obtain ⟨A, hA, haA, hs⟩ := exists_isClopen_mem_of_isOpen
    (hu.inter (isOpen_compl_singleton (x := b))) ⟨ha, h⟩
  let f := piDiscreteCylinderSwap 0 a b
  have he : f a = b := piDiscreteCylinderSwap_apply_left 0 a b
  obtain ⟨B, hB, haB, hsub⟩ := exists_isClopen_mem_of_isOpen
    (hA.isOpen.inter ((hu.inter hA.compl.isOpen).preimage f.continuous))
    (show a ∈ _ from ⟨haA, show f a ∈ U ∩ Aᶜ from he.symm ▸
      (show b ∈ U ∩ Aᶜ from ⟨hb, fun h' ↦ (hs h').2 rfl⟩)⟩)
  have hd : ∀ z ∈ B, f z ∉ B := fun _ hz hz' ↦ (hsub hz).2.2 (hsub hz').1
  refine ⟨clopenSwap f B hB hd, (clopenSwap_apply_of_mem _ _ _ _ haB).trans he, ?_⟩
  intro z hz
  apply clopenSwap_apply_of_not_mem
  · exact fun h' ↦ hz (hs (hsub h').1).1
  · exact fun h' ↦ hz (f.apply_symm_apply z ▸
      (show f (f.symm z) ∈ U from (hsub h').2.1))

private theorem slh : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun _ W ho hx ↦ ⟨W, ho, hx, Subset.rfl, ?_⟩⟩
  intro a ha b hb
  obtain ⟨e, he, hfix⟩ := move (U := j ⁻¹' W) ho.1 (a := a.val) (b := b.val) ha hb
  exact ⟨lift e, congrArg j he, fun z hz ↦ congrArg j (hfix z.val hz)⟩

private theorem closed {K : Set X} (h : IsCompact K) : IsClosed (j ⁻¹' K) := by
  have : UniqueSequentialLimitsSpace D := ⟨fun h k ↦ tendsto_nhds_unique h k⟩
  have hc := isClosed_image_of_countable_closed_preimages
    (f := CocountableOpens.val) (fun _ ↦ CocountableOpens.isClosed_val_preimage) h
  rwa [show j ⁻¹' K = CocountableOpens.val '' K from
    (j.symm.image_eq_preimage_symm K).symm]

private theorem perturb {ι : Type} [Finite ι] (K U : ι → Set X)
    (hk : ∀ i, IsCompact (K i)) (hu : ∀ i, IsOpen (U i)) (hs : ∀ i, K i ⊆ U i)
    (p : D) {W : Set D} (hw : IsOpen W) (hne : W.Nonempty) :
    ∃ e : X ≃ₜ X, e (j p) ∈ j '' W ∧ ∀ i, MapsTo e (K i) (U i) := by
  classical
  let A := ⋂ i, if j p ∈ K i then j ⁻¹' U i else (j ⁻¹' K i)ᶜ
  have ha : IsOpen A := isOpen_iInter_of_finite fun i ↦ by
    split
    · exact (hu i).1
    · exact (closed (hk i)).isOpen_compl
  have hp : p ∈ A := mem_iInter.mpr fun i ↦ by
    split
    · exact hs i (by assumption)
    · assumption
  let L := {i : ι // (U i).Nonempty}
  let B := ⋂ i : L, j ⁻¹' U i
  have hb : IsOpen B := isOpen_iInter_of_finite fun i ↦ (hu i).1
  have hd : Dense B := by
    have hc : Bᶜ.Countable := by
      rw [show B = _ from rfl, compl_iInter]
      exact countable_iUnion fun i ↦ ((hu i).2 i.property).preimage j.injective
    simpa only [compl_compl] using dense_compl_of_countable_of_baireSpace hc
  obtain ⟨r, hr, hr'⟩ := dense_iff_inter_open.mp hd A ha ⟨p, hp⟩
  obtain ⟨s, hs', hs''⟩ := dense_iff_inter_open.mp hd W hw hne
  obtain ⟨e, he, hfix⟩ := move ha hp hr
  obtain ⟨f, hf, hfix'⟩ := move hb hr' hs''
  refine ⟨(lift e).trans (lift f), ⟨s, hs', congrArg j ((congrArg f he).trans hf).symm⟩, ?_⟩
  intro i x hx
  have hx' : j (e x.val) ∈ U i := by
    by_cases h : x.val ∈ A
    · have hm := mem_iInter.mp h i
      have hin : j p ∈ K i := by
        by_contra hn
        rw [ite_eq_right hn] at hm
        exact hm hx
      have hv : e x.val ∈ A := by
        by_contra hn
        exact hn ((e.injective (hfix _ hn)).symm ▸ h)
      have hm' := mem_iInter.mp hv i
      rwa [ite_eq_left hin] at hm'
    rw [hfix _ h]
    exact hs i hx
  change j (f (e x.val)) ∈ U i
  by_cases h : f (e x.val) ∈ B
  · exact mem_iInter.mp h ⟨i, _, hx'⟩
  rw [f.injective (hfix' _ h)]
  exact hx'

private instance t1 : T1Space X := by
  constructor
  intro x
  have he : {x} = (CocountableOpens.val ⁻¹' {x.val} : Set X) :=
    Set.ext fun _ ↦ j.symm.injective.eq_iff.symm
  rw [he]
  exact CocountableOpens.isClosed_val_preimage (countable_singleton x.val) isClosed_singleton

private theorem bad : ¬CompactOpenHomeoGroup X := by
  intro co
  let p : D := fun _ ↦ false
  let W := {x : D | x 0 = true}
  have hw : IsClopen W :=
    (show IsClopen ({true} : Set Bool) from ⟨isClosed_discrete _, isOpen_discrete _⟩).preimage
      (continuous_apply 0)
  have hk := hw.isClosed.isCompact.image (CocountableOpens.continuous_of (X := D))
  have ho : IsOpen ({j p}ᶜ : Set X) := isOpen_compl_singleton
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let V := (fun e : X ≃ₜ X ↦ e.symm) ⁻¹' (Homeomorph.toContinuousMap ⁻¹'
    {f : C(X, X) | MapsTo f (j '' W) {j p}ᶜ})
  have hv : IsOpen V :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hk ho).preimage
      continuous_induced_dom).preimage co.continuous_symm
  have hmem : Homeomorph.refl X ∈ V := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact (show p ∉ W by simp [p, W]) (j.injective h ▸ hx)
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.mp hv
  have hm : (Homeomorph.refl X).toContinuousMap ∈ O := by rw [← hOV] at hmem; exact hmem
  rw [ContinuousMap.compactOpen_eq] at hO
  have hb := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hfin, hsub⟩, rfl⟩, hid, hSO⟩ := hb.isOpen_iff.mp hO _ hm
  have ht (s : S) : ∃ K U : Set X, IsCompact K ∧ IsOpen U ∧
      s.val = {f : C(X, X) | MapsTo f K U} := by
    obtain ⟨K, hK, U, hU, he⟩ := hsub s.property
    exact ⟨K, U, hK, hU, he.symm⟩
  choose K U hK hU he using ht
  have : Finite S := hfin.to_subtype
  have hKU (s : S) : K s ⊆ U s := by
    have hm' := mem_sInter.mp hid s.val s.property
    rw [he s] at hm'
    exact hm'
  obtain ⟨e, hew, he'⟩ := perturb K U hK hU hKU p hw.2 ⟨fun _ ↦ true, rfl⟩
  have hv' : e ∈ V := by
    rw [← hOV]
    apply hSO
    refine mem_sInter.mpr fun s hs ↦ ?_
    rw [show s = _ from he ⟨s, hs⟩]
    exact he' _
  exact hv' hew (e.symm_apply_apply _)

/-- The coarsened Cantor space answers TBE-OP-11527. -/
public theorem op11527 : FrontierMined.HomeomorphismObstructionRowMUA11527 := by
  exact ⟨X, inferInstance, inferInstance, bad, slh,
    Function.Surjective.compactSpace CocountableOpens.continuous_of j.surjective⟩

assert_standard_axioms op11527

end TopologyByExample.OpenProblems.Resolved.CocountableCantorInversion
