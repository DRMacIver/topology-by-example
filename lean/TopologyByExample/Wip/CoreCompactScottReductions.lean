/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.Theorems.DomainTheory.Bundle01

/-!
# Open traces and the core-compact Scott frontier

An inducing map whose open preimages reflect inclusion transports core-compactness.
The trace of the closure of an omitted point witnesses failure of sobriety when the
image approximates the point from below. These are topological parts of the strict embedding
method of Hofmann and Lawson and the sub-dcpo
transfer of Chen (arXiv:2610.22033, Theorem 3.1).

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.CoreCompactScottReductions

variable {X Y : Type*} [TopologicalSpace Y] {f : X → Y}

/-- Open preimages reflect inclusion precisely when every open neighbourhood of each
point contains a point in the image below it in the specialisation preorder. -/
theorem preimage_open_subset_iff_exists_specLE :
    (∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V) ↔
      ∀ U : Set Y, IsOpen U → ∀ y ∈ U, ∃ x : X, f x ∈ U ∧ SpecLE (f x) y := by
  constructor
  · intro h U hU y hy
    by_contra! hn
    let V := (closure ({y} : Set Y))ᶜ
    have hUV : f ⁻¹' U ⊆ f ⁻¹' V := fun x hx ↦ hn x hx
    exact (h U V hU isClosed_closure.isOpen_compl hUV hy) (specLE_refl y)
  · intro h U V hU hV hUV y hy
    obtain ⟨x, hx, hxy⟩ := h U hU y hy
    exact specLE_iff_forall_isOpen.1 hxy V hV (hUV hx)

variable [TopologicalSpace X]

/-- If open preimages reflect inclusion for an inducing map, they preserve and reflect
the way-below relation on open sets. -/
theorem wayBelowOpen_preimage_iff (hf : IsInducing f)
    (h : ∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V)
    {V U : Set Y} (hV : IsOpen V) (hU : IsOpen U) :
    WayBelowOpen (f ⁻¹' V) (f ⁻¹' U) ↔ WayBelowOpen V U := by
  constructor
  · rintro ⟨hVU, hwb⟩
    refine ⟨h V U hV hU hVU, fun 𝒰 h𝒰 hcov ↦ ?_⟩
    let 𝒱 := preimage f '' 𝒰
    have ho : ∀ W ∈ 𝒱, IsOpen W := by
      rintro _ ⟨W, hW, rfl⟩
      exact (h𝒰 W hW).preimage hf.continuous
    have hc : f ⁻¹' U ⊆ ⋃₀ 𝒱 := by
      intro x hx
      obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 (hcov hx)
      exact mem_sUnion.2 ⟨f ⁻¹' W, ⟨W, hW, rfl⟩, hxW⟩
    obtain ⟨t, hts, htf, ht⟩ := hwb 𝒱 ho hc
    let t' := { W ∈ 𝒰 | f ⁻¹' W ∈ t }
    have hi : InjOn (preimage f) t' := fun A hA B hB eq ↦
      subset_antisymm (h A B (h𝒰 A hA.1) (h𝒰 B hB.1) eq.le)
        (h B A (h𝒰 B hB.1) (h𝒰 A hA.1) eq.ge)
    refine ⟨t', fun _ hW ↦ hW.1, (htf.subset ?_).of_finite_image hi,
      h V _ hV (isOpen_sUnion fun W hW ↦ h𝒰 W hW.1) ?_⟩
    · rintro _ ⟨W, hW, rfl⟩
      exact hW.2
    · intro x hx
      obtain ⟨W, hWt, hxW⟩ := mem_sUnion.1 (ht hx)
      obtain ⟨W', hW', rfl⟩ := hts hWt
      exact mem_sUnion.2 ⟨W', ⟨hW', hWt⟩, hxW⟩
  · rintro ⟨hVU, hwb⟩
    refine ⟨preimage_mono hVU, fun 𝒰 h𝒰 hcov ↦ ?_⟩
    let 𝒱 : Set (Set Y) := {W | IsOpen W ∧ f ⁻¹' W ∈ 𝒰}
    have h𝒱 (W : Set Y) (hW : W ∈ 𝒱) : IsOpen W := hW.1
    have hc : U ⊆ ⋃₀ 𝒱 := h U _ hU (isOpen_sUnion h𝒱) fun x hx ↦ by
      obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 (hcov hx)
      obtain ⟨W', hW', rfl⟩ := hf.isOpen_iff.1 (h𝒰 W hW)
      exact mem_sUnion.2 ⟨W', ⟨hW', hW⟩, hxW⟩
    obtain ⟨t, ht, hfin, htV⟩ := hwb 𝒱 h𝒱 hc
    refine ⟨preimage f '' t, ?_, hfin.image _, fun x hx ↦ ?_⟩
    · rintro _ ⟨W, hW, rfl⟩
      exact (ht hW).2
    · obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 (htV hx)
      exact mem_sUnion.2 ⟨f ⁻¹' W, ⟨W, hW, rfl⟩, hxW⟩

/-- Core-compactness descends along an inducing map whose open preimages reflect inclusion. -/
theorem coreCompactSpace_of_inducing (hf : IsInducing f)
    (h : ∀ U V : Set Y, IsOpen U → IsOpen V → f ⁻¹' U ⊆ f ⁻¹' V → U ⊆ V)
    [CoreCompactSpace Y] : CoreCompactSpace X where
  exists_wayBelowOpen U hU x hx := by
    obtain ⟨U', hU', rfl⟩ := hf.isOpen_iff.1 hU
    obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U' hU' (f x) hx
    exact ⟨f ⁻¹' V, hV.preimage hf.continuous, hxV, (wayBelowOpen_preimage_iff hf h hV hU').2 hVU⟩

