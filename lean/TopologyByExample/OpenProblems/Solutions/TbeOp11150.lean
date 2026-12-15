/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.FiniteModificationPower

/-!
# TBE-OP-11150

TBE-OP-11150: there is a homogeneous Urysohn space that is not functionally Hausdorff. The proof
uses `TopologyByExample.Spaces.FiniteModificationPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11150

open TopologyByExample.FiniteModificationPower

/-- TBE-OP-11150: there is a homogeneous Urysohn space that is not functionally Hausdorff. -/
theorem curated100Frontier11150 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11150 :=
  ⟨FinMod TychonoffCorkscrew.Space, inferInstance, homogeneousSpace, inferInstance,
    not_functionallyHausdorffSpace (a := .neg) (b := .pos) (fun h ↦ by cases h)
      fun _ hf ↦ TychonoffCorkscrew.ideal_values_eq hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11150
