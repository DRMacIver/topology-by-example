/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# A countably infinite independent family with dense span

In a separable infinite-dimensional real normed space, take a maximal independent subset of
a countable dense set. Its span is dense. If it were finite, its span would also be closed,
contradicting infinite dimension.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologicalSpace Set Function Submodule

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

/-- A separable infinite-dimensional real normed space has an independent sequence with
dense linear span. -/
theorem exists_dense_independent {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]
    [SeparableSpace B] (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    ∃ v : ℕ → B, LinearIndependent ℝ v ∧ Dense (Submodule.span ℝ (Set.range v) : Set B) := by
  classical
  obtain ⟨d, hc, hd⟩ := exists_countable_dense B
  let he := linearIndepOn_empty ℝ (id : B → B)
  let s := he.extend (empty_subset d)
  have hi : LinearIndependent ℝ ((↑) : s → B) :=
    (he.linearIndepOn_extend (empty_subset d)).linearIndependent
  have hspan : span ℝ s = span ℝ d := he.span_extend_eq_span (empty_subset d)
  have hDense : Dense (span ℝ s : Set B) := hspan ▸ hd.mono subset_span
  let : Countable s := (hc.mono (he.extend_subset (empty_subset d))).to_subtype
  have : Infinite s := not_finite_iff_infinite.mp fun hf => by
    let : Finite s := hf
    let hs := s.toFinite
    let : Module.Finite ℝ (span ℝ s) := Module.Finite.span_of_finite ℝ hs
    have hall := (span ℝ s).isClosed_of_finiteDimensional.closure_eq.symm.trans hDense.closure_eq
    obtain ⟨y, hy⟩ := hB hs.toFinset
    have hyS : y ∈ span ℝ (↑hs.toFinset : Set B) := by
      rw [hs.coe_toFinset]
      exact (Set.eq_univ_iff_forall.mp hall) y
    obtain ⟨c, heq⟩ := mem_span_finset'.mp hyS
    exact hy c heq.symm
  obtain ⟨e⟩ : Nonempty (ℕ ≃ s) := nonempty_equiv_of_countable
  refine ⟨((↑) : s → B) ∘ e, hi.comp _ e.injective, ?_⟩
  rwa [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe]

end TopologyByExample.OpenProblems.Solutions.MichaelSelection
