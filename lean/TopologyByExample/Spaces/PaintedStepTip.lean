/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StepTip
public import TopologyByExample.Theorems.PaintedTransfer
public import TopologyByExample.Theorems.TipPaint

/-!
# Distinguishing a countable dense set in the step function quotient

The multiplicity two singles out the added point. Distinct larger
multiplicities distinguish a countable dense subset of the Hausdorff
component. Hence every homeomorphism preserves every open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.PaintedStepTip

attribute [local instance] StepInduced.metrizable StepInduced.secondCountable
  StepTip.aspherical StepTip.metacompact StepTip.dimension StepTip.t1

/-- The number of additional copies at each point. -/
def extra : StepTip.Space → ℕ := (CountableTip.paint (X := StepInduced.Space)).choose

/-- Replace points by finite fibres, with the topology induced by projection. -/
abbrev Space := PaintedCopies.Space extra

theorem nonempty : Nonempty Space := ⟨PaintedCopies.sectionMap extra CountableTip.tip⟩

theorem compactOpen : CompactOpenHomeoGroup Space :=
  PaintedCopies.compactOpen (CountableTip.paint (X := StepInduced.Space)).choose_spec.2.2.2

theorem dimension : DimAtMostOneSpace Space := PaintedCopies.dimension

theorem metacompact : MetacompactSpace Space := PaintedCopies.metacompact

theorem aspherical : AsphericalSpace Space := PaintedCopies.aspherical

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  PaintedCopies.not_torsionFree StepTip.not_torsionFreeFundamentalGroup

end TopologyByExample.PaintedStepTip
