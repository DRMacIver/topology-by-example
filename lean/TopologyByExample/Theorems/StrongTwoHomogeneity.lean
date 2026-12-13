/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Supported homeomorphisms acting on connected open sets

Call a space *locally bumpable* (`LocalBump`) if for every point `x` and open `U ∋ x` there is an
open `V` with `x ∈ V ⊆ U` such that `x` can be moved to every point of `V` by a homeomorphism
fixing every point outside `U`. Strongly locally homogeneous spaces are locally bumpable.

In a locally bumpable space, the homeomorphisms fixing every point outside a preconnected open set
`U` act transitively on `U`: the orbits of this group inside `U` are open, so connectedness leaves
a single one. Consequences:

* a locally bumpable, locally connected space is strongly locally homogeneous;
* a locally bumpable `T₁` space that is preconnected and stays preconnected after removing any
  single point is strongly 2-homogeneous (move the first point into place, then move the second
  point by a homeomorphism supported in the complement of the first).

These are standard short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

open TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space is *locally bumpable* if every point `x` and open `U ∋ x` admit an open `V`,
`x ∈ V ⊆ U`, such that `x` is moved to every point of `V` by a homeomorphism fixing every point
outside `U`. -/
def LocalBump (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
    ∀ y ∈ V, ∃ h : X ≃ₜ X, h x = y ∧ ∀ z, z ∉ U → h z = z

/-- Strongly locally homogeneous spaces are locally bumpable. -/
theorem localBump_of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X] :
    LocalBump X := by
  intro x U hU hxU
  obtain ⟨V, hVo, hxV, hVU, hV⟩ := StronglyLocallyHomogeneousSpace.out x U hU hxU
  refine ⟨V, hVo, hxV, hVU, fun y hy ↦ ?_⟩
  obtain ⟨h, hxy, hfix⟩ := hV x hxV y hy
  exact ⟨h, hxy, fun z hz ↦ hfix z fun hzV ↦ hz (hVU hzV)⟩

/-- In a locally bumpable space, the homeomorphisms fixing every point outside a preconnected open
set `U` act transitively on `U`. -/
theorem exists_supported_of_isPreconnected (hX : LocalBump X) {U : Set X} (hU : IsOpen U)
    (hc : IsPreconnected U) {a b : X} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ z, z ∉ U → h z = z := by
  let R : X → Prop := fun c ↦ ∃ h : X ≃ₜ X, h a = c ∧ ∀ z, z ∉ U → h z = z
  -- moving inside a small neighbourhood
  have hstep : ∀ c ∈ U, ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ ∀ d ∈ V, (R c ↔ R d) := by
    intro c hcU
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hX c U hU hcU
    refine ⟨V, hVo, hcV, hVU, fun d hd ↦ ?_⟩
    obtain ⟨k, hkcd, hkfix⟩ := hV d hd
    constructor
    · rintro ⟨h, hac, hfix⟩
      refine ⟨h.trans k, by simp [hac, hkcd], fun z hz ↦ ?_⟩
      simp [hfix z hz, hkfix z hz]
    · rintro ⟨h, had, hfix⟩
      refine ⟨h.trans k.symm, ?_, fun z hz ↦ ?_⟩
      · simp only [Homeomorph.trans_apply, had]
        rw [← hkcd, Homeomorph.symm_apply_apply]
      · simp only [Homeomorph.trans_apply, hfix z hz]
        rw [Homeomorph.symm_apply_eq, hkfix z hz]
  let S : Set X := {c | c ∈ U ∧ R c}
  let T : Set X := {c | c ∈ U ∧ ¬R c}
  have hSo : IsOpen S := by
    refine isOpen_iff_forall_mem_open.2 fun c ⟨hcU, hRc⟩ ↦ ?_
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hstep c hcU
    exact ⟨V, fun d hd ↦ ⟨hVU hd, (hV d hd).1 hRc⟩, hVo, hcV⟩
  have hTo : IsOpen T := by
    refine isOpen_iff_forall_mem_open.2 fun c ⟨hcU, hRc⟩ ↦ ?_
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hstep c hcU
    exact ⟨V, fun d hd ↦ ⟨hVU hd, fun hRd ↦ hRc ((hV d hd).2 hRd)⟩, hVo, hcV⟩
  by_contra hne
  have hRb : ¬R b := hne
  have hRa : R a := ⟨Homeomorph.refl X, rfl, fun _ _ ↦ rfl⟩
  obtain ⟨c, -, ⟨-, hRc⟩, ⟨-, hnRc⟩⟩ := hc S T hSo hTo
    (fun c hc ↦ by by_cases h : R c; exacts [Or.inl ⟨hc, h⟩, Or.inr ⟨hc, h⟩])
    ⟨a, ha, ha, hRa⟩ ⟨b, hb, hb, hRb⟩
  exact hnRc hRc

