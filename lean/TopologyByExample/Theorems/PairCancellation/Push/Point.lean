/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Push.Bounded
public import TopologyByExample.Theorems.PairCancellation.Axis
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Straightening a lifted ray by a point push

A vertical graph over the axis is a bounded shear of it. Moving
the initial point during the isotopy allows the final map to
straighten the graph in a neighbourhood of the two rays alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

/-- Straighten the nonnegative graph inside the given open set, returning
a closed ball about the initial point to itself pointwise at the end. -/
theorem point_push {l : ℝ → ℝ} {a b r : ℝ} {U : Set Space}
    (hl : Continuous l) (hzero : ∀ t ∉ Ioo a b, l t = 0)
    (hr : 0 < r) (hra : 2 * r < a) (hab : a < b) (hu : IsOpen U)
    (hball : closedBall 0 (3 * r / 2) ⊆ U)
    (hC : ∀ t ∈ Icc (0 : ℝ) b, (t, 0) ∈ U)
    (hB : ∀ t ∈ Icc (0 : ℝ) b, (t, 0, l t) ∈ U) :
    ∃ H : Isotopy Space, Crossing.Supported H U ∧
      (∀ z ∈ closedBall 0 r, H.map 1 z = z) ∧
      ∀ t : ℝ, 0 ≤ t → H.map 1 (t, 0, l t) = (t, 0) := by
  let K : Space ≃ₜ Space :=
    { toFun := fun p ↦ (p.1, p.2.1, p.2.2 + l p.1)
      invFun := fun p ↦ (p.1, p.2.1, p.2.2 - l p.1)
      left_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (add_sub_cancel_right _ _))
      right_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (sub_add_cancel _ _))
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have he (s) : K (s, 0) = (s, 0, l s) := Prod.ext rfl (Prod.ext rfl (zero_add _))
  have hi (z : Space) (hz : z.1 ∉ Ioo a b) : K z = z :=
    Prod.ext rfl (Prod.ext rfl (by change z.2.2 + l z.1 = _; rw [hzero _ hz, add_zero]))
  obtain ⟨s, -, hs⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hab.le)
    hl.abs.continuousOn
  have hd (x) : dist (K x) x ≤ |l s| := by
    by_cases hx : x.1 ∈ Ioo a b
    · change dist (x.1, x.2.1, x.2.2 + l x.1) x ≤ _
      rw [Prod.dist_eq, Prod.dist_eq, dist_self, dist_self, Real.dist_eq, add_sub_cancel_left]
      exact max_le (abs_nonneg _) (max_le (abs_nonneg _) (hs (Ioo_subset_Icc_self hx)))
    rw [hi x hx, dist_self]
    exact abs_nonneg _
  have hfix (z : Space) (hz : z ∈ closedBall 0 (3 * r / 2)) : K z = z := by
    rw [mem_closedBall_zero_iff, Prod.norm_def, Real.norm_eq_abs] at hz
    have hz' := (le_abs_self z.1).trans (le_trans (le_max_left _ _) hz)
    exact hi z fun h ↦ (show z.1 < a by linarith).asymm h.1
  have hsub : closedBall 0 (3 * r / 2) ⊆ U ∩ K ⁻¹' U := fun z hz ↦
    ⟨hball hz, show K z ∈ U by rw [hfix z hz]; exact hball hz⟩
  have hbase (t) (ht : t ∈ Icc (0 : ℝ) b) : (t, 0) ∈ U ∩ K ⁻¹' U :=
    ⟨hC t ht, show K (t, 0) ∈ U by rw [he]; exact hB t ht⟩
  have hrest (t : ℝ) (ht : b ≤ t) : K (t, 0) = (t, 0) := hi _ fun h ↦ ht.not_gt h.2
  have hr' : r < 3 * r / 2 := by linarith
  obtain ⟨H, hH, hf, ha⟩ := Push.bounded_push hd (by linarith) hrest hr hr' hu hsub hbase
  refine ⟨H, hH, fun z hz ↦ ?_, fun t ht ↦ ?_⟩
  · simpa only [hfix z (closedBall_subset_closedBall hr'.le hz)] using hf z hz
  rw [← he]
  exact ha t ht

assert_standard_axioms point_push

end TopologyByExample.FixedPointIndex.Cancellation.Three
