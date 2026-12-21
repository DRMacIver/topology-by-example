/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.CountableClosureRefinement
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SparseTwin074
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Spaces.SparseTwin057
import all TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart10

/-!
# Dense sets and sequences after countable-closure deletions

Two refinements preserve countable dense sets while eliminating nontrivial
convergent sequences. The refined real line retains countable dense homogeneity.
In the second example all homeomorphisms are translations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RefinedDenseSets

open CountableClosureRefinement

private theorem hs : HereditarilySeparableSpace RefinedReal :=
  Refined.hereditarilySeparableSpace Function.injective_id fun _ ↦ by simp

private theorem not_seq : ¬SequentialSpace RefinedReal := by
  intro _
  have : SequentiallyDiscreteSpace RefinedReal := Refined.sequentiallyDiscreteSpace
    Function.injective_id
  have : DiscreteTopology RefinedReal :=
    discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
  have := hs
  have : SeparableSpace RefinedReal := CompactHausdorff.hereditarilySeparable_separable
  obtain ⟨D, hc, hd⟩ := exists_countable_dense RefinedReal
  rw [(isClosed_discrete D).closure_eq.symm.trans hd.closure_eq] at hc
  exact not_countable (α := ℝ) (countable_univ_iff.mp hc)

/-- TBE-OP-9019. The refined real line supplies the hereditary example. -/
public theorem op9019 : FrontierMined.Curated100Frontier9019 :=
  ⟨RefinedReal, inferInstance, RefinedReal.countableDenseHomogeneousSpace, hs, not_seq⟩

/-- TBE-OP-8801 follows since every Fréchet–Urysohn space is sequential. -/
public theorem op8801 : FrontierMined.Curated100Frontier8801 :=
  ⟨RefinedReal, inferInstance, RefinedReal.countableDenseHomogeneousSpace, hs,
    fun _ ↦ not_seq inferInstance⟩

/-- TBE-OP-9393 follows by separability of the refined real line. -/
public theorem op9393 : FrontierMined.Curated100Frontier9393 := by
  have := hs
  exact ⟨RefinedReal, inferInstance, RefinedReal.countableDenseHomogeneousSpace,
    CompactHausdorff.hereditarilySeparable_separable, not_seq⟩

open Solutions.AgyHomeoVanMillRefinements

private noncomputable abbrev Y := Ref I_sep

private theorem orbit : OpenOrbitsSpace Y := by
  have : BihomogeneousSpace Y := ref_bihomogeneous I_sep
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  exact HomeoGroups.homogeneous_openOrbits

private theorem sd : SequentiallyDiscreteSpace Y := by
  have : T2Space Y := ref_t2 I_sep
  have : AnticompactSpace Y := ⟨fun _ h ↦ ref_compact_finite I_sep h⟩
  exact AnticompactSpace.sequentiallyDiscreteSpace

/-- TBE-OP-11388. Radiality would force a countable dense set to be the entire space. -/
public theorem op11388 : FrontierMined.RankedTriple0586 := by
  refine ⟨Y, inferInstance, ref_abelian I_sep, orbit, ?_⟩
  intro _
  have := sd
  have : SeparableSpace Y := ref_separable_of_le_sep Subset.rfl
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
  rw [eq_univ_of_countable_dense_of_radial_sequentiallyDiscrete hc hd] at hc
  have : Countable Y := countable_univ_iff.mp hc
  exact VanMillProfile.not_countable (G := G) (Ref.equivG I_sep).symm.injective.countable

/-- TBE-OP-11469. Sequentiality would force discreteness and thus regularity. -/
public theorem op11469 : FrontierMined.RankedTriple0869 := by
  refine ⟨Y, inferInstance, ref_abelian I_sep, orbit, ?_⟩
  intro _
  have := sd
  have : DiscreteTopology Y := discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace
  exact ref_not_regular I_sep inferInstance

end TopologyByExample.OpenProblems.Resolved.RefinedDenseSets
