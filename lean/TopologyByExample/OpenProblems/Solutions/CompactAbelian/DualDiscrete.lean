/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.CompactAbelian.DualDiscrete

/-!
# The catalogue's character group of a compact abelian group is discrete

The catalogue's `CharDual X` is the group of continuous characters of `X` as a subtype of
`C(X, Circle)`. It is identified here with `ContinuousMonoidHom X Circle`, and discreteness of
the latter for compact `X` is transferred to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real
open TopologyByExample.OpenProblems

/-- An element of the catalogue's character group `CharDual X`, as a continuous monoid
homomorphism. -/
def charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : Opit2Ch38To55.CharDual X) : ContinuousMonoidHom X Circle where
  toFun := χ.val
  map_one' := by
    have h := χ.property 1 1
    rw [mul_one] at h
    exact (mul_eq_left.1 h.symm)
  map_mul' := χ.property
  continuous_toFun := χ.val.continuous

/-- Evaluation of `charDualToHom`. -/
@[simp]
theorem charDualToHom_apply {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : Opit2Ch38To55.CharDual X) (x : X) : charDualToHom χ x = χ.val x :=
  rfl

/-- `charDualToHom` is continuous. -/
theorem continuous_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Continuous (charDualToHom (X := X)) :=
  (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous_iff.2
    continuous_subtypeVal

/-- `charDualToHom` is injective. -/
theorem injective_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Function.Injective (charDualToHom (X := X)) := by
  intro χ ψ h
  apply Subtype.ext
  ext x
  exact congrArg (fun φ : ContinuousMonoidHom X Circle => (φ x : ℂ)) h

/-- If the continuous characters of `X` are discrete, so is the catalogue's `CharDual X`. -/
theorem discreteTopology_charDual_of_discrete {X : Type*} [CommGroup X] [TopologicalSpace X]
    [DiscreteTopology (ContinuousMonoidHom X Circle)] :
    DiscreteTopology (Opit2Ch38To55.CharDual X) := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro χ
  have : ({χ} : Set (Opit2Ch38To55.CharDual X)) = charDualToHom ⁻¹' {charDualToHom χ} := by
    ext ψ
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h => h ▸ rfl, fun h => injective_charDualToHom h⟩
  rw [this]
  exact continuous_charDualToHom.isOpen_preimage _ (isOpen_discrete _)

/-- The character group `CharDual G` of a compact abelian group, with the compact-open topology,
is discrete. -/
theorem discreteTopology_charDual_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (Opit2Ch38To55.CharDual G) :=
  haveI := discreteTopology_continuousMonoidHom_of_compactSpace G
  discreteTopology_charDual_of_discrete

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
