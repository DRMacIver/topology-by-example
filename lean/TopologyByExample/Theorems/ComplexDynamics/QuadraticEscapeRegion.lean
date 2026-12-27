/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters

/-!
# Uniform escape for compact families of quadratic maps

All escaping orbits reach an open, forward invariant region of at least
geometric growth. Compact families reach that region in bounded time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Function Set Filter

namespace TopologyByExample

/-- On this region the parameter contributes less than half the
norm of the leading term, and the input is large. -/
def InQuadraticEscapeRegion (c z : ℂ) : Prop := 4 < ‖z‖ ∧ 2 * ‖c‖ < ‖z‖ ^ 2

variable {c z : ℂ}

namespace InQuadraticEscapeRegion

/-- At least geometric growth. -/
theorem grows (h : InQuadraticEscapeRegion c z) : 2 * ‖z‖ < ‖quadraticMap c z‖ := by
  have h₁ := norm_sub_le (quadraticMap c z) c
  rw [show quadraticMap c z - c = z ^ 2 from add_sub_cancel_right _ _, norm_pow] at h₁
  nlinarith [h.1, h.2]

/-- Consecutive terms are too far apart in norm for their sum to be small. -/
theorem lt_sum (h : InQuadraticEscapeRegion c z) : ‖z‖ < ‖z + quadraticMap c z‖ := by
  have h₁ := norm_sub_le (z + quadraticMap c z) z
  rw [add_sub_cancel_left] at h₁
  linarith [h.grows]

/-- Forward invariance. -/
theorem map (h : InQuadraticEscapeRegion c z) :
    InQuadraticEscapeRegion c (quadraticMap c z) := by
  have hz : ‖z‖ < ‖quadraticMap c z‖ := by linarith [h.1, h.grows]
  exact ⟨h.1.trans hz, h.2.trans (pow_lt_pow_left₀ hz (norm_nonneg _) (by decide))⟩

/-- Once an orbit enters the region it stays there. -/
theorem mono {m n : ℕ} (h : InQuadraticEscapeRegion c ((quadraticMap c)^[m] z))
    (hmn : m ≤ n) : InQuadraticEscapeRegion c ((quadraticMap c)^[n] z) := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => rw [iterate_succ_apply']; exact ih.map

/-- All unbounded orbits enter the region. -/
theorem exists_iterate (hz : z ∉ filledJuliaSet c) :
    ∃ n : ℕ, InQuadraticEscapeRegion c ((quadraticMap c)^[n] z) := by
  by_contra! h
  apply hz
  change IsBounded (range (fun n : ℕ ↦ (quadraticMap c)^[n] z))
  refine isBounded_iff_forall_norm_le.mpr ⟨max 4 (2 * ‖c‖), ?_⟩
  rintro _ ⟨n, rfl⟩
  contrapose! h
  refine ⟨n, (max_lt_iff.mp h).1, ?_⟩
  nlinarith [(max_lt_iff.mp h).1, (max_lt_iff.mp h).2]

/-- Entry time is uniformly bounded on any compact set of escaping pairs
given by continuous data. -/
theorem eventually_on_compact {X : Type*} [TopologicalSpace X] {K : Set X}
    {c z : X → ℂ} (hc : Continuous c) (hz : Continuous z)
    (hk : IsCompact K) (h : ∀ x ∈ K, z x ∉ filledJuliaSet (c x)) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ K, InQuadraticEscapeRegion (c x) ((quadraticMap (c x))^[n] (z x)) := by
  let U (n : ℕ) := {x | InQuadraticEscapeRegion (c x) ((quadraticMap (c x))^[n] (z x))}
  have ho (n : ℕ) : IsOpen (U n) := by
    have hi := (continuous_iterate_quadraticMap hc hz n).norm
    exact (isOpen_lt continuous_const hi).inter
      (isOpen_lt (continuous_const.mul hc.norm) (hi.pow 2))
  have hmo : Monotone U := fun _ _ hmn _ hx ↦ InQuadraticEscapeRegion.mono hx hmn
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho
    (fun x hx ↦ mem_iUnion.mpr (exists_iterate (h x hx))) hmo.directed_le
  exact eventually_atTop.mpr ⟨n, fun _ hn' _ hx ↦ hmo hn' (hn hx)⟩

end InQuadraticEscapeRegion

end TopologyByExample
