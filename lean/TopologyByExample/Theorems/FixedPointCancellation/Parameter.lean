/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
public import TopologyByExample.Theorems.FixedPointLines

/-!
# A coordinate parameter on an edge

At least one angular coordinate distinguishes the endpoints. On the
edge, all other coordinates are affine functions of that one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- Recover all coordinates of a horizontal edge from a single one. -/
theorem edge_parameter {K : Set (E m)} {a b : V m} (hne : a ≠ b)
    (hk : K ⊆ base m '' segment ℝ a b) :
    OnLines K ∧ (∀ x ∈ K, x.2 = 0) ∧ ∃ (i : Fin m) (e : ℝ → E m), Continuous e ∧
      ∀ x ∈ K, e (x.1 i) = x := by
  have h : ∃ i, (b - a) i ≠ 0 := by
    by_contra! h
    exact hne (sub_eq_zero.mp (funext h)).symm
  obtain ⟨i, hi⟩ := h
  rw [segment_eq_image'] at hk
  refine ⟨⟨{(base m a, base m (b - a))}, finite_singleton _, fun x hx ↦ ?_⟩,
    fun x hx ↦ ?_, i, fun t ↦ base m (a + ((t - a i) / (b - a) i) • (b - a)),
      by have := (base m).continuous_of_finiteDimensional; fun_prop, fun x hx ↦ ?_⟩
  · obtain ⟨_, ⟨t, -, rfl⟩, rfl⟩ := hk hx
    exact ⟨_, mem_singleton _, t, by rw [map_add, map_smul]⟩
  · obtain ⟨_, -, rfl⟩ := hk hx
    rfl
  · obtain ⟨_, ⟨t, -, rfl⟩, rfl⟩ := hk hx
    change base m (a + ((a i + t * (b - a) i - a i) / (b - a) i) • (b - a)) = _
    rw [add_sub_cancel_left, mul_div_cancel_right₀ _ hi]

end TopologyByExample.FixedPointIndex.Sweep
