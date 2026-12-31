/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointConesOnFlats
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Topology.Order.Lattice
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Uniform approximation by maps with finitely many affine rules

Take the lower envelope of cones based at a finite net in the
compact domain. A suitable slope makes faraway samples irrelevant
and uniform continuity controls the values at nearby samples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*} [Finite ι] [Nonempty ι]
local notation "V" => (ι → ℝ)

private theorem approximate_scalar_rules {K : Set V} (hk : IsCompact K)
    {a : V → ℝ} (ha : ContinuousOn a K) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : V → ℝ, Continuous p ∧ AffineRules p ∧ ∀ y ∈ K, dist (p y) (a y) < ε := by
  let := Fintype.ofFinite ι
  rcases K.eq_empty_or_nonempty with rfl | ⟨o, ho⟩
  · exact ⟨fun _ ↦ 0, continuous_const, .const _, fun _ h ↦ h.elim⟩
  obtain ⟨M, hM⟩ := hk.exists_bound_of_continuousOn ha
  have hm := (norm_nonneg _).trans (hM o ho)
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous ha) _ (half_pos hε)
  let L := (2 * M + 1) / δ
  have hL : 0 < L := by unfold L; positivity
  have hLδ : L * δ = 2 * M + 1 := div_mul_cancel₀ _ hδ.ne'
  let q (z y : V) := a z + L * dist y z
  have hq z : Continuous (q z) := by unfold q; fun_prop
  have hlo (y) (hy : y ∈ K) (z) (hz : z ∈ K) : a y - ε < q z y := by
    unfold q
    rcases lt_or_ge (dist y z) δ with h | h
    · have hd := hu y hy z hz h
      rw [Real.dist_eq, abs_lt] at hd
      linarith only [hd.2, hε, mul_nonneg hL.le (dist_nonneg (x := y) (y := z))]
    have h₁ := hM y hy
    have h₂ := hM z hz
    rw [Real.norm_eq_abs, abs_le] at h₁ h₂
    linarith only [h₁.2, h₂.1, hLδ, hε, mul_le_mul_of_nonneg_left h hL.le]
  obtain ⟨s, hs, hcov⟩ := hk.elim_nhds_subcover
    (fun z ↦ ball z (min δ (ε / 2 / L))) (fun _ _ ↦ ball_mem_nhds _ (by positivity))
  obtain ⟨z, hz, -⟩ := mem_iUnion₂.mp (hcov ho)
  have hn : s.Nonempty := ⟨z, hz⟩
  let p (y) := s.inf' hn (fun i ↦ q i y)
  refine ⟨p, Continuous.finset_inf'_apply (f := q) hn (fun i _ ↦ hq i),
    .cones s hn id a L, fun y hy ↦ ?_⟩
  rw [Real.dist_eq, abs_lt]
  constructor
  · obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_inf' hn fun j ↦ q j y
    change p y = q i y at he
    linarith only [he, hlo y hy i (hs i hi)]
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hcov hy)
  rw [mem_ball, lt_min_iff, lt_div_iff₀ hL] at h
  have hd := hu y hy i (hs i hi) h.1
  rw [Real.dist_eq, abs_lt] at hd
  have hp : p y ≤ a i + L * dist y i := Finset.inf'_le (fun z ↦ q z y) hi
  linarith only [hp, hd.1, h.2]

/-- A continuous map on a compact set admits arbitrarily close
approximations by continuous maps given by finite affine rules. -/
theorem approximate_affine_rules {K : Set V} (hk : IsCompact K) {J : Type*} [Fintype J]
    {a : V → J → ℝ} (ha : ContinuousOn a K) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : V → J → ℝ, Continuous p ∧ AffineRules p ∧
      ∀ y ∈ K, dist (p y) (a y) < ε := by
  choose q hq hf he using fun j ↦ approximate_scalar_rules hk (continuousOn_pi.mp ha j) hε
  exact ⟨fun y j ↦ q j y, continuous_pi hq, .pi hf,
    fun y hy ↦ (dist_pi_lt_iff hε).mpr (fun j ↦ he j y hy)⟩

end TopologyByExample.FixedPointIndex
