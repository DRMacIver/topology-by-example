/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DoubleLimit.Cluster
public import TopologyByExample.OpenProblems.Resolved.DoubleLimit.Marks
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# Four obstructions to closed representations by countably compact groups

The grid group is countable, precompact and sequentially complete. In
fact it has no nontrivial convergent sequences. Its missing double limit
prevents a closed representation even by noncommutative factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubleLimit

open ArhangelskiiTkachenkoGroups2

theorem no_sequence : ¬ HasNontrivialConvergentSequence G := by
  intro h
  obtain ⟨v, x, hi, ht⟩ := h.out
  have h' : Tendsto (fun n ↦ x⁻¹ * v n) atTop (𝓝 1) := by
    simpa only [inv_mul_cancel] using (tendsto_const_nhds (x := x⁻¹)).mul ht
  obtain ⟨N, hN⟩ := eventually_atTop.mp (null_eventually _ h')
  have e : x⁻¹ * v N = x⁻¹ * v (N + 1) := (hN _ le_rfl).trans (hN _ (Nat.le_succ N)).symm
  exact (Nat.ne_of_lt (Nat.lt_succ_self _)) (hi (mul_left_cancel e))

theorem complete : IsSeqCompleteGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H _ _ q hH ht he v x hx
  have hs : Tendsto (fun n ↦ (v n)⁻¹ * v (n + 1)) atTop (𝓝 1) := by
    apply he.tendsto_nhds_iff.mpr
    simpa only [Function.comp_def, map_mul, map_inv, map_one, inv_mul_cancel] using
      hx.inv.mul (hx.comp (tendsto_add_atTop_nat 1))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (null_eventually _ hs)
  have eq (n : ℕ) (hn : N ≤ n) : v n = v N := by
    induction n, hn using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (inv_mul_eq_one.mp (hN n hn)).symm.trans ih
  exact ⟨v N, tendsto_nhds_unique_of_eventuallyEq tendsto_const_nhds hx
    ((eventually_ge_atTop N).mono fun n hn ↦ congrArg q (eq n hn).symm)⟩

/-- TBE-OP-1526 fails even for a countable Boolean group. -/
theorem op1526 : ¬ PrecompactNoConvSeqClosedInProductCountablyCompact := by
  intro h
  obtain ⟨ι, H, _, _, f, hH, hf⟩ := h G precompact inferInstance no_sequence
  exact obstruction hH f hf

/-- The abelian version of the same question, TBE-OP-1525. -/
theorem op1525 : ¬ PrecompactAbelianNoConvSeqClosedInProductCountablyCompact := by
  intro h
  obtain ⟨ι, H, _, _, f, hH, hf⟩ := h G precompact inferInstance no_sequence
  exact obstruction hH f hf

/-- Sequential completeness does not characterize class S. -/
theorem op1140 : ¬ PrecompactAbelianSeqCompleteIffClosedInProductCountablyCompact := by
  intro h
  obtain ⟨ι, H, _, _, f, hH, hf⟩ := (h G precompact inferInstance).mp complete
  exact obstruction hH f hf

/-- The failure persists with the cardinal bound in Question 29(ii). -/
theorem op2834 : ¬ Opit2Ch38To55.DikranjanShakhmatovPrecompactSeqCompleteCardLeCInClassS := by
  intro h
  have : Countable G := inferInstanceAs (Countable (Grid →₀ ZMod 2))
  obtain ⟨ι, H, _, _, hH, f, hf⟩ := h G precompact inferInstance complete
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum)
  exact obstruction hH f hf

end TopologyByExample.OpenProblems.Resolved.DoubleLimit
