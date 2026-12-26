/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Compact witnesses of countable character under indiscrete blow-ups

Adding indistinguishable points does not affect neighbourhood bases
of compact sets pulled back from the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X I : Type u} [TopologicalSpace X]

namespace IndiscreteProd

variable [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I]

/-- Indiscrete factors preserve and reflect countable type. -/
theorem countableType_iff : CountableTypeSpace (X × I) ↔ CountableTypeSpace X :=
  KolmogorovQuotient.countableType_iff.symm.trans
    ((CountableTypeSpace.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countableType_iff)

/-- Indiscrete factors preserve and reflect pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (X × I) ↔ PointwiseCountableType X :=
  KolmogorovQuotient.pointwiseCountableType_iff.symm.trans
    ((PointwiseCountableType.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.pointwiseCountableType_iff)

/-- Indiscrete factors preserve and reflect existence of compact witnesses. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (X × I) ↔ HasCompactSetOfCountableCharacter X :=
  KolmogorovQuotient.compactCountableCharacter_iff.symm.trans
    ((HasCompactSetOfCountableCharacter.invariant
      (separationQuotientProdIndiscreteEquiv X I)).trans
        KolmogorovQuotient.compactCountableCharacter_iff)

end IndiscreteProd

namespace SinglePointBlowUp

/-- Duplicating one point preserves and reflects countable type. -/
theorem countableType_iff :
    CountableTypeSpace (SinglePointBlowUp X) ↔ CountableTypeSpace X :=
  CountableTypeSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating one point preserves and reflects pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (SinglePointBlowUp X) ↔ PointwiseCountableType X :=
  PointwiseCountableType.induced_iff isInducing_retract retract_surjective

/-- Duplicating one point preserves and reflects existence of compact witnesses. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (SinglePointBlowUp X) ↔ HasCompactSetOfCountableCharacter X :=
  HasCompactSetOfCountableCharacter.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUp

namespace SinglePointBlowUpBy

/-- Enlarging one indiscrete fibre preserves and reflects countable type. -/
theorem countableType_iff :
    CountableTypeSpace (SinglePointBlowUpBy X I) ↔ CountableTypeSpace X :=
  CountableTypeSpace.induced_iff isInducing_retract retract_surjective

/-- Enlarging one indiscrete fibre preserves and reflects pointwise countable type. -/
theorem pointwiseCountableType_iff :
    PointwiseCountableType (SinglePointBlowUpBy X I) ↔ PointwiseCountableType X :=
  PointwiseCountableType.induced_iff isInducing_retract retract_surjective

/-- Enlarging one indiscrete fibre preserves and reflects existence of compact witnesses. -/
theorem compactCountableCharacter_iff :
    HasCompactSetOfCountableCharacter (SinglePointBlowUpBy X I) ↔
      HasCompactSetOfCountableCharacter X :=
  HasCompactSetOfCountableCharacter.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUpBy

end TopologyByExample
