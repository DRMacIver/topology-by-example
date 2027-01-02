/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerStageCurves
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Countable sections and thin sets

An analytic set whose unordered pairs are covered in at least one direction
by a Borel relation with countable forward sections must be countable. We
apply this to the sets of codes and to vertical sections of the deleted region
in a version of the coanalytic induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

variable {P Y : Type*} [TopologicalSpace P] [TopologicalSpace Y]

omit [TopologicalSpace Y] in
private theorem large_part [SecondCountableTopology P] {f : P → Y}
    (hu : ¬(range f).Countable) :
    ∃ S : Set P, IsClosed S ∧ S.Nonempty ∧ ∀ U : Set S, IsOpen U → U.Nonempty →
      ¬((fun x : S ↦ f x.val) '' U).Countable := by
  let B := {U ∈ countableBasis P | (f '' U).Countable}
  let T := ⋃₀ B
  have ht : IsOpen T := isOpen_sUnion fun _ hv ↦ isOpen_of_mem_countableBasis hv.1
  have hc : (f '' T).Countable := by
    rw [show T = ⋃ U ∈ B, U from sUnion_eq_biUnion, image_iUnion]
    have hb : B.Countable := (countable_countableBasis P).mono fun _ h ↦ h.1
    simp only [image_iUnion]
    exact hb.biUnion fun _ h ↦ h.2
  refine ⟨Tᶜ, ht.isClosed_compl, ?_, ?_⟩
  · by_contra! e
    have he : T = univ := by rw [← compl_compl T, e, compl_empty]
    rw [he, image_univ] at hc
    exact hu hc
  intro U ho hn hct
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨W, hw, hxw, hsub⟩ := (isBasis_countableBasis P).exists_subset_of_mem_open
    (show x.val ∈ V from hx) hv
  apply x.property
  refine mem_sUnion.mpr ⟨W, ⟨hw, (hc.union hct).mono ?_⟩, hxw⟩
  rintro _ ⟨y, hy, rfl⟩
  by_cases h : y ∈ T
  · exact Or.inl ⟨y, h, rfl⟩
  · exact Or.inr ⟨⟨y, h⟩, hsub hy, rfl⟩

private theorem dense_avoid [T1Space Y] {f : P → Y}
    (hf : Continuous f) (hu : ∀ U : Set P, IsOpen U → U.Nonempty → ¬(f '' U).Countable)
    {C : Set Y} (hc : C.Countable) : f ⁻¹' Cᶜ ∈ residual P := by
  have : Countable C := hc.to_subtype
  have h (y : C) : (f ⁻¹' {y.val})ᶜ ∈ residual P := by
    apply residual_of_dense_open (isClosed_singleton.preimage hf).isOpen_compl
    apply dense_iff_inter_open.mpr
    intro U ho hn
    by_contra h
    apply hu U ho hn
    apply (countable_singleton y.val).mono
    rintro _ ⟨x, hx, rfl⟩
    exact of_not_not fun h' ↦ h ⟨x, hx, h'⟩
  filter_upwards [countable_iInter_mem.mpr h] with x hx
  intro he
  exact mem_iInter.mp hx (⟨f x, he⟩ : C) rfl

private theorem meagre_relation [PolishSpace P] [T1Space Y] {f : P → Y}
    (hf : Continuous f) (hu : ∀ U : Set P, IsOpen U → U.Nonempty → ¬(f '' U).Countable)
    {R : Set (Y × Y)} (hr : BaireMeasurableSet {p : P × P | (f p.1, f p.2) ∈ R})
    (hc : ∀ y, {t | (y, t) ∈ R}.Countable) :
    IsMeagre {p : P × P | (f p.1, f p.2) ∈ R} := by
  obtain ⟨U, ho, he⟩ := hr.residualEq_isOpen
  have hem : U = ∅ := by
    by_contra! hn
    obtain ⟨S, hs, hg, hd⟩ := mem_residual.mp he
    obtain ⟨_, ⟨⟨x, y⟩, hxy, rfl⟩, hxd⟩ := dense_iff_inter_open.mp
      (BaireSections.dense_setOf_dense_section hg hd) _ (isOpenMap_fst U ho)
        (hn.image Prod.fst)
    have hxg := hg.preimage (show Continuous (fun z : P ↦ (x, z)) from
      continuous_const.prodMk continuous_id)
    have hd' := dense_of_mem_residual (Filter.inter_mem
      (residual_of_dense_Gδ hxg hxd) (dense_avoid hf hu (hc (f x))))
    obtain ⟨z, hz, hzs, hz'⟩ := dense_iff_inter_open.mp hd' _
      (ho.preimage (show Continuous (fun z : P ↦ (x, z)) from
        continuous_const.prodMk continuous_id)) ⟨y, hxy⟩
    exact hz' ((hs hzs).mpr hz)
  filter_upwards [he] with x hx
  intro h
  exact (show x ∉ U by rw [hem]; exact notMem_empty x) (hx.mp h)

/-- An analytic clique for a Borel relation with countable forward sections
is countable. For a pair of points only one orientation is required. -/
theorem countable_of_analytic_clique [T1Space Y] {A : Set Y} (ha : AnalyticSet A)
    {R : Set (Y × Y)} (hr : @MeasurableSet (Y × Y) (borel (Y × Y)) R)
    (hc : ∀ y, {t | (y, t) ∈ R}.Countable)
    (hq : ∀ y ∈ A, ∀ t ∈ A, (y, t) ∈ R ∨ (t, y) ∈ R) : A.Countable := by
  obtain ⟨Z, _, _, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  by_contra hn
  obtain ⟨S, hs, hsn, hu⟩ := large_part hn
  have : PolishSpace S := hs.polishSpace
  have : Nonempty S := hsn.to_subtype
  let f := fun x : S ↦ g x.val
  have hf : Continuous f := hg.comp continuous_subtypeVal
  borelize (Y × Y)
  borelize (S × S)
  have hb : BaireMeasurableSet {p : S × S | (f p.1, f p.2) ∈ R} :=
    (hr.preimage ((hf.comp continuous_fst).prodMk
      (hf.comp continuous_snd)).measurable).baireMeasurableSet
  obtain ⟨T, ht, hg', hd⟩ := mem_residual.mp (meagre_relation hf hu hb hc)
  have hds : Dense (Prod.swap ⁻¹' T) := by
    rw [dense_iff_inter_open]
    intro U ho hn
    obtain ⟨_, ⟨z, hz, rfl⟩, hz'⟩ := dense_iff_inter_open.mp hd _
      ((Homeomorph.prodComm S S).isOpenMap _ ho) (hn.image Prod.swap)
    exact ⟨z, hz, hz'⟩
  obtain ⟨⟨x, y⟩, h₁, h₂⟩ := (hd.inter_of_Gδ hg' (hg'.preimage continuous_swap) hds).nonempty
  exact (hq _ (mem_range_self x.val) _ (mem_range_self y.val)).elim (ht h₁) (ht h₂)

end TopologyByExample.LiphamComplexity
