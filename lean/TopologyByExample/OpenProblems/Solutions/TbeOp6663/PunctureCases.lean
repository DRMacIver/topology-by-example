/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.RigidCubeQuotient.Puncture
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Paracompactness

/-!
# Covering and separation problems settled by the punctured interval quotient

The same puncture of a rigid dyadic continuum supplies these examples. Its distinguished
unit vectors show that it is neither normal nor countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined RigidCubeQuotient.Puncture

private theorem no_countablyCompact : ¬CountablyCompactSpace X :=
  fun _ ↦ not_limitPointCompact limitPointCompact_of_countablyCompactSpace

private theorem no_para : ¬ParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_fully : ¬FullyT4Space X :=
  fun _ ↦ not_normalSpace inferInstance

private theorem no_lindelof : ¬LindelofSpace X :=
  fun _ ↦ no_para paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem no_sigma : ¬SigmaCompactSpace X :=
  fun _ ↦ no_lindelof inferInstance

private theorem no_countablyPara : ¬CountablyParacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem no_meta : ¬MetacompactSpace X :=
  fun _ ↦ not_countablyMetacompactSpace inferInstance

private theorem local_rel : LocallyRelativelyCompactSpace X :=
  have : LocallyCompactSpace X := locallyCompactSpace
  inferInstance

/-- TBE-OP-7859 follows from the punctured interval quotient. -/
theorem op7859 : Curated100Frontier7859 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, not_limitPointCompact⟩

/-- TBE-OP-7872 follows from the punctured interval quotient. -/
theorem op7872 : Curated100Frontier7872 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_countablyCompact⟩

/-- TBE-OP-8026 follows from the punctured interval quotient. -/
theorem op8026 : Curated100Frontier8026 :=
  ⟨X, inferInstance, rigidSpace, no_para, not_separableSpace⟩

/-- TBE-OP-8149 follows from the punctured interval quotient. -/
theorem op8149 : Curated100Frontier8149 :=
  ⟨X, inferInstance, rigidSpace, no_fully, not_separableSpace⟩

/-- TBE-OP-8244 follows from the punctured interval quotient. -/
theorem op8244 : Curated100Frontier8244 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_sigma⟩

/-- TBE-OP-8245 follows from the punctured interval quotient. -/
theorem op8245 : Curated100Frontier8245 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, fun h ↦ no_sigma h.1⟩

/-- TBE-OP-8528 follows from the punctured interval quotient. -/
theorem op8528 : Curated100Frontier8528 :=
  ⟨X, inferInstance, containsBetaNat, rigidSpace, no_lindelof⟩

/-- TBE-OP-8828 follows from the punctured interval quotient. -/
theorem op8828 : Curated100Frontier8828 :=
  ⟨X, inferInstance, rigidSpace, not_countablyMetacompactSpace, not_separableSpace⟩

/-- TBE-OP-8933 follows from the punctured interval quotient. -/
theorem op8933 : Curated100Frontier8933 :=
  ⟨X, inferInstance, rigidSpace, no_countablyPara, not_separableSpace⟩

/-- TBE-OP-8938 follows from the punctured interval quotient. -/
theorem op8938 : Curated100Frontier8938 :=
  ⟨X, inferInstance, rigidSpace, no_meta, not_separableSpace⟩

/-- TBE-OP-9667 follows from the punctured interval quotient. -/
theorem op9667 : Curated100Frontier9667 :=
  ⟨X, inferInstance, rigidSpace, not_normalSpace, not_separableSpace⟩

/-- TBE-OP-9968 follows from the punctured interval quotient. -/
theorem op9968 : Curated100Frontier9968 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, not_normalSpace⟩

/-- TBE-OP-10065 follows from the punctured interval quotient. -/
theorem op10065 : Curated100Frontier10065 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, no_para⟩

/-- TBE-OP-10107 follows from the punctured interval quotient. -/
theorem op10107 : Curated100Frontier10107 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_para⟩

/-- TBE-OP-10197 follows from the punctured interval quotient. -/
theorem op10197 : Curated100Frontier10197 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, not_countablyMetacompactSpace⟩

/-- TBE-OP-10198 follows from the punctured interval quotient. -/
theorem op10198 : Curated100Frontier10198 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, no_fully⟩

/-- TBE-OP-10253 follows from the punctured interval quotient. -/
theorem op10253 : Curated100Frontier10253 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace,
      not_countablyMetacompactSpace⟩

/-- TBE-OP-10257 follows from the punctured interval quotient. -/
theorem op10257 : Curated100Frontier10257 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_fully⟩

/-- TBE-OP-10284 follows from the punctured interval quotient. -/
theorem op10284 : Curated100Frontier10284 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, no_countablyPara⟩

/-- TBE-OP-10285 follows from the punctured interval quotient. -/
theorem op10285 : Curated100Frontier10285 :=
  ⟨X, inferInstance, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _ (injectivelyPathConnectedSpace) _), rigidSpace, no_meta⟩

/-- TBE-OP-10339 follows from the punctured interval quotient. -/
theorem op10339 : Curated100Frontier10339 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_meta⟩

/-- TBE-OP-10385 follows from the punctured interval quotient. -/
theorem op10385 : Curated100Frontier10385 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, no_countablyPara⟩

/-- TBE-OP-10762 follows from the punctured interval quotient. -/
theorem op10762 : Curated100Frontier10762 :=
  ⟨X, inferInstance, (@TopologyByExample.LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace _ _ (locallyInjectivelyPathConnectedSpace) _), rigidSpace, not_normalSpace⟩

/-- TBE-OP-10763 follows from the punctured interval quotient. -/
theorem op10763 : Curated100Frontier10763 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_para⟩

/-- TBE-OP-11006 follows from the punctured interval quotient. -/
theorem op11006 : Curated100Frontier11006 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_meta⟩

/-- TBE-OP-11057 follows from the punctured interval quotient. -/
theorem op11057 : Curated100Frontier11057 :=
  ⟨X, inferInstance, local_rel, rigidSpace, no_countablyPara⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663
