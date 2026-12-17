/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.HairyLongCircle
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseGraph
public import TopologyByExample.Theorems.DenseGraphPaths
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SigmaCompactHereditarySeparable
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Open-problem resolutions from the fully normal classification theory

Formalizes three catalogue open-problem resolutions surfaced by running the
query engine after merging the fully normal classification theory:

* `tbe_op_11202`: ZFC resolution of `TBE-OP-11202` via
  `DenseGraph.onDense (SorgenfreyLine × SorgenfreyLine)`.
* `tbe_op_10518`: Consistency of `TBE-OP-10518` under `¬CH` via `ClubFan ℕ`, completing
  independence alongside Evgenii Pavlov's CH refutation.
* `tbe_op_8609`: Consistency of `¬TBE-OP-8609` under `MA(ℵ₁)` via
  `hereditarilySeparableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne`.

This file was written by Antigravity (Google's AI model) working under the
direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FullyNormalQueryResolutions

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-- `TBE-OP-11202`: the dense-set graph over the Sorgenfrey plane is arc connected,
has a countable dispersion set, and is not hereditarily Lindelöf. -/
theorem tbe_op_11202 : Curated100Frontier11202 := by
  let S := SorgenfreyLine × SorgenfreyLine
  refine ⟨DenseGraph.onDense S, inferInstance, ?_, ?_, ?_⟩
  · have : LocallyPathConnectedSpace (DenseGraph.onDense S) :=
      DenseGraph.locallyPathConnected_frechet
    have : PathPreconnectedSpace (DenseGraph.onDense S) :=
      pathPreconnectedSpace_of_locallyPathConnectedSpace
    have : InjectivelyPathConnectedSpace (DenseGraph.onDense S) :=
      injectivelyPathConnectedSpace_of_t2_pathPreconnected
    exact ArcConnectedSpace.of_injectivelyPathConnectedSpace
  · exact inferInstance
  · intro hhl
    have : PerfectlyNormalSpace (DenseGraph.onDense S) :=
      perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
    have hnorm : NormalSpace S :=
      (DenseGraph.isClosedEmbedding_v (S := DenseGraph.selected S)).normalSpace
    exact SorgenfreyLine.not_normalSpace_prod hnorm

/-- `TBE-OP-10518` (`consistent` under `¬CH`): `ClubFan ℕ` has cardinality `< 𝔠` under `¬CH`,
is a `T₁` `P`-space (hence sequentially discrete), and is not countably metacompact (hence not
metacompact). -/
theorem tbe_op_10518 (h : ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1)) :
    Curated100Frontier10518 := by
  refine ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum h,
    PSpace.sequentiallyDiscreteSpace, fun _ ↦ ClubFan.not_countablyMetacompactSpace inferInstance⟩

/-- `TBE-OP-8609` (`consistent_not` under `MA(ℵ₁)`): every perfectly normal `σ`-compact space is
hereditarily separable under `MA(ℵ₁)`, hence countably tight. -/
theorem tbe_op_8609 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Curated100Frontier8609 := by
  rintro ⟨X, _, _, _, hnt⟩
  have : HereditarilySeparableSpace X :=
    hereditarilySeparableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne hMA
  exact hnt CompactHausdorff.hereditarilySeparable_countablyTight

end TopologyByExample.OpenProblems.Resolved.FullyNormalQueryResolutions
