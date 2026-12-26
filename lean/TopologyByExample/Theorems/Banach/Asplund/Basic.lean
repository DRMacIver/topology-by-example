/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Operator.Bilinear

/-!
# Asplund spaces

A real Banach space is Asplund if its closed separable subspaces have
separable continuous duals. Hahn–Banach gives the property whenever
the dual of the whole space is separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace ContinuousLinearMap

namespace TopologyByExample.Banach

/-- The Asplund property, expressed using closed subspaces. -/
def IsAsplund (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ W : Submodule ℝ E, IsClosed (W : Set E) → SeparableSpace W → SeparableSpace (StrongDual ℝ W)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Restriction of functionals along a linear isometry is onto by Hahn–Banach. -/
theorem surjective_restrict_of_isometry (i : F →ₗᵢ[ℝ] E) :
    Surjective (fun f : StrongDual ℝ E ↦ f.comp i.toContinuousLinearMap) := by
  intro f
  obtain ⟨g, hg, _⟩ := exists_extension_norm_eq (LinearMap.range i.toLinearMap)
    (f.comp i.equivRange.symm.toContinuousLinearEquiv.toContinuousLinearMap)
  refine ⟨g, ContinuousLinearMap.ext fun x ↦ ?_⟩
  exact (hg (i.equivRange x)).trans (congrArg f (i.equivRange.symm_apply_apply x))

/-- An isometrically embedded space inherits separability of its dual. -/
theorem separableSpace_dual_of_isometry [SeparableSpace (StrongDual ℝ E)] (i : F →ₗᵢ[ℝ] E) :
    SeparableSpace (StrongDual ℝ F) := by
  let L := (compL ℝ F E ℝ).flip i.toContinuousLinearMap
  have h : Surjective L := surjective_restrict_of_isometry i
  exact isSeparable_univ_iff.mp (h.range_eq ▸ isSeparable_range L.continuous)

/-- A space with separable continuous dual is Asplund. -/
theorem isAsplund_of_separableDual (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [SeparableSpace (StrongDual ℝ E)] : IsAsplund E :=
  fun W _ _ ↦ separableSpace_dual_of_isometry W.subtypeₗᵢ

/-- In an Asplund space, the dual of any separable complete space embedded
by a linear isometry is separable. -/
theorem IsAsplund.separableSpace_dual (h : IsAsplund E) [CompleteSpace F] [SeparableSpace F]
    (i : F →ₗᵢ[ℝ] E) : SeparableSpace (StrongDual ℝ F) := by
  have : SeparableSpace (StrongDual ℝ (LinearMap.range i.toLinearMap)) :=
    h _ i.isometry.isClosedEmbedding.isClosed_range (isSeparable_range i.continuous).separableSpace
  exact separableSpace_dual_of_isometry i.equivRange.toLinearIsometry

end TopologyByExample.Banach
