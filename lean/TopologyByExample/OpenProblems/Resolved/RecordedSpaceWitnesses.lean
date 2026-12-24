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
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.DenseGraphs
import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
import TopologyByExample.Spaces.ScatterRealcompact
import TopologyByExample.Spaces.ScatteredRankCountableSets
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CpCompactScattered
import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotNormal
import TopologyByExample.Theorems.DenseGraphPaths
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.ScatteredDispersionFixedPoint

/-!
# Frontier problems settled by spaces already in the library

* `C_p([0, ω₁])` is a topological group under pointwise addition. It is Fréchet–Urysohn and
  metacompact, but neither normal nor countably paracompact.
* Countable subsets of the scattered rank space, and of its quotient by two fibres, are closed. So
  these perfectly normal spaces are sequentially discrete.
* The dispersion tail over the discrete naturals is scattered and has a dispersion point, so it has
  the fixed-point property.
* The graph on a countable dense subset of the Cantor spike space is path connected and Hausdorff,
  hence arc connected. The vertices form a closed copy of the Cantor spike space, which is not
  countably metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RecordedSpaceWitnesses

open FrontierMined

/-! ### The function space `C_p([0, ω₁])` -/

/-- The space `C_p([0, ω₁])`. -/
private abbrev Cp : Type := PointwiseFunctionSpace (OnePoint OmegaOne) ℝ

/-- Pointwise addition makes `C_p(X)` a topological group. -/
private theorem admitsTopologicalGroupStructure_cp (X : Type*) [TopologicalSpace X] :
    AdmitsTopologicalGroupStructure (PointwiseFunctionSpace X ℝ) := by
  let H : AddSubgroup (X → ℝ) :=
    { carrier := {f | Continuous f}
      add_mem' := fun hf hg ↦ hf.add hg
      zero_mem' := continuous_zero
      neg_mem' := fun hf ↦ hf.neg }
  have : AdmitsTopologicalGroupStructure H :=
    PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (PointwiseFunctionSpace.homeomorphSubtype (X := X) (Y := ℝ))).mpr this

private theorem group_cp : AdmitsTopologicalGroupStructure Cp :=
  admitsTopologicalGroupStructure_cp _

private theorem frechetUrysohnSpace_cp : FrechetUrysohnSpace Cp := by
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  have : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  exact PointwiseFunctionSpace.frechet_of_compact_scattered

/-- TBE-OP-7966: some Fréchet–Urysohn topological group is not countably paracompact. -/
theorem curated100Frontier7966 : Curated100Frontier7966 :=
  ⟨Cp, inferInstance, group_cp, frechetUrysohnSpace_cp,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-8124: some Fréchet–Urysohn topological group is not normal. -/
theorem curated100Frontier8124 : Curated100Frontier8124 :=
  ⟨Cp, inferInstance, group_cp, frechetUrysohnSpace_cp,
    CpOrdinal.not_normalSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-8412: some sequential topological group is not countably paracompact. -/
theorem curated100Frontier8412 : Curated100Frontier8412 :=
  have := frechetUrysohnSpace_cp
  ⟨Cp, inferInstance, group_cp, inferInstance,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-8573: some sequential topological group is not normal. -/
theorem curated100Frontier8573 : Curated100Frontier8573 :=
  have := frechetUrysohnSpace_cp
  ⟨Cp, inferInstance, group_cp, inferInstance,
    CpOrdinal.not_normalSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-8615: some countably tight topological group is not countably paracompact. -/
theorem curated100Frontier8615 : Curated100Frontier8615 :=
  have := frechetUrysohnSpace_cp
  ⟨Cp, inferInstance, group_cp, CompactHausdorff.sequential_countablyTight,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-9370: some radial topological group is not countably paracompact. -/
theorem curated100Frontier9370 : Curated100Frontier9370 :=
  have := frechetUrysohnSpace_cp
  ⟨Cp, inferInstance, group_cp, CompactHausdorff.frechetUrysohn_radial,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-10191: some metacompact topological group is not countably paracompact. -/
theorem curated100Frontier10191 : Curated100Frontier10191 :=
  ⟨Cp, inferInstance, group_cp, CpOrdinal.metacompactSpace_pointwiseFunctionSpace,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-10267: some metacompact topological group is not normal. -/
