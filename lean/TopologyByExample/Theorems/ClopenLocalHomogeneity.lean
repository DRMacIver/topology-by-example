/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Open orbits in zero-dimensional spaces

Two points of an orbit inside a clopen set can be interchanged by a homeomorphism
supported in that set. If no clopen set distinguishes the points, a transposition
preserves all open sets. Otherwise swap disjoint clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem swap_of_no_clopen [ZeroDimensionalSpace X] (a b : X)
    (h : ¬ ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A) :
    ∃ e : X ≃ₜ X, e a = b ∧ ∀ z, z ≠ a → z ≠ b → e z = z := by
  classical
  have hc : Continuous (Equiv.swap a b) := by
    apply continuous_def.mpr
    intro U hU
    have hab : a ∈ U ↔ b ∈ U := by
      constructor
      · intro ha
        obtain ⟨A, hA, haA, hsub⟩ := exists_isClopen_mem_of_isOpen hU ha
        exact hsub (by_contra fun hb ↦ h ⟨A, hA, haA, hb⟩)
      · intro hb
        obtain ⟨A, hA, hbA, hsub⟩ := exists_isClopen_mem_of_isOpen hU hb
        exact hsub (by_contra fun ha ↦ h ⟨Aᶜ, hA.compl, ha, fun hn ↦ hn hbA⟩)
    suffices Equiv.swap a b ⁻¹' U = U by rwa [this]
    ext z
    rw [mem_preimage]
    by_cases ha : z = a
    · rw [ha, Equiv.swap_apply_left, hab]
    by_cases hb : z = b
    · rw [hb, Equiv.swap_apply_right, hab]
    rw [Equiv.swap_apply_of_ne_of_ne ha hb]
  exact ⟨⟨Equiv.swap a b, hc, hc⟩, Equiv.swap_apply_left _ _,
    fun _ ↦ Equiv.swap_apply_of_ne_of_ne⟩

/-- In a zero-dimensional space, open orbits imply strong local homogeneity. -/
theorem openOrbits_zeroDimensional_slh [ZeroDimensionalSpace X] [OpenOrbitsSpace X] :
    StronglyLocallyHomogeneousSpace X := by
  constructor
  intro x W hW hx
  obtain ⟨U, hU, hxU, sub⟩ := exists_isClopen_mem_of_isOpen
    (hW.inter (OpenOrbitsSpace.out x)) ⟨hx, Homeomorph.refl X, rfl⟩
  refine ⟨U, hU.isOpen, hxU, fun _ hz ↦ (sub hz).1, ?_⟩
  intro a ha b hb
  by_cases h : ∃ A : Set X, IsClopen A ∧ a ∈ A ∧ b ∉ A
  · obtain ⟨A, hA, haA, hbA⟩ := h
    obtain ⟨f, hf⟩ := (sub ha).2
    obtain ⟨g, hg⟩ := (sub hb).2
    let e := f.symm.trans g
    have he : e a = b := by simp [e, ← hf, hg]
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have haB : a ∈ B := ⟨⟨ha, haA⟩, show e a ∈ U ∩ Aᶜ by rw [he]; exact ⟨hb, hbA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, (clopenSwap_apply_of_mem _ _ _ _ haB).trans he, ?_⟩
    intro z hz
    apply clopenSwap_apply_of_not_mem
    · exact fun h ↦ hz h.1.1
    · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
  · obtain ⟨e, he, fix⟩ := swap_of_no_clopen a b h
    exact ⟨e, he, fun z hz ↦ fix z (fun h ↦ hz (h.symm ▸ ha)) (fun h ↦ hz (h.symm ▸ hb))⟩

/-- A disconnected weakly locally compact strongly 2-homogeneous space is strongly
locally homogeneous. -/
theorem stronglyTwoHomogeneous_weaklyLocallyCompact_not_connected_slh
    [StronglyTwoHomogeneousSpace X] [WeaklyLocallyCompactSpace X]
    (hd : ¬PreconnectedSpace X) : StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  exact openOrbits_zeroDimensional_slh

/-- A totally separated strongly locally homogeneous space has a clopen basis. -/
theorem slh_totallySeparated_zeroDimensional [StronglyLocallyHomogeneousSpace X]
    [TotallySeparatedSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.2) ?_
  intro x W hx hW
  obtain ⟨U, hU, hxU, sub, move⟩ := StronglyLocallyHomogeneousSpace.out x W hW hx
  by_cases h : ∃ y ∈ U, x ≠ y
  · obtain ⟨y, hy, hxy⟩ := h
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hxy
    obtain ⟨e, he, fix⟩ := move x hxU y hy
    refine ⟨A ∩ e ⁻¹' Aᶜ, hA.inter (hA.compl.preimage e.continuous),
      ⟨hxA, show e x ∈ Aᶜ by rwa [he]⟩, fun z hz ↦ sub ?_⟩
    by_contra hn
    exact hz.2 (show e z ∈ A by rw [fix z hn]; exact hz.1)
  · have he : U = {x} := Set.ext fun y ↦
      ⟨fun hy ↦ (by_contra fun hne ↦ h ⟨y, hy, Ne.symm hne⟩ : y = x),
       fun hy ↦ (show y = x from hy).symm ▸ hxU⟩
    exact ⟨U, ⟨he.symm ▸ isClosed_singleton, hU⟩, hxU, sub⟩

end TopologyByExample.HomeoGroups
