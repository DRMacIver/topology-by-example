/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Limit
import TopologyByExample.Theorems.GraphApproxCovers
import TopologyByExample.Theorems.TinyBundle037

/-!
# Approximation by the coordinate star

Every sufficiently late coordinate projection has arbitrarily small fibres in the
chosen compatible metric. We apply the open-cover criterion to balls of half the
specified radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

open SequentialInverseLimit Metric

/-- The inverse limit is simple od-like, witnessed by the coordinate projections. -/
theorem small_fibres (n : ℕ) : letI := metric n
    ∀ ε : ℝ, 0 < ε → ∃ N, ∀ k ≥ N, ∀ x y : Space n,
      stage n k x = stage n k y → dist x y < ε := by
  let := metric n
  intro ε hε
  obtain ⟨N, hN⟩ := GraphApprox.eventually_fibres
    (Y := fun _ ↦ Star (n + 1)) (stage n)
    (fun hij ↦ projection_eq_of_le (X := fun _ ↦ Star (n + 1)) (system n) hij)
    (fun h ↦ Subtype.ext (funext h))
    (fun x ↦ ball x (ε / 2)) (fun _ ↦ isOpen_ball)
    (fun x ↦ ⟨x, mem_ball_self (half_pos hε)⟩)
  refine ⟨N, fun k hk x y hxy ↦ ?_⟩
  obtain ⟨z, hz⟩ := hN k hk y
  exact (dist_triangle_right x y z).trans_lt
    ((add_lt_add (mem_ball.mp (hz x hxy)) (mem_ball.mp (hz y rfl))).trans_eq (add_halves ε))

end TopologyByExample.OdSpace
