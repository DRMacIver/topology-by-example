/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftCompactum
public import TopologyByExample.Theorems.ConnectedCuts.TruthTable

/-!
# The full clopen traces of the compactum

The coordinate projections extend all the old potentials. In the
opposite direction, finite dependence and the truth-table lemma imply
that the compactification creates no additional binary traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

variable {B : Set Potential}

theorem trace_mem (h : BinaryAlgebra B) {f : Stone B → Scalar} (hf : Continuous f) :
    f ∘ point B ∈ B := by
  obtain ⟨D, hd⟩ := finite_trace hf
  let g := fun b : D ↦ b.val.val
  refine h.truth_table g (fun b ↦ b.val.property) ?_
  exact fun x y he ↦ hd x y fun i hi ↦ congrFun he ⟨i, hi⟩

theorem traces (h : BinaryAlgebra B) :
    {a : Potential | ∃ f : Stone B → Scalar, Continuous f ∧ f ∘ point B = a} = B := by
  ext a
  constructor
  · rintro ⟨f, hf, rfl⟩
    exact trace_mem h hf
  exact fun ha ↦ ⟨_, coordinate_continuous (B := B) ⟨a, ha⟩, rfl⟩

/-- Evaluations at first endpoints. -/
def first (B : Set Potential) (i : Coordinate) : Stone B := point B (i, false)

/-- Evaluations at second endpoints. -/
def second (B : Set Potential) (i : Coordinate) : Stone B := point B (i, true)

theorem endpoint_range (B : Set Potential) :
    range (first B) ∪ range (second B) = range (point B) := by
  apply Subset.antisymm
  · rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · exact mem_range_self (i, false)
    · exact mem_range_self (i, true)
  rintro _ ⟨⟨i, _ | _⟩, rfl⟩
  · exact .inl (mem_range_self i)
  exact .inr (mem_range_self i)

theorem stone_cuts (h : BinaryAlgebra B) :
    cutSet (first B) (second B) = cut '' B := by
  ext a
  constructor
  · rintro ⟨f, hf, rfl⟩
    exact ⟨_, trace_mem h hf, rfl⟩
  rintro ⟨g, hg, rfl⟩
  exact ⟨_, coordinate_continuous (B := B) ⟨g, hg⟩, rfl⟩

theorem stone_kernel (h : Good B) : ConstantKernel (first B) (second B) := by
  intro f hf he x y
  obtain ⟨c, hc⟩ := h.kernel (trace_mem h.toBinaryAlgebra hf) he
  have heq : f = (fun _ ↦ c) := (dense_points B).equalizer hf continuous_const hc
  rw [heq]

end Lift

end TopologyByExample.ConnectedCuts.Boolean
