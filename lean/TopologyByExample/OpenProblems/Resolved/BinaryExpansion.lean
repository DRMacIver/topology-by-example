/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Real.OfDigits

/-!
# Binary expansions and nowhere dense sets

The map sending a binary sequence to the number in the unit interval which it expands is
continuous, and the preimage of a closed nowhere dense set is nowhere dense, since each cylinder
is mapped onto a nondegenerate interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinSubspaces

/-- The bit as a binary digit. -/
def digit (b : Bool) : Fin 2 := if b then 1 else 0

private theorem exists_digit (d : Fin 2) : ∃ b, digit b = d := by
  fin_cases d
  · exact ⟨false, rfl⟩
  · exact ⟨true, rfl⟩

/-- The number in the unit interval with a given binary expansion. -/
noncomputable def expand (x : ℕ → Bool) : unitInterval :=
  ⟨Real.ofDigits fun n ↦ digit (x n), Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

theorem continuous_expand : Continuous expand :=
  (Real.continuous_ofDigits.comp (continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := digit)).comp (continuous_apply n))).subtype_mk _

/-- A cylinder is mapped onto an interval. -/
theorem exists_expand (x : ℕ → Bool) (n : ℕ) : ∃ a : ℝ, 0 ≤ a ∧ a + (2 ^ n)⁻¹ ≤ 1 ∧
    ∀ y : unitInterval, a ≤ y → (y : ℝ) ≤ a + (2 ^ n)⁻¹ → ∃ z ∈ PiNat.cylinder x n,
      expand z = y := by
  let a : ℝ := ∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun n ↦ digit (x n)) i
  have hpos : (0 : ℝ) < 2 ^ n := by positivity
  have key (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : ∃ z ∈ PiNat.cylinder x n,
      (expand z : ℝ) = a + (2 ^ n)⁻¹ * t := by
    obtain ⟨d, -, hd⟩ := Real.ofDigits_SurjOn one_lt_two ht
    choose b hb using fun i ↦ exists_digit (d i)
    refine ⟨fun i ↦ if i < n then x i else b (i - n), fun i hi ↦ ite_eq_left hi, ?_⟩
    change Real.ofDigits _ = _
    rw [Real.ofDigits_eq_sum_add_ofDigits _ n, ← hd]
    congr 1
    · exact Finset.sum_congr rfl fun i hi ↦ by
        simp [Real.ofDigitsTerm, Finset.mem_range.1 hi]
    · simp [hb]
  refine ⟨a, Finset.sum_nonneg fun i _ ↦ Real.ofDigitsTerm_nonneg, ?_, fun y hy hy' ↦ ?_⟩
  · obtain ⟨z, -, hz⟩ := key 1 (by simp)
    rw [mul_one] at hz
    exact hz ▸ (expand z).property.2
  · obtain ⟨z, hz, h⟩ := key (2 ^ n * (y - a)) ⟨mul_nonneg hpos.le (sub_nonneg.2 hy), by
      rw [← sub_le_iff_le_add', ← one_div, le_div_iff₀ hpos] at hy'
      linarith⟩
    refine ⟨z, hz, Subtype.ext ?_⟩
    rw [h, inv_mul_cancel_left₀ hpos.ne', add_sub_cancel]

/-- Preimages of closed nowhere dense sets under the expansion map are nowhere dense. -/
theorem isNowhereDense_preimage {F : Set unitInterval} (hF : IsClosed F)
    (hn : IsNowhereDense F) : IsNowhereDense (expand ⁻¹' F) := by
  rw [(hF.preimage continuous_expand).isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨_, ⟨y, n, rfl⟩, hxy, hy⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx
      isOpen_interior
  rw [← PiNat.mem_cylinder_iff_eq.1 hxy] at hy
  obtain ⟨a, ha, ha', h⟩ := exists_expand x n
  have hpos : (0 : ℝ) < (2 ^ n)⁻¹ := by positivity
  have hsub : {y : unitInterval | a < y ∧ (y : ℝ) < a + (2 ^ n)⁻¹} ⊆ interior F :=
    interior_maximal (fun y hy' ↦ by
      obtain ⟨z, hz, rfl⟩ := h y hy'.1.le hy'.2.le
      exact interior_subset (s := expand ⁻¹' F) (hy hz))
      ((isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const))
  rw [hF.isNowhereDense_iff.1 hn] at hsub
  exact hsub (a := ⟨a + (2 ^ n)⁻¹ / 2, by constructor <;> linarith⟩)
    ⟨by change a < a + _; linarith, by change a + _ < _; linarith⟩

end TopologyByExample.OpenProblems.Resolved.EberleinSubspaces
