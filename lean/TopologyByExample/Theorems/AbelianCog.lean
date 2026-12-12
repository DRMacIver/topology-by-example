/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Specialisation in abelian groups of homeomorphisms

With open orbits and commuting homeomorphisms, a specialisation within
an orbit lifts to a specialisation in the compact-open topology. Continuity
of inversion then forces the original specialisation to be symmetric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem pointwise_specializes {f g : X ≃ₜ X} :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    f ⤳ g ↔ ∀ x, f x ⤳ g x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  change f ⤳ g ↔ ∀ x, f x ⤳ g x
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
  rfl

private theorem restrict_to_orbit [OpenOrbitsSpace X] (x : X) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, f x = g x ∧ ∀ y, f y = y ∨ ∃ h : X ≃ₜ X, h x = y ∧ f y = g y := by
  classical
  let S := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen S := OpenOrbitsSpace.out x
  have inv (e : X ≃ₜ X) {y} (hy : y ∈ S) : e y ∈ S := by
    obtain ⟨h, rfl⟩ := hy
    exact ⟨h.trans e, rfl⟩
  have hc : IsOpen Sᶜ := by
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
    rintro _ ⟨h, rfl⟩ hz
    exact hy (by simpa using inv h.symm hz)
  let p (e : X ≃ₜ X) (y : X) := if y ∈ S then e y else y
  have cont (e : X ≃ₜ X) : Continuous (p e) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ S
    · apply (e.continuous.continuousAt (x := y)).congr
      filter_upwards [ho.mem_nhds hy] with z hz using (ite_eq_left hz).symm
    apply continuousAt_id.congr
    filter_upwards [hc.mem_nhds hy] with z hz using (ite_eq_right hz).symm
  have left (e : X ≃ₜ X) : Function.LeftInverse (p e.symm) (p e) := by
    intro y
    by_cases hy : y ∈ S
    · simp [p, hy, inv e hy]
    simp [p, hy]
  refine ⟨⟨⟨p g, p g.symm, left g, left g.symm⟩, cont _, cont _⟩,
    ite_eq_left (show x ∈ S from ⟨Homeomorph.refl X, rfl⟩), fun y ↦ ?_⟩
  by_cases hy : y ∈ S
  · obtain ⟨h, hh⟩ := hy
    exact .inr ⟨h, hh, ite_eq_left ⟨h, hh⟩⟩
  exact .inl (ite_eq_right hy)

/-- Open orbits, abelianness and continuous compact-open group operations
force symmetric specialisation. -/
theorem r0Space_of_openOrbits_abelian_compactOpenHomeoGroup [OpenOrbitsSpace X]
    [AbelianHomeomorphismGroup X] [CompactOpenHomeoGroup X] : R0Space X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨g, hg⟩ := h.mem_open (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨f, hf, hs⟩ := restrict_to_orbit y g
  have hspec : f ⤳ Homeomorph.refl X := by
    apply pointwise_specializes.mpr
    intro z
    rcases hs z with hz | ⟨k, rfl, hk⟩
    · rw [hz]
      exact specializes_rfl
    have he : g (k y) = k (g y) :=
      congrArg (fun e : X ≃ₜ X ↦ e y) (AbelianHomeomorphismGroup.out k g)
    rw [hk, he, hg]
    exact h.map k.continuous
  have back : f.symm x ⤳ x :=
    pointwise_specializes.mp (hspec.map CompactOpenHomeoGroup.continuous_symm) x
  have he : f.symm x = y := f.symm_apply_eq.mpr (hf.trans hg).symm
  rwa [he] at back

end TopologyByExample
