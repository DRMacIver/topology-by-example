/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Sharp transitivity and clopen sets

On a uniquely homogeneous space no nonidentity homeomorphism fixes a point.
This restricts how a clopen piece can meet its translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [UniquelyHomogeneousSpace X]

private theorem eq_id_at (h : X ≃ₜ X) {x : X} (hx : h x = x) (y : X) : h y = y := by
  have e : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out x x).unique hx rfl
  rw [e]
  rfl

/-- Sharp transitivity and pair interchange force the homeomorphism group to be abelian. -/
theorem uniquelyHomogeneous_bihomogeneous_abelian [BihomogeneousSpace X] :
    AbelianHomeomorphismGroup X := by
  have inv (h : X ≃ₜ X) (x : X) : h (h x) = x := by
    obtain ⟨g, hg, hg'⟩ := BihomogeneousSpace.out x (h x)
    have e : h = g := (UniquelyHomogeneousSpace.out x (h x)).unique rfl hg
    rw [e, hg]
    exact hg'
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  change g (f x) = f (g x)
  have h : g (f (g (f x))) = x := inv (f.trans g) x
  apply f.injective
  apply g.injective
  rw [h, inv f, inv g]

private theorem stays_inside {U : Set X} (hu : IsClopen U) (f : X ≃ₜ X)
    {x : X} (hx : x ∈ U) (hfx : f x ∈ U) {y : X} (hy : y ∈ U) : f y ∈ U := by
  by_contra hfy
  let A := U ∩ (f ⁻¹' Uᶜ)
  have ha : IsClopen A := hu.inter (hu.compl.preimage f.continuous)
  have hd : ∀ z ∈ A, f z ∉ A := fun _ hz h ↦ hz.2 h.1
  have h1 : x ∉ A := fun h ↦ h.2 hfx
  have h2 : f.symm x ∉ A := fun h ↦ h.2 (by simpa using hx)
  have e := eq_id_at _ (clopenSwap_apply_of_not_mem f A ha hd h1 h2) y
  rw [clopenSwap_apply_of_mem f A ha hd ⟨hy, hfy⟩] at e
  exact hfy (e.symm ▸ hy)

private theorem singleton_side {U : Set X} (hu : IsClopen U) {z : X} (hz : z ∉ U) :
    U.Subsingleton := by
  classical
  intro x hx y hy
  obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out x y
  have fwd := fun w hw ↦ stays_inside hu f hx (hf.symm ▸ hy) (y := w) hw
  have bwd := fun w hw ↦ stays_inside hu f.symm hy (f.symm_apply_eq.mpr hf.symm ▸ hx) (y := w) hw
  let h : X ≃ₜ X :=
    { toFun := fun w ↦ if w ∈ U then f w else w
      invFun := fun w ↦ if w ∈ U then f.symm w else w
      left_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, fwd w]
      right_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, bwd w]
      continuous_toFun := Continuous.if (by simp [hu.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hu.frontier_eq]) f.symm.continuous continuous_id }
  have e := eq_id_at h (x := z) (by simp [h, hz]) x
  simpa [h, hx, hf] using e.symm

/-- A disconnected uniquely homogeneous space is discrete. -/
theorem uniquelyHomogeneous_disconnected_discrete (hd : ¬PreconnectedSpace X) :
    DiscreteTopology X := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨U, hu, hne, hn⟩ := hd
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := nonempty_compl.mpr hn
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro a
  by_cases ha : a ∈ U
  · rw [← (singleton_side hu hy).eq_singleton_of_mem ha]
    exact hu.isOpen
  · rw [← (singleton_side hu.compl (z := x) (by simpa)).eq_singleton_of_mem ha]
    exact hu.compl.isOpen

end TopologyByExample.HomeoGroups
