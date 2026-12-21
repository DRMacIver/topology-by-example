/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Geometry
public import TopologyByExample.Spaces.EarringTorus.Negative
public import TopologyByExample.Spaces.EarringTorus.Orbits
public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Spaces.CWCircleBase

/-!
# The pinched earring over the circle

Attach the earring torus along a single turn of the circle. The loop lifts to
a path from zero to `2π`, so the pinch has no simply connected neighbourhood.
The whole space has the homotopy type of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.EarringTorus

open CWComplexes CWManifolds

/-- The standard loop making one positive turn around the circle. -/
def circleLoop : Path (1 : Circle) 1 where
  toFun := Bouquet.unitToCircle
  continuous_toFun := Bouquet.continuous_unitToCircle
  source' := by simp [Bouquet.unitToCircle]
  target' := by simp [Bouquet.unitToCircle, Circle.exp_two_pi]

/-- The attaching loop covers the whole circle. -/
theorem circleLoop_surjective : Function.Surjective circleLoop :=
  Bouquet.surjective_unitToCircle

/-- Only the two endpoints have the same image at distinct parameters. -/
theorem circleLoop_eq (t u : I) :
    circleLoop t = circleLoop u → t = u ∨ t = 0 ∧ u = 1 ∨ t = 1 ∧ u = 0 :=
  Bouquet.unitToCircle_eq_iff.mp

/-- The lift starting at zero ends at a distinct point of the fibre. -/
theorem circleLoop_essential : ¬circleLoop.Homotopic (Path.refl 1) := by
  intro h
  have q := Circle.isCoveringMap_exp
  have hs : circleLoop.toContinuousMap 0 = Circle.exp 0 :=
    circleLoop.source.trans Circle.exp_zero.symm
  have hl : (fun t : I ↦ 2 * Real.pi * t.val) = q.liftPath circleLoop.toContinuousMap 0 hs :=
    (q.eq_liftPath_iff hs).mpr ⟨by fun_prop, rfl, by simp⟩
  have he := q.liftPath_apply_one_eq_of_homotopicRel (γ₀ := circleLoop.toContinuousMap)
    (γ₁ := .const I 1) h 0 hs Circle.exp_zero.symm
  rw [q.liftPath_const, ← hl] at he
  simp at he

/-- The earring torus attached to the circle along one turn. -/
abbrev PinchedCircle := Space circleLoop

namespace PinchedCircle

attribute [local instance] circle_cwComplexSpace

/-- Height, angle and earring motions leave only finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace PinchedCircle :=
  finitelyManyOrbits circleLoop circleLoop_surjective circleLoop_eq

/-- The compact parametrising space maps onto the attachment. -/
theorem compact : CompactSpace PinchedCircle := inferInstance

/-- The ambient product is metrizable. -/
theorem metrizable : MetrizableSpace PinchedCircle := EarringTorus.metrizable circleLoop

/-- The quotient of the locally connected parameter space is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace PinchedCircle :=
  EarringTorus.locallyConnected circleLoop

/-- The attachment has finite covering dimension. -/
theorem finiteDimensional : FiniteDimensionalSpace PinchedCircle :=
  EarringTorus.finiteDimensional circleLoop

/-- The fundamental group remains finitely generated. -/
theorem fg : FinitelyGeneratedFundamentalGroupSpace PinchedCircle := EarringTorus.fg circleLoop

/-- Integral homology is finitely generated, as for the circle. -/
theorem fgHomology : FinitelyGeneratedHomologySpace PinchedCircle :=
  (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (equiv circleLoop)).mpr
    CWManifolds.circle_finitelyGeneratedHomology

/-- The deformation onto the circle also rules out torsion in homology. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace PinchedCircle :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv (equiv circleLoop)).mpr
    CWManifolds.circle_torsionFreeHomology

/-- Path connectedness passes from the circle. -/
theorem pathConnected : PathConnectedSpace PinchedCircle :=
  pathConnectedSpace_of_homotopyEquiv (equiv circleLoop)

/-- The homotopy equivalence with the circle gives asphericity. -/
theorem aspherical : AsphericalSpace PinchedCircle :=
  (asphericalSpace_iff_of_homotopyEquiv (equiv circleLoop)).mpr circle_aspherical

/-- The Euler characteristic is that of the circle. -/
theorem euler : EulerCharacteristicZeroSpace PinchedCircle :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (equiv circleLoop)).mpr
    circle_eulerCharacteristicZero

/-- Each point has a neighbourhood whose inclusion contracts in the full space. -/
theorem semiContractible : LocalHomotopy.SemiContractible PinchedCircle :=
  EarringTorus.semiContractible circleLoop

/-- The pinch has no simply connected neighbourhood. -/
theorem not_weak : ¬LocalHomotopy.WeakLocalSimple PinchedCircle :=
  EarringTorus.not_weak circleLoop circleLoop_essential

end PinchedCircle

end TopologyByExample.EarringTorus
