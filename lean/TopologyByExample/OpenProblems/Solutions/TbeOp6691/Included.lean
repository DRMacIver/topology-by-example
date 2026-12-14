/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6691
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Further properties of the included-point extension of the rigid tree

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included

open FrontierMined RigidTreeExtensions

attribute [local instance] ClosedTree.dispersion

private theorem has_biconnected : BiconnectedSpace ClosedTree :=
  inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace ClosedTree ∧
    WeaklyLocallyCompactSpace ClosedTree) := by
  intro h
  apply ClosedTree.not_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

/-- TBE-OP-6658 follows from the included-point extension of the rigid tree. -/
theorem op6658 : Curated100Frontier6658 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6661 follows from the included-point extension of the rigid tree. -/
theorem op6661 : Curated100Frontier6661 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_normal⟩

/-- TBE-OP-6669 follows from the included-point extension of the rigid tree. -/
theorem op6669 : Curated100Frontier6669 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6688 follows from the included-point extension of the rigid tree. -/
theorem op6688 : Curated100Frontier6688 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_hereditarilyParacompact⟩

/-- TBE-OP-6690 follows from the included-point extension of the rigid tree. -/
theorem op6690 : Curated100Frontier6690 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6729 follows from the included-point extension of the rigid tree. -/
theorem op6729 : Curated100Frontier6729 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6732 follows from the included-point extension of the rigid tree. -/
theorem op6732 : Curated100Frontier6732 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_fullyT4⟩

/-- TBE-OP-6736 follows from the included-point extension of the rigid tree. -/
theorem op6736 : Curated100Frontier6736 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6778 follows from the included-point extension of the rigid tree. -/
theorem op6778 : Curated100Frontier6778 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_ultraconnected⟩

/-- TBE-OP-6850 follows from the included-point extension of the rigid tree. -/
theorem op6850 : Curated100Frontier6850 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_completelyNormal⟩

/-- TBE-OP-6895 follows from the included-point extension of the rigid tree. -/
theorem op6895 : Curated100Frontier6895 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-6966 follows from the included-point extension of the rigid tree. -/
theorem op6966 : Curated100Frontier6966 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-6974 follows from the included-point extension of the rigid tree. -/
theorem op6974 : Curated100Frontier6974 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7028 follows from the included-point extension of the rigid tree. -/
theorem op7028 : Curated100Frontier7028 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_compact⟩

/-- TBE-OP-7046 follows from the included-point extension of the rigid tree. -/
theorem op7046 : Curated100Frontier7046 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_paracompact⟩

/-- TBE-OP-7050 follows from the included-point extension of the rigid tree. -/
theorem op7050 : Curated100Frontier7050 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_metacompact⟩

/-- TBE-OP-7053 follows from the included-point extension of the rigid tree. -/
theorem op7053 : Curated100Frontier7053 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7125 follows from the included-point extension of the rigid tree. -/
theorem op7125 : Curated100Frontier7125 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_locallyRelativelyCompact⟩

/-- TBE-OP-7280 follows from the included-point extension of the rigid tree. -/
theorem op7280 : Curated100Frontier7280 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7383 follows from the included-point extension of the rigid tree. -/
theorem op7383 : Curated100Frontier7383 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, no_sigmaLocallyCompact⟩

/-- TBE-OP-7425 follows from the included-point extension of the rigid tree. -/
theorem op7425 : Curated100Frontier7425 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

/-- TBE-OP-7427 follows from the included-point extension of the rigid tree. -/
theorem op7427 : Curated100Frontier7427 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7529 follows from the included-point extension of the rigid tree. -/
theorem op7529 : Curated100Frontier7529 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7560 follows from the included-point extension of the rigid tree. -/
theorem op7560 : Curated100Frontier7560 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7568 follows from the included-point extension of the rigid tree. -/
theorem op7568 : Curated100Frontier7568 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7645 follows from the included-point extension of the rigid tree. -/
theorem op7645 : Curated100Frontier7645 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_seqCompact⟩

/-- TBE-OP-7679 follows from the included-point extension of the rigid tree. -/
theorem op7679 : Curated100Frontier7679 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_countablyCompact⟩

/-- TBE-OP-7714 follows from the included-point extension of the rigid tree. -/
theorem op7714 : Curated100Frontier7714 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyParacompact⟩

/-- TBE-OP-7723 follows from the included-point extension of the rigid tree. -/
theorem op7723 : Curated100Frontier7723 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_countablyMetacompact⟩

/-- TBE-OP-7738 follows from the included-point extension of the rigid tree. -/
theorem op7738 : Curated100Frontier7738 :=
  ⟨ClosedTree, inferInstance, ClosedTree.dispersion, ClosedTree.rigid,
    ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7858 follows from the included-point extension of the rigid tree. -/
theorem op7858 : Curated100Frontier7858 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid, ClosedTree.not_limitPointCompact⟩

/-- TBE-OP-7864 follows from the included-point extension of the rigid tree. -/
theorem op7864 : Curated100Frontier7864 :=
  ⟨ClosedTree, inferInstance, has_biconnected, ClosedTree.rigid,
    ClosedTree.not_weaklyLocallyCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6691.Included