/-- A locally bumpable preconnected space is homogeneous. -/
theorem homogeneous_of_localBump [PreconnectedSpace X] (hX : LocalBump X) :
    HomogeneousSpace X :=
  ⟨fun a b ↦
    let ⟨h, hab, _⟩ := exists_supported_of_isPreconnected hX isOpen_univ isPreconnected_univ
      (mem_univ a) (mem_univ b)
    ⟨h, hab⟩⟩

/-- A locally bumpable, locally connected space is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneous_of_localBump [LocallyConnectedSpace X] (hX : LocalBump X) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVW⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.1 (hW.mem_nhds hxW)
  exact ⟨V, hVo, hxV, hVW, fun a ha b hb ↦
    exists_supported_of_isPreconnected hX hVo hVc.isPreconnected ha hb⟩

/-- A locally bumpable preconnected `T₁` space in which the complement of every point is
preconnected is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_localBump [T1Space X] [PreconnectedSpace X] (hX : LocalBump X)
    (hc : ∀ p : X, IsPreconnected ({p}ᶜ : Set X)) : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨h₁, hh₁, -⟩ := exists_supported_of_isPreconnected hX isOpen_univ isPreconnected_univ
    (mem_univ x₁) (mem_univ y₁)
  have hne : h₁ x₂ ≠ y₁ := fun h ↦ hx (h₁.injective (hh₁.trans h.symm))
  obtain ⟨h₂, hh₂, hfix⟩ := exists_supported_of_isPreconnected hX isOpen_compl_singleton (hc y₁)
    (mem_compl_singleton_iff.2 hne) (mem_compl_singleton_iff.2 hy.symm)
  refine ⟨h₁.trans h₂, ?_, by simpa using hh₂⟩
  simp only [Homeomorph.trans_apply, hh₁]
  exact hfix y₁ (by simp)

/-- In a homogeneous space, if the complement of one point is preconnected, so is the complement
of every point. -/
theorem isPreconnected_compl_singleton_of_homogeneous [HomogeneousSpace X] {p₀ : X}
    (h₀ : IsPreconnected ({p₀}ᶜ : Set X)) (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  obtain ⟨g, hg⟩ := HomogeneousSpace.out p₀ p
  have himg : g '' ({p₀}ᶜ : Set X) = {p}ᶜ := by
    rw [Set.image_compl_eq g.bijective, Set.image_singleton, hg]
  exact himg ▸ h₀.image g g.continuous.continuousOn

/-- A strongly locally homogeneous, preconnected `T₁` space in which the complement of one point
is preconnected is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X]
    [T1Space X] [PreconnectedSpace X] {p₀ : X} (h₀ : IsPreconnected ({p₀}ᶜ : Set X)) :
    StronglyTwoHomogeneousSpace X := by
  have hX : LocalBump X := localBump_of_stronglyLocallyHomogeneous
  have : HomogeneousSpace X := homogeneous_of_localBump hX
  exact stronglyTwoHomogeneous_of_localBump hX (isPreconnected_compl_singleton_of_homogeneous h₀)

end TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous
