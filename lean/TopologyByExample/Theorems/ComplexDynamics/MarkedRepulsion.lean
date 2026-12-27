/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticSlopes
public import TopologyByExample.Theorems.ExpandingFamilies

/-!
# Repelling returns in marked quadratic families

No regularity assumption on the marking is needed. Equicontinuity
of the marked orbit forces a repelling periodic relation to persist
for nearby parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

variable {c : ℂ} {g : ℂ → ℂ} {m p : ℕ}

/-- If a marked point lands on a repelling cycle and its orbit
is equicontinuous in the parameter, the orbit relation persists. -/
theorem eventually_periodic_of_equicontinuousAt_markedOrbit
    (hz : IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[m] (g c)))
    (hd : 1 < ‖deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[m] (g c))‖)
    (he : EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b)) c) :
    ∀ᶠ b in 𝓝 c, IsPeriodicPt (quadraticMap b) p ((quadraticMap b)^[m] (g b)) := by
  let x (b : ℂ) := (quadraticMap b)^[m] (g b)
  let F (b : ℂ) := (quadraticMap b)^[p]
  rw [(hasDerivAt_quadraticSlope c _ p).deriv] at hd
  obtain ⟨q, hq, hq'⟩ := exists_between hd
  have hE : ∀ᶠ t : ℂ × ℂ × ℂ in 𝓝 (c, x c, x c),
      q * dist t.2.1 t.2.2 ≤ dist (F t.1 t.2.1) (F t.1 t.2.2) := by
    have h := (continuous_quadraticSlope p).norm.continuousAt (x := (c, x c, x c))
    filter_upwards [h.eventually (lt_mem_nhds hq')] with t ht
    simp only [F, dist_eq_norm, sub_iterate_quadraticMap, norm_mul]
    exact mul_le_mul_of_nonneg_right (le_of_lt ht) (norm_nonneg _)
  have hC : EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (F b)^[n] (x b)) c := by
    refine Metric.equicontinuousAt_iff_right.mpr fun ε hε ↦ ?_
    filter_upwards [Metric.equicontinuousAt_iff_right.mp he ε hε] with b hb n
    simpa only [F, x, iterate_add_apply, iterate_mul] using hb (p * n + m)
  exact eventually_fixed_of_equicontinuousAt (F := F) (x := x) (a := c) hq hz hE hC

/-- Dense nonrepetition obstructs equicontinuity wherever the
mark reaches a repelling cycle. -/
theorem not_equicontinuousAt_markedOrbit_of_repelling
    (hi : Dense {b : ℂ | Injective (fun n : ℕ ↦ (quadraticMap b)^[n] (g b))}) (hp : 0 < p)
    (hz : IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[m] (g c)))
    (hd : 1 < ‖deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[m] (g c))‖) :
    ¬EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b)) c := by
  intro he
  have hf := eventually_periodic_of_equicontinuousAt_markedOrbit hz hd he
  obtain ⟨b, hb, hbx⟩ := hi.inter_nhds_nonempty hf
  have : p + m = m := hb (show (quadraticMap b)^[p + m] (g b) = (quadraticMap b)^[m] (g b) by
    rw [iterate_add_apply]
    exact hbx)
  omega

end TopologyByExample
