/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points on the open and closed extensions of a T₁ space

A continuous self-map either fixes the added point or is constant, by preservation
of specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]

namespace OpenExtension

/-- The open extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (OpenExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (specializes_point (x : OpenExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact (point_specializes_iff.mp (hy ▸ hs)).symm
    | coe y =>
      rw [hy] at hs
      exact congrArg some (some_specializes_some_iff.mp hs).eq

end OpenExtension

namespace ClosedExtension

/-- The closed extension of a T₁ space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty (ClosedExtension X) := by
  constructor
  intro f hf
  cases h : f point with
  | point => exact ⟨point, h⟩
  | coe x =>
    refine ⟨x, ?_⟩
    have hs := (point_specializes (x : ClosedExtension X)).map hf
    rw [h] at hs
    cases hy : f x with
    | point => exact absurd (hy ▸ hs) (not_some_specializes_point x)
    | coe y =>
      rw [hy] at hs
      exact congrArg some (isEmbedding_some.isInducing.specializes_iff.mp hs).eq.symm

end ClosedExtension

end TopologyByExample
