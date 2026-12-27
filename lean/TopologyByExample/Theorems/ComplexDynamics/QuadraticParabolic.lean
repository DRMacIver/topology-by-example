/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
public import Mathlib.GroupTheory.OrderOfElement
import MLC.FlowD

/-!
# Periodic points with root-of-unity multipliers

An iterate tangent to the identity has an attracting direction by
the Leau–Fatou flower theorem. The resulting nonstationary orbit
rules out membership in the interior of the filled Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- The orbit of a periodic point is bounded. -/
theorem mem_filledJuliaSet_of_periodic (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z) :
    z ∈ filledJuliaSet c := by
  rw [mem_filledJuliaSet_iff_potential_eq_zero]
  have h := quadraticPotential_iterate c z p
  rw [hz.eq] at h
  have he : (1 : ℝ) < 2 ^ p := one_lt_pow₀ one_lt_two hp.ne'
  by_contra hn
  exact he.ne (mul_right_cancel₀ hn ((one_mul _).trans h))

/-- A periodic point with multiplier one lies on the Julia set. -/
theorem mem_juliaSet_of_deriv_eq_one (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : HasDerivAt ((quadraticMap c)^[p]) 1 z) : z ∈ juliaSet c := by
  refine ⟨subset_closure (mem_filledJuliaSet_of_periodic hp hz), ?_⟩
  have he : filledJuliaSet c = {w | quadraticPotential c w = 0} :=
    Set.ext fun _ ↦ mem_filledJuliaSet_iff_potential_eq_zero
  rw [he]
  obtain ⟨N, g, hN, -, h0, -, hO⟩ := MLC.SatRoot.exists_expansion hp hz hd
  obtain ⟨v, hv, hv'⟩ := MLC.SatRoot.exists_attr hN h0
  obtain ⟨w, -, hw⟩ := MLC.Flw.flower.leauFatou c z p N (g 0) hp hN h0 hO v hv'
  have hdir : MLC.RootMap.Dir c z p N v w := hw
  refine MLC.RootMap.notMem_intK hd hz (hdir.lim hN) fun k hk ↦ ?_
  apply hv
  refine tendsto_nhds_unique hw (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_ge_atTop k] with j hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [Nat.mul_add, add_comm (p * k), iterate_add_apply, hk, (hz.mul_const i).eq, sub_self, mul_zero]

/-- A periodic point with any root of unity as multiplier lies on the
Julia set, even if the stated return time is not its exact period. -/
theorem mem_juliaSet_of_isOfFinOrder_deriv (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p z)
    (hd : IsOfFinOrder (deriv ((quadraticMap c)^[p]) z)) : z ∈ juliaSet c := by
  obtain ⟨n, hn, he⟩ := hd.exists_pow_eq_one
  refine mem_juliaSet_of_deriv_eq_one (Nat.mul_pos hp hn) (hz.mul_const n) ?_
  have ht := (MLC.FinOrb.iter_deriv c z p).differentiableAt.hasDerivAt
  rw [iterate_mul, ← he]
  exact HasDerivAt.iterate z ht hz n

end TopologyByExample
