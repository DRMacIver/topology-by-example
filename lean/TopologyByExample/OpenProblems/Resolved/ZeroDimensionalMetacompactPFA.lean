/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SparseTwin059
import TopologyByExample.Theorems.SpreadLindelofPFA

/-!
# Zero-dimensional hereditarily separable spaces under PFA

The regular countable-spread theorem makes the space hereditarily Lindelöf.
Perfect normality then gives the required covering property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open SetTheory

/-- TBE-OP-8081. Under PFA every zero-dimensional hereditarily separable space
is countably metacompact. -/
public theorem pfa_not_frontier8081 (h : PFA) :
    ¬ FrontierMined.Curated100Frontier8081 := by
  rintro ⟨X, _, _, _, hn⟩
  have : CountableSpread X := countableSpread_of_hereditarilySeparable
  have : HereditarilyLindelofSpace X := NoS.pfa_regular h
  have : PerfectlyNormalSpace X :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : CountablyParacompactSpace X := countablyParacompactSpace_of_perfectlyNormalSpace
  exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved
