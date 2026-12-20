/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Profiles

/-!
# Contractible building blocks with countable dispersion sets

Record a closed point and the signs needed for joining the pieces.
We keep the arc conditions out of the common data, since a single
comparable pair in a chosen factor will force both failures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- Input data for the dispersion-positive assembly, with the five arguments in order
α₁, Baire, countable π-weight, strong paracompactness and subparacompactness. -/
def Block (X : Type) [TopologicalSpace X] (a b p s c : Prop) : Prop :=
  (AlphaOne X ↔ a) ∧ (BaireSpace X ↔ b) ∧ CountableDimensionalSpace X ∧
    (CountablePiWeight X ↔ p) ∧ HasCountableDispersionSet X ∧
    (StronglyParacompactSpace X ↔ s) ∧ (SubparacompactSpace X ↔ c) ∧
    WeightAtMostContinuum X ∧ ContractibleSpace X ∧ FixedPointProperty X ∧
    ∃ x : X, IsClosed {x}

/-- Existence of a building block with the indicated five signs. -/
def Available (a b p s c : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Block X a b p s c

end TopologyByExample.Pilot
