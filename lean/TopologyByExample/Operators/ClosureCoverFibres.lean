/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InducedClosureCovers
public import TopologyByExample.Operators.IndiscreteBlowUps

/-!
# Replacing points by nonempty indiscrete fibres

Four covering and shrinking properties are insensitive to the size
of a fibre of indistinguishable points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X I : Type u} [TopologicalSpace X]

namespace KolmogorovQuotient

/-- The Hausdorff condition on the quotient amounts to the R₁ condition on the base. -/
theorem hClosed_iff : HClosedSpace (SeparationQuotient X) ↔ R1Space X ∧ QuasiHClosedSpace X :=
  and_congr t2Space_iff_r1Space quasiHClosed_iff

end KolmogorovQuotient

namespace IndiscreteProd

variable [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I]

/-- Quasi-H-closedness is unchanged by an indiscrete factor. -/
theorem quasiHClosed_iff : QuasiHClosedSpace (X × I) ↔ QuasiHClosedSpace X :=
  KolmogorovQuotient.quasiHClosed_iff.symm.trans
    ((QuasiHClosedSpace.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.quasiHClosed_iff)

/-- Almost Lindelöfness is unchanged by an indiscrete factor. -/
theorem almostLindelof_iff : AlmostLindelofSpace (X × I) ↔ AlmostLindelofSpace X :=
  KolmogorovQuotient.almostLindelof_iff.symm.trans
    ((AlmostLindelofSpace.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.almostLindelof_iff)

/-- Feeble compactness is unchanged by an indiscrete factor. -/
theorem feeblyCompact_iff : FeeblyCompactSpace (X × I) ↔ FeeblyCompactSpace X :=
  KolmogorovQuotient.feeblyCompact_iff.symm.trans
    ((FeeblyCompactSpace.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.feeblyCompact_iff)

/-- Quasi-regularity is unchanged by an indiscrete factor. -/
theorem quasiRegular_iff : QuasiRegularSpace (X × I) ↔ QuasiRegularSpace X :=
  KolmogorovQuotient.quasiRegular_iff.symm.trans
    ((QuasiRegularSpace.invariant (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.quasiRegular_iff)

end IndiscreteProd

namespace SinglePointBlowUp

/-- Duplicating one point preserves and reflects quasi-H-closedness. -/
theorem quasiHClosed_iff : QuasiHClosedSpace (SinglePointBlowUp X) ↔ QuasiHClosedSpace X :=
  QuasiHClosedSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating one point preserves and reflects almost Lindelöfness. -/
theorem almostLindelof_iff : AlmostLindelofSpace (SinglePointBlowUp X) ↔ AlmostLindelofSpace X :=
  AlmostLindelofSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating one point preserves and reflects feeble compactness. -/
theorem feeblyCompact_iff : FeeblyCompactSpace (SinglePointBlowUp X) ↔ FeeblyCompactSpace X :=
  FeeblyCompactSpace.induced_iff isInducing_retract retract_surjective

/-- Duplicating one point preserves and reflects quasi-regularity. -/
theorem quasiRegular_iff : QuasiRegularSpace (SinglePointBlowUp X) ↔ QuasiRegularSpace X :=
  QuasiRegularSpace.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUp

namespace SinglePointBlowUpBy

/-- Enlarging one indiscrete fibre preserves and reflects quasi-H-closedness. -/
theorem quasiHClosed_iff : QuasiHClosedSpace (SinglePointBlowUpBy X I) ↔ QuasiHClosedSpace X :=
  QuasiHClosedSpace.induced_iff isInducing_retract retract_surjective

/-- Enlarging one indiscrete fibre preserves and reflects almost Lindelöfness. -/
theorem almostLindelof_iff :
    AlmostLindelofSpace (SinglePointBlowUpBy X I) ↔ AlmostLindelofSpace X :=
  AlmostLindelofSpace.induced_iff isInducing_retract retract_surjective

/-- Enlarging one indiscrete fibre preserves and reflects feeble compactness. -/
theorem feeblyCompact_iff : FeeblyCompactSpace (SinglePointBlowUpBy X I) ↔ FeeblyCompactSpace X :=
  FeeblyCompactSpace.induced_iff isInducing_retract retract_surjective

/-- Enlarging one indiscrete fibre preserves and reflects quasi-regularity. -/
theorem quasiRegular_iff : QuasiRegularSpace (SinglePointBlowUpBy X I) ↔ QuasiRegularSpace X :=
  QuasiRegularSpace.induced_iff isInducing_retract retract_surjective

end SinglePointBlowUpBy

end TopologyByExample
