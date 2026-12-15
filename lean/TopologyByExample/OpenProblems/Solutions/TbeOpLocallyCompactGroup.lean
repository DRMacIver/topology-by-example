/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.Metacompactness

/-!
# Resolutions of locally compact topological group frontier problems

Applies `TopologyByExample.Theorems.LocallyCompactGroup` to refute six frontier-mined open problems
about locally compact and σ-compact topological groups:

* `TBE-OP-7305`: every locally compact topological group is paracompact;
* `TBE-OP-7815`: every locally compact topological group is countably metacompact;
* `TBE-OP-8237`: every locally compact topological group is countably paracompact;
* `TBE-OP-8433`: every locally compact topological group is metacompact;
* `TBE-OP-8587`: every locally compact topological group is normal;
* `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open TopologyByExample.OpenProblems.FrontierMined

/-- Resolution of `TBE-OP-7305`: every locally compact topological group is paracompact. -/
theorem not_curated100Frontier7305 : ¬Curated100Frontier7305 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-7815`: every locally compact topological group is countably
metacompact. -/
theorem not_curated100Frontier7815 : ¬Curated100Frontier7815 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8237`: every locally compact topological group is countably
paracompact. -/
theorem not_curated100Frontier8237 : ¬Curated100Frontier8237 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8433`: every locally compact topological group is metacompact. -/
theorem not_curated100Frontier8433 : ¬Curated100Frontier8433 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8587`: every locally compact topological group is normal. -/
theorem not_curated100Frontier8587 : ¬Curated100Frontier8587 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies
the countable chain condition. -/
theorem not_curated100Frontier9369 : ¬Curated100Frontier9369 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, ⟨_, _⟩, hnot⟩
  exact hnot fun S hSo hSdisj ↦
    countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj

end TopologyByExample.OpenProblems.Solutions
