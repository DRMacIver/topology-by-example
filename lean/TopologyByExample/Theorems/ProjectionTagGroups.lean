/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTag
import all TopologyByExample.Theorems.ProjectionGroups
import TopologyByExample.Spaces.Sphere

/-!
# Compact-open groups of sphere attachments

When the second summand is contractible, homeomorphisms preserve the
sphere. A compact-open test splits into two tests on the invariant closed
pieces. Restriction to each piece commutes with both group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Tag

open WedgeAt HomeoGroups

section Restrict

attribute [local instance] compactOpenHomeoTopology

variable {Z A B : Type} [TopologicalSpace Z] [TopologicalSpace A] [TopologicalSpace B]
    {i : A → Z} {j : B → Z}

private theorem on_piece (hi : IsClosedEmbedding i)
    (he : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range i ↔ z ∈ range i) :
    ∃ f : (Z ≃ₜ Z) → (A ≃ₜ A), Continuous f ∧ ∀ e a, i (f e a) = e (i a) := by
  choose f hf using fun e ↦ restrictHomeomorph hi.isEmbedding e (he e)
  refine ⟨f, continuous_iff_continuousAt.mpr fun e ↦ tendsto_iff.mpr ?_, hf⟩
  intro K hK U hU hm
  obtain ⟨V, hv, rfl⟩ := hi.isEmbedding.isInducing.isOpen_iff.mp hU
  have h : MapsTo e (i '' K) V := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← hf]
    exact hm ha
  filter_upwards [tendsto_iff.mp (show Tendsto id (𝓝 e) (𝓝 e) from tendsto_id) _
    (hK.image hi.continuous) V hv h] with g hg
  intro a ha
  rw [mem_preimage, hf]
  exact hg (mem_image_of_mem i ha)

private theorem test_pieces {D : Type} [TopologicalSpace D] (hi : IsClosedEmbedding i)
    (hj : IsClosedEmbedding j) (hij : range i ∪ range j = univ) (k : D → (Z ≃ₜ Z))
    {f : D → (A ≃ₜ A)} {g : D → (B ≃ₜ B)} (hf : Continuous f) (hg : Continuous g)
    (ef : ∀ d a, i (f d a) = k d (i a)) (eg : ∀ d b, j (g d b) = k d (j b)) :
    Continuous k := by
  refine continuous_iff_continuousAt.mpr fun d ↦ tendsto_iff.mpr fun K hK U hU hm ↦ ?_
  have m₁ : MapsTo (f d) (i ⁻¹' K) (i ⁻¹' U) := fun a ha ↦ by
    rw [mem_preimage, ef]
    exact hm ha
  have m₂ : MapsTo (g d) (j ⁻¹' K) (j ⁻¹' U) := fun b hb ↦ by
    rw [mem_preimage, eg]
    exact hm hb
  filter_upwards [tendsto_iff.mp (hf.tendsto d) _ (hi.isCompact_preimage hK) _
    (hU.preimage hi.continuous) m₁, tendsto_iff.mp (hg.tendsto d) _
    (hj.isCompact_preimage hK) _ (hU.preimage hj.continuous) m₂] with y fa gb
  intro z hz
  rcases (hij.symm ▸ mem_univ z : z ∈ range i ∪ range j) with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · rw [← ef]
    exact fa hz
  rw [← eg]
  exact gb hz

/-- A closed cover by two invariant subspaces with topological homeomorphism
groups gives a topological homeomorphism group on the whole space. -/
theorem closed_cover [CompactOpenHomeoGroup A] [CompactOpenHomeoGroup B]
    (hi : IsClosedEmbedding i) (hj : IsClosedEmbedding j) (hij : range i ∪ range j = univ)
    (ei : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range i ↔ z ∈ range i)
    (ej : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range j ↔ z ∈ range j) : CompactOpenHomeoGroup Z := by
  obtain ⟨f, hf, ef⟩ := on_piece hi ei
  obtain ⟨g, hg, eg⟩ := on_piece hj ej
  constructor
  · refine test_pieces hi hj hij _ (CompactOpenHomeoGroup.continuous_comp.comp
      ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd)))
      (CompactOpenHomeoGroup.continuous_comp.comp
      ((hg.comp continuous_fst).prodMk (hg.comp continuous_snd))) ?_ ?_
    · intro d a
      exact (ef d.2 _).trans (congrArg d.2 (ef d.1 a))
    · intro d b
      exact (eg d.2 _).trans (congrArg d.2 (eg d.1 b))
  · refine test_pieces hi hj hij _ (CompactOpenHomeoGroup.continuous_symm.comp hf)
      (CompactOpenHomeoGroup.continuous_symm.comp hg) ?_ ?_
    · intro d a
      apply d.injective
      change d (i ((f d).symm a)) = d (d.symm (i a))
      rw [← ef, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    · intro d b
      apply d.injective
      change d (j ((g d).symm b)) = d (d.symm (j b))
      rw [← eg, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]

end Restrict

variable {X : Type} [TopologicalSpace X] {x : X} {s : S}
local notation "W" => WedgeAt S X s x

private theorem hits_left [ContractibleSpace X] (e : W ≃ₜ W) :
    ∃ a : S, e (inl a) ∉ range inr := by
  by_contra! hn
  let f : C(S, X) := ⟨fun a ↦ retractRight (e (inl a)),
    continuous_retractRight.comp (e.continuous.comp WedgeAt.continuous_inl)⟩
  let g : C(X, S) := ⟨fun y ↦ retractLeft (e.symm (inr y)),
    continuous_retractLeft.comp (e.symm.continuous.comp WedgeAt.continuous_inr)⟩
  have eq : g.comp ((ContinuousMap.id X).comp f) = ContinuousMap.id S := by
    ext1 a
    change retractLeft (e.symm (inr (retractRight (e (inl a))))) = a
    obtain ⟨y, hy⟩ := hn a
    rw [← hy, retractRight_inr, hy, Homeomorph.symm_apply_apply, retractLeft_inl]
  apply CWManifolds.sphere_not_contractible
  rw [contractible_iff_id_nullhomotopic, ← eq]
  exact ((id_nullhomotopic X).comp_left f).comp_right g

variable [T1Space X] [ContractibleSpace X]

private theorem sphere_invariant (e : W ≃ₜ W) (b : S) : e (inl b) ∈ range inl := by
  let f : S → W := fun a ↦ e (inl a)
  let U := (range (inr : X → W))ᶜ
  let V := (range (inl : S → W))ᶜ
  have hu : IsOpen U := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.isOpen_compl
  have hv : IsOpen V := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.isOpen_compl
  have hd : Disjoint U V := Set.disjoint_left.mpr fun z h k ↦ (parts z).elim k h
  let A := {a : S | f a ≠ glue}
  have ha : IsPreconnected A := by
    by_cases h : ∃ a, f a = glue
    · obtain ⟨a, h⟩ := h
      have inj : Function.Injective f := e.injective.comp inl_injective
      have eq : A = {a}ᶜ := by ext; simp [A, ← h, inj.eq_iff]
      rw [eq]
      simpa only [mem_singleton_iff, insert_eq_of_mem] using Sphere.isPreconnected_compl_pair a a
    have eq : A = univ := eq_univ_of_forall fun a he ↦ h ⟨a, he⟩
    have := CWManifolds.sphere_simplyConnected
    rw [eq]
    exact isPreconnected_univ
  have sub : f '' A ⊆ U ∪ V := by
    rintro _ ⟨a, ha', rfl⟩
    by_contra h
    rw [mem_union, not_or] at h
    have hm : f a ∈ range inl ∩ range inr := ⟨not_not.mp h.2, not_not.mp h.1⟩
    rw [WedgeAt.range_inl_inter_range_inr] at hm
    exact ha' hm
  obtain ⟨a, hu'⟩ := hits_left e
  have hm : (f '' A ∩ U).Nonempty :=
    ⟨_, ⟨a, fun h ↦ hu' ⟨x, inr_base.trans h.symm⟩, rfl⟩, hu'⟩
  by_contra hb
  have hb' : b ∈ A := fun h ↦ hb ⟨s, inl_base.trans h.symm⟩
  exact hd.le_bot ⟨(ha.image f (e.continuous.comp WedgeAt.continuous_inl).continuousOn
    |>.subset_left_of_subset_union hu hv hd sub hm) ⟨b, hb', rfl⟩, hb⟩


private theorem left_iff (e : W ≃ₜ W) (z : W) : e z ∈ range inl ↔ z ∈ range inl := by
  constructor
  · rintro ⟨a, ha⟩
    simpa only [ha, Homeomorph.symm_apply_apply] using sphere_invariant e.symm a
  rintro ⟨a, rfl⟩
  exact sphere_invariant e a

variable [Nontrivial X]

private theorem right_subset (e : W ≃ₜ W) (y : X) : e (inr y) ∈ range inr := by
  have hc : IsClosed ((e ∘ (inr : X → W)) ⁻¹' range inr) :=
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage
      (e.continuous.comp WedgeAt.continuous_inr)
  have sub : {x}ᶜ ⊆ (e ∘ (inr : X → W)) ⁻¹' range inr := by
    intro u hu
    exact (parts (e (inr u))).resolve_left fun h ↦ by
      obtain ⟨v, hv⟩ := (left_iff e _).mp h
      exact hu (inl_eq_inr_iff.mp hv).2
  exact closure_minimal sub hc ((dense_compl_singleton x) y)

/-- Attaching a two-sphere preserves continuity of composition and inversion. -/
theorem compactOpen [CompactOpenHomeoGroup X] : CompactOpenHomeoGroup W := by
  have : CompactOpenHomeoGroup S := compact_t2_compactOpenHomeoGroup
  refine closed_cover (isClosedEmbedding_inl isClosed_singleton)
    (isClosedEmbedding_inr isClosed_singleton) WedgeAt.range_inl_union_range_inr left_iff ?_
  intro e z
  constructor
  · rintro ⟨a, ha⟩
    simpa only [ha, Homeomorph.symm_apply_apply] using right_subset e.symm a
  rintro ⟨a, rfl⟩
  exact right_subset e a

end TopologyByExample.IndependentProjection.Tag
