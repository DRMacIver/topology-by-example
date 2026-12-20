/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.ProjectionGroups
import Mathlib.Tactic.TypeStar

/-!
# Compact-open groups on invariant covers

To test a compact-open condition one may replace the compact set by its
saturation. Consequently, to test continuity separately on two invariant
subspaces covering the space it suffices for compact saturated sets to have
compact traces on each subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

open IndependentProjection

attribute [local instance] compactOpenHomeoTopology

variable {Z A B : Type*} [TopologicalSpace Z] [TopologicalSpace A] [TopologicalSpace B]
    {i : A → Z} {j : B → Z}

private theorem on_piece (hi : IsEmbedding i)
    (he : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range i ↔ z ∈ range i) :
    ∃ f : (Z ≃ₜ Z) → (A ≃ₜ A), Continuous f ∧ ∀ e a, i (f e a) = e (i a) := by
  choose f hf using fun e ↦ restrictHomeomorph hi e (he e)
  refine ⟨f, continuous_iff_continuousAt.mpr fun e ↦ tendsto_iff.mpr ?_, hf⟩
  intro K hK U hU hm
  obtain ⟨V, hv, rfl⟩ := hi.isInducing.isOpen_iff.mp hU
  have h : MapsTo e (i '' K) V := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← hf]
    exact hm ha
  filter_upwards [tendsto_iff.mp (show Tendsto id (𝓝 e) (𝓝 e) from tendsto_id) _
    (hK.image hi.continuous) V hv h] with g hg
  intro a ha
  rw [mem_preimage, hf]
  exact hg (mem_image_of_mem i ha)

private theorem test_pieces {D : Type*} [TopologicalSpace D]
    (hi : IsEmbedding i) (hj : IsEmbedding j) (hij : range i ∪ range j = univ)
    (ki : ∀ {K}, IsCompact K → IsSaturated K → IsCompact (i ⁻¹' K))
    (kj : ∀ {K}, IsCompact K → IsSaturated K → IsCompact (j ⁻¹' K))
    (k : D → (Z ≃ₜ Z)) {f : D → (A ≃ₜ A)} {g : D → (B ≃ₜ B)}
    (hf : Continuous f) (hg : Continuous g)
    (ef : ∀ d a, i (f d a) = k d (i a)) (eg : ∀ d b, j (g d b) = k d (j b)) :
    Continuous k := by
  refine continuous_iff_continuousAt.mpr fun d ↦ tendsto_iff.mpr fun K hK U hU hm ↦ ?_
  have hs : MapsTo (k d) (saturation K) U :=
    fun _ hx ↦ hx _ ⟨hU.preimage (k d).continuous, hm⟩
  have m₁ : MapsTo (f d) (i ⁻¹' saturation K) (i ⁻¹' U) := fun a ha ↦ by
    rw [mem_preimage, ef]
    exact hs ha
  have m₂ : MapsTo (g d) (j ⁻¹' saturation K) (j ⁻¹' U) := fun b hb ↦ by
    rw [mem_preimage, eg]
    exact hs hb
  have hc := IsCompact.saturation hK
  have hsat := isSaturated_saturation K
  filter_upwards [tendsto_iff.mp (hf.tendsto d) _ (ki hc hsat) _
    (hU.preimage hi.continuous) m₁, tendsto_iff.mp (hg.tendsto d) _
    (kj hc hsat) _ (hU.preimage hj.continuous) m₂] with y fa gb
  intro z hz
  rcases (hij.symm ▸ mem_univ z : z ∈ range i ∪ range j) with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · rw [← ef]
    exact fa (subset_saturation K hz)
  rw [← eg]
  exact gb (subset_saturation K hz)

/-- A cover by two invariant subspaces with topological homeomorphism groups gives a
topological homeomorphism group if compact saturated sets have compact traces on both. -/
theorem compactOpenHomeoGroup_of_saturated_cover [CompactOpenHomeoGroup A]
    [CompactOpenHomeoGroup B] (hi : IsEmbedding i) (hj : IsEmbedding j)
    (hij : range i ∪ range j = univ)
    (ki : ∀ {K}, IsCompact K → IsSaturated K → IsCompact (i ⁻¹' K))
    (kj : ∀ {K}, IsCompact K → IsSaturated K → IsCompact (j ⁻¹' K))
    (ei : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range i ↔ z ∈ range i)
    (ej : ∀ e : Z ≃ₜ Z, ∀ z, e z ∈ range j ↔ z ∈ range j) : CompactOpenHomeoGroup Z := by
  obtain ⟨f, hf, ef⟩ := on_piece hi ei
  obtain ⟨g, hg, eg⟩ := on_piece hj ej
  constructor
  · refine test_pieces hi hj hij ki kj _ (CompactOpenHomeoGroup.continuous_comp.comp
      ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd)))
      (CompactOpenHomeoGroup.continuous_comp.comp
      ((hg.comp continuous_fst).prodMk (hg.comp continuous_snd))) ?_ ?_
    · intro d a
      exact (ef d.2 _).trans (congrArg d.2 (ef d.1 a))
    · intro d b
      exact (eg d.2 _).trans (congrArg d.2 (eg d.1 b))
  · refine test_pieces hi hj hij ki kj _ (CompactOpenHomeoGroup.continuous_symm.comp hf)
      (CompactOpenHomeoGroup.continuous_symm.comp hg) ?_ ?_
    · intro d a
      apply d.injective
      change d (i ((f d).symm a)) = d (d.symm (i a))
      rw [← ef, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    · intro d b
      apply d.injective
      change d (j ((g d).symm b)) = d (d.symm (j b))
      rw [← eg, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]

end TopologyByExample.HomeoGroups
