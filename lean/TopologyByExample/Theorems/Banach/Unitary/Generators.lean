/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Stabilization

/-!
# The values of the scheduled generators

Within each family the targets are dense in a fixed open set, and
the tested part of the coefficient is independent of the sample index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary TopologicalSpace

variable {G : Type w} [Group G] [MetricSpace G] {n k : ℕ}
  [SeparableSpace G] [IsTopologicalGroup G] [IsIsometricSMul G G]

variable (G)

/-- The generator indexed by a test and a position in the dense sequence. -/
def generator (k i : ℕ) : Γ := of (Nat.pair k i)

theorem generator_value (k i : ℕ) :
    target G (generator k i) = sample (region G k) (region_one G k) i := by
  unfold generator
  rw [target_eq G (of_mem (Nat.pair k i))]
  apply ((run G (Nat.pair k i)).step_generator).trans
  dsimp only
  apply Eq.trans (sample_eq (h' := region_one G _)
    (region_eq G (Nat.unpair_left_le (Nat.pair k i))) _)
  simp

theorem generator_dense (k : ℕ) :
    region G k ⊆ closure (range fun i ↦ target G (generator k i)) := by
  simp only [generator_value]
  exact sample_dense _ _

theorem target_dense : DenseRange (target G) := by
  intro x
  apply closure_mono (show range (fun i ↦ target G (generator 0 i)) ⊆ range (target G)
    from range_comp_subset_range (generator 0) (target G))
  exact generator_dense G 0 (by simp [region_zero])

theorem generator_trained (k i : ℕ) {w : Γ} (hw : w ∈ train k) :
    coeff G (w⁻¹ * (generator k i * w)) = (factor k : ℂ) := by
  have hn : w ∈ train (Nat.unpair (Nat.pair k i)).1 := by simpa using hw
  have h : w ∈ level (Nat.pair k i + 1) :=
    train_level (Nat.le_succ_of_le (Nat.left_le_pair k i)) hw
  unfold generator
  rw [coeff_eq G ((level _).mul_mem ((level _).inv_mem h)
    ((level _).mul_mem (of_mem _) h))]
  simpa using! (run G (Nat.pair k i)).step_trained hn

end TopologyByExample.Banach.FreeStage
