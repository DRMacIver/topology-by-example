/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipHomology
public import TopologyByExample.Theorems.ProjectionEuler

/-!
# Euler characteristic after adjoining a cocountable point

The extra singleton path component contributes one to the rational Euler characteristic.
It also leaves failure of finite generation of total integral homology unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CountableTip

open IndependentProjection

variable {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X]

/-- The original homology is a direct summand, so failure of finite generation persists. -/
theorem not_fgHomology (h : ¬ FinitelyGeneratedHomologySpace X) :
    ¬ FinitelyGeneratedHomologySpace (Space X) := by
  intro hs
  obtain ⟨N, hN⟩ := hs.bounded
  suffices hg : FinitelyGeneratedHomologySpace (({tip} : Set (Space X)) ⊕ X) from
    h (CWComplexes.sum_finitelyGeneratedHomology_iff.mp hg).2
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (homologyEquiv ℤ n).toEquiv.subsingleton
  · have := hs.fg n
    exact Module.Finite.equiv (homologyEquiv ℤ n).symm

private theorem point_euler (Y : Type) [TopologicalSpace Y] [ContractibleSpace Y] :
    HasEuler Y 1 := by
  let e := pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)
  refine ⟨1, fun _ hn ↦ contractible_singularHomology_subsingleton ℚ hn, ?_, ?_⟩
  · rintro (_ | n)
    · exact Module.Finite.equiv e.symm
    · have := contractible_singularHomology_subsingleton ℚ (X := Y) (Nat.succ_pos n)
      infer_instance
  · rw [Finset.sum_range_one, e.finrank_eq, Module.finrank_self, pow_zero, Nat.cast_one, one_mul]

/-- Adjoining the new point increases the rational Euler characteristic by one. -/
theorem euler_add_one {z : ℤ} (h : HasEuler X z) : HasEuler (Space X) (z + 1) := by
  rw [add_comm]
  obtain ⟨N, hv, hf, he⟩ := (point_euler ({tip} : Set (Space X))).sum h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (homologyEquiv ℚ n).toEquiv.symm.subsingleton
  · have := hf n
    exact Module.Finite.equiv (homologyEquiv ℚ n)
  · rw [← he]
    apply Finset.sum_congr rfl
    intro n _
    rw [(homologyEquiv (X := X) ℚ n).finrank_eq]

/-- Starting at Euler characteristic two gives Euler characteristic three. -/
theorem euler (h : HasEuler X 2) : HasEuler (Space X) 3 := euler_add_one h

end TopologyByExample.CountableTip
