/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedProjection

/-!
# Finite control of interval constraints

When a tail of the constraints is suppressed, the allowed intervals
have continuously varying endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

local notation "B" => X × (ℕ → I)

/-- Initial lower bound. -/
def low (N : ℕ) (b : B) (j : J) :=
  (Finset.range N).sup fun n ↦ T.lo j n b.1 * T.G.g j n b.2

/-- Initial upper bound. -/
def high (N : ℕ) (b : B) (j : J) :=
  (Finset.range N).inf fun n ↦ σ (T.hi j n b.1 * T.G.g j n b.2)

/-- Clamp to the interval defined by the first N constraints. -/
def trim (N : ℕ) (b : B) (j : J) (z : I) := max (T.low N b j) (min (T.high N b j) z)

/-- A finite clamp varies continuously with both the base and the parameter. -/
theorem cont_trim (N : ℕ) (j : J) :
    Continuous (fun p : B × I ↦ T.trim N p.1 j p.2) := by
  have hl : Continuous (fun b : B ↦ T.low N b j) :=
    Continuous.finset_sup_apply (f := fun n (b : B) ↦ T.lo j n b.1 * T.G.g j n b.2)
      (fun _ _ ↦ by fun_prop)
  have hh : Continuous (fun b : B ↦ T.high N b j) :=
    Continuous.finset_inf_apply (f := fun n (b : B) ↦ σ (T.hi j n b.1 * T.G.g j n b.2))
      (fun _ _ ↦ unitInterval.continuous_symm.comp (by fun_prop))
  exact (hl.comp continuous_fst).max ((hh.comp continuous_fst).min continuous_snd)

private theorem inside (N : ℕ) (b : B) (j : J) :
    T.low N b j ≤ T.lower b j ∧ T.upper b j ≤ T.high N b j :=
  ⟨Finset.sup_le fun n _ ↦ le_iSup (fun i ↦ T.lo j i b.1 * T.G.g j i b.2) n,
    Finset.le_inf fun n _ ↦ iInf_le (fun i ↦ σ (T.hi j i b.1 * T.G.g j i b.2)) n⟩

/-- Clamping does not change an allowed value. -/
theorem trim_eq (N : ℕ) (b : B) (j : J) (z : I) (h : T.allowed b.1 b.2 j z) :
    T.trim N b j z = z := by
  obtain ⟨hl, hh⟩ := (T.allowed_iff b j z).mp h
  obtain ⟨hl', hh'⟩ := T.inside N b j
  rw [trim, min_eq_right (hh.trans hh'), max_eq_right (hl'.trans hl)]

/-- In the region where a tail vanishes the two clamps agree. -/
theorem clamp_eq_trim (N : ℕ) (b : B) (j : J) (z : I) (h : ∀ n ≥ N, T.G.g j n b.2 = 0) :
    T.clamp b j z = T.trim N b j z := by
  obtain ⟨hl, hh⟩ := T.inside N b j
  have hl' : T.lower b j ≤ T.low N b j := by
    refine iSup_le fun n ↦ ?_
    by_cases hn : n < N
    · exact Finset.le_sup (f := fun i ↦ T.lo j i b.1 * T.G.g j i b.2) (Finset.mem_range.mpr hn)
    rw [h n (le_of_not_gt hn), mul_zero]
    exact bot_le
  have hh' : T.high N b j ≤ T.upper b j := by
    refine le_iInf fun n ↦ ?_
    by_cases hn : n < N
    · exact Finset.inf_le (f := fun i ↦ σ (T.hi j i b.1 * T.G.g j i b.2))
        (Finset.mem_range.mpr hn)
    rw [h n (le_of_not_gt hn), mul_zero, unitInterval.symm_zero]
    exact le_top
  rw [clamp, le_antisymm hl' hl, le_antisymm hh hh', trim]

/-- Moving to smaller multipliers preserves allowed values. -/
theorem weaken {x : X} {s t : ℕ → I} {j : J} {z : I}
    (h : T.allowed x s j z) (ht : ∀ n, T.G.g j n t ≤ T.G.g j n s) : T.allowed x t j z :=
  fun n ↦ ⟨(mul_le_mul_of_nonneg_left (Subtype.coe_le_coe.mpr (ht n))
    (T.lo j n x).property.1).trans (h n).1,
    (mul_le_mul_of_nonneg_left (Subtype.coe_le_coe.mpr (ht n))
      (T.hi j n x).property.1).trans (h n).2⟩

end TopologyByExample.Gated.Tests
