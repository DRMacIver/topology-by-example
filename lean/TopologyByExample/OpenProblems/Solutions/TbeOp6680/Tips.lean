/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ForkTips
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential

/-!
# Further properties of the fork with nondiscrete tips

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkTipsExamples

open FrontierMined ForkTips

private theorem has_anticompact : AnticompactSpace ForkTips := inferInstance

private theorem has_contractible : ContractibleSpace ForkTips := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkTips := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence ForkTips)
    :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_fixedPointProperty : FixedPointProperty ForkTips := inferInstance

/-- TBE-OP-9224 follows from the fork with nondiscrete tips. -/
theorem op9224 : Curated100Frontier9224 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyConnected⟩

/-- TBE-OP-9551 follows from the fork with nondiscrete tips. -/
theorem op9551 : Curated100Frontier9551 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyConnected⟩

/-- TBE-OP-9592 follows from the fork with nondiscrete tips. -/
theorem op9592 : Curated100Frontier9592 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-9825 follows from the fork with nondiscrete tips. -/
theorem op9825 : Curated100Frontier9825 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyPathConnected⟩

/-- TBE-OP-9848 follows from the fork with nondiscrete tips. -/
theorem op9848 : Curated100Frontier9848 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10061 follows from the fork with nondiscrete tips. -/
theorem op10061 : Curated100Frontier10061 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyPathConnected⟩

/-- TBE-OP-10078 follows from the fork with nondiscrete tips. -/
theorem op10078 : Curated100Frontier10078 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-10138 follows from the fork with nondiscrete tips. -/
theorem op10138 : Curated100Frontier10138 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10549 follows from the fork with nondiscrete tips. -/
theorem op10549 : Curated100Frontier10549 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_fixedPointProperty, not_ccc⟩

/-- TBE-OP-10699 follows from the fork with nondiscrete tips. -/
theorem op10699 : Curated100Frontier10699 :=
  ⟨ForkTips, inferInstance, has_fixedPointProperty, not_ccc, no_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.ForkTipsExamples
