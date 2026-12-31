/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Layers
public import TopologyByExample.Theorems.PlanarLipschitz.Progression
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.Linarith

/-!
# Successive scales and the length of the excluded radii

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {δ a : ℝ} {r : ℕ → ℝ} {n j : ℕ}

namespace Scales

variable (s : Scales K f r)

theorem excluded_finite (p : ℕ → ℂ) (r : ℕ → ℝ) (j : ℕ) :
    volume (excluded p r j) ≠ ∞ :=
  measure_biUnion_ne_top (Finset.range j).finite_toSet fun _ _ ↦ measure_ball_ne_top

include s in
/-- Although the number of earlier centres grows, the total length
discarded on their account is uniformly small. -/
theorem excluded_length (p : ℕ → ℂ) (h : 16 * r j ≤ a) :
    volume.real (excluded p r j) ≤ a / 2 := by
  refine (measureReal_biUnion_finset_le (μ := volume) (Finset.range j)
    (fun i ↦ ball (dist (p i) (p j)) (2 * r (i + 1)))).trans ?_
  calc
    _ = ∑ i ∈ Finset.range j, 2 * (2 * r (i + 1)) :=
      Finset.sum_congr rfl fun i _ ↦ Real.volume_real_ball (by linarith [s.pos (i + 1)])
    _ ≤ 8 * r j := s.sum j
    _ ≤ a / 2 := by linarith

end Scales

/-- Choose all the centres and tests simultaneously, using the same
reference neighbourhood even at widely separated scales. -/
theorem Displacement.tests (D : Displacement K f) (s : Scales K f r)
    (hδ : 0 < δ) (hδ' : 2 * δ ≤ r 0) (hn : 0 < n)
    (hR : ∀ i < n, 2 * r i ≤ D.R) :
    ∃ p : ℕ → ℂ, ∃ g : ℕ → ℂ → ℝ, ∀ i < n,
      Barrier D.toCarrier δ D.a (r i) (r (i + 1)) (p i) (g i) := by
  obtain ⟨B⟩ := D.at_scale hδ (by linarith [hR _ hn])
  choose! p g h using fun i (hi : i < n) ↦ D.barrier B
    (by linarith [s.mono (Nat.zero_le i)]) (s.pos i) (hR i hi)
    (s.mono (Nat.le_succ i)) (s.control i)
  exact ⟨p, g, h⟩

end TopologyByExample.PlanarLipschitz
