/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Lower

/-!
# Newtonian capacity on the unit ball fails the Ramsey condition

The catalogue statement of TBE-OP-0768 uses the supremum metric on `Fin 3 → ℝ`.
We also prove the result for the Euclidean metric. Both assertions use the same
mass normalization. A layer at scale `k` consists of a square array of `k²` closed balls
of radius `10⁻⁶ / k²` at height `1 / (4k)`. We double `k` between layers.

The sum of the radii controls the capacity of a layer from above. The energy of
probability measures on different layers has a bounded interaction term, small
compared to the self-energy of a layer. The same calculation within one layer
controls all the off-diagonal terms. This gives a uniform gap between the
capacities of single layers and of unions of two distinct layers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory PorterWoodsMonkSetTheory

/-- Ramsey condition for the outer capacity in the given norm. -/
def IsRamsey (E : Type) [NormedAddCommGroup E] [MeasureSpace E] : Prop :=
  ∀ (ε δ : ℝ), 0 < ε → 0 < δ →
    ∀ A : ℕ → Set E,
      (∀ n, A n ⊆ closedBall (0 : E) 1) →
      (∀ n, outerCapacity (A n) < ENNReal.ofReal ε) →
      ∃ m n : ℕ, m ≠ n ∧ outerCapacity (A m ∪ A n) < ENNReal.ofReal (ε + δ)

/-- A grid with the coordinate bounds suffices in any of the indicated norms. -/
theorem not_ramsey_of_coordinates {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]
    [Nontrivial E] [Measure.IsAddHaarMeasure (volume : Measure E)]
    (hd : Module.finrank ℝ E = 3) (c : Coordinates E) : ¬ IsRamsey E := by
  have hfinE := baseEnergy_lt_top hd
  have hp := (unitMass_pos hfinE)
  intro h
  obtain ⟨m, n, hne, hlt⟩ := h (1.1 * (unitMass E)) (0.1 * (unitMass E))
    (by positivity) (by positivity) (fun n => layer (center c n))
    (fun n => iUnion_subset (tile_subset c n)) (fun n =>
      (capacity_upper hfinE _ (enlarged_disjoint c n)).trans_lt
        ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by linarith)))
  have hl : ENNReal.ofReal (1.25 * (unitMass E)) ≤
      outerCapacity (layer (center c m) ∪ layer (center c n)) := by
    rcases hne.lt_or_gt with hmn | hnm
    · exact capacity_lower c hfinE hmn
    · rw [union_comm]
      exact capacity_lower c hfinE hnm
  exact (not_lt_of_ge ((ENNReal.ofReal_le_ofReal (by linarith :
    1.1 * (unitMass E) + 0.1 * (unitMass E) ≤ 1.25 * (unitMass E))).trans hl)) hlt

/-- TBE-OP-0768 with the catalogue's supremum metric. -/
theorem not_ramsey : ¬ NewtonianCapacityOnUnitBallIsRamsey := by
  change ¬ IsRamsey (Fin 3 → ℝ)
  refine not_ramsey_of_coordinates (by simp) ⟨id, ?_, dist_le_pi_dist⟩
  intro x hx
  refine (dist_pi_le_iff (by norm_num : (0 : ℝ) ≤ 3 / 4)).mpr fun j => ?_
  simp only [id, Pi.zero_apply, Real.dist_eq, sub_zero]
  linarith [hx j]

/-- The same negative answer for the Euclidean unit ball and Euclidean kernel. -/
theorem euclidean_not_ramsey : ¬ IsRamsey (EuclideanSpace ℝ (Fin 3)) := by
  refine not_ramsey_of_coordinates (by simp) ⟨WithLp.toLp 2, ?_, ?_⟩
  · intro x hx
    rw [dist_zero_right]
    have hsq : ‖(WithLp.toLp 2 x : EuclideanSpace ℝ (Fin 3))‖ ^ 2 ≤
        ∑ _i : Fin 3, (1 / 4 : ℝ) ^ 2 := by
      rw [EuclideanSpace.norm_sq_eq]
      refine Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (norm_nonneg _) ?_ 2
      simpa using hx j
    norm_num at hsq
    nlinarith
  · intro x y j
    exact PiLp.dist_apply_le (WithLp.toLp 2 x) (WithLp.toLp 2 y) j

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
