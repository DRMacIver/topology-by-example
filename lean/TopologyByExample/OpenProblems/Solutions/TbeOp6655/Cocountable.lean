/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential

/-!
# Further properties of the finite support extension of the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable

open FrontierMined FiniteSupportExtension

private theorem has_anticompact : AnticompactSpace CocountableReals := inferInstance

private theorem has_ultraconnected : UltraconnectedSpace CocountableReals := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    CocountableReals) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-7514 follows from the finite support extension of the cocountable reals. -/
theorem op7514 : Curated100Frontier7514 :=
  ⟨CocountableReals, inferInstance, has_anticompact, has_ultraconnected,
    CocountableReals.not_countablyTightSpace⟩

/-- TBE-OP-9086 follows from the finite support extension of the cocountable reals. -/
theorem op9086 : Curated100Frontier9086 :=
  ⟨CocountableReals, inferInstance, has_ultraconnected,
    CocountableReals.not_countablyTightSpace, no_nontrivialConvergentSequence⟩

/-- TBE-OP-11012 follows from the finite support extension of the cocountable reals. -/
theorem op11012 : Curated100Frontier11012 :=
  ⟨CocountableReals, inferInstance, CocountableReals.pSpace, has_ultraconnected,
    CocountableReals.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable
