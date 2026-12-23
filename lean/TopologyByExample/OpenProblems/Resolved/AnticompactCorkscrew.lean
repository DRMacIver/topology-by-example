/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.AnticompactCorkscrew
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin016

/-!
# Regular spaces with few compact sets that are not completely regular

The anticompact corkscrew is regular, T₁ and anticompact, and every continuous real-valued
function on it takes the same value at its two endpoints `a⁺` and `a⁻`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.AnticompactCorkscrew

namespace TopologyByExample.OpenProblems.Solutions.AnticompactCorkscrew

/-- A completely regular T₀ space is functionally Hausdorff, and this one is not. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace Space := fun _ ↦
  not_functionallyHausdorffSpace inferInstance

/-- TBE-OP-10160: some anticompact regular space is not completely regular. -/
theorem curated100Frontier10160 : FrontierMined.Curated100Frontier10160 :=
  ⟨Space, inferInstance, anticompactSpace, inferInstance, not_completelyRegularSpace⟩

/-- TBE-OP-10178: some regular sequentially discrete space is not functionally Hausdorff. -/
theorem curated100Frontier10178 : FrontierMined.Curated100Frontier10178 :=
  have := anticompactSpace
  ⟨Space, inferInstance, inferInstance, AnticompactSpace.sequentiallyDiscreteSpace,
    not_functionallyHausdorffSpace⟩

/-- TBE-OP-10412: some regular sequentially discrete space is not completely regular. -/
theorem curated100Frontier10412 : FrontierMined.Curated100Frontier10412 :=
  have := anticompactSpace
  ⟨Space, inferInstance, inferInstance, AnticompactSpace.sequentiallyDiscreteSpace,
    not_completelyRegularSpace⟩

/-- TBE-OP-10630: some regular space without nontrivial convergent sequences is not completely
regular. -/
theorem curated100Frontier10630 : FrontierMined.Curated100Frontier10630 :=
  have := anticompactSpace
  ⟨Space, inferInstance, inferInstance, not_completelyRegularSpace,
    not_hasNontrivialConvergentSequence_of_anticompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.AnticompactCorkscrew
