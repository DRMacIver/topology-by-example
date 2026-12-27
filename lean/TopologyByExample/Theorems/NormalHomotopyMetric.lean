/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalANRChain
public import TopologyByExample.Theorems.NormalANRComplete
public import TopologyByExample.Theorems.NormalHomotopyTargets

/-!
# Homotopy extension for metrizable targets

Separability and complete metrizability both follow from the absolute
neighbourhood retract property for normal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace unitInterval

namespace TopologyByExample

variable {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]

/-- Every metrizable absolute neighbourhood retract for normal spaces is Polish. -/
theorem IsNormalANR.polish (hY : IsNormalANR Y) : PolishSpace Y :=
  { hY.secondCountable, hY.completelyMetrizable with }

/-- Homotopy extension for every metrizable absolute neighbourhood
retract for normal spaces, with any normal source. -/
theorem NormalHomotopy.of_metrizable {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {A : Set X} (hA : IsClosed A) (hY : IsNormalANR Y) (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.polish
  exact of_polish hA hY f

end TopologyByExample
