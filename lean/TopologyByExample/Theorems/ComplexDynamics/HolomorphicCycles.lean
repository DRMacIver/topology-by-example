/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMultiplierFibres
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Theorems.AttractingOrbits
import Mathlib.Analysis.Complex.AbsMax

/-!
# Holomorphic families of Julia cycles are repelling

A holomorphic periodic point staying in the Julia set cannot be
attracting. A neutral multiplier would be a minimum of the modulus,
contradicting finiteness of each multiplier fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- An iterate of a holomorphic marking varies holomorphically. -/
theorem differentiableOn_iterate_quadraticSection {g : ℂ → ℂ} {U : Set ℂ}
    (hg : DifferentiableOn ℂ g U) (n : ℕ) :
    DifferentiableOn ℂ (fun b ↦ (quadraticMap b)^[n] (g b)) U := by
  induction n with
  | zero => exact hg
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact (ih.pow 2).add differentiableOn_id

/-- A periodic Julia point has multiplier of modulus at least one. -/
theorem one_le_norm_deriv_of_periodic_julia (hp : 0 < p) (hz : z ∈ juliaSet c)
    (ht : IsPeriodicPt (quadraticMap c) p z) :
    1 ≤ ‖deriv ((quadraticMap c)^[p]) z‖ := by
  by_contra! h
  exact hz.2 (mem_interior_boundedOrbitSet_of_attracting (continuous_quadraticMap c) hp ht
    (((differentiable_quadraticMap c).iterate p) z).hasDerivAt h)

/-- A holomorphic periodic point remaining in the Julia set on a
parameter neighbourhood is repelling at the central parameter. -/
theorem one_lt_norm_deriv_of_holomorphic_periodic_julia {U : Set ℂ} {s : ℂ → ℂ}
    (hu : U ∈ 𝓝 c) (hs : DifferentiableOn ℂ s U) (hp : 0 < p)
    (he : ∀ b ∈ U, s b ∈ juliaSet b ∧ IsPeriodicPt (quadraticMap b) p (s b)) :
    1 < ‖deriv ((quadraticMap c)^[p]) (s c)‖ := by
  let m (b : ℂ) := deriv ((quadraticMap b)^[p]) (s b)
  have hm : DifferentiableOn ℂ m U := by
    exact (differentiableOn_quadraticSlope hs p).congr fun b _ ↦
      (hasDerivAt_quadraticSlope b (s b) p).deriv
  have hd : ∀ᶠ b in 𝓝 c, DifferentiableAt ℂ m b :=
    (eventually_eventually_nhds.mpr hu).mono fun _ h ↦ hm.differentiableAt h
  have hge (b) (hb : b ∈ U) : 1 ≤ ‖m b‖ :=
    one_le_norm_deriv_of_periodic_julia hp (he b hb).1 (he b hb).2
  have hne := norm_pos_iff.mp (zero_lt_one.trans_le (hge _ (mem_of_mem_nhds hu)))
  by_contra! hn
  have hmin : IsLocalMin (norm ∘ m) c :=
    mem_of_superset hu fun b hb ↦ hn.trans (hge b hb)
  have heq := (Complex.eventually_eq_or_eq_zero_of_isLocalMin_norm hd hmin).resolve_right hne
  exact infinite_of_mem_nhds c (inter_mem hu heq)
    ((finite_parameters_of_multiplier hp (m c)).subset fun b h ↦
      ⟨s b, (he b h.1).2, h.2⟩)

end TopologyByExample
