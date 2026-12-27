/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAlgebra
public import TopologyByExample.Theorems.ArtinianAlgebraRetraction
public import TopologyByExample.Theorems.ArtinianModelPi
public import TopologyByExample.Theorems.FixedPointRetractions
import TopologyByExample.Slices.FiniteT0.FiniteT0FullFixedPointSimplyConnected
import TopologyByExample.Theorems.ArtinianFiniteUnit
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.FiniteT0

/-!
# Simple connectivity from fixed points in Artinian spaces of dimension at most one

Dimension bounds and the fixed-point property descend to any retract. The finite
retract of an Artinian space detects simple connectivity, so the finite forest
criterion applies to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ArtinianSpace

open ContinuousMap

/-- The algebraic properties of each Artinian space occur simultaneously on a finite
T₀ retract of the same covering dimension. It inherits the fixed-point property,
contractibility, pointed contractions and the existence of a homotopy unit. -/
theorem finite_algebraic_retract [ArtinianSpace X] :
    ∃ S : Set X, S.Finite ∧ T0Space S ∧ AlgebraicAgreement X S ∧
      (FixedPointProperty X → FixedPointProperty S) ∧
      (∀ n, CoveringDimLe X n ↔ CoveringDimLe S n) ∧
      (ContractibleSpace X → ContractibleSpace S) ∧
      ((∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) →
        ∀ y : S, HomotopicRel (ContinuousMap.id S) (ContinuousMap.const S y) {y}) ∧
      (AdmitsHSpaceStructure X → AdmitsHSpaceStructure S) ∧
      ∃ r : C(X, S), ∀ y : S, r y.val = y := by
  obtain ⟨S, hs, ht, r, hr, hu, h⟩ := finite_test_retract.{_,0} (X := X)
  have : Finite S := hs
  have := alexandrov (X := X)
  let i := ContinuousMap.subtypeVal S
  have hj (x : X) : Joined x (i (r x)) := by
    obtain ⟨H⟩ := h (ContinuousMap.const Unit x)
    exact ⟨⟨⟨fun t ↦ H (t, ()), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      H.apply_zero (), H.apply_one ()⟩⟩
  exact ⟨S, hs, ht, AlgebraicAgreement.of_retraction r i hr hj (test_bijective r i hr h)
    (fun R _ ↦ iso_of_principal R r (fun y ↦ ⟨i y, hr y⟩) hu),
    fun _ ↦ FixedPointProperty.of_retraction r i hr, dimension_iff r i hr hu,
    fun _ ↦ contractibleSpace_of_retract i r hr, PointedContractions.all_of_retract i r hr,
    fun _ ↦ unit_retract r i hr hj, r, hr⟩

/-- An Artinian space of covering dimension at most one with the fixed-point
property is simply connected. -/
theorem simplyConnected_of_fixedPoint [ArtinianSpace X] [h : DimAtMostOneSpace X]
    [hf : FixedPointProperty X] : SimplyConnectedSpace X := by
  obtain ⟨S, hs, ht, ha, hfix, hdim, -⟩ := finite_algebraic_retract (X := X)
  have : Finite S := hs
  let := specializationOrder S
  have := FiniteT0.isUpperSet_specializationOrder S
  have := hfix hf
  have : DimAtMostOneSpace S := ⟨(hdim _).mp h.out⟩
  exact ha.simple.mpr FinitePoset.simplyConnectedSpace_of_dimAtMostOne_of_fixedPoint

end ArtinianSpace

end TopologyByExample
