/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.MichaelSelection.DoubleArrow
public import TopologyByExample.OpenProblems.Solutions.MichaelSelection.DenseFamily
public import TopologyByExample.OpenProblems.Solutions.MichaelSelection.Necessity
public import TopologyByExample.OpenProblems.Solutions.MichaelSelection.WeakDualCCC
public import TopologyByExample.OpenProblems.Solutions.MichaelSelection.Separable

/-!
# Michael's weak-star selection assertion with and without separability

Michael's 1990 Remark 3.9 discusses selecting a nonzero kernel vector continuously on
the punctured weak-star dual. The statement extracted in TBE-OP-1865 quantifies over
all infinite-dimensional Banach spaces. It fails for the continuous functions on the
double arrow. Pearl's 2004 status report, p. 51, item 395, corrects the last sentence
of the remark by adding separability to the Banach space hypothesis. For every
separable infinite-dimensional real Banach space we prove the selector exists
unconditionally. More generally, for an infinite-dimensional real normed space, a
selector exists if and only if the space is separable. This does not settle Michael's general
Question 3.2 on lower semicontinuous hyperplane fields over paracompact spaces.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1865

/-- The universal 1990 version represented by the catalogue is false. -/
theorem disproved : ¬ Opit1GeneralContinuaAlgCp.MichaelWeakStarNormNonzeroAnnihilatorSelection :=
  MichaelSelection.negative_as_printed

/-- The weak-star selector in Pearl's correction exists for every separable
infinite-dimensional real Banach space. -/
theorem separable_version (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B]
    [SeparableSpace B] (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
    let X := {u : B →L[ℝ] ℝ // u ≠ 0}
    let tX := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
    ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0 := by
  obtain ⟨v,hi,hd⟩ := MichaelSelection.exists_dense_independent hB
  exact MichaelSelection.selector_of_dense_independent v hi hd

/-- Existence of a continuous nonzero kernel-vector selection, using the catalogue's
explicit pointwise topology on the continuous linear dual. -/
def HasSelector (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] : Prop :=
  let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
    ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
  let X := {u : B →L[ℝ] ℝ // u ≠ 0}
  let tX := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
  ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0

/-- Separability is exactly the hypothesis that permits a weak-star continuous
choice of a nonzero kernel vector in an infinite-dimensional real normed space. -/
theorem selector_iff_separable (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B]
    (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    HasSelector B ↔ SeparableSpace B := by
  constructor
  · rintro ⟨f, hf, hk⟩
    let weak : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
    have coe_cont : @Continuous (WeakDual ℝ B) (B →L[ℝ] ℝ) _ weak WeakDual.toStrongDual := by
      apply continuous_iInf_rng.mpr
      intro b
      apply continuous_induced_rng.mpr
      exact WeakDual.continuous_eval continuous_id b
    let g (u : {u : WeakDual ℝ B // u ≠ 0}) : {u : B →L[ℝ] ℝ // u ≠ 0} :=
      ⟨u.val.toStrongDual, u.property⟩
    exact MichaelSelection.separable_of_selector_of_ccc MichaelSelection.weakDual_ccc (f ∘ g)
      (hf.comp ((coe_cont.comp continuous_subtypeVal).subtype_mk _)) (fun u ↦ hk (g u))
  · intro h
    exact separable_version B hB

end TopologyByExample.OpenProblems.Solutions.TbeOp1865
