/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Cuts
public import TopologyByExample.Wip.LiphamComplexity.Ranks
import Mathlib.Tactic.Choose

/-!
# Coding cuts over an analytic space

The assertion that two open sets witness a cut with prescribed marks is coanalytic.
Combining a rank decomposition with continuous choice bounds the set of colourings
admitting such cuts by a union of ℵ₁ meagre sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

local instance : PolishSpace Colouring := {}

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- A continuous parametrisation of a nonempty analytic set. -/
theorem parametrise {S : Set X} (ha : AnalyticSet S) (hs : S.Nonempty) :
    ∃ p : (ℕ → ℕ) → X, Continuous p ∧ range p = S := by
  obtain ⟨P, _, _, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  have : Nonempty P := range_nonempty_iff_nonempty.mp (he.symm ▸ hs)
  obtain ⟨p, hp, hp'⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  exact ⟨g ∘ p, hg.comp hp, (hp'.range_comp g).trans he⟩

namespace Anchors

variable {d : ℕ → X}

/-- Over any analytic family of witnesses, the colourings form a meagre set. -/
theorem analytic_image_meagre (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    {p : Z → Colouring} (hp : Continuous p)
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V)
    {S : Set Z} (hs : AnalyticSet S)
    (ha : ∀ z ∈ S, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}) :
    IsMeagre (p '' S) := by
  rcases S.eq_empty_or_nonempty with h | h
  · rw [h, image_empty]
    exact IsMeagre.empty
  obtain ⟨g, hg, rfl⟩ := parametrise hs h
  rw [← range_comp]
  have hc : Continuous (fun y : (ℕ → ℕ) × X ↦ (g y.1, y.2)) :=
    (hg.comp continuous_fst).prodMk continuous_snd
  exact a.range_meagre b hx (hp.comp hg) (hu.preimage hc) (hv.preimage hc)
    fun z ↦ ha (g z) (mem_range_self z)

end Anchors

variable {d : ℕ → X}

/-- Only a single point of the analytic space is required to witness failure of a cut. -/
theorem Frame.coanalytic_allows [T2Space X] [PolishSpace Z] (a : Frame d) (b : Bool)
    (hx : AnalyticSet (univ : Set X))
    {p : Z → Colouring} (hp : Continuous p)
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V) :
    AnalyticSet {z | a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}}ᶜ := by
  obtain ⟨g, hg, hgr⟩ := parametrise hx ⟨d 0, mem_univ _⟩
  borelize (Z × (ℕ → ℕ))
  let f (t : Z × (ℕ → ℕ)) := (t.1, g t.2)
  have hf : Continuous f := continuous_fst.prodMk (hg.comp continuous_snd)
  let D := ⋃ i, {t : Z × (ℕ → ℕ) | g t.2 = d i} ∩ {t | p t.1 i = b}
  have hd : MeasurableSet D := MeasurableSet.iUnion fun i ↦
    (isClosed_eq (hg.comp continuous_snd) continuous_const).measurableSet.inter
      (isClosed_eq ((continuous_apply i).comp (hp.comp continuous_fst))
        continuous_const).measurableSet
  let L := (fun t : Z × (ℕ → ℕ) ↦ g t.2) ⁻¹' a.left
  let R := (fun t : Z × (ℕ → ℕ) ↦ g t.2) ⁻¹' a.right
  have hl : MeasurableSet L := (a.left_open.preimage (hg.comp continuous_snd)).measurableSet
  have hr : MeasurableSet R := (a.right_open.preimage (hg.comp continuous_snd)).measurableSet
  have hU := (hu.preimage hf).measurableSet
  have hV := (hv.preimage hf).measurableSet
  have hem := ((hl.compl.union hU).inter ((hr.compl.union hV).inter
    ((hU.inter hV).compl.inter ((hU.union hV).union hd)))).compl.analyticSet
  rw [show {z | a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V}}ᶜ =
      Prod.fst '' ((Lᶜ ∪ f ⁻¹' U) ∩ (Rᶜ ∪ f ⁻¹' V) ∩
        (f ⁻¹' U ∩ f ⁻¹' V)ᶜ ∩ (f ⁻¹' U ∪ f ⁻¹' V ∪ D))ᶜ from ?_]
  · simp only [inter_assoc]
    exact hem.image_of_continuous continuous_fst
  ext z
  simp only [mem_compl_iff, mem_ofPred_eq, mem_image, Prod.exists,
    mem_inter_iff, mem_union, mem_preimage, L, R, f, D, mem_iUnion]
  constructor
  · intro hn
    by_contra h
    have hall (x : X) : ((x ∉ a.left ∨ (z, x) ∈ U) ∧ (x ∉ a.right ∨ (z, x) ∈ V)) ∧
        ¬ ((z, x) ∈ U ∧ (z, x) ∈ V) ∧
        (((z, x) ∈ U ∨ (z, x) ∈ V) ∨ ∃ i, x = d i ∧ p z i = b) := by
      obtain ⟨t, rfl⟩ := range_eq_univ.mp hgr x
      by_contra hn'
      refine h ⟨z, t, ?_, rfl⟩
      rwa [and_assoc]
    exact hn ⟨fun x hx ↦ (hall x).1.1.resolve_left (not_not.mpr hx),
      fun x hx ↦ (hall x).1.2.resolve_left (not_not.mpr hx),
      disjoint_left.mpr fun x hu' hv' ↦ (hall x).2.1 ⟨hu', hv'⟩,
      fun x hx ↦ (hall x).2.2.resolve_left hx⟩
  · rintro ⟨_, t, ht, rfl⟩ h
    apply ht
    exact ⟨⟨⟨or_iff_not_imp_left.mpr fun h' ↦ h.1 (not_not.mp h'),
      or_iff_not_imp_left.mpr fun h' ↦ h.2.1 (not_not.mp h')⟩,
      fun he ↦ disjoint_left.mp h.2.2.1 he.1 he.2⟩,
      or_iff_not_imp_left.mpr fun h' ↦ h.2.2.2 (g t) h'⟩

