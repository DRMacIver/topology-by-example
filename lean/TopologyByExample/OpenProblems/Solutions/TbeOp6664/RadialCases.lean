/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.SubmetrizableRadial
public import TopologyByExample.OpenProblems.Solutions.TbeOp6664.Submetrizable
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Radiality and a coarser metrizable topology

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases

open FrontierMined BiconnectedGroups

/-- TBE-OP-9340. A radial submetrizable space is sequential. -/
theorem op9340 : ¬Curated100Frontier9340 := by
  rintro ⟨X, t, hr, hs, hn⟩
  have : FrechetUrysohnSpace X := RadialSpace.frechetUrysohn_of_submetrizable
  exact hn inferInstance

/-- TBE-OP-9837. Uncountable tightness rules out radiality for the biconnected group. -/
theorem op9837 : Curated100Frontier9837 := by
  refine ⟨Example, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  have : FrechetUrysohnSpace Example := RadialSpace.frechetUrysohn_of_submetrizable
  exact not_countablyTight_example CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases
