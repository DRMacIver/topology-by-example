/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Dynamics.FixedPoints.Topology
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Complex.AbsMax

/-!
# Attracting limits in a holomorphic family

A nonstationary orbit converging to a fixed point forces its
multiplier to have modulus at most one. If the multiplier varies
holomorphically on a domain and the nonstationary parameters are
dense, a strict inequality anywhere is strict everywhere.
The maps themselves need only be differentiable at the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

/-- An orbit converging to a repelling fixed point must reach that point
in finite time. -/
theorem exists_iterate_eq_of_tendsto_of_one_lt_norm_deriv
    {𝕜 : Type*} [NontriviallyNormedField 𝕜] {f : 𝕜 → 𝕜} {x y d : 𝕜}
    (h : Tendsto (fun n : ℕ ↦ f^[n] x) atTop (𝓝 y))
    (hf : HasDerivAt f d y) (hd : 1 < ‖d‖) :
    ∃ n : ℕ, f^[n] x = y := by
  have hy : f y = y := isFixedPt_of_tendsto_iterate h hf.continuousAt
  by_contra! hn
  have h' : Tendsto (fun n : ℕ ↦ f^[n] x) atTop (𝓝[≠] y) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ h (Eventually.of_forall hn)
  have hg := (hasDerivAt_iff_tendsto_slope.mp hf).comp h'
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg.norm.eventually (lt_mem_nhds hd))
  have hm : ∀ n ≥ N, ‖f^[N] x - y‖ ≤ ‖f^[n] x - y‖ := by
    intro n hle
    induction n, hle using Nat.le_induction with
    | base => exact le_rfl
    | succ n hle ih =>
      have h1 := hN n hle
      rw [comp_apply, slope_def_field, hy, norm_div,
        lt_div_iff₀ (norm_sub_pos_iff.mpr (hn n)), one_mul] at h1
      rw [iterate_succ_apply']
      exact ih.trans h1.le
  have ht : Tendsto (fun n : ℕ ↦ ‖f^[n] x - y‖) atTop (𝓝 0) := by
    simpa using (h.sub_const y).norm
  exact (norm_sub_pos_iff.mpr (hn N)).not_ge (le_of_tendsto_of_tendsto
    tendsto_const_nhds ht (eventually_atTop.mpr ⟨N, hm⟩))

/-- In a family with a holomorphic multiplier at the limit of the
marked orbits, attraction propagates through a domain if parameters
where the orbit never stabilises are dense. -/
theorem norm_lt_one_of_tendsto_iterate_of_dense {U D : Set ℂ}
    {f : ℂ → ℂ → ℂ} {x g m : ℂ → ℂ} {a : ℂ}
    (ho : IsOpen U) (hu : IsPreconnected U) (ha : a ∈ U)
    (hd : Dense D) (hne : ∀ c ∈ U ∩ D, ∀ n : ℕ, (f c)^[n + 1] (x c) ≠ (f c)^[n] (x c))
    (ht : ∀ c ∈ U, Tendsto (fun n : ℕ ↦ (f c)^[n] (x c)) atTop (𝓝 (g c)))
    (hf : ∀ c ∈ U, HasDerivAt (f c) (m c) (g c)) (hm : DifferentiableOn ℂ m U)
    (hat : ‖m a‖ < 1) : ∀ c ∈ U, ‖m c‖ < 1 := by
  have hle : ∀ c ∈ U, ‖m c‖ ≤ 1 := by
    intro c hc
    by_contra! h
    have hn := ho.mem_nhds hc
    obtain ⟨b, ⟨hb, hmb⟩, hdb⟩ := mem_closure_iff_nhds.mp (hd c) _
      (inter_mem hn ((hm.continuousOn.continuousAt hn).norm.eventually (lt_mem_nhds h)))
    obtain ⟨n, hbn⟩ := exists_iterate_eq_of_tendsto_of_one_lt_norm_deriv
      (ht b hb) (hf b hb) hmb
    apply hne b ⟨hb, hdb⟩ n
    rw [iterate_succ_apply', hbn]
    exact isFixedPt_of_tendsto_iterate (ht b hb) (hf b hb).continuousAt
  intro c hc
  refine (hle c hc).lt_of_ne fun he ↦ ?_
  have heq : ‖m a‖ = ‖m c‖ := Complex.norm_eqOn_of_isPreconnected_of_isMaxOn
    hu ho hm hc (fun b hb ↦ (hle b hb).trans he.ge) ha
  exact hat.ne (heq.trans he)

end TopologyByExample
