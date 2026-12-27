/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
public import TopologyByExample.Theorems.BackwardSaturation
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Exceptional points of a quadratic polynomial

Each point other than zero for the power map has at least
two distinct points somewhere in its backward orbit. The two
preimages under a quadratic are negatives of one another.
If both are equal to the prescribed point then it has to be
zero, and so does the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {c y : ℂ}

/-- The power map at zero is the only exceptional case for
quadratic backward orbits. -/
theorem nontrivial_backwardSaturation_singleton_iff :
    (backwardSaturation (quadraticMap c) {y}).Nontrivial ↔ c ≠ 0 ∨ y ≠ 0 := by
  constructor
  · intro h
    by_contra! he
    obtain ⟨rfl, rfl⟩ := he
    have hsub : backwardSaturation (quadraticMap 0) {0} ⊆ ({0} : Set ℂ) := by
      intro z hz
      obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
      clear hz
      induction n generalizing z with
      | zero => exact hn
      | succ n ih =>
        have hs : z ∈ quadraticMap 0 ⁻¹' ({0} : Set ℂ) := ih (z := quadraticMap 0 z) hn
        rwa [preimage_quadraticMap_self] at hs
    exact (h.mono hsub).not_subsingleton subsingleton_singleton
  · intro h
    obtain ⟨x, hx⟩ := IsAlgClosed.exists_pow_nat_eq (y - c) (n := 2) two_pos
    have h₁ : x ∈ backwardSaturation (quadraticMap c) {y} :=
      mem_backwardSaturation.mpr ⟨1, show x ^ 2 + c = y by rw [hx, sub_add_cancel]⟩
    have h₂ : -x ∈ backwardSaturation (quadraticMap c) {y} :=
      mem_backwardSaturation.mpr ⟨1, show (-x) ^ 2 + c = y by rw [neg_sq, hx, sub_add_cancel]⟩
    have h₃ := subset_backwardSaturation (quadraticMap c) {y} (mem_singleton y)
    by_contra hn
    have hs := not_nontrivial_iff.mp hn
    have hy : y = 0 := by linear_combination (hs h₃ h₁) / 2 + (hs h₃ h₂) / 2
    have h₀ : x = 0 := (hs h₁ h₃).trans hy
    have hc : c = 0 := by simpa [h₀, hy] using hx.symm
    exact h.elim (· hc) (· hy)

/-- The backward orbit of a Julia point stays on the Julia set. -/
theorem backwardSaturation_singleton_subset_juliaSet (hy : y ∈ juliaSet c) :
    backwardSaturation (quadraticMap c) {y} ⊆ juliaSet c := by
  intro z hz
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
  have h : (quadraticMap c)^[n] z ∈ juliaSet c :=
    (show (quadraticMap c)^[n] z = y from hn).symm ▸ hy
  clear hn
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [iterate_succ_apply'] at h
    exact ih (quadraticMap_mem_juliaSet_iff.mp h)

end TopologyByExample
