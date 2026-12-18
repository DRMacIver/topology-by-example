/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesClassic1
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# The Hilbert cube in the weak topology

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section
namespace TopologyByExample.WeakHilbert
open PolishSpaces Topology

/-- Scale the coordinates by a summable sequence. The resulting map is
norm-continuous, hence weakly continuous. -/
theorem closedCube : ∃ f : (ℕ → unitInterval) → Space, IsClosedEmbedding f := by
  let a := fun n : ℕ ↦ (1 / 2 : ℝ) ^ n
  have ha : Summable a := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  let f (n : ℕ) (x : ℕ → unitInterval) : H := lp.single 2 n (a n * (x n : ℝ))
  have hb (n) (x) : ‖f n x‖ ≤ a n := by
    dsimp [f]
    rw [lp.norm_single (by norm_num), Real.norm_eq_abs, abs_of_nonneg
      (mul_nonneg (by unfold a; positivity) (x n).property.1)]
    exact mul_le_of_le_one_right (by unfold a; positivity) (x n).property.2
  have hc (n) : Continuous (f n) :=
    (lp.singleContinuousLinearMap ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp
      (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply n)))
  let g (x : ℕ → unitInterval) := ∑' n, f n x
  have hg : Continuous g := continuous_tsum hc ha hb
  have he (i) (x) : g x i = a i * (x i : ℝ) := by
    have hs : Summable fun n ↦ f n x := Summable.of_norm_bounded ha fun n ↦ hb n x
    let p := lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 i
    change p (∑' n, f n x) = _
    rw [p.map_tsum hs, tsum_eq_single i]
    · exact lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 2 i (a i * (x i : ℝ))
    · intro n h
      exact lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 2 n (a n * (x n : ℝ)) h.symm
  refine ⟨toWeakSpace ℝ H ∘ g, (WeakSpace.continuous_toWeakSpace.comp hg).isClosedEmbedding ?_⟩
  intro x y h
  have hxy : g x = g y := (toWeakSpace ℝ H).injective h
  funext i
  apply Subtype.ext
  apply mul_left_cancel₀ (show a i ≠ 0 by unfold a; positivity)
  rw [← he, ← he, hxy]

/-- Weak infinite dimensionality would descend to the closed Hilbert cube. -/
theorem not_weaklyInfinite : ¬ WeaklyInfiniteDimensionalSpace Space := by
  obtain ⟨_, hf⟩ := closedCube
  intro h
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    (weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hf)

/-- Countable dimensionality would pass to the Hilbert cube. -/
theorem not_countableDimensional : ¬ CountableDimensionalSpace Space := by
  obtain ⟨_, hf⟩ := closedCube
  intro h
  have : CountableDimensionalSpace (ℕ → unitInterval) :=
    countableDimensionalSpace_of_isEmbedding hf.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end TopologyByExample.WeakHilbert
