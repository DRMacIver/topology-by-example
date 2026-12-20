/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.SumPoint

/-!
# Additional summands for the algebraic coordinates

A disjoint summand can change homology without affecting the refinement
properties. These are the sufficient hypotheses used in the sum construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- The signs controlled by an additional summand, in the order g,D,t,h.
The disjoint union itself forces the negative arc, fixed point and cut point signs.
The existing Sierpiński factor supplies the obstruction to local arcs. -/
def Summand (Y : Type) [TopologicalSpace Y] (g D t h : Prop) : Prop :=
  Nonempty Y ∧ Alpha.Space .one Y ∧ BaireSpace Y ∧ CountableDimensionalSpace Y ∧
    CountablePiWeight Y ∧ (FinitelyGeneratedHomologySpace Y ↔ g) ∧
    (HasCountableDispersionSet Y ↔ D) ∧ LocalHomotopy.SemiContractible Y ∧
    StronglyParacompactSpace Y ∧ SubparacompactSpace Y ∧
    (TorsionFreeFundamentalGroupSpace Y ↔ t) ∧ (TrivialFirstHomologySpace Y ↔ h) ∧
    WeightAtMostContinuum Y

end TopologyByExample.Pilot
