/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CountableUltrafilterGroup
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.TightnessNetworkBounds
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.OpenProblems.Solutions.TbeOp5386

/-!
# Three curated existence questions settled by library spaces

* TBE-OP-11108: the Hewitt condensation of the space of ultrafilters on `ℕ` is regular, strongly
  connected and contains a closed copy of `β ℕ`.
* TBE-OP-10910: the countable ultrafilter group is a countable Hausdorff nondiscrete topological
  group with no nontrivial convergent sequence. Being countable it is hereditarily Lindelöf, hence
  anticompact; being countable, T₁ and nondiscrete it is not a P-space.
* TBE-OP-11110: the contractible compact metric continuum without the fixed-point property from
  TBE-OP-5386 is dyadic, since every compact metrizable space is a continuous image of the Cantor
  set.

None of these uses a set-theoretic hypothesis beyond ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita

/-- TBE-OP-11108. The Hewitt condensation of the ultrafilters on `ℕ` is regular, strongly
connected and contains `β ℕ`. -/
theorem curated100Frontier11108 : Curated100Frontier11108 :=
  ⟨HewittBaseCondensation (Ultrafilter ℕ), inferInstance,
    ⟨⟨_, HewittBaseCondensation.isClosedEmbedding_base.isEmbedding⟩⟩,
    HewittBaseCondensation.regularSpace, inferInstance⟩

/-- TBE-OP-10910. The countable ultrafilter group is an anticompact topological group that is
not a P-space. -/
theorem curated100Frontier10910 : Curated100Frontier10910 := by
  have hL : HereditarilyLindelofSpace CountableUltrafilterGroup :=
    hereditarilyLindelofSpace_of_countable
  have anti : AnticompactSpace CountableUltrafilterGroup :=
    SatN.anticompactSpace_of_hereditarilyLindelofSpace
      CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
  have notP : ¬ PSpace CountableUltrafilterGroup := fun hP ↦ by
    have := CountableUltrafilterGroup.t2Space
    have := hP
    exact CountableUltrafilterGroup.not_discreteTopology PSpace.discreteTopology_of_countable
  exact ⟨CountableUltrafilterGroup, inferInstance,
    CountableUltrafilterGroup.admitsTopologicalGroupStructure, anti, notP⟩

/-- TBE-OP-11110. A contractible compact metric continuum without the fixed-point property is
dyadic. -/
theorem curated100Frontier11110 : Curated100Frontier11110 := by
  obtain ⟨X, t, hc, hcm, hcon, hnf, _⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5386.solution
  have := hc
  have := hcm
  exact ⟨X, t, hcon, CompactHausdorff.compact_metrizable_dyadic, hnf⟩

end TopologyByExample.OpenProblems.Solutions.CuratedHewittGroupKinoshita
