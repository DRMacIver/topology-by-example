/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.SigmaDiscreteBase

/-!
# Bing's metrization criteria

Regular T0 spaces are metrizable exactly when they have sigma-discrete bases.
Collectionwise-normal T1 spaces with developments are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Bing's sigma-discrete basis criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaDiscreteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaDiscreteBase X := by
  constructor
  · intro h
    exact sigmaDiscreteBase_of_metrizableSpace
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- The Nagata–Smirnov criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaLocallyFiniteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaLocallyFiniteBase X := by
  constructor
  · intro h
    let := sigmaDiscreteBase_of_metrizableSpace (X := X)
    infer_instance
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Every collectionwise-normal T1 space with a development is metrizable. -/
theorem metrizableSpace_of_collectionwiseNormal_development
    [CollectionwiseNormalSpace X] [T1Space X] (D : Development X) : MetrizableSpace X := by
  let := sigmaDiscreteBase_of_development D
  exact metrizableSpace_of_sigmaLocallyFiniteBase

end TopologyByExample
