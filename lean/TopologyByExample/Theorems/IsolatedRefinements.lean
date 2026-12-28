/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Refinements near a retract with isolated complement

Pulling back a locally finite refinement on the retract gives local
finiteness near all original points. Only isolated points need further
attention. A similar argument lifts a monotone normality operator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : X → Y} {p : Y → X}

/-- Pull back the operator at original points and take singletons elsewhere. -/
theorem MonotonicallyNormalSpace.of_isolated_retract [T1Space Y] (hb : IsEmbedding b)
    (hp : Continuous p) (hl : LeftInverse p b) (hi : ∀ y ∉ range b, IsOpen ({y} : Set Y))
    (h : MonotonicallyNormalSpace X) : MonotonicallyNormalSpace Y := by
  classical
  obtain ⟨m, ho, hm⟩ := h.operator
  let M (y : Y) (U : Set Y) :=
    if y ∈ range b then U ∩ p ⁻¹' m (p y) (b ⁻¹' U) else {y}
  have hsub (y : Y) (U : Set Y) (hy : y ∈ U) : M y U ⊆ U := by
    unfold M
    split
    · exact inter_subset_left
    exact singleton_subset_iff.mpr hy
  refine ⟨M, fun y U hu hy ↦ ?_, fun y U hu hy z V hv hz ↦ ?_⟩
  · by_cases h : y ∈ range b
    · obtain ⟨x, rfl⟩ := h
      simp only [M, ite_eq_left (mem_range_self x), hl x]
      obtain ⟨ho', hm'⟩ := ho x _ (hu.preimage hb.continuous) hy
      exact ⟨hu.inter (ho'.preimage hp), hy, show p (b x) ∈ _ by rwa [hl x]⟩
    simp only [M, ite_eq_right h]
    exact ⟨hi y h, rfl⟩
  · rintro ⟨w, hw, hw'⟩
    by_cases hy' : y ∈ range b
    · by_cases hz' : z ∈ range b
      · simp only [M, ite_eq_left hy', ite_eq_left hz'] at hw hw'
        obtain ⟨x, rfl⟩ := hy'
        obtain ⟨x', rfl⟩ := hz'
        rw [hl x] at hw
        rw [hl x'] at hw'
        exact hm x _ (hu.preimage hb.continuous) hy x' _
          (hv.preimage hb.continuous) hz ⟨p w, hw.2, hw'.2⟩
      simp only [M, ite_eq_right hz', mem_singleton_iff] at hw'
      exact .inr (hw' ▸ hsub y U hy hw)
    simp only [M, ite_eq_right hy', mem_singleton_iff] at hw
    exact .inl (hw ▸ hsub z V hz hw')

/-- A locally finite open refinement can leave isolated points uncovered. -/
private theorem add_singletons {Z ι : Type u} [TopologicalSpace Z]
    {U V : ι → Set Z} (hc : ⋃ i, U i = univ) (hv : ∀ i, IsOpen (V i))
    (hr : ∀ i, V i ⊆ U i) (hf : LocallyFinite V)
    (hi : ∀ z ∉ ⋃ i, V i, IsOpen ({z} : Set Z)) :
    ∃ (β : Type u) (t : β → Set Z), (∀ j, IsOpen (t j)) ∧ (⋃ j, t j) = univ ∧
      LocallyFinite t ∧ ∀ j, ∃ i, t j ⊆ U i := by
  let A := (⋃ i, V i)ᶜ
  let F (a : A) := ({a.val} : Set Z)
  have hF : LocallyFinite F := by
    intro z
    by_cases hz : z ∈ A
    · refine ⟨{z}, (hi z hz).mem_nhds rfl, (finite_singleton (⟨z, hz⟩ : A)).subset ?_⟩
      rintro a ⟨x, hx, hx'⟩
      exact Subtype.ext ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hx'))
    refine ⟨⋃ i, V i, (isOpen_iUnion hv).mem_nhds (not_not.mp hz), finite_empty.subset ?_⟩
    rintro a ⟨x, hx, hx'⟩
    exact (a.property (mem_singleton_iff.mp hx ▸ hx')).elim
  refine ⟨ι ⊕ A, Sum.elim V F, ?_, ?_, hf.sumElim hF, ?_⟩
  · rintro (i | a)
    · exact hv i
    exact hi a.val a.property
  · refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ A
    · exact mem_iUnion.mpr ⟨.inr ⟨z, hz⟩, mem_singleton z⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (not_not.mp hz)
    exact mem_iUnion.mpr ⟨.inl i, hi⟩
  · rintro (i | a)
    · exact ⟨i, hr i⟩
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc a.val
    exact ⟨i, singleton_subset_iff.mpr hi⟩

/-- Hereditary paracompactness lifts through a retraction with isolated complement. -/
theorem HereditarilyParacompactSpace.of_isolated_retract (hb : IsEmbedding b)
    (hp : Continuous p) (hl : LeftInverse p b) (hi : ∀ y ∉ range b, IsOpen ({y} : Set Y))
    (h : HereditarilyParacompactSpace X) : HereditarilyParacompactSpace Y := by
  refine ⟨fun W ↦ ⟨fun ι U hu hc ↦ ?_⟩⟩
  choose O ho he using fun i ↦ isOpen_induced_iff.mp (hu i)
  let S := ⋃ i, b ⁻¹' O i
  have hs : IsOpen S := isOpen_iUnion fun i ↦ (ho i).preimage hb.continuous
  let A (i : ι) := (Subtype.val : S → X) ⁻¹' (b ⁻¹' O i)
  have ha (i : ι) : IsOpen (A i) :=
    ((ho i).preimage hb.continuous).preimage continuous_subtypeVal
  have : ParacompactSpace S := h.out S
  have hac : ⋃ i, A i = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
    exact ⟨i, hi⟩
  obtain ⟨T, ht, htc, htf, htr⟩ := precise_refinement A ha hac
  let f (w : W) := p w.val
  have hf : Continuous f := hp.comp continuous_subtypeVal
  let V (i : ι) := U i ∩ f ⁻¹' (Subtype.val '' T i)
  have hv (i : ι) : IsOpen (V i) :=
    (hu i).inter ((hs.isOpenMap_subtypeVal _ (ht i)).preimage hf)
  have hhit (w : W) (hw : w.val ∈ range b) : w ∈ ⋃ i, V i := by
    obtain ⟨x, hx⟩ := hw
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc w
    rw [← he] at hi
    have hxs : x ∈ S := mem_iUnion.mpr ⟨i, show b x ∈ O i by rwa [hx]⟩
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp htc ⟨x, hxs⟩
    have hj' : b x ∈ O j := htr _ hj
    refine mem_iUnion.mpr ⟨j, ?_, ⟨x, hxs⟩, hj, ?_⟩
    · rw [← he]
      exact show w.val ∈ O j by rwa [← hx]
    · exact (hl x).symm.trans (congrArg p hx)
  have hiso (w : W) (hw : w ∉ ⋃ i, V i) : IsOpen ({w} : Set W) := by
    have ho := hi w.val (mt (hhit w) hw)
    have he : (Subtype.val : W → Y) ⁻¹' {w.val} = {w} := by
      ext z
      exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
    rw [← he]
    exact ho.preimage continuous_subtypeVal
  refine add_singletons hc hv (fun _ ↦ inter_subset_left) ?_ hiso
  intro w
  by_cases hws : f w ∈ S
  · obtain ⟨N, hn, hfin⟩ := htf ⟨f w, hws⟩
    have hn' : Subtype.val '' N ∈ 𝓝 (f w) := hs.isOpenMap_subtypeVal.image_mem_nhds hn
    refine ⟨f ⁻¹' (Subtype.val '' N), hf.continuousAt hn', hfin.subset ?_⟩
    rintro i ⟨z, ⟨_, x, hx, he⟩, x', hx', he'⟩
    exact ⟨x, hx, (Subtype.ext (he'.trans he.symm) : x' = x) ▸ hx'⟩
  have he : w ∉ ⋃ i, V i := by
    intro hw
    obtain ⟨i, _, x, _, he⟩ := mem_iUnion.mp hw
    exact hws (he ▸ x.property)
  refine ⟨{w}, (hiso w he).mem_nhds rfl, finite_empty.subset ?_⟩
  rintro i ⟨z, hz, hz'⟩
  exact (he (mem_iUnion.mpr ⟨i, mem_singleton_iff.mp hz' ▸ hz⟩)).elim

/-- Hereditary paracompactness is inherited by every embedded subspace. -/
theorem HereditarilyParacompactSpace.of_embedding (hb : IsEmbedding b)
    (h : HereditarilyParacompactSpace Y) : HereditarilyParacompactSpace X := by
  constructor
  intro S
  have he : IsEmbedding (b ∘ (Subtype.val : S → X)) := hb.comp IsEmbedding.subtypeVal
  exact (Homeomorph.paracompactSpace_iff he.toHomeomorph).mpr (h.out _)

end TopologyByExample
