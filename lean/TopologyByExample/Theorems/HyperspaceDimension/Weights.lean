/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic.TypeStar

/-!
# Weights subordinate to a finite open cover

We use continuous nonnegative functions supported in cover members,
at least one positive at each point. There is no need to normalize.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X ι : Type*} [TopologicalSpace X] [NormalSpace X] [Finite ι]

/-- Continuous weights subordinate to a finite open cover. -/
theorem weights (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ f : ι → C(X, ℝ), (∀ i x, 0 ≤ f i x) ∧
      (∀ i x, x ∉ U i → f i x = 0) ∧ ∀ x, ∃ i, 0 < f i x := by
  obtain ⟨F, hF, hf, hs⟩ := exists_iUnion_eq_closed_subset ho (fun _ ↦ toFinite _) hc
  choose f hz he hb using fun i ↦
    exists_continuous_zero_one_of_isClosed (ho i).isClosed_compl (hf i)
      (disjoint_compl_left.mono_right (hs i))
  refine ⟨f, fun i x ↦ (hb i x).1, fun i _ hx ↦ hz i hx, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, F i by rw [hF]; trivial)
  exact ⟨i, zero_lt_one.trans_eq (show f i x = 1 from he i hi).symm⟩

end TopologyByExample.HyperspaceDimension
