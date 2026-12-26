/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.FiniteSupportHomotopy
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.StronglyConnectedCovering

/-!
# An ultranormal acyclic space with no contractible neighbourhoods

Take the countable power of the finite support extension of the convergent
sequence. A contraction of a neighbourhood in the power would contract the
whole factor by restricting to a free coordinate and projecting back.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11451. The power even fails semilocal contractibility. -/
theorem finiteSupportPower : FrontierMined.RankedTriple0784 := by
  let Y := FiniteSupportExtension (OnePoint ℕ)
  refine ⟨ℕ → Y, inferInstance, ?_, SatM.ultranormalSpace_of_normal_stronglyConnected, ?_⟩
  · have : AcyclicSpace (ℕ → Y) := LocalHomotopy.acyclic_of_weak
      (LocalHomotopy.weakContractible_power.mpr FiniteSupportExtension.weakContractible)
    exact CWComplexes.acyclic_finitelyGeneratedHomology
  · exact fun h ↦ FiniteSupportExtension.not_contractible
      (LocalHomotopy.semiContractible_power.mp (LocalHomotopy.semi_of_weak h))

end TopologyByExample.OpenProblems.Resolved
