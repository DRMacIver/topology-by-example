/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Theorems.FrechetSequentialSets
public import TopologyByExample.Theorems.SmallClasses

/-!
# Separation and the Fréchet property in the matrix spaces

The corner is the only nonisolated point. Admissible sets test
neighbourhoods there and supply convergent sequences from arbitrary
sets whose closure contains it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Matrix

variable (p : Plan)

/-- Singletons are closed, since one deletion preserves all the tests. -/
theorem t1 : T1Space (Point p) := by
  refine ⟨fun {x} ↦ isOpen_compl_iff.mp ?_⟩
  intro _ A _
  exact (finite_singleton x).subset fun y hy ↦ not_not.mp hy.2

/-- Neighbourhoods of the corner almost contain every row. -/
theorem almostDiscrete : AlmostDiscreteSpace (Point p) := by
  have ha : Avoids (tests p) (row 1) := by
    classical
    unfold tests
    split
    · rename_i h
      exact (exists_tests p h).choose_spec.1 _
    exact fun B hb ↦ (notMem_empty B hb).elim
  refine ⟨(⟨0, 0⟩ : D), fun ho ↦ ?_, fun x hx h ↦ (hx (Eq.symm h)).elim⟩
  have hf := ho rfl _ ha
  exact infinite_range_of_injective
    (Prod.mk_right_injective 1 : Injective (fun n : ℕ ↦ (1, n))) (hf.subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨rfl, fun e ↦ one_ne_zero (congrArg Prod.fst (mem_singleton_iff.mp e))⟩))

/-- The neighbourhood tests also give the Fréchet–Urysohn property. -/
theorem frechet : FrechetUrysohnSpace (Point p) :=
  frechet_of_converging_sets ((0, 0) : D) (Avoids (tests p)) fun _ ↦ Iff.rfl

end TopologyByExample.Alpha.Matrix