theorem curated100Frontier10267 : Curated100Frontier10267 :=
  ⟨Cp, inferInstance, group_cp, CpOrdinal.metacompactSpace_pointwiseFunctionSpace,
    CpOrdinal.not_normalSpace_pointwiseFunctionSpace⟩

/-- TBE-OP-10811: some countably metacompact topological group is not countably paracompact. -/
theorem curated100Frontier10811 : Curated100Frontier10811 :=
  have := CpOrdinal.metacompactSpace_pointwiseFunctionSpace
  ⟨Cp, inferInstance, group_cp, inferInstance,
    CpOrdinal.not_countablyParacompactSpace_pointwiseFunctionSpace⟩

/-! ### The scattered rank spaces -/

/-- If countable sets are closed, then convergent sequences are eventually constant. -/
private theorem sequentiallyDiscreteSpace_of_countableSetsClosed {X : Type*} [TopologicalSpace X]
    (h : CountableSetsClosed X) : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hu := by
    have hc : IsClosed (range u \ {x}) := h.out _ ((countable_range u).mono sdiff_subset)
    filter_upwards [hu (hc.isOpen_compl.mem_nhds fun hx ↦ hx.2 rfl)] with n hn
    by_contra hne
    exact hn ⟨mem_range_self n, hne⟩

private theorem sequentiallyDiscreteSpace_double : SequentiallyDiscreteSpace Scatter.Double :=
  sequentiallyDiscreteSpace_of_countableSetsClosed Scatter.Double.countableSetsClosed

/-- TBE-OP-7286: some perfectly normal sequentially discrete space is not realcompact. -/
theorem curated100Frontier7286 : Curated100Frontier7286 :=
  ⟨Scatter.Space, inferInstance, inferInstance,
    sequentiallyDiscreteSpace_of_countableSetsClosed Scatter.countableSetsClosed,
    Scatter.not_realcompact⟩

/-- TBE-OP-8964: some perfectly normal sequentially discrete space is not totally separated. -/
theorem curated100Frontier8964 : Curated100Frontier8964 :=
  ⟨Scatter.Double, inferInstance, inferInstance, sequentiallyDiscreteSpace_double,
    Scatter.Double.not_totallySeparatedSpace⟩

/-- TBE-OP-9191: some perfectly normal sequentially discrete space is not zero-dimensional. A
zero-dimensional `T₁` space is totally separated. -/
theorem curated100Frontier9191 : Curated100Frontier9191 :=
  ⟨Scatter.Double, inferInstance, inferInstance, sequentiallyDiscreteSpace_double,
    fun _ ↦ Scatter.Double.not_totallySeparatedSpace inferInstance⟩

/-! ### The dispersion tail -/

/-- TBE-OP-10484: some scattered space with the fixed-point property is not path connected. -/
theorem curated100Frontier10484 : Curated100Frontier10484 :=
  have := DispersionTailNat.hasDispersionPoint
  have := DispersionTailNat.scatteredSpace
  ⟨DispersionTailNat, inferInstance, fixedPointProperty_of_scattered_dispersionPoint,
    inferInstance, DispersionTailNat.not_pathPreconnectedSpace⟩

/-! ### The graph on a dense subset of the Cantor spike space -/

/-- TBE-OP-11411: some arc connected space with a countable dispersion set is not
subparacompact. -/
theorem rankedTriple0654 : RankedTriple0654 := by
  have : T2Space (DenseGraph.onDense CantorSpike) := DenseGraph.edgeGraph.t2Space
  have : WeakHausdorffSpace (DenseGraph.onDense CantorSpike) :=
    have := kcSpace_of_t2Space (X := DenseGraph.onDense CantorSpike)
    weakHausdorff_of_kc
  have : PathConnectedSpace (DenseGraph.onDense CantorSpike) := by
    have := DenseGraph.locallyPathConnected_frechet (X := CantorSpike)
    exact pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  refine ⟨DenseGraph.onDense CantorSpike, inferInstance, embedded_of_weak, inferInstance,
    fun h ↦ CantorSpike.not_countablyMetacompactSpace ?_⟩
  have := submeta_of_subpara (h := h)
  have := Refinements.countablyMetacompact_of_submeta (X := DenseGraph.onDense CantorSpike)
  exact (DenseGraph.isClosedEmbedding_v
    (S := DenseGraph.selected CantorSpike)).countablyMetacompactSpace

end TopologyByExample.OpenProblems.Solutions.RecordedSpaceWitnesses
