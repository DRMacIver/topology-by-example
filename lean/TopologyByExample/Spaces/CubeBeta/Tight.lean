/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.CubeAlpha
public import TopologyByExample.Spaces.CubeBeta.Core
public import TopologyByExample.Spaces.CubeBeta.Cantor
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Operators.SparseTwin001

/-!
# Tightness of the cube examples

An uncountable binary cube contains the cube of weight ℵ₁. The
obstruction to countable tightness there survives every embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CompactHausdorff

variable {J : Type}

/-- Any space containing an uncountable binary cube fails countable tightness. -/
theorem not_tight {X : Type*} [TopologicalSpace X] (h : ℵ₀ < #J)
    {f : (J → Bool) → X} (hf : IsEmbedding f) : ¬CountablyTightSpace X := by
  intro _
  obtain ⟨j⟩ := Cardinals.Standard.mk_omegaOne.trans_le (aleph_one_le_iff.mpr h)
  obtain ⟨e, he⟩ := lift_cube j
  exact not_countablyTight_cantorCube_omegaOne (countablyTight_of_isEmbedding (hf.comp he))

theorem cube_not_tight (h : ℵ₀ < #J) : ¬CountablyTightSpace (Space (cube J)) :=
  not_tight h (embedding _)

theorem product_not_tight (M : Type) [TopologicalSpace M] [Nonempty M]
    (h : ℵ₀ < #J) : ¬CountablyTightSpace (OpenExtension (Space (cube J)) × M) := by
  obtain ⟨m⟩ := ‹Nonempty M›
  exact not_tight h ((isEmbedding_prodMkLeft m).comp
    (OpenExtension.isEmbedding_some.comp (embedding _)))

end TopologyByExample.CubeBeta
