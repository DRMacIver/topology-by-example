/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
public import TopologyByExample.Theorems.PlaneTopology.QuasiconformalBounds
import TopologyByExample.Theorems.NonseparatingFrontiers

/-!
# Conjugacy on Julia sets by homeomorphisms of the plane

An ambient homeomorphism matching two Julia sets also matches
the filled Julia sets. We keep the intertwining law on the Julia
sets separate from this assertion about the bounded orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- A plane homeomorphism mapping the first Julia set onto the
second and intertwining their dynamics. -/
structure IsAmbientJuliaConjugacy (c d : ℂ) (e : ℂ ≃ₜ ℂ) : Prop where
  /-- The image of the Julia set. -/
  image : e '' juliaSet c = juliaSet d
  /-- The conjugacy equation, required only on the Julia set. -/
  intertwines : ∀ z ∈ juliaSet c, e (quadraticMap c z) = quadraticMap d (e z)

variable {c d a : ℂ} {e g : ℂ ≃ₜ ℂ}

/-- The homeomorphism carries all bounded orbits to points with
bounded orbits. -/
theorem IsAmbientJuliaConjugacy.image_filled (h : IsAmbientJuliaConjugacy c d e) :
    e '' filledJuliaSet c = filledJuliaSet d :=
  image_eq_of_image_frontier_eq_of_preconnected_compl (isCompact_filledJuliaSet c)
    (isCompact_filledJuliaSet d) (isConnected_compl_filledJuliaSet c).isPreconnected
    (isConnected_compl_filledJuliaSet d).isPreconnected h.image

/-- Reverse an ambient conjugacy. -/
theorem IsAmbientJuliaConjugacy.symm (h : IsAmbientJuliaConjugacy c d e) :
    IsAmbientJuliaConjugacy d c e.symm := by
  refine ⟨by rw [← h.image]; exact e.symm_image_image _, ?_⟩
  intro w hw
  rw [← h.image] at hw
  obtain ⟨z, hz, rfl⟩ := hw
  rw [← h.intertwines _ hz, e.symm_apply_apply, e.symm_apply_apply]

/-- Compose two ambient conjugacies. -/
theorem IsAmbientJuliaConjugacy.trans (h : IsAmbientJuliaConjugacy c d e)
    (h' : IsAmbientJuliaConjugacy d a g) : IsAmbientJuliaConjugacy c a (e.trans g) := by
  refine ⟨?_, ?_⟩
  · rw [← h'.image, ← h.image, image_image]
    rfl
  · intro z hz
    have hm : e z ∈ juliaSet d := h.image ▸ mem_image_of_mem e hz
    exact (congrArg g (h.intertwines z hz)).trans (h'.intertwines _ hm)

/-- An ambient quasiconformal conjugacy on the Julia sets. -/
def QuasiconformallyConjugateJulia (c d : ℂ) : Prop :=
  ∃ (K : ℝ) (e : ℂ ≃ₜ ℂ), IsRingQuasiconformal K e ∧ IsAmbientJuliaConjugacy c d e

namespace QuasiconformallyConjugateJulia

/-- Every Julia set admits the identity conjugacy. -/
@[refl]
theorem refl (c : ℂ) : QuasiconformallyConjugateJulia c c :=
  ⟨1, Homeomorph.refl ℂ, IsRingQuasiconformal.refl,
    ⟨by simp, fun _ _ ↦ rfl⟩⟩

/-- Inversion preserves quasiconformal conjugacy. -/
@[symm]
theorem symm (h : QuasiconformallyConjugateJulia c d) : QuasiconformallyConjugateJulia d c := by
  obtain ⟨K, e, he, h⟩ := h
  exact ⟨K, e.symm, he.symm, h.symm⟩

/-- Composition preserves quasiconformal conjugacy. -/
theorem trans (h : QuasiconformallyConjugateJulia c d) (h' : QuasiconformallyConjugateJulia d a) :
    QuasiconformallyConjugateJulia c a := by
  obtain ⟨K, e, he, h⟩ := h
  obtain ⟨L, g, hg, h'⟩ := h'
  exact ⟨K * L, e.trans g, he.trans hg, h.trans h'⟩

end QuasiconformallyConjugateJulia

end TopologyByExample
