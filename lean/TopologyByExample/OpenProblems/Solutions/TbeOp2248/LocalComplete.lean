/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompletelyMetrizableUnion
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# The nowhere completely metrizable part

Complete metrizability is local among metrizable spaces. Removing the largest open
completely metrizable subspace leaves a closed set with no completely metrizable
nonempty relatively open subset.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace Function UniformSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem gdelta_local {X ι : Type*} [MetricSpace X] (s : Set X) (U : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (hs : ∀ i, IsGδ (s ∩ U i)) :
    IsGδ s := by
  classical
  obtain ⟨V, hV, hVc, hf, hVU⟩ := precise_refinement U hU hc
  have h (i : ι) : IsGδ ((V i)ᶜ ∪ (s ∩ U i)) :=
    ((hV i).isClosed_compl.isGδ).union (hs i)
  choose O hO hEq using fun i => (h i).eq_iInter_nat
  have hsmall (i : ι) (n : ℕ) : (O i n)ᶜ ⊆ V i := by
    intro z hz
    by_contra hn
    have hz' : z ∈ (V i)ᶜ ∪ (s ∩ U i) := Or.inl hn
    exact hz (mem_iInter.1 (hEq i ▸ hz') n)
  have ho (n : ℕ) : IsOpen (⋂ i, O i n) := by
    rw [← isClosed_compl_iff, compl_iInter]
    exact (hf.subset fun i => hsmall i n).isClosed_iUnion fun i => (hO i n).isClosed_compl
  convert IsGδ.iInter_of_isOpen ho using 1
  rw [iInter_comm]
  simp_rw [← hEq]
  ext z
  constructor
  · intro hz
    exact mem_iInter.2 fun i => by
      by_cases hv : z ∈ V i
      · exact Or.inr ⟨hz, hVU i hv⟩
      · exact Or.inl hv
  · intro hz
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hVc z
    exact ((mem_iInter.1 hz i).resolve_left fun hn => hn hi).1

private theorem completely_metrizable_of_open_cover {X ι : Type*} [MetricSpace X]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hs : ∀ i, IsCompletelyMetrizableSpace (U i)) : IsCompletelyMetrizableSpace X := by
  classical
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := (Completion.isUniformEmbedding_coe X).isEmbedding
  choose V hV heq using fun i => he.isInducing.isOpen_iff.1 (hU i)
  let W := ⋃ i, V i
  have hW : IsOpen W := isOpen_iUnion hV
  have heW (x : X) : e x ∈ W := by
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hc x
    exact mem_iUnion.2 ⟨i, show x ∈ e ⁻¹' V i from (heq i).symm ▸ hi⟩
  let g : X → W := fun x => ⟨e x, heW x⟩
  have hg : IsEmbedding g := he.codRestrict W heW
  have hWc : IsCompletelyMetrizableSpace W := hW.isCompletelyMetrizableSpace
  let T (i : ι) := ((↑) : W → Completion X) ⁻¹' V i
  have hT (i : ι) : IsOpen (T i) := (hV i).preimage continuous_subtypeVal
  have hTc : ⋃ i, T i = univ :=
    iUnion_eq_univ_iff.2 fun x => by
      obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
      exact ⟨i, hi⟩
  have hG (i : ι) : IsGδ (range g ∩ T i) := by
    have := hs i
    have hgi := hg.comp (IsEmbedding.subtypeVal (p := (· ∈ U i)))
    convert isGδ_range_of_isEmbedding hgi using 1
    rw [range_comp, Subtype.range_coe]
    ext z
    constructor
    · rintro ⟨⟨x, rfl⟩, hx⟩
      exact ⟨x, heq i ▸ hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨_, rfl⟩, show x ∈ e ⁻¹' V i from (heq i).symm ▸ hx⟩
  have := (gdelta_local _ T hT hTc hG).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff hg.toHomeomorph).2 this

private theorem good_union {X ι : Type*} [MetricSpace X] (U : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hs : ∀ i, IsCompletelyMetrizableSpace (U i)) :
    IsCompletelyMetrizableSpace (⋃ i, U i : Set X) := by
  let W := ⋃ i, U i
  let T (i : ι) := ((↑) : W → X) ⁻¹' U i
  apply completely_metrizable_of_open_cover T (fun i => (hU i).preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.2 fun x => by
      obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
      exact ⟨i, hi⟩)
  intro i
  have := hs i
  let e : T i ≃ₜ U i :=
    { toFun x := ⟨x.val.val, x.property⟩
      invFun x := ⟨⟨x.val, mem_iUnion.2 ⟨i, x.property⟩⟩, x.property⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
  exact (Homeomorph.isCompletelyMetrizableSpace_iff e).2 this

/-- An incompletely metrizable space contains a nonempty closed subspace in which
every nonempty relatively open set fails to be completely metrizable. -/
theorem exists_bad_core {X : Type*} [MetricSpace X] (h : ¬ IsCompletelyMetrizableSpace X) :
    ∃ B : Set X, IsClosed B ∧ B.Nonempty ∧
      ∀ U : Set B, IsOpen U → U.Nonempty → ¬ IsCompletelyMetrizableSpace U := by
  classical
  let I := {U : Set X // IsOpen U ∧ IsCompletelyMetrizableSpace U}
  let G := ⋃ i : I, i.val
  have hG : IsOpen G := isOpen_iUnion fun i => i.property.1
  have hGc : IsCompletelyMetrizableSpace G :=
    good_union Subtype.val (fun (i : I) => i.property.1) fun i => i.property.2
  have hmax (V : Set X) (hV : IsOpen V) (hVc : IsCompletelyMetrizableSpace V) : V ⊆ G :=
    fun _ hx => mem_iUnion.2 ⟨⟨V, hV, hVc⟩, hx⟩
  refine ⟨Gᶜ, hG.isClosed_compl, ?_, ?_⟩
  · by_contra! hn
    have hu : G = univ := compl_empty_iff.1 hn
    exact h ((Homeomorph.isCompletelyMetrizableSpace_iff (Homeomorph.Set.univ X).symm).2
      (hu ▸ hGc))
  intro U hU hne hc
  obtain ⟨O, hO, heq⟩ := isOpen_induced_iff.1 hU
  have hm (x : ↥(Gᶜ : Set X)) : x ∈ U ↔ x.val ∈ O := by rw [← heq]; rfl
  let V := G ∪ O
  have hV : IsOpen V := hG.union hO
  let e : X → Completion X := (↑)
  have he : IsEmbedding e := (Completion.isUniformEmbedding_coe X).isEmbedding
  have h1 := isGδ_range_of_isEmbedding (he.comp (IsEmbedding.subtypeVal (p := (· ∈ G))))
  have h2 := isGδ_range_of_isEmbedding
    (he.comp (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal (p := (· ∈ U)))))
  have hVV : range (e ∘ ((↑) : G → X)) ∪
      range (e ∘ ((↑) : ↥(Gᶜ : Set X) → X) ∘ ((↑) : U → ↥(Gᶜ : Set X))) = e '' V := by
    ext y
    constructor
    · rintro (⟨x, rfl⟩ | ⟨x, rfl⟩)
      · exact ⟨_, Or.inl x.property, rfl⟩
      · exact ⟨_, Or.inr ((hm _).1 x.property), rfl⟩
    · rintro ⟨x, hx, rfl⟩
      by_cases hxG : x ∈ G
      · exact Or.inl ⟨⟨x, hxG⟩, rfl⟩
      · exact Or.inr ⟨⟨⟨x, hxG⟩, (hm ⟨x, hxG⟩).2 (hx.resolve_left hxG)⟩, rfl⟩
  have hg : IsGδ (e '' V) := hVV ▸ (h1.union h2)
  have hg' : IsGδ (range (e ∘ ((↑) : V → X))) := by simpa [range_comp] using hg
  have := hg'.isCompletelyMetrizableSpace
  have hcV := (Homeomorph.isCompletelyMetrizableSpace_iff
    (he.comp (IsEmbedding.subtypeVal (p := (· ∈ V)))).toHomeomorph).2 this
  obtain ⟨x, hx⟩ := hne
  exact x.property (hmax _ hV hcV (Or.inr ((hm _).1 hx)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
