/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Changes
import Mathlib.Analysis.Real.Cardinality

/-!
# A common type for the tests

Use one set of coordinates for the root and a second for the enumerated
petals. After thinning, the continuous functions read in these coordinates
are the same, as are the prescribed values on the root rows and the matrix
on the petals. A cross realization therefore matches every required value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

open Cardinal

private theorem functions_small {A B : Type} [Countable A] (h : #B ≤ 𝔠) :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left continuum_ne_zero
    mk_le_aleph0).trans continuum_power_aleph0.le)

/-- A continuous function on a countable cube is determined by countably many values. -/
private theorem thin_cube {A : Type} [Countable A] {T : Set Index} (ht : #T = L)
    (H : Index → (A → I) → ℝ) (hc : ∀ i, Continuous (H i)) :
    ∃ S ⊆ T, #S = L ∧ ∀ i ∈ S, ∀ j ∈ S, H i = H j := by
  obtain ⟨z, hz⟩ := exists_dense_seq (A → I)
  obtain ⟨_, h⟩ := thin ht (fun i ↦ H i ∘ z)
    ((functions_small mk_real.le).trans_lt continuum_lt_L)
  refine ⟨_, inter_subset_left, h, fun i hi j hj ↦ hz.equalizer (hc i) (hc j) ?_⟩
  exact Eq.trans hi.2 (Eq.symm hj.2)

variable {A : Type}

/-- Extend values from a tuple of distinct indices by zero elsewhere. -/
private noncomputable def fill (b : A → Index) (z : A → I) (k : Index) : I := by
  classical
  exact if h : k ∈ range b then z h.choose else 0

private theorem continuous_fill (b : A → Index) : Continuous (fill b) := by
  classical
  refine continuous_pi fun k ↦ ?_
  by_cases h : k ∈ range b
  · simp only [fill, dite_eq_left h]
    exact continuous_apply _
  simp only [fill, dite_eq_right h, continuous_const]

private theorem fill_eq (b : A → Index) (z : Cube) :
    EqOn (fill b (z ∘ b)) z (range b) := by
  intro k hk
  rw [fill, dite_eq_left hk]
  exact congrArg z hk.choose_spec

/-- Two tests agree across their supports after applying the strong coloring. -/
theorem match_tests {x : Index → Cube} (hx : RowData x) (w : ∀ i, Test x i) :
    ∃ i j, ∀ k ∈ (w i).U, (w j).f (x k) = (w i).f ((w i).y k) := by
  classical
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hm⟩ :=
    hx.patterns (fun i ↦ (w i).U) (fun i ↦ (w i).count) (fun i ↦ (w i).self)
  have := hr.to_subtype
  let b : Index → R ⊕ P → Index := fun i ↦ Sum.elim Subtype.val (a i)
  let H (i : Index) := (w i).f ∘ fill (b i)
  have he (i : Index) (hi : i ∈ T) (z : Cube) : H i (z ∘ b i) = (w i).f z := by
    refine (w i).control _ _ ((fill_eq _ _).mono ?_)
    rw [(ha i hi).1]
    rintro k (hk | ⟨s, rfl⟩)
    · exact ⟨Sum.inl ⟨k, hk⟩, rfl⟩
    · exact ⟨Sum.inr s, rfl⟩
  obtain ⟨S, hs, hS, hH⟩ := thin_cube ht H fun i ↦
    (w i).cont.comp (continuous_fill (b i))
  -- Fix the values on the root rows.
  let root (i : Index) (r : R) := (w i).f (x r)
  obtain ⟨v, hv⟩ := thin hS root ((functions_small mk_real.le).trans_lt continuum_lt_L)
  -- On the petal, only the matrix of the modified rows is needed.
  let matrix (i : Index) (s t : P) := (w i).y (a i s) (a i t)
  obtain ⟨m, hm'⟩ := thin hv matrix
    ((functions_small (functions_small mk_unitInterval.le)).trans_lt continuum_lt_L)
  obtain ⟨i, hi, j, hj, -, hcross⟩ :=
    hm _ ((inter_subset_left.trans inter_subset_left).trans hs) hm' m
  have hit := hs hi.1.1
  have hjt := hs hj.1.1
  have him : matrix i = m := hi.2
  have hiv : root i = v := hi.1.2
  have hjv : root j = v := hj.1.2
  refine ⟨i, j, ?_⟩
  rw [(ha i hit).1]
  rintro k (hk | ⟨s, rfl⟩)
  · rw [(w i).rows k (hR i hit k hk)]
    exact congrFun (hjv.trans hiv.symm) ⟨k, hk⟩
  rw [← he j hjt, ← he i hit, hH j hj.1.1 i hi.1.1]
  apply congrArg (H i)
  funext t
  cases t with
  | inl r => exact ((w i).columns _ (hR i hit r r.property)).symm
  | inr t => exact (hcross s t).2.trans (congrFun (congrFun him s) t).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
