/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace

/-!
# Witnesses from the Fraga–Rodrigues countably compact group

The Fraga–Rodrigues group is a Hausdorff countably compact topological group with no nontrivial
convergent sequence, in which some countable set has noncompact closure. A $T_1$ space without
nontrivial convergent sequences is sequentially discrete. If the group were radial it would be a
P-space, and a countably compact $T_1$ P-space is finite, hence compact, so every closure would
be compact. Hence the group is not radial.

These facts settle TBE-OP-10419 and 10814 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup

open FrontierMined TopologyByExample.Spaces.FragaRodriguesWallace

/-- The Fraga–Rodrigues countably compact group, as a carrier for the witnesses below. -/
abbrev X : Type := FragaRodriguesGroup

attribute [local instance] group_t2Space group_countablyCompactSpace

private theorem sequentiallyDiscrete : SequentiallyDiscreteSpace X :=
  CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    group_not_hasNontrivialConvergentSequence

private theorem not_radialSpace : ¬RadialSpace X := fun _ => by
  have := sequentiallyDiscrete
  have : PSpace X := SequentiallyDiscreteSpace.pSpace_of_radialSpace
  have : Finite X := PSpace.finite_of_countablyCompactSpace
  exact group_not_omegaBounded fun _ _ => isClosed_closure.isCompact

/-- TBE-OP-10419: a space admitting a topological group structure, with no nontrivial convergent
sequence, that is not radial. -/
theorem op10419 : Curated100Frontier10419 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure,
    group_not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- TBE-OP-10814: a sequentially discrete space admitting a topological group structure that is
not radial. -/
theorem op10814 : Curated100Frontier10814 :=
  ⟨X, inferInstance, group_admitsTopologicalGroupStructure, sequentiallyDiscrete, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.FragaRodriguesGroup