/-- If a point missing from the image can be approximated by image points below it,
the corresponding irreducible closed subset of the domain has no generic point. -/
theorem not_soberSpace_of_missing_point (hf : IsInducing f) [T0Space Y] {y : Y}
    (hy : y ∉ range f)
    (h : ∀ U : Set Y, IsOpen U → y ∈ U → ∃ x : X, f x ∈ U ∧ SpecLE (f x) y) :
    ¬ SoberSpace X := by
  intro hs
  let C := f ⁻¹' closure ({y} : Set Y)
  have hCclosed : IsClosed C := isClosed_closure.preimage hf.continuous
  have hCirr : IsIrreducible C := by
    refine ⟨?_, fun U V hU hV hCU hCV ↦ ?_⟩
    · obtain ⟨x, _, hx⟩ := h univ isOpen_univ (mem_univ y)
      exact ⟨x, hx⟩
    · obtain ⟨U', hU', rfl⟩ := hf.isOpen_iff.1 hU
      obtain ⟨V', hV', rfl⟩ := hf.isOpen_iff.1 hV
      obtain ⟨u, huC, huU⟩ := hCU
      obtain ⟨v, hvC, hvV⟩ := hCV
      have hyU := specLE_iff_forall_isOpen.1 huC U' hU' huU
      have hyV := specLE_iff_forall_isOpen.1 hvC V' hV' hvV
      obtain ⟨x, hx, hxC⟩ := h (U' ∩ V') (hU'.inter hV') ⟨hyU, hyV⟩
      exact ⟨x, hxC, hx⟩
  let : QuasiSober X := hs.toQuasiSober
  obtain ⟨x, hx⟩ := QuasiSober.sober hCirr hCclosed
  have hxy : SpecLE (f x) y := by
    change x ∈ C
    rw [← hx.def]
    exact specLE_refl x
  have hyx : SpecLE y (f x) := specLE_iff_forall_isOpen.2 fun U hU hyU ↦ by
    obtain ⟨z, hzU, hzC⟩ := h U hU hyU
    have hzx : SpecLE z x := by
      change z ∈ closure ({x} : Set X)
      rw [hx.def]
      exact hzC
    exact specLE_iff_forall_isOpen.1 (hzx.map hf.continuous) U hU hzU
  exact hy ⟨x, hxy.antisymm hyx⟩

/-- A locally compact nonsober Scott $d$-space gives the core-compact non-well-filtered row. -/
theorem row5123_of_row5124
    (h : NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact) :
    NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF := by
  obtain ⟨X, t, hd, hlc, hs, hns, ht₀⟩ := h
  let _ : TopologicalSpace X := t
  let _ : LocallyCompactSpace X := hlc
  let _ : T0Space X := ht₀
  let : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  refine ⟨X, t, inferInstance, hd, hs, ht₀, fun hw ↦ ?_⟩
  let _ : WellFilteredSpace X := hw
  exact hns soberSpace_of_wellFiltered_of_coreCompact

/-- A core-compact, non-locally-compact Scott $d$-space gives both the general
Scott counterexample and the core-compact non-well-filtered row. -/
theorem rows4889_and_5123_of_dSpace {X : Type} [t : TopologicalSpace X] [CoreCompactSpace X]
    [DSpace X] [ScottTopologySpace X] (h : ¬ LocallyCompactSpace X) :
    NonHausdorffFrontierScottCoreCompactNotLocallyCompact ∧
      NonHausdorffDomainTheoryRowMUA4x004DSpaceAndNotWellFilteredAndScottAndCorH1F63BF := by
  let : T0Space X := DSpace.t0
  refine ⟨⟨X, t, inferInstance, h, inferInstance, inferInstance⟩,
    ⟨X, t, inferInstance, inferInstance, inferInstance, inferInstance, fun hw ↦ ?_⟩⟩
  let _ : WellFilteredSpace X := hw
  exact h locallyCompactSpace_of_wellFiltered_of_coreCompact

end TopologyByExample.CoreCompactScottReductions
