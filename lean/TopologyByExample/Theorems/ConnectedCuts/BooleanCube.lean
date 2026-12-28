/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Moments
public import Mathlib.Data.Finset.Powerset

/-!
# Identifying the Boolean cube with finite subsets

The support of a binary vector determines it. Under this identification,
an initial subspace corresponds to all subsets of the initial segment
and the monomial indexed by a set tests containment of that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- The binary vector with a prescribed finite support. -/
def vector (s : Finset ℕ) : V where
  support := s
  toFun i := if i ∈ s then 1 else 0
  mem_support_toFun := by
    intro i
    by_cases h : i ∈ s <;> simp [h]

theorem vector_support (x : V) : vector x.support = x := by
  ext i
  change (if i ∈ x.support then (1 : Scalar) else 0) = x i
  rcases bit_cases (x i) with he | he <;> simp [Finsupp.mem_support_iff, he]

theorem support_vector (s : Finset ℕ) : (vector s).support = s := rfl

theorem vector_injective : Injective vector := Function.LeftInverse.injective support_vector

theorem support_injective : Injective (fun x : V ↦ x.support) :=
  Function.LeftInverse.injective vector_support

open Classical in
theorem initial_eq_cube (n : ℕ) :
    (initial n).property.toFinset = (Finset.range n).powerset.image vector := by
  ext x
  rw [Set.Finite.mem_toFinset, Finset.mem_image]
  constructor
  · exact fun h ↦ ⟨x.support, Finset.mem_powerset.mpr (mem_block_iff.mp h), vector_support x⟩
  · rintro ⟨s, hs, rfl⟩
    exact mem_block_iff.mpr (Finset.mem_powerset.mp hs)

theorem stage_cube (n : ℕ) (s : Finset ℕ) (f : Full) :
    atStage n s f =
      ∑ t ∈ (Finset.range n).powerset, if s ⊆ t then f (vector t) else 0 := by
  classical
  rw [atStage, sumOn_apply, initial_eq_cube, Finset.sum_image vector_injective.injOn]
  refine Finset.sum_congr rfl fun t _ ↦ ?_
  rw [mono_eq, support_vector]
  by_cases h : s ⊆ t <;> simp [h]

theorem stage_outside {s : Finset ℕ} {n : ℕ} (h : ¬s ⊆ Finset.range n) (f : Full) :
    atStage n s f = 0 := by
  rw [stage_cube]
  exact Finset.sum_eq_zero fun t ht ↦ ite_eq_right
    (show ¬s ⊆ t from fun h' ↦ h (h'.trans (Finset.mem_powerset.mp ht)))

end Moment

end TopologyByExample.ConnectedCuts.Boolean