/-- The collection of colourings admitting some cut with these anchors and colour. -/
def Frame.colours (a : Frame d) (b : Bool) : Set Colouring :=
  {c | ∃ U V, IsOpen U ∧ IsOpen V ∧ a.Allows b c U V}

/-- A universal jointly open membership test for the opens of a nonempty space. -/
theorem Anchors.opens_code [SecondCountableTopology X] (x : X) :
    ∃ E : Set (Colouring × X), IsOpen E ∧
      ∀ U : Set X, IsOpen U → ∃ c : Colouring, {x | (c, x) ∈ E} = U := by
  classical
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  obtain ⟨V, hv, -⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨N, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  let E := ⋃ i : ℕ, {c : Colouring | c i = true} ×ˢ N i
  refine ⟨E, isOpen_iUnion fun i ↦ ?_, fun U hu ↦ ?_⟩
  · exact ((isOpen_discrete {true}).preimage
      (show Continuous fun c : Colouring ↦ c i from continuous_apply i)).prod
      (hb.isOpen (mem_range_self i))
  refine ⟨fun i ↦ decide (N i ⊆ U), ?_⟩
  ext y
  simp only [E, mem_ofPred_eq, mem_iUnion, mem_prod, decide_eq_true_eq]
  refine ⟨fun ⟨_, hi, hy⟩ ↦ hi hy, fun hy ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn, hn'⟩ := hb.exists_subset_of_mem_open hy hu
  exact ⟨n, hn', hn⟩

/-- Break the colourings admitting a cut into ℵ₁ pieces, each coming from
a jointly open parametrised family of cuts. -/
theorem Frame.decompose [SecondCountableTopology X] [T2Space X] (a : Frame d) (b : Bool)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ M : OmegaOne → Set Colouring, (⋃ α, M α) = a.colours b ∧
      ∀ α, M α = ∅ ∨ ∃ (p : (ℕ → ℕ) → Colouring) (U V : Set ((ℕ → ℕ) × X)),
        M α = range p ∧ Continuous p ∧ IsOpen U ∧ IsOpen V ∧
        ∀ z, a.Allows b (p z) {x | (z, x) ∈ U} {x | (z, x) ∈ V} := by
  obtain ⟨E, he, ha⟩ := Anchors.opens_code (d 0)
  let U := (fun t : (Colouring × Colouring × Colouring) × X ↦ (t.1.2.1, t.2)) ⁻¹' E
  let V := (fun t : (Colouring × Colouring × Colouring) × X ↦ (t.1.2.2, t.2)) ⁻¹' E
  have hu : IsOpen U := he.preimage (continuous_fst.snd.fst.prodMk continuous_snd)
  have hv : IsOpen V := he.preimage (continuous_fst.snd.snd.prodMk continuous_snd)
  obtain ⟨A, hA, hA'⟩ := Rank.cover (a.coanalytic_allows b ht continuous_fst hu hv)
  refine ⟨fun α ↦ Prod.fst '' A α, ?_, fun α ↦ ?_⟩
  swap
  · dsimp only
    rcases (A α).eq_empty_or_nonempty with h | h
    · exact .inl (by rw [h, image_empty])
    obtain ⟨g, hg, he'⟩ := parametrise (hA α) h
    let f := fun y : (ℕ → ℕ) × X ↦ (g y.1, y.2)
    have hf : Continuous f := (hg.comp continuous_fst).prodMk continuous_snd
    refine .inr ⟨Prod.fst ∘ g, f ⁻¹' U, f ⁻¹' V, by rw [← he', range_comp],
      hg.fst, hu.preimage hf, hv.preimage hf, fun z ↦ ?_⟩
    exact iUnion_subset_iff.mp hA'.subset α (he'.subset (mem_range_self z))
  rw [← image_iUnion, hA']
  ext c
  constructor
  · rintro ⟨z, hz, rfl⟩
    have hc : Continuous (fun x : X ↦ (z, x)) := continuous_const.prodMk continuous_id
    exact ⟨_, _, hu.preimage hc, hv.preimage hc, hz⟩
  rintro ⟨L, R, hl, hr, h⟩
  obtain ⟨l, rfl⟩ := ha L hl
  obtain ⟨r, rfl⟩ := ha R hr
  exact ⟨(c, l, r), h, rfl⟩

/-- For an analytic space connected after any finite deletion of marks, all the admissible
colourings for fixed anchors and a fixed colour are covered by ℵ₁ meagre sets. -/
theorem Anchors.cover_colours [SecondCountableTopology X] [T2Space X] (a : Anchors d) (b : Bool)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ M : OmegaOne → Set Colouring, (∀ α, IsMeagre (M α)) ∧ ⋃ α, M α = a.colours b := by
  obtain ⟨M, he, h⟩ := a.decompose b ht
  refine ⟨M, fun α ↦ ?_, he⟩
  rcases h α with h' | ⟨p, U, V, h', hp, hu, hv, ha⟩
  · rw [h']
    exact IsMeagre.empty
  · rw [h']
    exact a.range_meagre b hx hp hu hv ha

end TopologyByExample.LiphamComplexity
