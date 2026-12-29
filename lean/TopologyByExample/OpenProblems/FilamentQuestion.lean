/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# Filament connectedness by finite unions

The second alternative in TBE-OP-0343 asked for one filament continuum through
each pair. Prajs's definition allows a connected finite union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Opit2Ch18To37

/-- Prajs's filament dichotomy [pearl-2007-open-problems-ii, Ch. 37, definition (viii),
p. 350 and Question 15, p. 352]. Must a homogeneous metric continuum be filament
additive or have a connected finite union of filaments through any two points? -/
@[expose] public def PrajsHomogeneousFilamentAdditiveOrFiniteUnionConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    (∀ F₁ F₂ : Set X, IsFilamentSubcontinuum F₁ → IsFilamentSubcontinuum F₂ →
      (F₁ ∩ F₂).Nonempty → IsFilamentSubcontinuum (F₁ ∪ F₂)) ∨
    (∀ x y : X, ∃ (m : ℕ) (F : Fin m → Set X), (∀ i, IsFilamentSubcontinuum (F i)) ∧
      IsConnected (⋃ i, F i) ∧ x ∈ ⋃ i, F i ∧ y ∈ ⋃ i, F i)

end TopologyByExample.OpenProblems.Opit2Ch18To37
