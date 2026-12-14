/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DiscreteSupportExtension
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Theorems.AntiSequential

/-!
# Further properties of the finite support extension of the discrete reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals

open FrontierMined FiniteSupportExtension Cardinal

private abbrev Space := FiniteSupportExtension (WithDiscreteTopology ℝ)

private theorem size : #Space = 𝔠 :=
  mk_eq.trans ((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real)

private theorem anti : AnticompactSpace Space := anticompact_of_discrete

private theorem has_ultraconnected : UltraconnectedSpace Space := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := anti
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-8194 follows from the finite support extension of the discrete reals. -/
theorem op8194 : Curated100Frontier8194 :=
  ⟨Space, inferInstance, anti, size, has_ultraconnected⟩

/-- TBE-OP-9840 follows from the finite support extension of the discrete reals. -/
theorem op9840 : Curated100Frontier9840 :=
  ⟨Space, inferInstance, size, has_ultraconnected, no_nontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals
