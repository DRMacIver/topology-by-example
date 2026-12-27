/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Coefficients
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockWeights

/-!
# Compact fields with controlled coordinates

A single package for a family of normalized equations on a
countable set of coordinates, continuous majorants on finite blocks,
and a dense set of parameters where the majorants have bounded
support. The equations may vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped ZeroAtInfty

namespace TopologyByExample.Banach.Hyperplane

/-- Data for transfer to a larger coordinate set. -/
structure Obstruction (K : Type*) [TopologicalSpace K] where
  /-- The underlying family of equations. -/
  eqn : K → StrongDual ℝ C₀(ℕ, ℝ)
  /-- Every nonzero equation is normalized. -/
  normalized : ∀ t, eqn t = 0 ∨ ‖eqn t‖ = 1
  /-- Absolute evaluations are upper semicontinuous. -/
  upper : ∀ y, UpperSemicontinuous fun t ↦ |eqn t y|
  /-- Blockwise majorants. -/
  bounds : Bounds K
  /-- Domination on each block. -/
  majorize : ∀ F j, j ∈ F → ∀ t, |eqn t (c0Unit j)| ≤ bounds.weight F j t
  /-- On a dense set all the blocks vanish beyond some position. -/
  bounded : Dense {t | ∃ n, ∀ F j, n ≤ j → bounds.weight F j t = 0}
  /-- Every selection has a zero. -/
  vanish : ∀ f : K → C₀(ℕ, ℝ), Continuous f → (∀ t, eqn t (f t) = 0) → ∃ t, f t = 0

variable {K : Type*} [TopologicalSpace K]

theorem Obstruction.norm_le (d : Obstruction K) (t : K) : ‖d.eqn t‖ ≤ 1 := by
  rcases d.normalized t with h | h
  · rw [h, norm_zero (E := StrongDual ℝ C₀(ℕ, ℝ))]
    exact zero_le_one
  · exact h.le

/-- Construct an obstruction from a field with clopen support
bounds which are finite on a dense set. -/
theorem obstruction_of_clopen [NormalSpace K] [ParacompactSpace K]
    {L : K → StrongDual ℝ C₀(ℕ, ℝ)}
    (hn : ∀ t, L t = 0 ∨ ‖L t‖ = 1)
    (hu : ∀ y, UpperSemicontinuous fun t ↦ |L t y|)
    {U : ℕ → Set K} (ho : ∀ j, IsClopen (U j))
    (hz : ∀ j t, t ∉ U j → L t (c0Unit j) = 0)
    (hd : Dense {t | ∃ n, ∀ j ≥ n, t ∉ U j})
    (hv : ∀ f : K → C₀(ℕ, ℝ), Continuous f → (∀ t, L t (f t) = 0) → ∃ t, f t = 0) :
    Nonempty (Obstruction K) := by
  have hl (t) : ‖L t‖ ≤ 1 := by
    rcases hn t with h | h
    · rw [h, norm_zero (E := StrongDual ℝ C₀(ℕ, ℝ))]
      exact zero_le_one
    · exact h.le
  obtain ⟨w, hw, hwz⟩ := exists_bounds (fun j ↦ hu (c0Unit j)) (fun _ _ ↦ abs_nonneg _)
    (fun F t ↦ (sum_abs_c0Unit_le_norm _ F).trans (hl t)) ho
    (fun j t h ↦ by rw [hz j t h, abs_zero])
  refine ⟨L, hn, hu, w, hw, hd.mono ?_, hv⟩
  rintro t ⟨n, ht⟩
  exact ⟨n, fun F j hj ↦ hwz F j t (ht j hj)⟩

end TopologyByExample.Banach.Hyperplane
