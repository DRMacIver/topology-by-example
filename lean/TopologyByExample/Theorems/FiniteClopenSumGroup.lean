/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupOrbits
public import TopologyByExample.Theorems.ProjectionGroupSizes
import all TopologyByExample.Theorems.ProjectionGroups

/-!
# Compact-open groups of sums with one summand having finitely many clopens

For each nonempty clopen of the first summand, require one chosen point
to stay in that clopen. Both the escaping and incoming parts of the first
summand are clopen and must then be empty. Thus near the identity a
homeomorphism preserves both summands and the group operations reduce
to those on the factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection

attribute [local instance] compactOpenHomeoTopology

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y] {l : Filter I}

private theorem mapsTo_left_of_clopen_tests (e : (X ⊕ Y) ≃ₜ (X ⊕ Y))
    (h : ∀ U : Clopens X, (U : Set X).Nonempty →
      ∃ x ∈ U, ∃ y ∈ U, e (Sum.inl x) = Sum.inl y) :
    MapsTo e (range Sum.inl) (range Sum.inl) := by
  rintro _ ⟨x, rfl⟩
  by_contra hx
  let U : Clopens X :=
    ⟨(e ∘ Sum.inl) ⁻¹' (range Sum.inl)ᶜ,
      isClopen_range_inl.compl.preimage (e.continuous.comp continuous_inl)⟩
  obtain ⟨a, ha, b, _, he⟩ := h U ⟨x, hx⟩
  exact ha ⟨b, he.symm⟩

/-- If the first summand has finitely many clopens then homeomorphisms
close enough to the identity preserve the summands. -/
theorem eventually_preserves_of_finiteClopens [Finite (Clopens X)]
    {f : I → ((X ⊕ Y) ≃ₜ (X ⊕ Y))} (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∀ᶠ i in l, ∀ z, f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by
  have he : ∀ᶠ i in l, ∀ U : Clopens X, (U : Set X).Nonempty →
      ∃ x ∈ U, ∃ y ∈ U, f i (Sum.inl x) = Sum.inl y := by
    refine eventually_all.mpr fun U ↦ ?_
    by_cases hu : (U : Set X).Nonempty
    · obtain ⟨x, hx⟩ := hu
      filter_upwards [tendsto_iff.mp hf {Sum.inl x} isCompact_singleton _
        (isOpenMap_inl _ U.isOpen) (mapsTo_singleton.mpr
          (mem_image_of_mem Sum.inl hx))] with i hi _
      obtain ⟨y, hy, hy'⟩ := hi (mem_singleton _)
      exact ⟨x, hx, y, hy, hy'.symm⟩
    exact Eventually.of_forall fun _ h ↦ (hu h).elim
  filter_upwards [he] with i hi z
  refine ⟨fun hz ↦ ?_, fun hz ↦ mapsTo_left_of_clopen_tests (f i) hi hz⟩
  have hm : MapsTo (f i).symm (range Sum.inl) (range Sum.inl) := by
    apply mapsTo_left_of_clopen_tests
    intro U hu
    obtain ⟨x, hx, y, hy, heq⟩ := hi U hu
    exact ⟨y, hy, x, hx, (f i).symm_apply_eq.mpr heq.symm⟩
  simpa using hm hz

private theorem factors_of_finiteClopens [Finite (Clopens X)]
    {f : I → ((X ⊕ Y) ≃ₜ (X ⊕ Y))} (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∃ (p : I → (X ≃ₜ X)) (q : I → (Y ≃ₜ Y)),
      Tendsto p l (𝓝 (Homeomorph.refl X)) ∧ Tendsto q l (𝓝 (Homeomorph.refl Y)) ∧
      ∀ᶠ i in l, (p i).sumCongr (q i) = f i := by
  have hs (i : I) : ∃ (p : X ≃ₜ X) (q : Y ≃ₜ Y),
      (∀ z, f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl) → p.sumCongr q = f i := by
    by_cases hi : ∀ z, f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl
    · obtain ⟨p, q, h⟩ := exists_sumCongr_of_preserves (f i) hi
      exact ⟨p, q, fun _ ↦ h.symm⟩
    exact ⟨Homeomorph.refl X, Homeomorph.refl Y, fun h ↦ (hi h).elim⟩
  choose p q h using hs
  have he := (eventually_preserves_of_finiteClopens hf).mono h
  refine ⟨p, q, tendsto_iff.mpr ?_, tendsto_iff.mpr ?_, he⟩
  · intro K hK U hU hKU
    filter_upwards [he, tendsto_iff.mp hf _ (hK.image continuous_inl) _
      (isOpenMap_inl _ hU) (image_mono (show K ⊆ U from hKU))] with i hi hm x hx
    rw [← hi] at hm
    exact Sum.inl_injective.mem_set_image.mp (hm (mem_image_of_mem Sum.inl hx))
  intro K hK U hU hKU
  filter_upwards [he, tendsto_iff.mp hf _ (hK.image continuous_inr) _
    (isOpenMap_inr _ hU) (image_mono (show K ⊆ U from hKU))] with i hi hm x hx
  rw [← hi] at hm
  exact Sum.inr_injective.mem_set_image.mp (hm (mem_image_of_mem Sum.inr hx))

/-- If the first summand has finitely many clopens, the compact-open
group property on the sum is equivalent to the property on both factors. -/
theorem compactOpenHomeoGroup_sum_iff_of_finiteClopens_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [Finite (Clopens X)] :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  constructor
  · intro _
    exact ⟨sum_compactOpenHomeoGroup_reflects_left (Y := Y),
      sum_compactOpenHomeoGroup_reflects_right (X := X)⟩
  rintro ⟨_, _⟩
  apply compactOpenHomeoGroup_of_tendsto_id
  · intro I l f g hf hg
    obtain ⟨p, q, hp, hq, ep⟩ := factors_of_finiteClopens hf
    obtain ⟨r, s, hr, hs, er⟩ := factors_of_finiteClopens hg
    apply (sum_tendsto (tendsto_comp_id hp hr) (tendsto_comp_id hq hs)).congr'
    filter_upwards [ep, er] with i ei ej
    rw [← ei, ← ej, Homeomorph.sumCongr_trans]
  intro I l f hf
  obtain ⟨p, q, hp, hq, ep⟩ := factors_of_finiteClopens hf
  apply (sum_tendsto (tendsto_symm_id hp) (tendsto_symm_id hq)).congr'
  filter_upwards [ep] with i ei
  rw [← ei]
  rfl

/-- It suffices that either summand have finitely many clopen sets. -/
theorem compactOpenHomeoGroup_sum_iff_of_finiteClopens
    (h : Finite (Clopens X) ∨ Finite (Clopens Y)) :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  rcases h with _ | _
  · exact compactOpenHomeoGroup_sum_iff_of_finiteClopens_left X Y
  rw [Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.sumComm X Y),
    compactOpenHomeoGroup_sum_iff_of_finiteClopens_left, and_comm]

end TopologyByExample.IndependentProjection
