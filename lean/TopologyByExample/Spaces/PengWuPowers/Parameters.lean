/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Spaces.PengWuPowers.Base

/-!
# Independent phases for the Peng–Wu power threshold

Use disjoint coordinates from the independent family for the row frequencies and column
phases. A frequency cannot make two differently indexed column phases agree modulo one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open Cardinal PengWu

/-- Each row has n independent frequencies and each column its own phase. -/
def slots (n : ℕ) : (Ω × Option (Fin n)) ↪ Ω :=
  Classical.choice (show #(Ω × Option (Fin n)) ≤ #Ω from by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact mul_le_of_le (aleph0_le_aleph 1) le_rfl
      (mk_le_aleph0.trans (aleph0_le_aleph 1)))

/-- Frequency of the r-th oscillating term on row a. -/
def freq (n : ℕ) (a : Ω) (r : Fin n) : ℝ := theta (slots n (a, some r))

/-- Phase added by a column. -/
def phase (n : ℕ) (b : Ω) : ℝ := theta (slots n (b, none))

variable {n k : ℕ}

theorem freq_independent {a : Fin k → Ω} (ha : Function.Injective a) :
    LinearIndependent ℤ (fun i : Fin k × Fin n ↦ (freq n (a i.1) i.2 : UnitAddCircle)) := by
  refine theta_independent.comp (fun i : Fin k × Fin n ↦ slots n (a i.1, some i.2)) ?_
  intro i j h
  have e := slots n |>.injective h
  exact Prod.ext (ha (congrArg Prod.fst e)) (Option.some.inj (congrArg Prod.snd e))

theorem freq_independent_row (a : Ω) :
    LinearIndependent ℤ (fun i : Fin n ↦ (freq n a i : UnitAddCircle)) := by
  refine theta_independent.comp (fun i ↦ slots n (a, some i)) ?_
  intro i j h
  exact Option.some.inj (congrArg Prod.snd ((slots n).injective h))

theorem phase_distinct (a : Ω) (r : Fin n) {b c : Ω} (h : b ≠ c) (p q : ℤ) :
    Int.fract (-(freq n a r * p + phase n b) + (freq n a r * q + phase n c)) ≠ 0 := by
  intro he
  obtain ⟨m, hm⟩ := Int.fract_eq_zero_iff.mp he
  let s : Set Ω := {slots n (a, some r), slots n (b, none)}
  have hc : slots n (c, none) ∉ s := by
    simp [s, (slots n).injective.eq_iff, h.symm]
  apply theta_independent.notMem_span_image hc
  let M := Submodule.span ℤ ((fun i ↦ (theta i : UnitAddCircle)) '' s)
  have hr : (freq n a r : UnitAddCircle) ∈ M :=
    Submodule.subset_span (mem_image_of_mem _ (mem_insert _ _))
  have hb : (phase n b : UnitAddCircle) ∈ M :=
    Submodule.subset_span (mem_image_of_mem _ (mem_insert_of_mem _ rfl))
  have eq : (phase n c : UnitAddCircle) =
      (p - q) • (freq n a r : UnitAddCircle) + (phase n b : UnitAddCircle) := by
    rw [← AddCircle.coe_zsmul, ← AddCircle.coe_add, zsmul_eq_mul]
    have ht : (0 : UnitAddCircle) = (m : ℝ) := by
      exact ((AddCircle.coe_eq_zero_iff _).mpr ⟨m, by rw [zsmul_one]⟩).symm
    rw [← sub_zero (phase n c : UnitAddCircle), ht, ← AddCircle.coe_sub]
    congr 1
    push_cast
    linarith
  change (phase n c : UnitAddCircle) ∈ M
  exact eq.symm ▸ M.add_mem (M.smul_mem (p - q) hr) hb

/-- Phase corresponding to the first oscillation count. -/
def startPhase (n : ℕ) (a b : Ω) : Fin n → ℝ := fun r ↦ freq n a r * PengWu.count a b

/-- Reduction modulo one in the finite torus. -/
def reduce (x : Fin n → ℝ) : Fin n → UnitAddCircle := fun i ↦ (x i : UnitAddCircle)

end TopologyByExample.PengWuPowers
