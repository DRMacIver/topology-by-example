/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.SchurCompact
public import TopologyByExample.Theorems.Banach.Operators.Schauder
public import TopologyByExample.Theorems.Banach.Reflexivity.Pairing
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Normed.Operator.Compact.FiniteDimension

/-!
# Compact operators between Schur and reflexive spaces

All operators from reflexive spaces to Schur spaces are compact.
By transposition, every operator into a reflexive space from a space
with Schur dual is compact. In particular all reflexive Banach
quotients of such spaces are finite dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Metric Topology

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The range of a surjective compact operator between real Banach spaces
has finite dimension by the open mapping theorem. -/
theorem finiteDimensional_of_compact_surjection [CompleteSpace E] [CompleteSpace F]
    {T : E →L[ℝ] F} (hc : IsCompactOperator T) (ht : Surjective T) :
    FiniteDimensional ℝ F := by
  obtain ⟨K, hK, h⟩ := hc
  have h' := (T.isOpenMap ht).image_mem_nhds h
  rw [map_zero, image_preimage_eq _ ht] at h'
  exact FiniteDimensional.of_isCompactOperator_id ⟨K, hK, h'⟩

/-- Weakly compact sets have norm compact images under bounded linear
maps to a Schur space. -/
theorem HasSchurProperty.isCompact_image (h : HasSchurProperty F) (T : E →L[ℝ] F)
    {s : Set E} (hs : IsCompact (toWeakSpace ℝ E '' s)) : IsCompact (T '' s) := by
  apply h.isCompact
  rw [image_image]
  have ht := hs.image (WeakSpace.map T).continuous
  rw [image_image] at ht
  exact ht

/-- Every operator from a reflexive space into a Schur space is compact. -/
theorem HasSchurProperty.isCompactOperator (h : HasSchurProperty F) (T : E →L[ℝ] F)
    (he : IsReflexive E) : IsCompactOperator T :=
  (isCompactOperator_iff_image_closedBall_subset_compact T.toLinearMap zero_lt_one).mpr
    ⟨_, h.isCompact_image T (he.isCompact_weak_closedBall 0 1), Subset.rfl⟩

/-- Reflexive Schur spaces are finite dimensional. -/
theorem HasSchurProperty.finiteDimensional (h : HasSchurProperty E) (he : IsReflexive E) :
    FiniteDimensional ℝ E :=
  FiniteDimensional.of_isCompactOperator_id
    (h.isCompactOperator (ContinuousLinearMap.id ℝ E) he)

/-- A Schur dual forces every bounded operator into a reflexive space
to be compact. -/
theorem HasSchurProperty.isCompactOperator_of_dual (h : HasSchurProperty (StrongDual ℝ E))
    (T : E →L[ℝ] F) (hf : IsReflexive F) : IsCompactOperator T := by
  have : CompleteSpace F := hf.completeSpace
  exact isCompactOperator_iff_transpose.mpr (h.isCompactOperator _ hf.strongDual)

/-- No infinite-dimensional reflexive quotient of a Banach space with Schur dual. -/
theorem HasSchurProperty.finiteDimensional_of_quotient [CompleteSpace E]
    (h : HasSchurProperty (StrongDual ℝ E)) {T : E →L[ℝ] F} (ht : Surjective T)
    (hf : IsReflexive F) : FiniteDimensional ℝ F := by
  have : CompleteSpace F := hf.completeSpace
  exact finiteDimensional_of_compact_surjection (h.isCompactOperator_of_dual T hf) ht

end TopologyByExample.Banach
