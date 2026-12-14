/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ForkPower
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential

/-!
# Further properties of the finite support space over the three-point fork

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkPowerExamples

open FrontierMined ForkPower

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set ForkPower) :=
  not_not.mpr meagre

private theorem has_anticompact : AnticompactSpace ForkPower := inferInstance

private theorem has_contractible : ContractibleSpace ForkPower := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkPower := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    ForkPower) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_locallyPathConnected : LocallyPathConnectedSpace ForkPower := inferInstance

/-- TBE-OP-9223 follows from the finite support space over the three-point fork. -/
theorem op9223 : Curated100Frontier9223 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_ccc⟩

/-- TBE-OP-9513 follows from the finite support space over the three-point fork. -/
theorem op9513 : Curated100Frontier9513 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_second_category⟩

/-- TBE-OP-9549 follows from the finite support space over the three-point fork. -/
theorem op9549 : Curated100Frontier9549 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_ccc⟩

/-- TBE-OP-9577 follows from the finite support space over the three-point fork. -/
theorem op9577 : Curated100Frontier9577 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9593 follows from the finite support space over the three-point fork. -/
theorem op9593 : Curated100Frontier9593 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-9826 follows from the finite support space over the three-point fork. -/
theorem op9826 : Curated100Frontier9826 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_separable⟩

/-- TBE-OP-9829 follows from the finite support space over the three-point fork. -/
theorem op9829 : Curated100Frontier9829 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_baire⟩

/-- TBE-OP-9832 follows from the finite support space over the three-point fork. -/
theorem op9832 : Curated100Frontier9832 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_second_category⟩

/-- TBE-OP-9846 follows from the finite support space over the three-point fork. -/
theorem op9846 : Curated100Frontier9846 :=
  ⟨ForkPower, inferInstance, has_contractible, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10015 follows from the finite support space over the three-point fork. -/
theorem op10015 : Curated100Frontier10015 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10060 follows from the finite support space over the three-point fork. -/
theorem op10060 : Curated100Frontier10060 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_baire⟩

/-- TBE-OP-10062 follows from the finite support space over the three-point fork. -/
theorem op10062 : Curated100Frontier10062 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_separable⟩

/-- TBE-OP-10079 follows from the finite support space over the three-point fork. -/
theorem op10079 : Curated100Frontier10079 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-10118 follows from the finite support space over the three-point fork. -/
theorem op10118 : Curated100Frontier10118 :=
  ⟨ForkPower, inferInstance, has_contractible, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10131 follows from the finite support space over the three-point fork. -/
theorem op10131 : Curated100Frontier10131 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10139 follows from the finite support space over the three-point fork. -/
theorem op10139 : Curated100Frontier10139 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10770 follows from the finite support space over the three-point fork. -/
theorem op10770 : Curated100Frontier10770 :=
  ⟨ForkPower, inferInstance, has_locallyPathConnected, not_baire,
    no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10927 follows from the finite support space over the three-point fork. -/
theorem op10927 : Curated100Frontier10927 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_locallyPathConnected, not_baire⟩

end TopologyByExample.OpenProblems.Solutions.ForkPowerExamples
