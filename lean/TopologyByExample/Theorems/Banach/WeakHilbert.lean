/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Theorems.Banach.WeakCube
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert
import TopologyByExample.Theorems.Banach.Sequence.Separable

/-!
# The closed balls of the weak Hilbert space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WeakHilbert

open Banach

/-- Every closed norm ball of positive radius in the weak Hilbert space
is homeomorphic to the Hilbert cube. -/
theorem ball_homeomorph_hilbertCube {r : ℝ} (hr : 0 < r) :
    Nonempty (↥(ball r) ≃ₜ (ℕ → unitInterval)) := by
  have : SeparableSpace H := separableSpace_lp (p := 2) (by norm_num)
  have he : ball r = toWeakSpace ℝ H '' Metric.closedBall 0 r := by
    ext x
    rw [LinearEquiv.image_eq_preimage_symm, mem_preimage, Metric.mem_closedBall, dist_zero_right]
    rfl
  rw [he]
  exact (isReflexive_hilbert H).weak_closedBall_homeomorph_hilbertCube
    infiniteDimensional_lp 0 hr

/-- The weak Hilbert space is the increasing union of its compact Hilbert cubes. -/
theorem exists_hilbertCube_exhaustion : ∃ K : ℕ → Set Space, Monotone K ∧
    (⋃ n, K n) = univ ∧ ∀ n, IsCompact (K n) ∧ Nonempty (↥(K n) ≃ₜ (ℕ → unitInterval)) := by
  refine ⟨fun n ↦ ball (n + 1), fun i j hij x hx ↦
    le_trans (show ‖(toWeakSpace ℝ H).symm x‖ ≤ (i : ℝ) + 1 from hx) ?_,
    eq_univ_of_forall fun x ↦ ?_, fun n ↦
      ⟨isCompact_ball _, ball_homeomorph_hilbertCube (by positivity)⟩⟩
  · exact add_le_add_left (Nat.cast_le.mpr hij) _
  obtain ⟨n, hn⟩ := exists_nat_ge ‖(toWeakSpace ℝ H).symm x‖
  exact mem_iUnion.mpr ⟨n, hn.trans (le_add_of_nonneg_right zero_le_one)⟩

end TopologyByExample.WeakHilbert
