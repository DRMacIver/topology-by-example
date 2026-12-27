/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Signs
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.ProjectionNegative

/-!
# Acyclic models with prescribed fundamental group properties

An acyclic space contributes no reduced Euler characteristic, and
satisfies all three integral homology conditions. A point gives the
neutral realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open CWComplexes hiding HasEuler
open IndependentProjection

/-- A rationally acyclic space has finite total rational homology and Euler value one. -/
theorem euler_acyclic {X : Type} [TopologicalSpace X] (h : RationallyAcyclicSpace X) :
    HasEuler X 1 :=
  hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic

/-- An acyclic, aspherical countable model suffices to prescribe the two
fundamental group coordinates while retaining the other four. -/
theorem acyclic_model {X : Type} [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X]
    [Countable X] {g t : Bool} (h : AcyclicSpace X) (ha : AsphericalSpace X)
    (hg : FinitelyGeneratedFundamentalGroupSpace X ↔ g = true)
    (ht : TorsionFreeFundamentalGroupSpace X ↔ t = true) :
    Realized true g t true true true 1 := by
  have := h.pathConnected
  apply Signs.realized (X := X)
  exact ⟨iff_of_true ha rfl, hg, ht, iff_of_true acyclic_finitelyGeneratedHomology rfl,
    iff_of_true acyclic_torsionFreeHomology rfl, iff_of_true acyclic_trivialFirstHomology rfl,
    euler_acyclic acyclic_rationallyAcyclic⟩

/-- A point gives all positive signs and contributes zero reduced Euler characteristic. -/
theorem point : Realized true true true true true true 1 :=
  acyclic_model (X := Unit) contractible_acyclic subsingleton_aspherical
    (iff_of_true subsingleton_finitelyGeneratedFundamentalGroup rfl)
    (iff_of_true subsingleton_torsionFreeFundamentalGroup rfl)

end TopologyByExample.CoreHomotopy
