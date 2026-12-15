/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Cardinals.CoreCoverage
public import TopologyByExample.Forcing.LargeCardinals.Supercompact
public import TopologyByExample.Forcing.Examples.LargePowerSingularCountablePower

/-!
# Newly admitted frontier questions

`tools/expand_open_problems.py` appends statements here. The other files in this directory
group earlier questions by subject and named space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- A first-countable space above the continuum with small cellularity and Lindelöf degree
[Topology by Example, the Classic Six, order 01122102; Type A (ZFC)]. Is there an infinite
first-countable Hausdorff space X with c(X) = L(X) = 𝔠 < d(X) = w(X) = |X|? -/
def FirstCountableSmallCellularityAndDegree : Prop :=
  TopologyByExample.Cardinals.Coverage.Realised TopologyByExample.Cardinals.Coverage.smallDegree

/-- Formalising a large countable power at ℵω from a supercompact cardinal [Topology by Example,
the Classic Six, the 32 orders excluded by the countable power bound; Type B (Conditional)]. Given
a countable transitive model of ZFC with a supercompact cardinal, construct a countable transitive
model of ZFC satisfying CH, 2^ℵ₁ = ℵ₂ and (ℵω)^ℵ₀ ≥ ℵ_(ω+3). -/
def ModelWithLargeCountablePowerAtAlephOmega : Prop :=
  (∃ M : TopologyByExample.Forcing.CTM.{0},
    ∃ κ, TopologyByExample.Forcing.IsSupercompactIn M.carrier κ) →
  ∃ N : TopologyByExample.Forcing.CTM.{0}, TopologyByExample.Forcing.CHIn N.carrier ∧
    TopologyByExample.Forcing.HasInjectionIn N.carrier
      (TopologyByExample.Forcing.TransitiveModel.powersetIn N.carrier
        (TopologyByExample.Forcing.aleph1In N.carrier))
      (TopologyByExample.Forcing.aleph2In N.carrier) ∧
    TopologyByExample.Forcing.Singular.CountablePowerIn N.carrier 3

end TopologyByExample.OpenProblems.FrontierMined
