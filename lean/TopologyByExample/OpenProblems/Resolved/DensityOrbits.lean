/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Orbits of the density-one filter

An ultrafilter extending the density-one filter is precisely one which avoids the
density-zero ideal. Inverting the homeomorphism therefore identifies the two
formulations of the covering question on the remainder of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DensityOrbits

private def Full (A : Set ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 1 ≤ N ∧ ∀ n ≥ N,
    (1 - ε) * (n : ℝ) < ({k : ℕ | k < n ∧ k ∈ A}.ncard : ℝ)

private theorem full_compl (A : Set ℕ) :
    Full Aᶜ ↔
      Tendsto (fun n : ℕ ↦ ((A ∩ (Finset.range n : Set ℕ)).ncard : ℝ) / n) atTop (𝓝 0) := by
  have key (ε : ℝ) (n : ℕ) (hn : 1 ≤ n) :
      (1 - ε) * (n : ℝ) < ({k : ℕ | k < n ∧ k ∈ Aᶜ}.ncard : ℝ) ↔
      dist (((A ∩ (Finset.range n : Set ℕ)).ncard : ℝ) / n) 0 < ε := by
    have hpos : (0 : ℝ) < n := by exact_mod_cast hn
    let R : Set ℕ := Finset.range n
    have hcount : ((R ∩ A).ncard : ℝ) + ((R \ A).ncard : ℝ) = n := by
      have he := ncard_inter_add_ncard_sdiff_eq_ncard R A (Finset.finite_toSet _)
      have hr : R.ncard = n := by simp [R]
      exact_mod_cast he.trans hr
    have he : {k : ℕ | k < n ∧ k ∈ Aᶜ} = R \ A := by ext; simp [R]
    rw [he, inter_comm A, Real.dist_eq, sub_zero, abs_of_nonneg (by positivity),
      div_lt_iff₀ hpos]
    change _ ↔ ((R ∩ A).ncard : ℝ) < _
    constructor <;> intro hi <;> linarith
  rw [Metric.tendsto_atTop]
  constructor
  · intro h ε hε
    obtain ⟨N, hN, hh⟩ := h ε hε
    exact ⟨N, fun n hn ↦ (key ε n (hN.trans hn)).mp (hh n hn)⟩
  · intro h ε hε
    obtain ⟨N, hh⟩ := h ε hε
    exact ⟨max 1 N, le_max_left _ _, fun n hn ↦
      (key ε n ((le_max_left _ _).trans hn)).mpr (hh n ((le_max_right _ _).trans hn))⟩

/-- TBE-OP-4073 and TBE-OP-2602 ask the same orbit question. -/
public theorem op4073_iff_op2602 :
    Opit1SetTheoretic.HartVanMillDensityOnePsetAutohomeoCover ↔
    SpmAndArxivSurveys.HartVanMillCoveringRemainderByAutImagesFd := by
  constructor
  · intro h p
    obtain ⟨e, q, rfl, hq⟩ := h p
    refine ⟨e.symm, fun A hA ↦ ?_⟩
    rw [e.symm_apply_apply, ← Ultrafilter.compl_mem_iff_notMem]
    exact hq _ ((full_compl A).mpr hA)
  · intro h p
    obtain ⟨e, he⟩ := h p
    refine ⟨e.symm, e p, e.symm_apply_apply p, fun A hA ↦ ?_⟩
    apply Ultrafilter.compl_notMem_iff.mp
    exact he _ ((full_compl Aᶜ).mp (by rwa [compl_compl]))

end TopologyByExample.OpenProblems.Resolved.DensityOrbits
