/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Scales
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex

/-!
# Adding measurements in disjoint layers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {S : Set ℂ} {g : ℕ → ℂ → ℝ} {n : ℕ} {b : ℝ} {μ : Measure ℂ}

/-- If each of the first `n` layers contributes at least `b`, the ambient
set has measure at least `n*b`. -/
theorem add_layers (hs : MeasurableSet S) (hf : μ S ≠ ∞)
    (hg : ∀ i < n, Continuous (g i)) (h : ∀ i < n, b ≤ μ.real (layer S g i)) :
    n * b ≤ μ.real S := by
  let F := Finset.range n
  have hd : (↑F : Set ℕ).PairwiseDisjoint (layer S g) := by
    intro i _ j _ hne
    rcases lt_or_gt_of_ne hne with h' | h'
    · exact layer_disjoint _ _ h'
    · exact (layer_disjoint _ _ h').symm
  have hm (j) (hj : j ∈ F) : MeasurableSet (layer S g j) := by
    rw [layer_eq]
    exact hs.inter (layer_open
      (fun _ h' ↦ hg _ (lt_of_le_of_lt h' (Finset.mem_range.mp hj)))).measurableSet
  have hu : (⋃ j ∈ F, layer S g j) ⊆ S := iUnion₂_subset fun _ _ ↦ layer_subset
  calc
    n * b = ∑ _j ∈ F, b := by rw [Finset.sum_const, nsmul_eq_mul, Finset.card_range]
    _ ≤ ∑ j ∈ F, μ.real (layer S g j) :=
      Finset.sum_le_sum fun j hj ↦ h _ (Finset.mem_range.mp hj)
    _ = μ.real (⋃ j ∈ F, layer S g j) :=
      (measureReal_biUnion_finset hd hm
        (fun _ _ ↦ measure_ne_top_of_subset layer_subset hf)).symm
    _ ≤ μ.real S := measureReal_mono hu hf

end TopologyByExample.PlanarLipschitz
