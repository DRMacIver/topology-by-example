/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.MatrixGroup
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Five questions on anticompact or sequentially discrete groups

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MatrixGroup

open FrontierMined

private theorem obstruction {X : Type} [TopologicalSpace X] [ConnectedSpace X] [Nontrivial X] :
    ¬ TotallyDisconnectedSpace X := by
  intro h
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  exact hne (isPreconnected_univ.subsingleton (Set.mem_univ x) (Set.mem_univ y))

/-- TBE-OP-10002. -/
theorem proved10002 : Curated100Frontier10002 := by
  obtain ⟨X, t, g, a, c, h, s⟩ := TopologyByExample.MatrixGroup.witness
  exact ⟨X, t, g, AnticompactSpace.sequentiallyDiscreteSpace, obstruction⟩

/-- TBE-OP-10474. -/
theorem proved10474 : Curated100Frontier10474 := by
  obtain ⟨X, t, g, s, h⟩ := proved10002
  exact ⟨X, t, g, s, fun _ ↦ h inferInstance⟩

/-- TBE-OP-10416. -/
theorem proved10416 : Curated100Frontier10416 := by
  obtain ⟨X, t, g, a, c, h, s⟩ := TopologyByExample.MatrixGroup.witness
  exact ⟨X, t, g, a, fun _ ↦ obstruction (X := X) inferInstance⟩

/-- TBE-OP-10269. -/
theorem proved10269 : Curated100Frontier10269 := by
  obtain ⟨X, t, g, a, c, h, s⟩ := TopologyByExample.MatrixGroup.witness
  exact ⟨X, t, g, AnticompactSpace.sequentiallyDiscreteSpace,
    fun _ ↦ obstruction (X := X) inferInstance⟩

/-- TBE-OP-10193. -/
theorem proved10193 : Curated100Frontier10193 := by
  obtain ⟨X, t, g, s, h⟩ := proved10269
  exact ⟨X, t, g, CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, h⟩

end TopologyByExample.OpenProblems.Solutions.MatrixGroup
