/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.BinaryLeafTree
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.SparseTwin091
import TopologyByExample.Theorems.SubmetrizableRadial

/-!
# A locally arc connected space of uncountable tightness with a countable dispersion set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TreeExamples

private theorem not_sequential : ¬SequentialSpace BinaryLeafTree :=
  fun _ ↦ BinaryLeafTree.not_countablyTightSpace CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace BinaryLeafTree :=
  fun _ ↦ not_sequential inferInstance

private theorem not_radial : ¬RadialSpace BinaryLeafTree :=
  fun _ ↦ not_frechet RadialSpace.frechetUrysohn_of_submetrizable

/-- The tree with countable deletions at the leaves has all three required properties. -/
public theorem op9957 : FrontierMined.Curated100Frontier9957 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    BinaryLeafTree.not_countablyTightSpace⟩

/-- Local arc connectedness and a countable dispersion set do not imply radiality. -/
public theorem op10322 : FrontierMined.Curated100Frontier10322 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    not_radial⟩

/-- The tree is arc connected but not hereditarily separable. -/
public theorem op11200 : FrontierMined.Curated100Frontier11200 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    fun _ ↦ BinaryLeafTree.not_countablyTightSpace
      CompactHausdorff.hereditarilySeparable_countablyTight⟩

/-- The arc connected tree fails radiality. -/
public theorem op11203 : FrontierMined.Curated100Frontier11203 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    not_radial⟩

/-- The arc connected tree fails countable tightness. -/
public theorem op11206 : FrontierMined.Curated100Frontier11206 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    BinaryLeafTree.not_countablyTightSpace⟩

/-- The arc connected tree fails the Fréchet–Urysohn property. -/
public theorem op11207 : FrontierMined.Curated100Frontier11207 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    not_frechet⟩

/-- The arc connected tree fails sequentiality. -/
public theorem op11208 : FrontierMined.Curated100Frontier11208 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    not_sequential⟩

/-- The locally arc connected tree fails sequentiality. -/
public theorem op11222 : FrontierMined.Curated100Frontier11222 :=
  ⟨BinaryLeafTree, inferInstance, inferInstance, inferInstance,
    not_sequential⟩

end TopologyByExample.OpenProblems.Solutions.TreeExamples
