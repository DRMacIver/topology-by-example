/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteDensity
public import TopologyByExample.Theorems.DiscreteNaturalsPower

/-!
# Countable supports for open sets up to closure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open DiscreteNaturalsPower

variable {I : Type}

/-- If a point agrees with a member of an open set on the countable
coordinates of a dense collection of cylinders, it lies in the closure. -/
theorem support [SeparableSpace (I → ℕ)] {U : Set (I → ℕ)} (hu : IsOpen U) :
    ∃ S : Set I, S.Countable ∧ ∀ x ∈ U, ∀ y, EqOn x y S → y ∈ closure U := by
  classical
  obtain ⟨d, hd⟩ := exists_dense_seq (I → ℕ)
  let A := {n : ℕ // d n ∈ U}
  choose F hF using fun n : A ↦ exists_cylinder hu n.property
  let S := ⋃ n : A, (F n : Set I)
  refine ⟨S, countable_iUnion fun n ↦ (F n).finite_toSet.countable, ?_⟩
  intro x hx y he
  rw [mem_closure_iff]
  intro V hv hy
  obtain ⟨E, heV⟩ := exists_cylinder hv hy
  obtain ⟨n, hn⟩ := hd.exists_mem_open
    (hu.inter (isOpen_cylinder x E)) ⟨x, hx, mem_cylinder x E⟩
  let t : A := ⟨n, hn.1⟩
  let z := S.piecewise (d n) y
  refine ⟨z, heV ?_, hF t ?_⟩
  · rw [mem_cylinder_iff]
    intro i hi
    by_cases h : i ∈ S
    · exact (piecewise_eq_of_mem S (d n) y h).trans ((mem_cylinder_iff.mp hn.2 i hi).trans (he h))
    exact piecewise_eq_of_notMem S (d n) y h
  · rw [mem_cylinder_iff]
    intro i hi
    exact piecewise_eq_of_mem S (d n) y (mem_iUnion.mpr ⟨t, hi⟩)

end TopologyByExample.WideDiscrete
