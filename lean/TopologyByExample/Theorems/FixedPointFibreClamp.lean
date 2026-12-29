/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith

/-!
# A bounded monotone motion along real fibres

Clamp a prescribed value to an interval about the current point.
The radius tapers with distance from the given set at speed one,
so both ends of the interval are nondecreasing along each fibre.
The resulting maps preserve order even when many prescribed
values must be handled over a single base point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {Z : Type} [MetricSpace Z]

/-- Clamp c to the interval of radius a at each point of K, tapering
the radius to zero outside the a-neighbourhood of K. -/
theorem fibre_clamp {K : Set (ℝ × Z)} (hk : K.Nonempty)
    {a : ℝ} (ha : 0 < a) {c : Z → ℝ} (hc : Continuous c) :
    ∃ g : ℝ × Z → ℝ, Continuous g ∧
      (∀ z, Monotone (fun r ↦ g (r, z))) ∧
      (∀ p, dist (g p) p.1 ≤ a) ∧ (∀ p ∉ thickening a K, g p = p.1) ∧
      ∀ p ∈ K, ∀ v, dist v p.1 ≤ a → v ≤ c p.2 → v ≤ g p ∧ g p ≤ c p.2 := by
  let α (p : ℝ × Z) := max (a - infDist p K) 0
  have hα : Continuous α := (continuous_const.sub (continuous_infDist_pt K)).max continuous_const
  have hα₀ p : 0 ≤ α p := le_max_right _ _
  have hα₁ p : α p ≤ a := max_le (sub_le_self _ infDist_nonneg) ha.le
  have hαd p q : |α p - α q| ≤ dist p q := by
    apply (abs_max_sub_max_le_abs _ _ _).trans
    rw [sub_sub_sub_cancel_left, abs_sub_comm]
    exact (Real.dist_eq _ _).ge.trans
      (by simpa using (lipschitz_infDist_pt K).dist_le_mul p q)
  let g (p : ℝ × Z) := max (p.1 - α p) (min (p.1 + α p) (c p.2))
  have hlo p : p.1 - α p ≤ g p := le_max_left _ _
  have hhi p : g p ≤ p.1 + α p := max_le
    ((sub_le_self _ (hα₀ _)).trans (le_add_of_nonneg_right (hα₀ _))) (min_le_left _ _)
  refine ⟨g, (continuous_fst.sub hα).max ((continuous_fst.add hα).min (hc.comp continuous_snd)),
    fun z r s hrs ↦ ?_, fun p ↦ ?_, fun p hp ↦ ?_, fun p hp v hv hc' ↦ ?_⟩
  · have h := hαd (r, z) (s, z)
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
      abs_sub_comm r s, abs_of_nonneg (sub_nonneg.mpr hrs), abs_le] at h
    exact max_le_max (show r - α (r, z) ≤ s - α (s, z) by linarith only [h.1])
      (min_le_min (show r + α (r, z) ≤ s + α (s, z) by linarith only [h.2]) le_rfl)
  · rw [Real.dist_eq, abs_le]
    constructor <;> linarith only [hlo p, hhi p, hα₁ p]
  · have hd : a ≤ infDist p K := not_lt.mp (mt (mem_thickening_iff_infDist_lt hk).mpr hp)
    have hz : α p = 0 := max_eq_right (sub_nonpos.mpr hd)
    linarith only [hhi p, hlo p, hz]
  have heq : α p = a := by simp [α, infDist_zero_of_mem hp, max_eq_left ha.le]
  have hv' := abs_le.mp (Real.dist_eq _ _ ▸ hv : |v - p.1| ≤ a)
  unfold g
  rw [heq]
  exact ⟨le_max_of_le_right (le_min (by linarith only [hv'.2]) hc'),
    max_le (by linarith only [hv'.1, hc']) (min_le_right _ _)⟩

end TopologyByExample.FixedPointIndex
