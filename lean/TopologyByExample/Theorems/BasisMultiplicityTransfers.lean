/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityProducts
public import TopologyByExample.Theorems.BasisMultiplicityDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Sums, binary products and bases

The factor restrictions require nonempty factors. The forward direction
also works for empty factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open BasisMultiplicity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Point-countable bases in sums. -/
theorem HasPointCountableBase.sum_iff :
    HasPointCountableBase (X ⊕ Y) ↔ HasPointCountableBase X ∧ HasPointCountableBase Y := by
  simp only [pointCountable, BasisMultiplicity.sum_iff]

/-- Point-finite bases in sums. -/
theorem HasPointFiniteBase.sum_iff :
    HasPointFiniteBase (X ⊕ Y) ↔ HasPointFiniteBase X ∧ HasPointFiniteBase Y := by
  simp only [pointFinite, BasisMultiplicity.sum_iff]

/-- Locally countable bases in sums. -/
theorem HasLocallyCountableBase.sum_iff :
    HasLocallyCountableBase (X ⊕ Y) ↔ HasLocallyCountableBase X ∧ HasLocallyCountableBase Y := by
  simp only [locallyCountable, BasisMultiplicity.sum_iff]

/-- Locally finite bases in sums. -/
theorem HasLocallyFiniteBase.sum_iff :
    HasLocallyFiniteBase (X ⊕ Y) ↔ HasLocallyFiniteBase X ∧ HasLocallyFiniteBase Y := by
  simp only [locallyFinite, BasisMultiplicity.sum_iff]

/-- σ-disjoint bases in sums. -/
theorem HasSigmaDisjointBase.sum_iff :
    HasSigmaDisjointBase (X ⊕ Y) ↔ HasSigmaDisjointBase X ∧ HasSigmaDisjointBase Y := by
  simp only [sigmaDisjoint, BasisMultiplicity.sum_iff]

/-- σ-point-finite bases in sums. -/
theorem HasSigmaPointFiniteBase.sum_iff : HasSigmaPointFiniteBase (X ⊕ Y) ↔
    HasSigmaPointFiniteBase X ∧ HasSigmaPointFiniteBase Y := by
  simp only [sigmaPointFinite, BasisMultiplicity.sum_iff]

/-- σ-locally countable bases in sums. -/
theorem HasSigmaLocallyCountableBase.sum_iff : HasSigmaLocallyCountableBase (X ⊕ Y) ↔
    HasSigmaLocallyCountableBase X ∧ HasSigmaLocallyCountableBase Y := by
  simp only [sigmaLocallyCountable, BasisMultiplicity.sum_iff]

/-- σ-discrete bases in sums. -/
theorem SigmaDiscreteBase.sum_iff :
    SigmaDiscreteBase (X ⊕ Y) ↔ SigmaDiscreteBase X ∧ SigmaDiscreteBase Y := by
  simp only [sigmaDiscrete, BasisMultiplicity.sum_iff]

/-- Point-countable bases give a point-countable rectangular basis. -/
theorem HasPointCountableBase.prod (h : HasPointCountableBase X) (k : HasPointCountableBase Y) :
    HasPointCountableBase (X × Y) :=
  pointCountable.mpr ((pointCountable.mp h).prod_unit (pointCountable.mp k))

/-- Point-finite bases give a point-finite rectangular basis. -/
theorem HasPointFiniteBase.prod (h : HasPointFiniteBase X) (k : HasPointFiniteBase Y) :
    HasPointFiniteBase (X × Y) :=
  pointFinite.mpr ((pointFinite.mp h).prod_unit (pointFinite.mp k))

/-- Locally countable bases give a locally countable rectangular basis. -/
theorem HasLocallyCountableBase.prod
    (h : HasLocallyCountableBase X) (k : HasLocallyCountableBase Y) :
    HasLocallyCountableBase (X × Y) :=
  locallyCountable.mpr ((locallyCountable.mp h).prod_unit (locallyCountable.mp k))

/-- Locally finite bases give a locally finite rectangular basis. -/
theorem HasLocallyFiniteBase.prod (h : HasLocallyFiniteBase X) (k : HasLocallyFiniteBase Y) :
    HasLocallyFiniteBase (X × Y) :=
  locallyFinite.mpr ((locallyFinite.mp h).prod_unit (locallyFinite.mp k))

/-- σ-disjoint bases give a σ-disjoint rectangular basis. -/
theorem HasSigmaDisjointBase.prod (h : HasSigmaDisjointBase X) (k : HasSigmaDisjointBase Y) :
    HasSigmaDisjointBase (X × Y) :=
  sigmaDisjoint.mpr ((sigmaDisjoint.mp h).prod_nat (sigmaDisjoint.mp k))

/-- σ-point-finite bases give a σ-point-finite rectangular basis. -/
theorem HasSigmaPointFiniteBase.prod
    (h : HasSigmaPointFiniteBase X) (k : HasSigmaPointFiniteBase Y) :
    HasSigmaPointFiniteBase (X × Y) :=
  sigmaPointFinite.mpr ((sigmaPointFinite.mp h).prod_nat (sigmaPointFinite.mp k))

/-- σ-locally countable bases give a σ-locally countable rectangular basis. -/
theorem HasSigmaLocallyCountableBase.prod
    (h : HasSigmaLocallyCountableBase X) (k : HasSigmaLocallyCountableBase Y) :
    HasSigmaLocallyCountableBase (X × Y) :=
  sigmaLocallyCountable.mpr ((sigmaLocallyCountable.mp h).prod_nat (sigmaLocallyCountable.mp k))

/-- σ-discrete bases give a σ-discrete rectangular basis. -/
theorem SigmaDiscreteBase.prod [h : SigmaDiscreteBase X] [k : SigmaDiscreteBase Y] :
    SigmaDiscreteBase (X × Y) :=
  sigmaDiscrete.mpr ((sigmaDiscrete.mp h).prod_nat (sigmaDiscrete.mp k))

variable [Nonempty X] [Nonempty Y]

/-- Point-countable bases in nonempty products. -/
theorem HasPointCountableBase.prod_iff :
    HasPointCountableBase (X × Y) ↔ HasPointCountableBase X ∧ HasPointCountableBase Y := by
  simp only [pointCountable]
  exact BasisMultiplicity.prod_iff HasBase.prod_unit

/-- Point-finite bases in nonempty products. -/
theorem HasPointFiniteBase.prod_iff :
    HasPointFiniteBase (X × Y) ↔ HasPointFiniteBase X ∧ HasPointFiniteBase Y := by
  simp only [pointFinite]
  exact BasisMultiplicity.prod_iff HasBase.prod_unit

/-- Locally countable bases in nonempty products. -/
theorem HasLocallyCountableBase.prod_iff :
    HasLocallyCountableBase (X × Y) ↔ HasLocallyCountableBase X ∧ HasLocallyCountableBase Y := by
  simp only [locallyCountable]
  exact BasisMultiplicity.prod_iff HasBase.prod_unit

/-- Locally finite bases in nonempty products. -/
theorem HasLocallyFiniteBase.prod_iff :
    HasLocallyFiniteBase (X × Y) ↔ HasLocallyFiniteBase X ∧ HasLocallyFiniteBase Y := by
  simp only [locallyFinite]
  exact BasisMultiplicity.prod_iff HasBase.prod_unit

/-- σ-disjoint bases in nonempty products. -/
theorem HasSigmaDisjointBase.prod_iff :
    HasSigmaDisjointBase (X × Y) ↔ HasSigmaDisjointBase X ∧ HasSigmaDisjointBase Y := by
  simp only [sigmaDisjoint]
  exact BasisMultiplicity.prod_iff HasBase.prod_nat

/-- σ-point-finite bases in nonempty products. -/
theorem HasSigmaPointFiniteBase.prod_iff : HasSigmaPointFiniteBase (X × Y) ↔
    HasSigmaPointFiniteBase X ∧ HasSigmaPointFiniteBase Y := by
  simp only [sigmaPointFinite]
  exact BasisMultiplicity.prod_iff HasBase.prod_nat

/-- σ-locally countable bases in nonempty products. -/
theorem HasSigmaLocallyCountableBase.prod_iff : HasSigmaLocallyCountableBase (X × Y) ↔
    HasSigmaLocallyCountableBase X ∧ HasSigmaLocallyCountableBase Y := by
  simp only [sigmaLocallyCountable]
  exact BasisMultiplicity.prod_iff HasBase.prod_nat

/-- σ-discrete bases in nonempty products. -/
theorem SigmaDiscreteBase.prod_iff :
    SigmaDiscreteBase (X × Y) ↔ SigmaDiscreteBase X ∧ SigmaDiscreteBase Y := by
  simp only [sigmaDiscrete]
  exact BasisMultiplicity.prod_iff HasBase.prod_nat

end TopologyByExample
