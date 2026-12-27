/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachApproximation
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Tietze extension for separable Banach targets

Take successive approximations to the given map. The increments are
summably bounded on the closed set. Truncating them to the corresponding
balls makes the series converge uniformly on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BanachExtension

universe u

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem truncate {r : ℝ} (hr : 0 < r) :
    ∃ p : C(E, E), (∀ x, ‖p x‖ ≤ r) ∧ ∀ x, ‖x‖ ≤ r → p x = x := by
  have hp (x : E) : 0 < max r ‖x‖ := hr.trans_le (le_max_left _ _)
  have hc : Continuous fun x : E ↦ r / max r ‖x‖ :=
    continuous_const.div (continuous_const.max continuous_norm) fun x ↦ (hp x).ne'
  refine ⟨⟨_, hc.smul continuous_id⟩, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · change ‖(r / max r ‖x‖) • x‖ ≤ r
    have ht := (div_pos hr (hp x)).le
    rw [norm_smul, Real.norm_of_nonneg ht]
    exact (mul_le_mul_of_nonneg_left (le_max_right r ‖x‖) ht).trans_eq
      (div_mul_cancel₀ r (hp x).ne')
  change (r / max r ‖x‖) • x = x
  rw [max_eq_left hx, div_self hr.ne', one_smul]

/-- A separable real Banach space has the Tietze extension property
for normal source spaces, with no bound on the prescribed map. -/
theorem tietze (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [SeparableSpace E] : TietzeExtension.{u} E where
  exists_restrict_eq' {X} _ _ A hA f := by
    let b (n : ℕ) := ((1 : ℝ) / 2) ^ n
    have hp (n) : 0 < b n := pow_pos (by norm_num) n
    choose g hg using fun n ↦ approximate hA f (hp n)
    choose p hb he using fun n ↦ truncate (E := E) (add_pos (hp (n + 1)) (hp n))
    let d (n : ℕ) (x : X) := p n (g (n + 1) x - g n x)
    have hd (n : ℕ) (x : X) : ‖d n x‖ ≤ b (n + 1) + b n := hb n _
    have hs : Summable fun n ↦ b (n + 1) + b n :=
      ((summable_nat_add_iff 1).mpr summable_geometric_two).add summable_geometric_two
    have hc (n : ℕ) : Continuous (d n) :=
      (p n).continuous.comp ((g (n + 1)).continuous.sub (g n).continuous)
    have hsum := continuous_tsum hc hs hd
    refine ⟨⟨_, hsum.add (g 0).continuous⟩, ?_⟩
    ext a
    have hde (n : ℕ) : d n a = g (n + 1) a - g n a := by
      refine he n _ ?_
      rw [← dist_eq_norm]
      exact (dist_triangle_right _ _ (f a)).trans (add_le_add (hg _ a) (hg _ a))
    have ht : Tendsto (fun n ↦ g n a) atTop (𝓝 (f a)) := by
      exact tendsto_iff_dist_tendsto_zero.mpr
        (squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ hg n a)
          (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)))
    have hlim := (hs.of_norm_bounded (fun n ↦ hd n a)).hasSum.tendsto_sum_nat
    have hr (n : ℕ) : ∑ i ∈ Finset.range n, d i a = g n a - g 0 a := by
      simp_rw [hde]
      exact Finset.sum_range_sub (fun i ↦ g i a) n
    change (∑' n, d n a) + g 0 a = f a
    have htr : Tendsto (fun n ↦ g n a - g 0 a) atTop (𝓝 (∑' n, d n a)) := by
      simp_rw [hr] at hlim
      exact hlim
    rw [tendsto_nhds_unique htr (ht.sub tendsto_const_nhds), sub_add_cancel]

end TopologyByExample.BanachExtension
