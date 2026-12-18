/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Theorems.RadialExtremal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Extremal disconnectedness and radiality

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.RadialGroupQuestions

open FrontierMined SetTheoreticFlagship KolmogorovQuotient

/-- TBE-OP-8085 has no witness, with no separation assumption. -/
public theorem not_op8085 : ¬ Curated100Frontier8085 := by
  rintro ⟨X, t, he, hr, hn⟩
  exact hn RadialExtremal.locallyConnected

/-- TBE-OP-9545 reduces to the nondiscrete Hausdorff group question. -/
public theorem op9545 : Curated100Frontier9545 ↔ ArhangelskiiExtremallyDisconnectedGroup := by
  constructor
  · rintro ⟨X, t, ⟨g, hg⟩, he, hn⟩
    refine ⟨SeparationQuotient X, inferInstance, inferInstance, inferInstance, inferInstance,
      extremallyDisconnected_iff.mpr he, fun _ ↦ hn ?_⟩
    have : FrechetUrysohnSpace X := frechetUrysohnSpace_iff.mp inferInstance
    exact CompactHausdorff.frechetUrysohn_radial
  · rintro ⟨G, g, t, hg, ht, he, hn⟩
    exact ⟨G, t, ⟨g, hg⟩, he, fun _ ↦ hn RadialExtremal.discrete⟩

end TopologyByExample.OpenProblems.Resolved.RadialGroupQuestions
