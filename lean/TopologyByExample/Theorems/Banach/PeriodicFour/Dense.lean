/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.PeriodicFour.Weights
public import TopologyByExample.Theorems.Banach.IsometryCompletion
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Dense orbit for the completed fourth-power mean norm

Repeating nonzero rational patterns gives a countable dense set.
After normalization these patterns lie in one isometry orbit, both
before and after completion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Finset

namespace TopologyByExample.Banach.PeriodicFour

open TopologicalSpace UniformSpace

/-- Repeating a finite block is a continuous operation. -/
theorem continuous_pattern {n : ℕ} (hn : 0 < n) : Continuous (pattern hn) := by
  let L : (Fin n → ℝ) →ₗ[ℝ] PeriodicFour :=
    { toFun := pattern hn
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  exact L.continuous_of_finiteDimensional

/-- Every periodic vector is given by repeating one of its initial blocks. -/
theorem pattern_eq_self {n : ℕ} (hn : 0 < n) {x : PeriodicFour} (hx : Periodic x n) :
    pattern hn (fun i ↦ x i) = x :=
  ext_period hn (periodic_pattern hn _) hx (pattern_apply hn _)

/-- All periodic patterns whose entries are nonzero rationals. -/
def rationalPatterns : Set PeriodicFour :=
  ⋃ n, ⋃ hn : 0 < n, pattern hn ''
    Set.range (Pi.map fun _ : Fin n ↦ fun q : {q : ℚ // q ≠ 0} ↦ (q.val : ℝ))

theorem countable_rationalPatterns : rationalPatterns.Countable :=
  Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ (Set.countable_range _).image _

theorem dense_rationalPatterns : Dense rationalPatterns := by
  have hq : DenseRange (fun q : {q : ℚ // q ≠ 0} ↦ (q.val : ℝ)) := by
    apply ((Rat.denseRange_cast : Dense (Set.range ((↑) : ℚ → ℝ))).sdiff_singleton 0).mono
    rintro _ ⟨⟨q, rfl⟩, hq⟩
    exact ⟨⟨q, fun h ↦ hq (by simp [h])⟩, rfl⟩
  intro x
  refine closure_mono (Set.subset_iUnion₂_of_subset x.period x.period_pos Set.Subset.rfl) ?_
  have hd := DenseRange.piMap (fun _ : Fin x.period ↦ hq)
  exact (continuous_pattern x.period_pos).range_subset_closure_image_dense hd
    ⟨_, pattern_eq_self x.period_pos x.periodic⟩

instance : SeparableSpace PeriodicFour :=
  ⟨rationalPatterns, countable_rationalPatterns, dense_rationalPatterns⟩

theorem exists_isometry_of_mem_rationalPatterns (x : PeriodicFour) (hx : x ∈ rationalPatterns) :
    ∃ e : PeriodicFour ≃ₗᵢ[ℝ] PeriodicFour, e (const 1) = NormedSpace.normalize x := by
  obtain ⟨n, hn, _, ⟨q, rfl⟩, rfl⟩ := Set.mem_iUnion₂.mp hx
  exact exists_isometry_of_rat hn (q := fun i ↦ (q i).val) fun i ↦ (q i).property

/-- The constant unit vector has dense orbit in the sphere of periodic sequences. -/
theorem dense_orbit_one :
    Dense (Set.range fun e : PeriodicFour ≃ₗᵢ[ℝ] PeriodicFour ↦
      (⟨e (const 1), by simp⟩ : {x : PeriodicFour // ‖x‖ = 1})) :=
  dense_orbit_of_normalize (by simp) dense_rationalPatterns exists_isometry_of_mem_rationalPatterns

/-- The completion of the fourth-power mean norm has a dense isometry
orbit on its unit sphere. -/
theorem dense_orbit_one_completion :
    Dense (Set.range fun e : Completion PeriodicFour ≃ₗᵢ[ℝ] Completion PeriodicFour ↦
      (⟨e (const 1), by simp⟩ : {x : Completion PeriodicFour // ‖x‖ = 1})) :=
  dense_orbit_completion_of_normalize (by simp) dense_rationalPatterns
    exists_isometry_of_mem_rationalPatterns

end TopologyByExample.Banach.PeriodicFour
