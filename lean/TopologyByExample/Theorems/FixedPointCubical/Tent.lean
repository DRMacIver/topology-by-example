/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleNorm
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Cubical tents over a compact subset of an open region

A finite maximum of conical tents for the maximum norm gives a
finite affine cutoff between arbitrary nested sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Adjustment

variable {ι : Type*} [Finite ι] {K O : Set (ι → ℝ)} {v : ι → ℝ}

/-- A compactly supported continuous finite affine function majorizing a constant on `K`. -/
theorem tent (hk : IsCompact K) (ho : IsOpen O) (hs : K ⊆ O) {c : ℝ} (hc : 0 ≤ c) :
    ∃ b : (ι → ℝ) → ℝ, Continuous b ∧ Rules univ b ∧ (∀ x, 0 ≤ b x) ∧
      (∀ x ∈ K, c ≤ b x) ∧ ∃ L ⊆ O, IsCompact L ∧ ∀ x ∉ L, b x = 0 := by
  let := Fintype.ofFinite ι
  refine hk.induction_on ?_ ?_ ?_ ?_
  · exact ⟨fun _ ↦ 0, continuous_const, .const _ _, fun _ ↦ le_rfl,
      fun _ h ↦ False.elim h, ∅, empty_subset _, isCompact_empty, fun _ _ ↦ rfl⟩
  · rintro s t h ⟨b, hb, hr, hb', ht, hl⟩
    exact ⟨b, hb, hr, hb', fun x hx ↦ ht x (h hx), hl⟩
  · rintro s t ⟨b, hb, hr, hb', hu, L, hl, hc, hf⟩ ⟨d, hd, hr', -, hv, M, hm, hM, hg⟩
    refine ⟨fun x ↦ max (b x) (d x), hb.max hd, hr.maximum hr', fun x ↦
      le_max_of_le_left (hb' x), ?_, L ∪ M, union_subset hl hm, hc.union hM, fun x hx ↦ ?_⟩
    · intro x hx
      exact hx.elim (fun h ↦ le_max_of_le_left (hu x h)) (fun h ↦ le_max_of_le_right (hv x h))
    · dsimp only
      rw [hf x (fun h ↦ hx (.inl h)), hg x (fun h ↦ hx (.inr h)), max_self]
  · intro x hx
    obtain ⟨r, hr, hb⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds (hs hx))
    let a := (c + c) / r
    have ha : 0 ≤ a := div_nonneg (add_nonneg hc hc) hr.le
    refine ⟨ball x (r / 2), mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ (half_pos hr)),
      fun y ↦ a * max 0 (r - ‖y - x‖), by fun_prop, ?_, fun y ↦ mul_nonneg ha
        (le_max_left _ _), fun y hy ↦ ?_, closedBall x r, hb, isCompact_closedBall _ _,
      fun y hy ↦ ?_⟩
    · exact Rules.mul a ((Rules.const _ 0).maximum ((Rules.const _ r).sub
        ((Rules.identity _).sub (Rules.const _ x)).sup_norm))
    · rw [mem_ball, dist_eq_norm] at hy
      have e : c = a * (r / 2) := by
        unfold a
        rw [← mul_div_assoc, div_mul_cancel₀ _ hr.ne']
        ring
      exact e.le.trans (mul_le_mul_of_nonneg_left (le_max_of_le_right (by linarith)) ha)
    · rw [mem_closedBall, dist_eq_norm] at hy
      dsimp only
      rw [max_eq_left (sub_nonpos.mpr (not_le.mp hy).le), mul_zero]

end Adjustment

end TopologyByExample.FixedPointIndex.Cubical
