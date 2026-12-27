/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripCuts
import TopologyByExample.Theorems.CylinderComparison

/-!
# A common dynamical model for real Julia strips

Matching points by normalised height and sign sequence gives a
conjugacy between any two strips. The identifications at the
bottom are the same for every positive length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.RealJuliaStrip

variable {L R : ℝ}

/-- The continuous skew product on a real strip. -/
noncomputable def step (L : ℝ) : C(realJuliaStrip L, realJuliaStrip L) := by
  have h (p : realJuliaStrip L) : (p.val.1, p.val.2 ^ 2 + p.val.1) ∈ realJuliaStrip L := by
    refine ⟨p.property.1, ?_⟩
    simp only [Complex.ofReal_add, Complex.ofReal_pow]
    exact quadraticMap_mem_filledJuliaSet_iff.mpr p.property.2
  exact ⟨fun p ↦ ⟨_, h p⟩, (continuous_subtypeVal.fst.prodMk
    ((continuous_subtypeVal.snd.pow 2).add continuous_subtypeVal.fst)).subtype_mk _⟩

/-- In sign coordinates the skew product just deletes a sign. -/
theorem step_coordinates (hL : 0 < L) (t : I) (s : ℕ → Bool) :
    step L (coordinates hL (t, s)) = coordinates hL (t, fun i ↦ s (i + 1)) := by
  apply Subtype.ext
  refine Prod.ext rfl (Complex.ofReal_injective ?_)
  change (((coordinates hL (t, s)).val.2 ^ 2 + (parameter hL t).val : ℝ) : ℂ) = _
  rw [Complex.ofReal_add, Complex.ofReal_pow, ofReal_coordinates, ofReal_coordinates]
  exact quadraticMap_realJuliaPoint _ _

private theorem coordinates_zero_eq (hL : 0 < L) (s u : ℕ → Bool) :
    coordinates hL (0, s) = coordinates hL (0, u) ↔
      realJuliaPoint ⟨-2, le_rfl⟩ s = realJuliaPoint ⟨-2, le_rfl⟩ u := by
  have he : parameter hL 0 = ⟨-2, le_rfl⟩ := Subtype.ext (by simp [parameter])
  rw [← he]
  constructor
  · intro h
    rw [← ofReal_coordinates, ← ofReal_coordinates, h]
  · intro h
    exact Subtype.ext (Prod.ext rfl (congrArg Complex.re h))

/-- All positive lengths give conjugate systems, preserving
normalised height and every sign code. -/
theorem exists_conjugacy (hL : 0 < L) (hR : 0 < R) :
    ∃ e : realJuliaStrip L ≃ₜ realJuliaStrip R,
      Semiconj e (step L) (step R) ∧ ∀ p, e (coordinates hL p) = coordinates hR p := by
  obtain ⟨e, he⟩ := (isMappingCylinder hL).exists_homeomorph (isMappingCylinder hR)
    (fun s u ↦ (coordinates_zero_eq hL s u).trans (coordinates_zero_eq hR s u).symm)
  refine ⟨e, ?_, he⟩
  intro p
  obtain ⟨⟨t, s⟩, rfl⟩ := surjective_coordinates hL p
  rw [step_coordinates, he, he, step_coordinates]

end TopologyByExample.RealJuliaStrip
