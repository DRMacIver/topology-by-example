/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Collapsing the complement of an open embedding

An open embedding X → Y gives a surjection from the one-point
compactification of Y onto that of X. Only the fibre of infinity
can have more than one point. A closed embedding with complementary
range identifies this fibre as a one-point compactification too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology OnePoint Filter

namespace TopologyByExample.OpenCollapse

variable {X Y Z : Type*} {e : X → Y}

/-- Invert the embedding on its image and send every other point to
infinity. -/
def collapse (e : X → Y) (z : OnePoint Y) : OnePoint X := by
  classical
  exact if h : ∃ x, z = (↑(e x) : OnePoint Y) then ↑h.choose else ∞

/-- The old infinity is sent to infinity. -/
theorem infty (e : X → Y) : collapse e ∞ = ∞ := by
  classical
  have h : ¬∃ x, (∞ : OnePoint Y) = ↑(e x) := by simp
  simp only [collapse, dite_eq_right h]

/-- On ordinary points of the range this is the inverse of e. -/
theorem embedded (he : Injective e) (x : X) : collapse e ↑(e x) = ↑x := by
  classical
  have h : ∃ t, (↑(e x) : OnePoint Y) = ↑(e t) := ⟨x, rfl⟩
  simp only [collapse, dite_eq_left h]
  exact congrArg OnePoint.some (he (coe_injective h.choose_spec)).symm

/-- Every ordinary target has exactly one preimage. -/
theorem eq_coe_iff (he : Injective e) {z : OnePoint Y} {x : X} :
    collapse e z = ↑x ↔ z = ↑(e x) := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ embedded he x⟩
  by_cases hx : ∃ t, z = (↑(e t) : OnePoint Y)
  · obtain ⟨t, rfl⟩ := hx
    rw [embedded he] at h
    rw [coe_injective h]
  simp only [collapse, dite_eq_right hx] at h
  exact (coe_ne_infty x h.symm).elim

/-- Every point is reached. -/
theorem surjective (he : Injective e) : Surjective (collapse e) := by
  intro y
  cases y using OnePoint.rec with
  | infty => exact ⟨∞, infty e⟩
  | coe y => exact ⟨_, embedded he y⟩

/-- The exceptional fibre consists of infinity and the omitted points. -/
theorem infty_fibre (e : X → Y) :
    collapse e ⁻¹' {∞} = insert ∞ (OnePoint.some '' (range e)ᶜ) := by
  ext z
  cases z using OnePoint.rec with
  | infty => simp [infty]
  | coe y =>
    constructor
    · intro h
      refine .inr ⟨y, fun hy ↦ ?_, rfl⟩
      obtain ⟨x, rfl⟩ := hy
      have hx : ∃ t, (↑(e x) : OnePoint Y) = ↑(e t) := ⟨x, rfl⟩
      simp only [mem_preimage, mem_singleton_iff, collapse, dite_eq_left hx] at h
      exact coe_ne_infty _ h
    rintro (h | ⟨w, hw, h⟩)
    · exact (coe_ne_infty _ h).elim
    obtain rfl := coe_injective h
    have hx : ¬∃ t, (↑w : OnePoint Y) = ↑(e t) := by
      rintro ⟨t, ht⟩
      exact hw ⟨t, (coe_injective ht).symm⟩
    simp only [mem_preimage, mem_singleton_iff, collapse, dite_eq_right hx]

private theorem preimage (he : Injective e) {U : Set (OnePoint X)} (hu : ∞ ∉ U) :
    collapse e ⁻¹' U = (OnePoint.some ∘ e) '' (OnePoint.some ⁻¹' U) := by
  ext z
  constructor
  · intro hz
    change collapse e z ∈ U at hz
    generalize hh : collapse e z = w at hz
    cases w using OnePoint.rec with
    | infty => exact (hu hz).elim
    | coe x => exact ⟨x, hz, ((eq_coe_iff he).mp hh).symm⟩
  rintro ⟨x, hx, rfl⟩
  simpa only [mem_preimage, comp_apply, embedded he] using hx

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Openness of the embedding handles target opens missing infinity.
For the others the complementary compact set has compact image. -/
theorem continuous [T2Space Y] [LocallyCompactSpace Y] (he : IsOpenEmbedding e) :
    Continuous (collapse e) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases h : ∞ ∈ U
  · apply isClosed_compl_iff.mp
    rw [← preimage_compl, preimage he.injective (not_not.mpr h)]
    exact (((OnePoint.isOpen_def.mp hu).1 h).image
      (continuous_coe.comp he.continuous)).isClosed
  rw [preimage he.injective h]
  exact (isOpenEmbedding_coe.comp he).isOpenMap _ (OnePoint.isOpen_def.mp hu).2

omit [TopologicalSpace X] in
/-- An arbitrary closed embedding onto the omitted part presents the
exceptional fibre as a compactification. -/
theorem exceptional [T2Space Y] [LocallyCompactSpace Y] [T2Space Z]
    {d : Z → Y} (hd : IsClosedEmbedding d) (hr : range d = (range e)ᶜ) :
    Nonempty (OnePoint Z ≃ₜ ↥(collapse e ⁻¹' {∞})) := by
  have hc : Continuous (OnePoint.map d) := by
    apply OnePoint.continuous_map hd.continuous
    rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
    exact hd.tendsto_cocompact
  have hi : Injective (OnePoint.map d) := Option.map_injective hd.injective
  have he : range (OnePoint.map d) = collapse e ⁻¹' {∞} := by
    rw [infty_fibre, ← hr]
    ext z
    constructor
    · rintro ⟨w, rfl⟩
      cases w using OnePoint.rec with
      | infty => exact .inl rfl
      | coe w => exact .inr ⟨_, mem_range_self w, rfl⟩
    rintro (rfl | ⟨_, ⟨w, rfl⟩, rfl⟩)
    · exact ⟨∞, rfl⟩
    exact ⟨↑w, rfl⟩
  exact ⟨(hc.isClosedEmbedding hi).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr he)⟩

end TopologyByExample.OpenCollapse
