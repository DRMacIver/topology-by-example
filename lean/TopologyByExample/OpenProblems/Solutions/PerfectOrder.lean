/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PerfectOrderParacompact
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.Metacompactness

/-!
# TBE-OP-9697 and TBE-OP-10444: perfectly normal linearly ordered spaces

TBE-OP-9697 asks for a linearly orderable, perfectly normal space that is not paracompact, and
TBE-OP-10444 for one that is not metacompact. There is none: a linearly ordered space in which
every closed set is a `Gδ` set is paracompact
(`TopologyByExample.paracompactSpace_of_orderTopology_of_isGδ`), and a paracompact space is
metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.PerfectOrder

open FrontierMined

/-- **TBE-OP-9697.** No linearly orderable, perfectly normal space fails to be paracompact. -/
theorem op9697 : ¬ Curated100Frontier9697 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnp⟩
  exact hnp paracompactSpace_of_orderTopology_of_perfectlyNormalSpace

/-- **TBE-OP-10444.** No linearly orderable, perfectly normal space fails to be metacompact. -/
theorem op10444 : ¬ Curated100Frontier10444 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnm⟩
  have : ParacompactSpace X := paracompactSpace_of_orderTopology_of_perfectlyNormalSpace
  exact hnm inferInstance

end TopologyByExample.OpenProblems.Solutions.PerfectOrder
