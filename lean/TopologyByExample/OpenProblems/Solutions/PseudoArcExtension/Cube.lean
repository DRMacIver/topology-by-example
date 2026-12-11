/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# A coincidence theorem for the Hilbert cube

Adding the difference between two maps to the identity and projecting each
coordinate to the unit interval produces a continuous self-map. If one map
preserves each coordinate face, a fixed point of this self-map gives a
coincidence of the two maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

/-- A continuous Hilbert cube map preserving each coordinate face has a coincidence point with
every continuous Hilbert cube self-map. -/
theorem cube_coincidence (u v : (ℕ → unitInterval) → (ℕ → unitInterval))
    (hu : Continuous u) (hv : Continuous v)
    (hzero : ∀ x i, x i = 0 → u x i = 0) (hone : ∀ x i, x i = 1 → u x i = 1) :
    ∃ x, u x = v x := by
  let F (t : ℕ → unitInterval) (i : ℕ) : unitInterval :=
    Set.projIcc 0 1 zero_le_one ((t i : ℝ) + (v t i : ℝ) - (u t i : ℝ))
  have hF : Continuous F := continuous_pi fun i ↦ by
    have hcoord : Continuous (fun t : ℕ → unitInterval ↦ (t i : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply i)
    exact continuous_projIcc.comp ((hcoord.add (hcoord.comp hv)).sub (hcoord.comp hu))
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  refine ⟨x, funext fun i ↦ ?_⟩
  let r := (x i : ℝ) + (v x i : ℝ) - (u x i : ℝ)
  have hi : Set.projIcc 0 1 zero_le_one r = x i := congrFun hx i
  by_cases h0 : r ≤ 0
  · have hx0 : x i = 0 := hi.symm.trans (projIcc_eq_zero.mpr h0)
    have hu0 := hzero x i hx0
    have hv0 : (v x i : ℝ) ≤ 0 := by simpa [r, hx0, hu0] using h0
    exact hu0.trans (Subtype.ext (le_antisymm hv0 (v x i).property.1) : v x i = 0).symm
  by_cases h1 : 1 ≤ r
  · have hx1 : x i = 1 := hi.symm.trans (projIcc_eq_one.mpr h1)
    have hu1 := hone x i hx1
    have hv1 : 1 ≤ (v x i : ℝ) := by
      change 1 ≤ (x i : ℝ) + (v x i : ℝ) - (u x i : ℝ) at h1
      rw [hx1, hu1] at h1
      change 1 ≤ 1 + (v x i : ℝ) - 1 at h1
      linarith
    exact hu1.trans (Subtype.ext (le_antisymm (v x i).property.2 hv1) : v x i = 1).symm
  have hr : r ∈ Set.Icc (0 : ℝ) 1 := ⟨le_of_lt (lt_of_not_ge h0), le_of_lt (lt_of_not_ge h1)⟩
  rw [Set.projIcc_of_mem zero_le_one hr] at hi
  have heq : r = (x i : ℝ) := congrArg Subtype.val hi
  apply Subtype.ext
  dsimp [r] at heq
  linarith

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
