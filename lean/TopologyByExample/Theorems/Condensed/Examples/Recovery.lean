/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Examples.Fortissimo
public import TopologyByExample.Theorems.Condensed.Marked
public import TopologyByExample.Theorems.Condensed.Recovery

/-!
# Recovering a marked space and Fortissimo

The comparison isomorphisms identify the recovered spaces by the original labels
on points. For a marked metrizable space one recovers the original topology.
For Fortissimo one recovers the discrete topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory TopologicalSpace

namespace TopologyByExample.CondensedTopology.Ordinary

universe u

/-- An isomorphism from the condensation of a compactly generated space
identifies the realisation of its target with the source space. -/
def recoveryOfIso {Y : Type u} [TopologicalSpace Y] [CompactlyGeneratedSpace Y]
    {Z : CondensedSet.{u}} (e : obj Y ≅ Z) : condensedSetToTopCat.obj Z ≃ₜ Y :=
  (TopCat.homeoOfIso (condensedSetToTopCat.mapIso e.symm)).trans
    ((recovery Y).trans (Kelleyfication.homeo Y))

/-- Recovering the image of a point gives back that point. -/
theorem recoveryOfIso_map_point {Y : Type u} [TopologicalSpace Y] [CompactlyGeneratedSpace Y]
    {Z : CondensedSet.{u}} (e : obj Y ≅ Z) (y : Y) :
    recoveryOfIso e (condensedSetToTopCat.map e.hom (point y)) = y :=
  congrArg ((recovery Y).trans (Kelleyfication.homeo Y))
    ((TopCat.homeoOfIso (condensedSetToTopCat.mapIso e)).symm_apply_apply (point y))

variable {X : Type u} [TopologicalSpace X] [MetrizableSpace X]

/-- Realisation after marking a metrizable space recovers the original space. -/
def markedRecovery (A : Set X) :
    condensedSetToTopCat.obj (obj (MarkedCoarsening A)) ≃ₜ X :=
  recoveryOfIso (markedIso A)

/-- The original point underlies the recovered point. -/
theorem markedRecovery_point (A : Set X) (x : X) :
    markedRecovery A (point (MarkedCoarsening.of A x)) = x := by
  rw [← markedIso_hom_point]
  exact recoveryOfIso_map_point (markedIso A) x

/-- Realisation of the condensation of Fortissimo recovers the discrete copy. -/
def fortissimoRecovery :
    condensedSetToTopCat.obj (obj (Fortissimo ℝ)) ≃ₜ WithDiscreteTopology (Fortissimo ℝ) :=
  recoveryOfIso fortissimoIso

/-- Fortissimo also retains its original point labels. -/
theorem fortissimoRecovery_point (x : WithDiscreteTopology (Fortissimo ℝ)) :
    fortissimoRecovery (point (WithTopology.equiv (Fortissimo ℝ) ⊥ x)) = x := by
  rw [← fortissimoIso_hom_point]
  exact recoveryOfIso_map_point fortissimoIso x

/-- The recovered topology of Fortissimo is discrete on an infinite set. -/
theorem fortissimo_realisation :
    Infinite (condensedSetToTopCat.obj (obj (Fortissimo ℝ))) ∧
      DiscreteTopology (condensedSetToTopCat.obj (obj (Fortissimo ℝ))) :=
  ⟨Infinite.of_injective _ fortissimoRecovery.symm.injective,
    fortissimoRecovery.symm.discreteTopology⟩

end TopologyByExample.CondensedTopology.Ordinary
