/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticParabolic
import TopologyByExample.Theorems.AttractingOrbits
import TopologyByExample.Theorems.ContractionFamilies
import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
import TopologyByExample.Theorems.ComplexDynamics.QuadraticTraps
import MLC.FlowD

/-!
# The critical point in a parabolic basin

A petal of a return map tangent to the identity attracts an open
set containing a critical point of that return map. Since the only
critical point of the quadratic is zero, complete invariance gives
an open set of bounded orbits about zero itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

/-- Parameters admitting a periodic point with root-of-unity multiplier. -/
def quadraticParabolicSet : Set ℂ :=
  {c | ∃ p : ℕ, 0 < p ∧ ∃ z, IsPeriodicPt (quadraticMap c) p z ∧
    IsOfFinOrder (deriv ((quadraticMap c)^[p]) z)}

variable {c z : ℂ} {p : ℕ}

/-- At a parabolic parameter a suitable return is tangent to the identity. -/
theorem exists_tangent_return_of_parabolic (hc : c ∈ quadraticParabolicSet) :
    ∃ m : ℕ, 0 < m ∧ ∃ w, IsPeriodicPt (quadraticMap c) m w ∧
      HasDerivAt ((quadraticMap c)^[m]) 1 w := by
  obtain ⟨p, hp, z, hz, hd⟩ := hc
  obtain ⟨n, hn, he⟩ := hd.exists_pow_eq_one
  refine ⟨p * n, Nat.mul_pos hp hn, z, hz.mul_const n, ?_⟩
  have ht := (MLC.FinOrb.iter_deriv c z p).differentiableAt.hasDerivAt
  rw [iterate_mul, ← he]
  exact HasDerivAt.iterate z ht hz n

/-- A critical point of an iterate in the interior implies that
zero also belongs to the interior. -/
theorem zero_mem_interior_filledJuliaSet_of_deriv_eq_zero
    (hz : z ∈ interior (filledJuliaSet c)) (hd : deriv ((quadraticMap c)^[p]) z = 0) :
    0 ∈ interior (filledJuliaSet c) := by
  rw [(hasDerivAt_quadraticSlope c z p).deriv] at hd
  have hn := mt (quadraticSlope_self_ne_zero_iff c z p).mpr (not_not.mpr hd)
  push Not at hn
  obtain ⟨j, -, hj⟩ := hn
  have hm : MapsTo (quadraticMap c) (interior (filledJuliaSet c))
      (interior (filledJuliaSet c)) :=
    fun _ h ↦ (map_mem_interior_boundedOrbitSet_iff (continuous_quadraticMap c)
      (isOpenMap_quadraticMap c)).mpr h
  exact hj ▸ hm.iterate j hz

/-- A parabolic basin contains the critical point. -/
theorem zero_mem_interior_filledJuliaSet_of_parabolic (hc : c ∈ quadraticParabolicSet) :
    0 ∈ interior (filledJuliaSet c) := by
  obtain ⟨p, hp, z, hz, hd⟩ := exists_tangent_return_of_parabolic hc
  obtain ⟨N, g, hN, -, h0, -, hO⟩ := MLC.SatRoot.exists_expansion hp hz hd
  obtain ⟨v, -, hv⟩ := MLC.SatRoot.exists_attr hN h0
  have h := MLC.Flw.flower c z p N (g 0) hp hN h0 hO
  obtain ⟨χ, R, -, -, -, -, w, hw, hw'⟩ := h.petal v hv
  apply zero_mem_interior_filledJuliaSet_of_deriv_eq_zero _ hw'
  refine interior_maximal ?_ (h.opn v hv) (connectedComponentIn_subset _ _ hw)
  intro y hy
  apply mem_boundedOrbitSet_of_tendsto_iterate (y := z) (continuous_quadraticMap c) hp
  have hdir : MLC.RootMap.Dir c z p N v y := hy
  simpa only [iterate_mul] using hdir.lim hN

end TopologyByExample
