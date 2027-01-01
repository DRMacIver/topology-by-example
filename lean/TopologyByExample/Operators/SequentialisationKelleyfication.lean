/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Kelleyfication
public import TopologyByExample.Operators.Sequentialisation

/-!
# Sequentialisation and Kelleyfication

Sequentialisation refines Kelleyfication. Applying the two operations in either order gives
the sequentialisation, by the canonical identification on points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.CondensedTopology

variable {X : Type*} [TopologicalSpace X]

/-- The identity on points from the sequentialisation to the Kelleyfication. -/
def Sequential.toKelley (X : Type*) [TopologicalSpace X] :
    C(Sequentialisation X, Kelleyfication X) :=
  ⟨(Kelley.equiv X).symm ∘ Sequential.equiv X,
    Kelley.continuous_iff.mpr Sequential.continuous_equiv⟩

/-- Both maps to the original space agree. -/
@[simp]
theorem Sequential.equiv_toKelley (x : Sequentialisation X) :
    Kelley.equiv X (Sequential.toKelley X x) = Sequential.equiv X x := rfl

/-- The sequentialisation is compactly generated, so Kelleyfication leaves it unchanged. -/
def kelleyficationSequentialisation (X : Type*) [TopologicalSpace X] :
    Kelleyfication (Sequentialisation X) ≃ₜ Sequentialisation X :=
  Kelley.homeo (Sequentialisation X)

/-- Kelleyfication preserves all sequence-limit pairs, so it leaves the sequentialisation
unchanged. -/
def sequentialisationKelleyfication (X : Type*) [TopologicalSpace X] :
    Sequentialisation (Kelleyfication X) ≃ₜ Sequentialisation X :=
  Sequential.homeoOfLifts ((Sequential.equiv _).trans (Kelley.equiv X))
    (Kelley.continuous_equiv.comp Sequential.continuous_equiv)
    fun _ _ hu ↦ Sequential.seqContinuous_symm (X := Kelleyfication X)
      (Kelley.seqContinuous_symm hu)

/-- The inverse of the comparison is continuous exactly when the Kelleyfication is sequential. -/
theorem Sequential.continuous_fromKelley_iff :
    Continuous ((equiv X).symm ∘ Kelley.equiv X) ↔ SequentialSpace (Kelleyfication X) := by
  refine ⟨fun h ↦ (continuous_symm_iff (X := Kelleyfication X)).mp ?_,
    fun _ ↦ continuous_iff.mpr Kelley.continuous_equiv⟩
  exact (sequentialisationKelleyfication X).symm.continuous.comp h

/-- Homeomorphic Kelleyfications give homeomorphic sequentialisations. -/
def Sequential.homeoOfKelleyHomeo {Y : Type*} [TopologicalSpace Y]
    (e : Kelleyfication X ≃ₜ Kelleyfication Y) : Sequentialisation X ≃ₜ Sequentialisation Y :=
  (sequentialisationKelleyfication X).symm.trans
    ((mapHomeomorph e).trans (sequentialisationKelleyfication Y))

end TopologyByExample.CondensedTopology
