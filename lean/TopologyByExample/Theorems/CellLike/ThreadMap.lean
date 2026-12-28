/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CompatibleSlices
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# The map from skeletal threads to full threads

If two full threads are related to the same skeletal thread,
their successive gaps increase, yet converge to zero. Thus the
closed relation is the graph of a continuous surjection.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set SequentialInverseLimit Topology TopologicalSpace Poly

namespace Paired

variable {m : ℕ} (D : Paired m)

theorem monotone_gap (y z : D.Y) : Monotone (fun i ↦ gap (y.val i) (z.val i)) := by
  refine monotone_nat_of_le_succ fun i ↦ ?_
  change gap (y.val i) (z.val i) ≤ _
  rw [← y.property i, ← z.property i]
  exact (D.B i).bary.nonexpanding _ _

theorem small_gap {x : D.X} {y z : D.Y} (hy : D.Related x y) (hz : D.Related x z)
    (i : ℕ) : gap (y.val i) (z.val i) < 2 / ((i : ℝ) + 1) := by
  have h := (D.small i).near_pair (hy (i + 1)) (hz (i + 1))
  have he : scale (D.P i) i ≤ ((i : ℝ) + 1)⁻¹ := min_le_right _ _
  rw [← y.property i, ← z.property i, div_eq_mul_inv, two_mul]
  exact h.trans_le (add_le_add he he)

theorem unique_full {x : D.X} {y z : D.Y} (hy : D.Related x y) (hz : D.Related x z) :
    y = z := by
  refine Subtype.ext (funext fun i ↦ gap_eq_zero.mp ?_)
  let d := gap (y.val i) (z.val i)
  refine le_antisymm (le_of_not_gt fun hd ↦ ?_) (gap_nonneg _ _)
  obtain ⟨j, hj⟩ := exists_nat_gt (2 / d)
  let k := max i j
  have hk : 2 / d < (k : ℝ) + 1 := hj.trans
    (lt_add_of_le_of_pos (by exact_mod_cast (le_max_right i j)) zero_lt_one)
  have h₁ : d < 2 / ((k : ℝ) + 1) :=
    (D.monotone_gap y z (show i ≤ k from le_max_left _ _)).trans_lt (D.small_gap hy hz k)
  have h₂ := (div_lt_iff₀ hd).mp hk
  rw [mul_comm] at h₂
  exact h₂.not_ge ((lt_div_iff₀ (by positivity : (0 : ℝ) < k + 1)).mp h₁).le

/-- The unique full thread compatible with a given skeletal thread. -/
def resolve (x : D.X) : D.Y := (D.exists_full x).choose

theorem resolve_eq {x : D.X} {y : D.Y} : D.resolve x = y ↔ D.Related x y := by
  have h : D.Related x (D.resolve x) := (D.exists_full x).choose_spec
  exact ⟨fun e ↦ e ▸ h, D.unique_full h⟩

theorem continuous_resolve : Continuous D.resolve := by
  apply continuous_of_isClosed_graph
  have e : graph D.resolve = {z : D.X × D.Y | D.Related z.1 z.2} :=
    Set.ext fun _ ↦ D.resolve_eq
  rw [e]
  exact D.closed_related

theorem surjective_resolve : Surjective D.resolve := by
  intro y
  obtain ⟨x, hx⟩ := D.exists_low y
  exact ⟨x, D.resolve_eq.mpr hx⟩

theorem fibre (y : D.Y) :
    D.resolve ⁻¹' {y} = Inverse.threads D.b (D.sections y) :=
  Set.ext fun _ ↦ D.resolve_eq

end Paired

end TopologyByExample.CellLike
