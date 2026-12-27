/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultipliers
public import MLC.ExactCycles
import TopologyByExample.Theorems.ContractionFamilies
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Attracting orbits and their exact periods

An attracting fixed point of an iterate may have smaller exact
period. Passing to that period preserves attraction. This lets us
apply uniqueness of the attracting cycle even when two return times
are initially unrelated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter MLC MLC.FinOrb MLC.Quad MLC.SatRoot

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- Passing to the least positive return time preserves attraction. -/
theorem attracting_minimalPeriod (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : ‖deriv ((quadraticMap c)^[p]) z‖ < 1) :
    ‖deriv ((quadraticMap c)^[minimalPeriod (quadraticMap c) z]) z‖ < 1 := by
  let q := minimalPeriod (quadraticMap c) z
  have hq : (quadraticMap c)^[q] z = z := isPeriodicPt_minimalPeriod _ _
  obtain ⟨k, he⟩ := hz.minimalPeriod_dvd
  have hh := HasDerivAt.iterate z ((differentiable_quadraticMap c).iterate q z).hasDerivAt hq k
  rw [← iterate_mul, ← he] at hh
  rw [hh.deriv, norm_pow] at hd
  exact lt_of_not_ge fun h ↦ hd.not_ge (one_le_pow₀ h)

/-- Attracting parameters can equivalently be specified by a cycle
of exact period, with a distinguished point and its multiplier. -/
theorem mem_quadraticAttractors_iff :
    c ∈ quadraticAttractors ↔ ∃ p z m, IsCycle c p z m ∧ ‖m‖ < 1 := by
  constructor
  · rintro ⟨p, hp, z, hz, hd⟩
    have h : IsPeriodicPt (quadraticMap c) p z := hz
    exact ⟨_, z, _, ⟨h.minimalPeriod_pos hp, rfl, rfl⟩, attracting_minimalPeriod h hd⟩
  · rintro ⟨p, z, m, h, hm⟩
    exact ⟨p, h.pos, z, h.fix, h.mult.symm ▸ hm⟩

/-- An attracting cycle captures the critical orbit. In particular
its parameter belongs to the Mandelbrot set. -/
theorem quadraticAttractors_subset_mandelbrotSet : quadraticAttractors ⊆ mandelbrotSet := by
  intro c hc
  obtain ⟨p, z, m, h, hm⟩ := mem_quadraticAttractors_iff.mp hc
  have : NeZero p := ⟨h.pos.ne'⟩
  obtain ⟨B, _, hB, _⟩ := cycle_of_isCycle h
  obtain ⟨j, hj⟩ := attracts B (by rwa [hB])
  change 0 ∈ boundedOrbitSet (quadraticMap c)
  apply (iterate_mem_boundedOrbitSet_iff j).mp
  refine mem_boundedOrbitSet_of_tendsto_iterate (continuous_quadraticMap c) h.pos
    (y := B.b 0) ?_
  simpa only [iterate_add_apply, iterate_mul] using hj

/-- In a parameter with a known attracting cycle of exact period
`p`, every attracting fixed point of the `p`th iterate lies on it
and has the same return multiplier. -/
theorem deriv_eq_of_attracting_cycle [NeZero p] (B : Cycle c p) (hb : ‖B.mult‖ < 1)
    (hz : IsPeriodicPt (quadraticMap c) p z) (hd : ‖deriv ((quadraticMap c)^[p]) z‖ < 1) :
    deriv ((quadraticMap c)^[p]) z = B.mult := by
  let q := minimalPeriod (quadraticMap c) z
  have hp := NeZero.pos p
  have hq : 0 < q := hz.minimalPeriod_pos hp
  have : NeZero q := ⟨hq.ne'⟩
  have C : IsCycle c q z (deriv ((quadraticMap c)^[q]) z) := ⟨hq, rfl, rfl⟩
  obtain ⟨W, _, hw, _⟩ := cycle_of_isCycle C
  have hq' : q = p := Quad.period_eq W B
    (attracting_unique W B (by rw [hw]; exact attracting_minimalPeriod hz hd) hb)
  have C' : IsCycle c p z (deriv ((quadraticMap c)^[p]) z) := ⟨hp, hq', rfl⟩
  exact (attracting_cyc C' (isCycle_of_cycle B 0) hd hb).2

/-- The multiplier of an exact cycle vanishes precisely when it
contains the critical point. -/
theorem cycle_mult_eq_zero_iff [NeZero p] (B : Cycle c p) :
    B.mult = 0 ↔ (0 : ℂ) ∈ range B.b := by
  simp [Cycle.mult, Finset.prod_eq_zero_iff]

end TopologyByExample
