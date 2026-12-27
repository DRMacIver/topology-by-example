/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Convergent
public import TopologyByExample.Theorems.Banach.Asplund.Basic
import Mathlib.Analysis.Normed.Operator.Completeness
import Mathlib.Topology.Algebra.InfiniteSum.Module

/-!
# Separable duals of spaces of convergent sequences

Functional evaluation at the coordinates, including the limit, generates a
norm-dense subspace of the dual. In particular if the underlying normed space
has separable dual then so does its space of convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace ContinuousLinearMap

namespace TopologyByExample.Banach.Convergent

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A functional on convergent sequences minus its value on constants is the
norm-convergent sum of coordinate functionals applied to deviations from the limit. -/
theorem hasSum_dual (L : StrongDual ℝ C(OnePoint ℕ, E)) :
    HasSum (fun i : ℕ ↦ (L.comp (single i)).comp
      (ContinuousMap.evalCLM ℝ (i : OnePoint ℕ) - ContinuousMap.evalCLM ℝ OnePoint.infty))
      (L - (L.comp (ContinuousLinearMap.const ℝ (OnePoint ℕ))).comp
        (ContinuousMap.evalCLM ℝ OnePoint.infty)) := by
  let T (i : ℕ) : C(OnePoint ℕ, E) →L[ℝ] E :=
    ContinuousMap.evalCLM ℝ (i : OnePoint ℕ) - ContinuousMap.evalCLM ℝ OnePoint.infty
  have hT (i : ℕ) : ‖T i‖ ≤ 2 := by
    refine (T i).opNorm_le_bound (by norm_num) fun x ↦ ?_
    rw [two_mul]
    exact (norm_sub_le (x (i : OnePoint ℕ)) (x OnePoint.infty)).trans
      (add_le_add (x.norm_coe_le_norm _) (x.norm_coe_le_norm _))
  have hs : Summable fun i ↦ (L.comp (single i)).comp (T i) := by
    refine Summable.of_norm_bounded ((summable_norm_comp_single L).mul_right 2) fun i ↦ ?_
    exact (opNorm_comp_le _ _).trans (mul_le_mul_of_nonneg_left (hT i) (norm_nonneg _))
  obtain ⟨u, hu⟩ := hs
  have he : u = L - (L.comp (ContinuousLinearMap.const ℝ (OnePoint ℕ))).comp
      (ContinuousMap.evalCLM ℝ OnePoint.infty) := by
    refine ContinuousLinearMap.ext fun x ↦ ?_
    have h := L.hasSum (hasSum_single x)
    rw [map_sub] at h
    exact ((ContinuousLinearMap.apply ℝ ℝ x).hasSum hu).unique h
  exact he ▸ hu

/-- The dual of the space of convergent sequences is generated in norm by
evaluating at the coordinates and the limit, followed by a functional. -/
theorem dense_span_evaluations :
    Dense (Submodule.span ℝ (⋃ k : OnePoint ℕ,
      range fun f : StrongDual ℝ E ↦ f.comp (ContinuousMap.evalCLM ℝ k)) :
        Set (StrongDual ℝ C(OnePoint ℕ, E))) := by
  let W := Submodule.span ℝ (⋃ k : OnePoint ℕ,
    range fun f : StrongDual ℝ E ↦ f.comp (ContinuousMap.evalCLM ℝ k))
  have hW (k : OnePoint ℕ) (f : StrongDual ℝ E) :
      f.comp (ContinuousMap.evalCLM ℝ k) ∈ W.topologicalClosure :=
    W.le_topologicalClosure (Submodule.subset_span (mem_iUnion.mpr ⟨k, f, rfl⟩))
  intro L
  change L ∈ W.topologicalClosure
  have hs := hasSum_dual L
  have h := W.isClosed_topologicalClosure.mem_of_tendsto hs <|
    Filter.Eventually.of_forall fun s ↦ W.topologicalClosure.sum_mem fun i _ ↦ by
      rw [comp_sub]
      exact W.topologicalClosure.sub_mem (hW _ _) (hW _ _)
  exact (W.topologicalClosure.sub_mem_iff_left (hW _ _)).mp h

/-- Separable duals are preserved by passing to convergent sequences. -/
theorem separableSpace_dual [SeparableSpace (StrongDual ℝ E)] :
    SeparableSpace (StrongDual ℝ C(OnePoint ℕ, E)) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have h : IsSeparable (⋃ k : OnePoint ℕ,
      range fun f : StrongDual ℝ E ↦ f.comp (ContinuousMap.evalCLM ℝ k)) :=
    .iUnion fun k ↦ isSeparable_range
      ((compL ℝ C(OnePoint ℕ, E) E ℝ).flip (ContinuousMap.evalCLM ℝ k)).continuous
  exact isSeparable_univ_iff.mp ((h.span (R := ℝ)).closure.mono
    fun L _ ↦ dense_span_evaluations L)

/-- Convergent sequences with values in a space with separable dual form an Asplund space. -/
theorem isAsplund (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace (StrongDual ℝ E)] : IsAsplund C(OnePoint ℕ, E) :=
  have : SeparableSpace (StrongDual ℝ C(OnePoint ℕ, E)) := separableSpace_dual
  isAsplund_of_separableDual _

end TopologyByExample.Banach.Convergent
