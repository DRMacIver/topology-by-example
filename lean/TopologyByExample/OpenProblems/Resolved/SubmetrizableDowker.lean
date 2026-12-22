/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# Two formulations of the submetrizable Dowker problem

The coarser metrizable topology supplies the separation axiom. On a normal space
countable metacompactness is equivalent to countable paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-9723 is equivalent to the submetrizable Dowker problem TBE-OP-0556. -/
theorem curated100Frontier9723_iff_submetrizableDowkerSpace :
    FrontierMined.Curated100Frontier9723 ↔ SetTheoreticFlagship.SubmetrizableDowkerSpace := by
  constructor
  · rintro ⟨X, t, hn, hs, hm⟩
    exact ⟨X, t, ⟨hn, inferInstance, fun _ => hm inferInstance⟩, hs⟩
  · rintro ⟨X, t, ⟨hn, _, hp⟩, hs⟩
    exact ⟨X, t, hn, hs, fun _ => hp countablyParacompactSpace_of_normal_countablyMetacompact⟩

end TopologyByExample.OpenProblems.Resolved
