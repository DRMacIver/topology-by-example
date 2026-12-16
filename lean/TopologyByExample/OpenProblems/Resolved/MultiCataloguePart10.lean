/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard06
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.OpenProblems.Resolved.MultiCatalogue
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Spaces.CompactCantorBiconnected
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.FreeUltrafilterTopology
import TopologyByExample.Spaces.OmegaOneTopNoetherian
import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.TsabanDSpace
import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Spaces.VanMillEberlein.Corson
public import TopologyByExample.Spaces.VanMillEberlein.Homogeneous
public import TopologyByExample.Spaces.Wallace.FullTopologyMain
import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.BoxProduct.Basic
import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.General
import TopologyByExample.Theorems.CountableCoherentDirected
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CountableExtent
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Lawrence.Main
public import TopologyByExample.Theorems.LindelofSubparacompact
public import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PseudocompactSubmetrizable
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
import TopologyByExample.Theorems.TailCleanupMainClosures
import TopologyByExample.Theorems.TightP
import TopologyByExample.Theorems.TripleCW
import TopologyByExample.Theorems.WeakConvergence
import TopologyByExample.Theorems.WellOrderUpperSets
import all TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart10`

Consolidated from 21 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOpBatch49.lean
section _Consolidated_001

/-!
# Batch 49: Hedgehog cones over Sorgenfrey plane and Dowker P-space, plus TwoTopChain

This module proves 22 frontier-mined open problems in ZFC. Ten of them are recorded under
`data/open-problems/solutions` from this module: `TBE-OP-8552`, `8826`, `8829`, `9238`, `9329`,
`9387`, `9450`, `9692`, `9844` and `9855`. The other twelve (`TBE-OP-8625`, `8802`, `9815`,
`10221`, `10381`, `10591`, `10636`, `10705`, `10803`, `10993`, `10994` and `11058`) are already
recorded from other proofs, and the theorems here are alternative proofs of them.

1. **15 problems via `HedgehogCone (ℝₗ × ℝₗ)`** (the hedgehog cone over the Sorgenfrey plane):
   - `TBE-OP-8625` (FPP, submetrizable, not fully normal)
   - `TBE-OP-8802` (FPP, submetrizable, not hereditarily paracompact)
   - `TBE-OP-8829` (FPP, realcompact, not countably paracompact)
   - `TBE-OP-9238` (FPP, realcompact, not normal)
   - `TBE-OP-9329` (FPP, realcompact, not fully normal)
   - `TBE-OP-9387` (completely regular, FPP, not countably paracompact)
   - `TBE-OP-9450` (FPP, regular, not countably paracompact)
   - `TBE-OP-9692` (FPP, regular, not normal)
   - `TBE-OP-9815` (FPP, semiregular, not countably paracompact)
   - `TBE-OP-9844` (completely regular, FPP, not normal)
   - `TBE-OP-9855` (FPP, realcompact, not metacompact)
   - `TBE-OP-10221` (FPP, semiregular, not normal)
   - `TBE-OP-10591` (FPP, not metacompact, not pseudocompact)
   - `TBE-OP-10636` (FPP, not countably paracompact, not pseudocompact)
   - `TBE-OP-10993` (FPP, not normal, not pseudocompact)

2. **4 problems via `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)`**:
   - `TBE-OP-8552` (completely regular, FPP, not countably metacompact)
   - `TBE-OP-8826` (FPP, regular, not countably metacompact)
   - `TBE-OP-10381` (FPP, semiregular, not countably metacompact)
   - `TBE-OP-10705` (FPP, not countably metacompact, not pseudocompact)

3. **2 problems (`TBE-OP-10803` and `TBE-OP-11058`) via `TwoTopChain`**
   (`ℕ ⊕ {a, b, ⊤}` with Alexandrov upper-set topology):
   - `TBE-OP-10803` (FPP, not d-space, not rigid)
   - `TBE-OP-11058` (FPP, has a countable dispersion set, not d-space)

4. **1 problem via `WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex`**:
   - `TBE-OP-10994` (FPP, not pseudocompact, not semiregular)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.Spaces.CarvalhoRodriguesDowker

namespace TopologyByExample.OpenProblems.Solutions.Batch49

/-! ### Part 1: `HedgehogCone (ℝₗ × ℝₗ)` -/

private lemma realcompactSpace_sorgenfreyPlane : RealcompactSpace (ℝₗ × ℝₗ) := by
  have : RealcompactSpace ℝₗ := realcompactSpace_of_lindelofSpace
  exact RealcompactSpace.prod

private lemma submetrizableSpace_sorgenfreyPlane : SubmetrizableSpace (ℝₗ × ℝₗ) := by
  let f : ℝₗ × ℝₗ ≃ ℝ × ℝ := SorgenfreyLine.toReal.prodCongr SorgenfreyLine.toReal
  have hf_cont : Continuous f :=
    SorgenfreyLine.continuous_toReal.prodMap SorgenfreyLine.continuous_toReal
  let m : MetricSpace (ℝₗ × ℝₗ) := MetricSpace.induced f f.injective inferInstance
  have hle : (inferInstance : TopologicalSpace (ℝₗ × ℝₗ)) ≤
      m.toUniformSpace.toTopologicalSpace :=
    continuous_iff_le_induced.mp hf_cont
  have hmet : @MetrizableSpace (ℝₗ × ℝₗ) m.toUniformSpace.toTopologicalSpace := by
    let : MetricSpace (ℝₗ × ℝₗ) := m
    infer_instance
  exact ⟨⟨m.toUniformSpace.toTopologicalSpace, hle, hmet⟩⟩

private lemma not_metacompactSpace_sorgenfreyPlane : ¬MetacompactSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_lindelofSpace_prod lindelofSpace_of_separableSpace_of_metacompactSpace

private lemma not_paracompactSpace_sorgenfreyPlane : ¬ParacompactSpace (ℝₗ × ℝₗ) := fun _ ↦
  SorgenfreyLine.not_countablyParacompactSpace_prod inferInstance

private lemma not_pseudocompactSpace_coneSorgenfreyPlane :
    ¬PseudocompactSpace (HedgehogCone (ℝₗ × ℝₗ)) := by
  refine HedgehogCone.not_pseudocompactSpace
    ⟨fun p ↦ SorgenfreyLine.toReal p.1, SorgenfreyLine.continuous_toReal.comp continuous_fst⟩ ?_
  rintro ⟨M, hM⟩
  have hmem : M + 1 ∈ Set.range (fun p : ℝₗ × ℝₗ ↦ SorgenfreyLine.toReal p.1) :=
    ⟨(SorgenfreyLine.toReal.symm (M + 1), SorgenfreyLine.toReal.symm 0), by simp⟩
  linarith [hM hmem]

private lemma t35Space_coneSorgenfreyPlane : T35Space (HedgehogCone (ℝₗ × ℝₗ)) :=
  HedgehogCone.t35Space

private lemma fixedPointProperty_coneSorgenfreyPlane :
    FixedPointProperty (HedgehogCone (ℝₗ × ℝₗ)) :=
  HedgehogCone.fixedPointProperty

private lemma realcompactSpace_coneSorgenfreyPlane :
    RealcompactSpace (HedgehogCone (ℝₗ × ℝₗ)) :=
  have : RealcompactSpace (ℝₗ × ℝₗ) := realcompactSpace_sorgenfreyPlane
  HedgehogCone.realcompactSpace

private lemma submetrizableSpace_coneSorgenfreyPlane :
    SubmetrizableSpace (HedgehogCone (ℝₗ × ℝₗ)) :=
  have : SubmetrizableSpace (ℝₗ × ℝₗ) := submetrizableSpace_sorgenfreyPlane
  HedgehogCone.submetrizableSpace

/-- Resolution of TBE-OP-8625: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
submetrizable, and is not fully normal. -/
theorem tbe_op_8625 : Curated100Frontier8625 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    submetrizableSpace_coneSorgenfreyPlane,
    fun h ↦ HedgehogCone.not_fullyT4Space_of_not_normalSpace
      SorgenfreyLine.not_normalSpace_prod h.1⟩

/-- Resolution of TBE-OP-8802: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
submetrizable, and is not hereditarily paracompact. -/
theorem tbe_op_8802 : Curated100Frontier8802 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    submetrizableSpace_coneSorgenfreyPlane,
    HedgehogCone.not_hereditarilyParacompactSpace not_paracompactSpace_sorgenfreyPlane⟩

/-- Resolution of TBE-OP-8829: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not countably paracompact. -/
theorem tbe_op_8829 : Curated100Frontier8829 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9238: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not normal. -/
theorem tbe_op_9238 : Curated100Frontier9238 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9329: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not fully normal. -/
theorem tbe_op_9329 : Curated100Frontier9329 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    fun h ↦ HedgehogCone.not_fullyT4Space_of_not_normalSpace
      SorgenfreyLine.not_normalSpace_prod h.1⟩

/-- Resolution of TBE-OP-9387: `HedgehogCone (ℝₗ × ℝₗ)` is completely regular, has the
fixed-point property, and is not countably paracompact. -/
theorem tbe_op_9387 : Curated100Frontier9387 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9450: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
regular, and is not countably paracompact. -/
theorem tbe_op_9450 : Curated100Frontier9450 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9692: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
regular, and is not normal. -/
theorem tbe_op_9692 : Curated100Frontier9692 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9815: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
semiregular, and is not countably paracompact. -/
theorem tbe_op_9815 : Curated100Frontier9815 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod⟩

/-- Resolution of TBE-OP-9844: `HedgehogCone (ℝₗ × ℝₗ)` is completely regular, has the
fixed-point property, and is not normal. -/
theorem tbe_op_9844 : Curated100Frontier9844 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-9855: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
realcompact, and is not metacompact. -/
theorem tbe_op_9855 : Curated100Frontier9855 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    realcompactSpace_coneSorgenfreyPlane,
    HedgehogCone.not_metacompactSpace not_metacompactSpace_sorgenfreyPlane⟩

/-- Resolution of TBE-OP-10221: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
semiregular, and is not normal. -/
theorem tbe_op_10221 : Curated100Frontier10221 := by
  have : T35Space (HedgehogCone (ℝₗ × ℝₗ)) := t35Space_coneSorgenfreyPlane
  exact ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    inferInstance,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod⟩

/-- Resolution of TBE-OP-10591: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither metacompact nor pseudocompact. -/
theorem tbe_op_10591 : Curated100Frontier10591 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_metacompactSpace not_metacompactSpace_sorgenfreyPlane,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-- Resolution of TBE-OP-10636: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither countably paracompact nor pseudocompact. -/
theorem tbe_op_10636 : Curated100Frontier10636 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_countablyParacompactSpace SorgenfreyLine.not_countablyParacompactSpace_prod,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-- Resolution of TBE-OP-10993: `HedgehogCone (ℝₗ × ℝₗ)` has the fixed-point property, is
neither normal nor pseudocompact. -/
theorem tbe_op_10993 : Curated100Frontier10993 :=
  ⟨HedgehogCone (ℝₗ × ℝₗ), inferInstance,
    fixedPointProperty_coneSorgenfreyPlane,
    HedgehogCone.not_normalSpace SorgenfreyLine.not_normalSpace_prod,
    not_pseudocompactSpace_coneSorgenfreyPlane⟩

/-! ### Part 2: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` -/

private abbrev DowkerPlusNat : Type := CarvalhoRodriguesDowkerPSpace ⊕ ℕ

private lemma totallyDisconnectedSpace_dowkerPlusNat : TotallyDisconnectedSpace DowkerPlusNat := by
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp zeroDimensionalSpace
  have : NormalSpace CarvalhoRodriguesDowkerPSpace := normalSpace
  have htd : TotallyDisconnectedSpace CarvalhoRodriguesDowkerPSpace := by
    refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
    by_contra hxy
    have hUopen : IsOpen ({y}ᶜ : Set CarvalhoRodriguesDowkerPSpace) :=
      isClosed_singleton.isOpen_compl
    obtain ⟨U, hUclop, hxU, hUsub⟩ := hB.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set CarvalhoRodriguesDowkerPSpace) from hxy) hUopen
    have hyU : y ∉ U := fun h ↦ hUsub h rfl
    have hdisj := hS U Uᶜ hUclop.isOpen hUclop.isClosed.isOpen_compl (fun z _ ↦ by tauto)
    obtain ⟨_, _, hzU, hznU⟩ := hdisj ⟨x, hx, hxU⟩ ⟨y, hy, hyU⟩
    exact hznU hzU
  infer_instance

private lemma t35Space_dowkerPlusNat : T35Space DowkerPlusNat := by
  have : NormalSpace CarvalhoRodriguesDowkerPSpace := normalSpace
  have : T35Space CarvalhoRodriguesDowkerPSpace := inferInstance
  infer_instance

private lemma not_countablyMetacompactSpace_dowkerPlusNat :
    ¬CountablyMetacompactSpace DowkerPlusNat := fun _ ↦
  not_countablyMetacompactSpace
    (IsClosedEmbedding.inl (X := CarvalhoRodriguesDowkerPSpace) (Y := ℕ)).countablyMetacompactSpace

private lemma not_pseudocompactSpace_coneDowkerPlusNat :
    ¬PseudocompactSpace (HedgehogCone DowkerPlusNat) := by
  refine HedgehogCone.not_pseudocompactSpace
    ⟨Sum.elim (fun _ ↦ 0) (fun n ↦ (n : ℝ)),
      Continuous.sumElim continuous_const continuous_of_discreteTopology⟩ ?_
  rintro ⟨M, hM⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hmem : (n : ℝ) ∈ Set.range (Sum.elim (fun _ : CarvalhoRodriguesDowkerPSpace ↦ (0 : ℝ))
      (fun k : ℕ ↦ (k : ℝ))) := ⟨Sum.inr n, rfl⟩
  linarith [hM hmem]

/-- Resolution of TBE-OP-8552: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` is completely
regular, has the fixed-point property, and is not countably metacompact. -/
theorem tbe_op_8552 : Curated100Frontier8552 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    inferInstance,
    HedgehogCone.fixedPointProperty,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-8826: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, is regular, and is not countably metacompact. -/
theorem tbe_op_8826 : Curated100Frontier8826 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    inferInstance,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-10381: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, is semiregular, and is not countably metacompact. -/
theorem tbe_op_10381 : Curated100Frontier10381 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  have : T35Space DowkerPlusNat := t35Space_dowkerPlusNat
  have : T35Space (HedgehogCone DowkerPlusNat) := HedgehogCone.t35Space
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    inferInstance,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat⟩

/-- Resolution of TBE-OP-10705: `HedgehogCone (CarvalhoRodriguesDowkerPSpace ⊕ ℕ)` has the
fixed-point property, and is neither countably metacompact nor pseudocompact. -/
theorem tbe_op_10705 : Curated100Frontier10705 := by
  have : TotallyDisconnectedSpace DowkerPlusNat := totallyDisconnectedSpace_dowkerPlusNat
  exact ⟨HedgehogCone DowkerPlusNat, inferInstance,
    HedgehogCone.fixedPointProperty,
    HedgehogCone.not_countablyMetacompactSpace not_countablyMetacompactSpace_dowkerPlusNat,
    not_pseudocompactSpace_coneDowkerPlusNat⟩

/-! ### Part 3: `TwoTopChain` and `WedgeWithTwoTop (HedgehogCone ℕ)` -/

/-- The poset `ℕ ⊕ {a, b, ⊤}` with `0 < 1 < ... < a, b < ⊤` and Alexandrov upper-set topology. -/
private inductive TwoTopChain : Type where
  | nat : ℕ → TwoTopChain
  | a : TwoTopChain
  | b : TwoTopChain
  | top : TwoTopChain
  deriving DecidableEq

private def TwoTopChain.le : TwoTopChain → TwoTopChain → Prop
  | .nat n, .nat m => n ≤ m
  | .nat _, .a => True
  | .nat _, .b => True
  | .nat _, .top => True
  | .a, .a => True
  | .a, .top => True
  | .b, .b => True
  | .b, .top => True
  | .top, .top => True
  | _, _ => False

private lemma twoTopChain_le_refl (x : TwoTopChain) : TwoTopChain.le x x := by
  cases x <;> simp [TwoTopChain.le]

private lemma twoTopChain_le_trans {x y z : TwoTopChain}
    (h1 : TwoTopChain.le x y) (h2 : TwoTopChain.le y z) : TwoTopChain.le x z := by
  cases x <;> cases y <;> cases z <;> simp only [TwoTopChain.le] at h1 h2 ⊢
  exact le_trans h1 h2

private instance : Countable TwoTopChain := by
  refine Function.Surjective.countable (f := fun n : ℕ ↦
    match n with
    | 0 => TwoTopChain.a
    | 1 => TwoTopChain.b
    | 2 => TwoTopChain.top
    | k + 3 => TwoTopChain.nat k) ?_
  intro x
  cases x with
  | a => exact ⟨0, rfl⟩
  | b => exact ⟨1, rfl⟩
  | top => exact ⟨2, rfl⟩
  | nat k => exact ⟨k + 3, rfl⟩

private instance : TopologicalSpace TwoTopChain where
  IsOpen U := ∀ x ∈ U, ∀ y, TwoTopChain.le x y → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV x hx y hxy := ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
  isOpen_sUnion _ hS x hx y hxy := by
    rcases hx with ⟨U, hUS, hxU⟩
    exact ⟨U, hUS, hS U hUS x hxU y hxy⟩

private lemma twoTopChain_continuous_monotone {f : TwoTopChain → TwoTopChain} (hf : Continuous f)
    {x y : TwoTopChain} (hxy : TwoTopChain.le x y) : TwoTopChain.le (f x) (f y) := by
  let U : Set TwoTopChain := {z | TwoTopChain.le (f x) z}
  have hUopen : IsOpen U := fun _ hz _ hzw ↦ twoTopChain_le_trans hz hzw
  have hpre : IsOpen (f ⁻¹' U) := hUopen.preimage hf
  exact hpre x (twoTopChain_le_refl (f x)) y hxy

private lemma twoTopChain_fixedPointProperty : FixedPointProperty TwoTopChain := by
  refine ⟨fun f hf ↦ ?_⟩
  have hmono : ∀ {x y}, TwoTopChain.le x y → TwoTopChain.le (f x) (f y) :=
    fun h ↦ twoTopChain_continuous_monotone hf h
  have hfin_chain : ∀ k : ℕ, (∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m) →
      ∃ n ≤ k, f (.nat n) = .nat n := by
    intro k hmap
    classical
    let S : Finset ℕ := (Finset.range (k + 1)).filter fun n ↦
      ∃ m, f (.nat n) = .nat m ∧ n ≤ m
    have h0S : 0 ∈ S := by
      rw [Finset.mem_filter, Finset.mem_range]
      rcases hmap 0 (Nat.zero_le k) with ⟨m, _, hm⟩
      exact ⟨Nat.zero_lt_succ k, m, hm, Nat.zero_le m⟩
    let n₀ := S.max' ⟨0, h0S⟩
    have hn₀S : n₀ ∈ S := Finset.max'_mem S ⟨0, h0S⟩
    rw [Finset.mem_filter, Finset.mem_range] at hn₀S
    rcases hn₀S with ⟨hn₀lt, m₀, hm₀, hn₀le⟩
    have hn₀k : n₀ ≤ k := Nat.lt_succ_iff.mp hn₀lt
    have hm₀k : m₀ ≤ k := by
      rcases hmap n₀ hn₀k with ⟨m', hm'k, hm'eq⟩
      have : m₀ = m' := by injection (hm₀.symm.trans hm'eq)
      exact this ▸ hm'k
    rcases hmap m₀ hm₀k with ⟨m₁, _, hm₁⟩
    have hle1 : m₀ ≤ m₁ := by
      have h := hmono (x := .nat n₀) (y := .nat m₀) hn₀le
      rw [hm₀, hm₁] at h
      exact h
    have hm₀S : m₀ ∈ S := by
      rw [Finset.mem_filter, Finset.mem_range]
      exact ⟨Nat.lt_succ_of_le hm₀k, m₁, hm₁, hle1⟩
    have hm₀_le_n₀ : m₀ ≤ n₀ := Finset.le_max' S m₀ hm₀S
    have heq : m₀ = n₀ := le_antisymm hm₀_le_n₀ hn₀le
    exact ⟨n₀, hn₀k, heq ▸ hm₀⟩
  cases htop : f .top with
  | top => exact ⟨.top, htop⟩
  | nat k =>
    have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
      intro n _
      have h := hmono (x := .nat n) (y := .top) trivial
      rw [htop] at h
      cases hfn : f (.nat n) with
      | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
      | a => rw [hfn] at h; exact False.elim h
      | b => rw [hfn] at h; exact False.elim h
      | top => rw [hfn] at h; exact False.elim h
    rcases hfin_chain k hmap with ⟨n, _, hn⟩
    exact ⟨.nat n, hn⟩
  | a =>
    have ha_le : TwoTopChain.le (f .a) .a := htop ▸ hmono (x := .a) (y := .top) trivial
    cases hfa : f .a with
    | a => exact ⟨.a, hfa⟩
    | b => rw [hfa] at ha_le; exact False.elim ha_le
    | top => rw [hfa] at ha_le; exact False.elim ha_le
    | nat k =>
      have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
        intro n _
        have h := hmono (x := .nat n) (y := .a) trivial
        rw [hfa] at h
        cases hfn : f (.nat n) with
        | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
        | a => rw [hfn] at h; exact False.elim h
        | b => rw [hfn] at h; exact False.elim h
        | top => rw [hfn] at h; exact False.elim h
      rcases hfin_chain k hmap with ⟨n, _, hn⟩
      exact ⟨.nat n, hn⟩
  | b =>
    have hb_le : TwoTopChain.le (f .b) .b := htop ▸ hmono (x := .b) (y := .top) trivial
    cases hfb : f .b with
    | b => exact ⟨.b, hfb⟩
    | a => rw [hfb] at hb_le; exact False.elim hb_le
    | top => rw [hfb] at hb_le; exact False.elim hb_le
    | nat k =>
      have hmap : ∀ n ≤ k, ∃ m ≤ k, f (.nat n) = .nat m := by
        intro n _
        have h := hmono (x := .nat n) (y := .b) trivial
        rw [hfb] at h
        cases hfn : f (.nat n) with
        | nat m => rw [hfn] at h; exact ⟨m, h, rfl⟩
        | a => rw [hfn] at h; exact False.elim h
        | b => rw [hfn] at h; exact False.elim h
        | top => rw [hfn] at h; exact False.elim h
      rcases hfin_chain k hmap with ⟨n, _, hn⟩
      exact ⟨.nat n, hn⟩

private lemma twoTopChain_specLE_iff (x y : TwoTopChain) :
    SpecLE x y ↔ TwoTopChain.le x y := by
  rw [SpecLE, mem_closure_iff]
  constructor
  · intro h
    obtain ⟨z, hz, hzy⟩ := h {z | TwoTopChain.le x z}
      (fun _ hz _ hzw ↦ twoTopChain_le_trans hz hzw) (twoTopChain_le_refl x)
    have hzy' : z = y := hzy
    exact hzy' ▸ hz
  · intro hxy U hU hxU
    exact ⟨y, hU x hxU y hxy, rfl⟩

private lemma twoTopChain_not_dSpace : ¬DSpace TwoTopChain := by
  intro hd
  let D : Set TwoTopChain := Set.range TwoTopChain.nat
  have hDne : D.Nonempty := ⟨.nat 0, 0, rfl⟩
  have hDdir : DirectedOn SpecLE D := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    refine ⟨.nat (max n m), ⟨max n m, rfl⟩, ?_, ?_⟩
    · rw [twoTopChain_specLE_iff]; exact le_max_left n m
    · rw [twoTopChain_specLE_iff]; exact le_max_right n m
  obtain ⟨x, ⟨hxub, hxmin⟩, _⟩ := hd.exists_lub_and_mem_closure D hDne hDdir
  have hxa' : TwoTopChain.le x .a := (twoTopChain_specLE_iff x .a).mp <| hxmin .a (by
    rintro _ ⟨n, rfl⟩
    rw [twoTopChain_specLE_iff]; trivial)
  have hxb' : TwoTopChain.le x .b := (twoTopChain_specLE_iff x .b).mp <| hxmin .b (by
    rintro _ ⟨n, rfl⟩
    rw [twoTopChain_specLE_iff]; trivial)
  cases x with
  | nat k =>
    have hge : TwoTopChain.le (.nat (k + 1)) (.nat k) :=
      (twoTopChain_specLE_iff _ _).mp (hxub (.nat (k + 1)) ⟨k + 1, rfl⟩)
    simp [TwoTopChain.le] at hge
  | a => simp [TwoTopChain.le] at hxb'
  | b => simp [TwoTopChain.le] at hxa'
  | top => simp [TwoTopChain.le] at hxa'

private lemma twoTopChain_not_rigidSpace : ¬RigidSpace TwoTopChain := by
  intro hrig
  let swap : TwoTopChain → TwoTopChain
    | .a => .b
    | .b => .a
    | x => x
  have hinv : Function.Involutive swap := fun x ↦ by cases x <;> rfl
  have hmono : ∀ x y, TwoTopChain.le x y → TwoTopChain.le (swap x) (swap y) := fun x y h ↦ by
    cases x <;> cases y <;> simp only [swap, TwoTopChain.le] at h ⊢
    exact h
  have hcont : Continuous swap :=
    continuous_def.mpr fun U hU x hx y hxy ↦ hU (swap x) hx (swap y) (hmono x y hxy)
  let e : TwoTopChain ≃ₜ TwoTopChain :=
    { toFun := swap
      invFun := swap
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : e = Homeomorph.refl TwoTopChain := hrig.out e
  have : e .a = .a := congrArg (fun f : TwoTopChain ≃ₜ TwoTopChain ↦ f .a) heq
  simp [e, swap] at this

/-- Resolution of TBE-OP-10803: `TwoTopChain` has the fixed-point property, is not a d-space,
and is not rigid. -/
theorem tbe_op_10803 : Curated100Frontier10803 :=
  ⟨TwoTopChain, inferInstance,
    twoTopChain_fixedPointProperty,
    twoTopChain_not_dSpace,
    twoTopChain_not_rigidSpace⟩

/-- Resolution of TBE-OP-11058: `TwoTopChain` has the fixed-point property, has a countable
dispersion set (since it is countable), and is not a d-space. -/
theorem tbe_op_11058 : Curated100Frontier11058 :=
  ⟨TwoTopChain, inferInstance,
    twoTopChain_fixedPointProperty,
    inferInstance,
    twoTopChain_not_dSpace⟩

/-- Wedge of a pointed space `(X, x₀)` with `TwoTopChain` glued at `x₀ ~ .nat 0`. -/
private inductive WedgeWithTwoTop (X : Type) (x₀ : X) : Type where
  | base : X → WedgeWithTwoTop X x₀
  | step : ℕ → WedgeWithTwoTop X x₀
  | branchA : WedgeWithTwoTop X x₀
  | branchB : WedgeWithTwoTop X x₀
  | top : WedgeWithTwoTop X x₀

private def WedgeWithTwoTop.iR {X : Type} {x₀ : X} : TwoTopChain → WedgeWithTwoTop X x₀
  | .nat 0 => .base x₀
  | .nat (n + 1) => .step n
  | .a => .branchA
  | .b => .branchB
  | .top => .top

private def WedgeWithTwoTop.rL {X : Type} {x₀ : X} : WedgeWithTwoTop X x₀ → X
  | .base x => x
  | _ => x₀

private def WedgeWithTwoTop.rR {X : Type} {x₀ : X} : WedgeWithTwoTop X x₀ → TwoTopChain
  | .base _ => .nat 0
  | .step n => .nat (n + 1)
  | .branchA => .a
  | .branchB => .b
  | .top => .top

private instance {X : Type} [TopologicalSpace X] {x₀ : X} :
    TopologicalSpace (WedgeWithTwoTop X x₀) where
  IsOpen U :=
    IsOpen (WedgeWithTwoTop.base ⁻¹' U) ∧
      IsOpen (WedgeWithTwoTop.iR (x₀ := x₀) ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ hU hV := ⟨hU.1.inter hV.1, hU.2.inter hV.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2

private lemma wedgeWithTwoTop_continuous_base {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.base (x₀ := x₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

private lemma wedgeWithTwoTop_continuous_iR {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.iR (x₀ := x₀)) :=
  continuous_def.mpr fun _ hU ↦ hU.2

private lemma wedgeWithTwoTop_continuous_rL {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.rL (x₀ := x₀)) := by
  refine continuous_def.mpr fun U hU ↦ ⟨hU, fun y hy z _ ↦ ?_⟩
  have h0 : x₀ ∈ U := by
    cases y with
    | nat n => cases n <;> exact hy
    | a => exact hy
    | b => exact hy
    | top => exact hy
  cases z with
  | nat m => cases m <;> exact h0
  | a => exact h0
  | b => exact h0
  | top => exact h0

private lemma wedgeWithTwoTop_continuous_rR {X : Type} [TopologicalSpace X] {x₀ : X} :
    Continuous (WedgeWithTwoTop.rR (x₀ := x₀)) := by
  refine continuous_def.mpr fun U hU ↦ ⟨?_, fun y hy z hyz ↦ ?_⟩
  · by_cases h0 : TwoTopChain.nat 0 ∈ U
    · convert isOpen_univ; ext x; simp [h0, WedgeWithTwoTop.rR]
    · convert isOpen_empty; ext x; simp [h0, WedgeWithTwoTop.rR]
  · have hri : ∀ w : TwoTopChain, WedgeWithTwoTop.rR (WedgeWithTwoTop.iR (x₀ := x₀) w) = w := by
      intro w; cases w with
      | nat n => cases n <;> rfl
      | a => rfl
      | b => rfl
      | top => rfl
    change WedgeWithTwoTop.rR (WedgeWithTwoTop.iR (x₀ := x₀) z) ∈ U
    rw [hri z]
    have hy' : y ∈ U := by simpa [hri y] using hy
    exact hU y hy' z hyz

private lemma wedgeWithTwoTop_fixedPointProperty {X : Type} [TopologicalSpace X] {x₀ : X}
    (hX : FixedPointProperty X) : FixedPointProperty (WedgeWithTwoTop X x₀) := by
  refine ⟨fun f hf ↦ ?_⟩
  let gL : X → X := WedgeWithTwoTop.rL ∘ f ∘ WedgeWithTwoTop.base
  have hgL : Continuous gL :=
    wedgeWithTwoTop_continuous_rL.comp (hf.comp wedgeWithTwoTop_continuous_base)
  obtain ⟨x, hx⟩ := hX.out gL hgL
  cases hfx : f (.base x) with
  | base y =>
    have hyx : y = x := by simpa [gL, hfx, WedgeWithTwoTop.rL] using hx
    exact ⟨.base x, hyx ▸ hfx⟩
  | step _ | branchA | branchB | top =>
    have hx0 : x = x₀ := by simpa [gL, hfx, WedgeWithTwoTop.rL] using hx.symm
    let gR : TwoTopChain → TwoTopChain := WedgeWithTwoTop.rR ∘ f ∘ WedgeWithTwoTop.iR
    have hgR : Continuous gR :=
      wedgeWithTwoTop_continuous_rR.comp (hf.comp wedgeWithTwoTop_continuous_iR)
    obtain ⟨w, hw⟩ := twoTopChain_fixedPointProperty.out gR hgR
    cases hfw : f (WedgeWithTwoTop.iR w) with
    | base y =>
      have hw0 : w = .nat 0 := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      rw [hw0] at hfw
      change f (.base x₀) = .base y at hfw
      rw [hx0] at hfx
      rw [hfx] at hfw
      cases hfw
    | step n =>
      have hwn : w = .nat (n + 1) := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.step n, by simpa [hwn, WedgeWithTwoTop.iR] using hfw⟩
    | branchA =>
      have hwa : w = .a := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.branchA, by simpa [hwa, WedgeWithTwoTop.iR] using hfw⟩
    | branchB =>
      have hwb : w = .b := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.branchB, by simpa [hwb, WedgeWithTwoTop.iR] using hfw⟩
    | top =>
      have hwt : w = .top := by simpa [gR, hfw, WedgeWithTwoTop.rR] using hw.symm
      exact ⟨.top, by simpa [hwt, WedgeWithTwoTop.iR] using hfw⟩

private lemma wedgeWithTwoTop_not_semiregularSpace {X : Type} [TopologicalSpace X] {x₀ : X} :
    ¬SemiregularSpace (WedgeWithTwoTop X x₀) := by
  intro hsr
  have htop_open : IsOpen ({WedgeWithTwoTop.top} : Set (WedgeWithTwoTop X x₀)) := by
    refine ⟨?_, ?_⟩
    · convert isOpen_empty; ext x; simp
    · intro y hy z hyz
      cases y with
      | nat n => cases n <;> cases hy
      | a => cases hy
      | b => cases hy
      | top =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact False.elim hyz
        | b => exact False.elim hyz
        | top => rfl
  obtain ⟨U, hUreg, htopU, hUsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (Set.mem_singleton WedgeWithTwoTop.top)
      htop_open
  have hUeq : U = {WedgeWithTwoTop.top} :=
    Set.Subset.antisymm hUsub (Set.singleton_subset_iff.mpr htopU)
  -- `{.branchA, .top}` is open and contained in `closure {.top}`.
  have hAtop_open : IsOpen ({WedgeWithTwoTop.branchA, WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) := by
    refine ⟨?_, ?_⟩
    · convert isOpen_empty; ext x; simp
    · intro y hy z hyz
      cases y with
      | nat n =>
        cases n with
        | zero => rcases hy with h | h <;> cases h
        | succ _ => rcases hy with h | h <;> cases h
      | a =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact Or.inl rfl
        | b => exact False.elim hyz
        | top => exact Or.inr rfl
      | b => rcases hy with h | h <;> cases h
      | top =>
        cases z with
        | nat _ => exact False.elim hyz
        | a => exact False.elim hyz
        | b => exact False.elim hyz
        | top => exact Or.inr rfl
  have hA_cl : WedgeWithTwoTop.branchA ∈ closure ({WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) := by
    rw [mem_closure_iff]
    intro V hVo hAV
    refine ⟨WedgeWithTwoTop.top, ?_, rfl⟩
    exact hVo.2 TwoTopChain.a hAV TwoTopChain.top trivial
  have hAtop_sub : ({WedgeWithTwoTop.branchA, WedgeWithTwoTop.top} :
      Set (WedgeWithTwoTop X x₀)) ⊆ closure U := by
    rw [hUeq]
    rintro z (rfl | rfl)
    · exact hA_cl
    · exact subset_closure rfl
  have hA_int : WedgeWithTwoTop.branchA ∈ interior (closure U) :=
    interior_maximal hAtop_sub hAtop_open (Or.inl rfl)
  change interior (closure U) = U at hUreg
  rw [hUreg, hUeq] at hA_int
  cases hA_int

/-- Resolution of TBE-OP-10994: `WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex` has the
fixed-point property, is not pseudocompact, and is not semiregular. -/
theorem tbe_op_10994 : Curated100Frontier10994 := by
  let X := WedgeWithTwoTop (HedgehogCone ℕ) HedgehogCone.apex
  refine ⟨X, inferInstance,
    wedgeWithTwoTop_fixedPointProperty HedgehogCone.fixedPointProperty, ?_,
    wedgeWithTwoTop_not_semiregularSpace⟩
  intro hp
  have hbase_np : ¬PseudocompactSpace (HedgehogCone ℕ) := by
    refine HedgehogCone.not_pseudocompactSpace
      ⟨fun n : ℕ ↦ (n : ℝ), continuous_of_discreteTopology⟩ ?_
    rintro ⟨M, hM⟩
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hmem : (n : ℝ) ∈ Set.range (fun k : ℕ ↦ (k : ℝ)) := ⟨n, rfl⟩
    linarith [hM hmem]
  apply hbase_np
  refine ⟨fun g ↦ ?_⟩
  have h1 : BddAbove (Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex))) :=
    hp.bddAbove_range ⟨g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex),
      g.continuous.comp wedgeWithTwoTop_continuous_rL⟩
  have h2 : BddBelow (Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex))) := by
    obtain ⟨M, hM⟩ := hp.bddAbove_range ⟨-(g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex)),
      (g.continuous.comp wedgeWithTwoTop_continuous_rL).neg⟩
    refine ⟨-M, ?_⟩
    rintro _ ⟨z, rfl⟩
    have : -(g (WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex) z)) ≤ M := hM ⟨z, rfl⟩
    change -M ≤ g (WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex) z)
    linarith
  have hsub : Set.range g ⊆ Set.range (g ∘ WedgeWithTwoTop.rL (x₀ := HedgehogCone.apex)) := by
    rintro _ ⟨x, rfl⟩
    exact ⟨WedgeWithTwoTop.base x, rfl⟩
  exact ⟨h1.mono hsub, h2.mono hsub⟩

end TopologyByExample.OpenProblems.Solutions.Batch49

end
end _Consolidated_001

-- Source: TbeOpLocallyConnectedOrder.lean
section _Consolidated_002

/-!
# Solutions to `TBE-OP-6998`, `7002`, `7391`, `7398`, `7518`, `7615`, `8033`, `8440`

Every preconnected or locally connected linearly ordered topological space is locally compact
(`TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology` and
`TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology`). Since local
arc-connectedness implies local connectedness, and arc-connectedness, contractibility, and the
fixed-point property all imply preconnectedness, this refutes these frontier statements in ZFC;
for the Baire variants, a locally compact Hausdorff space is a Baire space.

The same argument gives a second proof that a contractible linearly ordered space is not meagre
in itself (`not_curated100Frontier7611`), through local compactness and the Baire category
theorem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder

private theorem preconnected_of_pathPreconnected {X : Type*} [TopologicalSpace X]
    [h : PathPreconnectedSpace X] : PreconnectedSpace X := by
  by_cases hne : Nonempty X
  · have : PathConnectedSpace X := ⟨hne, h.joined⟩
    infer_instance
  · exact ⟨fun _ _ _ _ _ ⟨x, _, _⟩ _ ↦ (hne ⟨x⟩).elim⟩

private theorem locallyConnected_of_locallyInjectivelyPathConnected {X : Type*} [TopologicalSpace X]
    [LocallyInjectivelyPathConnectedSpace X] : LocallyConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_,
    fun ⟨V, ⟨hVo, hxV, _⟩, hVs⟩ ↦ Filter.mem_of_superset (hVo.mem_nhds hxV) hVs⟩⟩⟩
  rw [mem_nhds_iff] at hs
  obtain ⟨U, hUs, hUopen, hxU⟩ := hs
  obtain ⟨V, hVopen, hxV, hVU, hVarc⟩
      := LocallyInjectivelyPathConnectedSpace.exists_open x U hUopen hxU
  have hVpre : PreconnectedSpace V := @preconnected_of_pathPreconnected V _ inferInstance
  have hVconn : IsPreconnected V := isPreconnected_iff_preconnectedSpace.mpr hVpre
  exact ⟨V, ⟨hVopen, hxV, ⟨x, hxV⟩, hVconn⟩, hVU.trans hUs⟩

private theorem preconnected_of_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [hfp : FixedPointProperty X] : PreconnectedSpace X := by
  classical
  refine ⟨fun U V hU hV hcov ⟨u, _, huU⟩ ⟨v, _, hvV⟩ ↦ ?_⟩
  by_contra hdisj
  have hUV : Disjoint U V := by
    rw [Set.disjoint_left]
    intro x hxU hxV
    exact hdisj ⟨x, trivial, hxU, hxV⟩
  let f : X → X := fun x ↦ if x ∈ U then v else u
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro s _
    by_cases hv : v ∈ s <;> by_cases hu : u ∈ s
    · have : f ⁻¹' s = univ := by
        ext x; simp only [mem_preimage, f, mem_univ, iff_true]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · have : f ⁻¹' s = U := by
        ext x; simp only [mem_preimage, f]; split_ifs with hx <;> simp [hx, hv, hu]
      rw [this]; exact hU
    · have : f ⁻¹' s = V := by
        ext x
        simp only [mem_preimage, f]
        split_ifs with hx
        · simp only [hv, false_iff]
          exact fun hxV ↦ Set.disjoint_left.mp hUV hx hxV
        · simp only [hu, true_iff]
          rcases hcov (mem_univ x) with h1 | h2
          · exact (hx h1).elim
          · exact h2
      rw [this]; exact hV
    · have : f ⁻¹' s = ∅ := by
        ext x; simp only [mem_preimage, f, mem_empty_iff_false, iff_false]; split_ifs <;> assumption
      rw [this]; exact isOpen_empty
  obtain ⟨x, hx⟩ := hfp.out f hf_cont
  dsimp only [f] at hx
  split_ifs at hx with hxU
  · subst hx; exact Set.disjoint_left.mp hUV hxU hvV
  · subst hx; exact hxU huU

/-- Refutation of `TBE-OP-6998`: every locally arc-connected LOTS is locally connected, hence
locally compact. -/
theorem not_curated100Frontier6998 : ¬ Curated100Frontier6998 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  exact hnot (@locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7002`: every arc-connected LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7002 : ¬ Curated100Frontier7002 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7391`: every contractible LOTS is preconnected, hence locally
compact. -/
theorem not_curated100Frontier7391 : ¬ Curated100Frontier7391 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance)

/-- Refutation of `TBE-OP-7398`: every preconnected LOTS is locally compact. -/
theorem not_curated100Frontier7398 : ¬ Curated100Frontier7398 := by
  rintro ⟨X, _, hP, ⟨o, ho⟩, hnot⟩
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho hP)

/-- Refutation of `TBE-OP-8440`: every LOTS with the fixed-point property is preconnected, hence
locally compact. -/
theorem not_curated100Frontier8440 : ¬ Curated100Frontier8440 := by
  rintro ⟨X, _, hFP, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_fixedPointProperty
  exact hnot (@locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _)

/-- Refutation of `TBE-OP-7518`: every arc-connected LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7518 : ¬ Curated100Frontier7518 := by
  rintro ⟨X, _, hA, ⟨o, ho⟩, hnot⟩
  have : PreconnectedSpace X := preconnected_of_pathPreconnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7611`: every contractible LOTS is nonempty and locally compact Hausdorff,
hence Baire, hence non-meagre in itself. -/
theorem not_curated100Frontier7611 : ¬ Curated100Frontier7611 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  have : BaireSpace X := inferInstance
  exact hnot (not_isMeagre_univ_of_baireSpace (X := X))

/-- Refutation of `TBE-OP-7615`: every contractible LOTS is locally compact Hausdorff, hence
Baire. -/
theorem not_curated100Frontier7615 : ¬ Curated100Frontier7615 := by
  rintro ⟨X, _, hC, ⟨o, ho⟩, hnot⟩
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_preconnectedSpace_orderTopology X _ o ho inferInstance
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8033`: every locally arc-connected LOTS is locally compact Hausdorff,
hence Baire. -/
theorem not_curated100Frontier8033 : ¬ Curated100Frontier8033 := by
  rintro ⟨X, _, ⟨o, ho⟩, hLA, hnot⟩
  have : LocallyConnectedSpace X := locallyConnected_of_locallyInjectivelyPathConnected
  have : LocallyCompactSpace X :=
    @locallyCompactSpace_of_locallyConnectedSpace_orderTopology X _ o ho _
  exact hnot inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOpLocallyConnectedOrder

end
end _Consolidated_002

-- Source: TbeOpPseudocompactSubmetrizable.lean
section _Consolidated_003

/-!
# Solutions to 21 pseudocompact submetrizable frontier open problems

This module resolves 21 open problems in `FrontierMined` concerning pseudocompact submetrizable
spaces:

- **Disproved (`TBE-OP-8313`):** Every pseudocompact submetrizable space has cardinality at most
  `𝔠 ≤ 2^𝔠` (via `TopologyByExample.PseudocompactSpace.card_le_continuum_of_submetrizable`).
- **Proved (20 problems: `TBE-OP-6999`, `7385`, `7725`, `7832`, `7837`, `7908`, `7910`, `7953`,
  `7954`, `7981`, `8000`, `8001`, `8101`, `8107`, `8139`, `8156`, `8240`, `8284`, `8323`,
  `9427`):** Witnessed by `CocountableInterval`, the unit interval `[0, 1]` equipped with the
  join of its Euclidean topology and the cocountable topology.

Problems `TBE-OP-6999`, `7385`, `7908`, `7910`, `7981`, `8101`, `8107`, `8139` and `8240` are
credited to the earlier pull request #709; the theorems here for those ids are alternative proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions

namespace PseudocompactSubmetrizableSol

/-- The unit interval `[0, 1]` wrapped for the cocountable-refined Euclidean topology. -/
@[ext]
private structure CocountableInterval where
  /-- Underlying point in `[0, 1]`. -/
  val : Set.Icc (0 : ℝ) 1

/-- The cocountable-refined Euclidean topology on `[0, 1]`: a set is open iff each point has a
Euclidean neighborhood minus a countable set contained in it. -/
private instance instTopCocountableInterval : TopologicalSpace CocountableInterval where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧
      ∀ y : CocountableInterval, y.val ∈ V \ C → y ∈ U
  isOpen_univ x _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, C₁, hC₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, C₂, hC₂, hsub₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, C, hC, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, C, hC, fun y hy ↦ ⟨U, hU𝒮, hsub y hy⟩⟩

private theorem val_injective : Function.Injective CocountableInterval.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem continuous_val : Continuous CocountableInterval.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, ∅, countable_empty, fun y hy ↦ hy.1⟩

/-- Every nonempty Euclidean-open subset of `[0, 1]` minus a countable set is nonempty. -/
private theorem exists_mem_diff_countable {V C : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (hVne : V.Nonempty) (hC : C.Countable) : (V \ C).Nonempty := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hsub : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Icc a b,
        (⟨t, le_trans ha0 ht.1, le_trans ht.2 hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hsub
  have hunc : ¬ (V : Set (Set.Icc (0 : ℝ) 1)).Countable := by
    intro hVc
    let ι : Set.Icc a b → V := fun t ↦
      ⟨⟨t.val, le_trans ha0 t.property.1, le_trans t.property.2 hb1⟩, hmem t.val t.property⟩
    have hinj : Function.Injective ι := fun s t h ↦ by
      ext; exact congrArg (fun p : V ↦ p.val.val) h
    have hcard : #(Set.Icc a b) ≤ #V := Cardinal.mk_le_of_injective hinj
    rw [Cardinal.mk_Icc_real hab] at hcard
    have hle : #V ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hVc
    exact not_lt_of_ge (hcard.trans hle) Cardinal.aleph0_lt_continuum
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  exact hunc (hC.mono hemp)

private theorem submetrizableSpace_ci : SubmetrizableSpace CocountableInterval := by
  let m : MetricSpace CocountableInterval :=
    MetricSpace.induced CocountableInterval.val val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace CocountableInterval := m
    infer_instance

private theorem pseudocompactSpace_ci : PseudocompactSpace CocountableInterval := by
  refine ⟨fun f ↦ ?_⟩
  suffices hbd : ∃ M : ℝ, ∀ x : CocountableInterval, |f x| ≤ M by
    obtain ⟨M, hM⟩ := hbd
    exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact (le_abs_self _).trans (hM x)⟩,
      ⟨-M, by rintro _ ⟨x, rfl⟩; linarith [(abs_le.1 (hM x)).1]⟩⟩
  by_contra hnot
  push Not at hnot
  have hstep : ∀ n : ℕ, ∃ x : CocountableInterval, (n : ℝ) < |f x| := fun n ↦ hnot n
  choose x hx using hstep
  obtain ⟨y, _, φ, hφ_mono, hφ_tendsto⟩ :=
    isCompact_univ.tendsto_subseq (x := fun n ↦ (x n).val) fun _ ↦ mem_univ _
  have hopen_y : IsOpen (f ⁻¹' Metric.ball (f ⟨y⟩) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨V, hV, hyV, C, hC, hsubV⟩ := hopen_y ⟨y⟩ (Metric.mem_ball_self zero_lt_one)
  have hev : ∀ᶠ k in atTop, (x (φ k)).val ∈ V := hφ_tendsto.eventually (hV.mem_nhds hyV)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨K, hK⟩ := hev
  obtain ⟨N, hN⟩ := exists_nat_gt (max (K : ℝ) (|f ⟨y⟩| + 2))
  have hNK : K ≤ N := by
    have : (K : ℝ) < (N : ℝ) := lt_of_le_of_lt (le_max_left _ _) hN
    exact_mod_cast this.le
  have hmemV : (x (φ N)).val ∈ V := hK N hNK
  have hopen_x : IsOpen (f ⁻¹' Metric.ball (f (x (φ N))) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨W, hW, hxW, C', hC', hsubW⟩ := hopen_x (x (φ N)) (Metric.mem_ball_self zero_lt_one)
  obtain ⟨w, hwVW, hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hW) ⟨(x (φ N)).val, hmemV, hxW⟩ (hC.union hC')
  have hw1 : dist (f ⟨w⟩) (f ⟨y⟩) < 1 :=
    hsubV ⟨w⟩ ⟨hwVW.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hw2 : dist (f ⟨w⟩) (f (x (φ N))) < 1 :=
    hsubW ⟨w⟩ ⟨hwVW.2, fun h ↦ hwCC' (Or.inr h)⟩
  have htri : dist (f (x (φ N))) (f ⟨y⟩) < 2 := by
    calc dist (f (x (φ N))) (f ⟨y⟩)
        ≤ dist (f (x (φ N))) (f ⟨w⟩) + dist (f ⟨w⟩) (f ⟨y⟩) := dist_triangle _ _ _
      _ = dist (f ⟨w⟩) (f (x (φ N))) + dist (f ⟨w⟩) (f ⟨y⟩) := by rw [dist_comm]
      _ < 1 + 1 := add_lt_add hw2 hw1
      _ = 2 := by norm_num
  rw [Real.dist_eq] at htri
  have hfx_le : |f (x (φ N))| < |f ⟨y⟩| + 2 := by
    have h1 : |f (x (φ N))| - |f ⟨y⟩| ≤ |f (x (φ N)) - f ⟨y⟩| := abs_sub_abs_le_abs_sub _ _
    linarith
  have hφN : (N : ℝ) ≤ (φ N : ℝ) := by exact_mod_cast hφ_mono.id_le N
  have hNgt : |f ⟨y⟩| + 2 < (N : ℝ) := lt_of_le_of_lt (le_max_right _ _) hN
  linarith [hx (φ N)]

private theorem isClosed_of_countable {S : Set CocountableInterval} (hS : S.Countable) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  intro x _
  refine ⟨univ, isOpen_univ, trivial, CocountableInterval.val '' S, hS.image _, fun y hy hyS ↦ ?_⟩
  exact hy.2 ⟨y, hyS, rfl⟩

private instance instT1SpaceCI : T1Space CocountableInterval :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

private theorem uncountable_of_isOpen_nonempty {U : Set CocountableInterval}
    (hU : IsOpen U) (hUne : U.Nonempty) : ¬ U.Countable := by
  intro hUc
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨V, hV, hxV, C, hC, hsub⟩ := hU x hxU
  obtain ⟨w, hwV, hwC⟩ :=
    exists_mem_diff_countable hV ⟨x.val, hxV⟩ (hC.union (hUc.image CocountableInterval.val))
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsub ⟨w⟩ ⟨hwV, fun h ↦ hwC (Or.inl h)⟩
  exact hwC (Or.inr ⟨⟨w⟩, hwU, rfl⟩)

private theorem uncountable_univ_ci : ¬ (Set.univ : Set CocountableInterval).Countable :=
  uncountable_of_isOpen_nonempty isOpen_univ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩, trivial⟩

private theorem finite_of_isCompact {K : Set CocountableInterval}
    (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  have hInf : K.Infinite := hinf
  let e : ℕ ↪ K := hInf.natEmbedding
  let seq : ℕ → CocountableInterval := fun n ↦ (e n).val
  have hseq_inj : Function.Injective seq := Subtype.val_injective.comp e.injective
  let U : ℕ → Set CocountableInterval := fun n ↦ (range seq \ {seq n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (isClosed_of_countable ((countable_range seq).mono sdiff_subset)).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    by_cases hx : x ∈ range seq
    · obtain ⟨n, rfl⟩ := hx
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.2 ⟨0, fun h ↦ hx h.1⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset F
  have hmem : seq N ∈ ⋃ n ∈ F, U n := hF (e N).property
  obtain ⟨n, hnF, hseqN⟩ := mem_iUnion₂.1 hmem
  have hne : seq N ≠ seq n := fun h ↦ hN (hseq_inj h ▸ hnF)
  exact hseqN ⟨⟨N, rfl⟩, hne⟩

private def pt0 : CocountableInterval := ⟨⟨0, le_rfl, zero_le_one⟩⟩

private noncomputable def recipSeq (n : ℕ) : CocountableInterval :=
  ⟨⟨1 / ((n : ℝ) + 2), by positivity, by
    have h : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact (div_le_one (by positivity)).2 h⟩⟩

private theorem recipSeq_ne_zero (n : ℕ) : recipSeq n ≠ pt0 := by
  intro h
  have hval : (1 : ℝ) / ((n : ℝ) + 2) = 0 := congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

private theorem recipSeq_injective : Function.Injective recipSeq := by
  intro m n h
  have hval : (1 : ℝ) / ((m : ℝ) + 2) = 1 / ((n : ℝ) + 2) :=
    congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hmn : (m : ℝ) + 2 = (n : ℝ) + 2 := by
    have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
    have hn : (0 : ℝ) < (n : ℝ) + 2 := by positivity
    rw [div_eq_div_iff hm.ne' hn.ne'] at hval
    linarith
  exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)

private theorem recipSeq_mem_open_of_zero {V : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (h0 : pt0.val ∈ V) : ∃ n : ℕ, (recipSeq n).val ∈ V := by
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV pt0.val h0
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |1 / ((n : ℝ) + 2) - 0| < ε
  rw [sub_zero, abs_of_pos (by positivity)]
  have h1 : 1 / ε < (n : ℝ) + 2 := by linarith
  have h2 : 1 < ((n : ℝ) + 2) * ε := (div_lt_iff₀ hε).1 h1
  exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)).2 (by linarith)

private theorem not_regularSpace_ci : ¬ RegularSpace CocountableInterval := by
  intro hreg
  let K : Set CocountableInterval := range recipSeq
  have hKcl : IsClosed K := isClosed_of_countable (countable_range recipSeq)
  have h0K : pt0 ∉ K := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  have hdisj : Disjoint (𝓝ˢ K) (𝓝 pt0) := hreg.regular hKcl h0K
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hAU, B, hB0, hAB⟩ := hdisj
  rw [mem_nhdsSet_iff_exists] at hAU
  obtain ⟨U, hUo, hKU, hUA⟩ := hAU
  rw [mem_nhds_iff] at hB0
  obtain ⟨W, hWB, hWo, h0W⟩ := hB0
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  have hnU : recipSeq n ∈ U := hKU ⟨n, rfl⟩
  obtain ⟨V', hV', hnV', C', hC', hsubV'⟩ := hUo (recipSeq n) hnU
  obtain ⟨w, hwVV', hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hV') ⟨(recipSeq n).val, hnV, hnV'⟩ (hC.union hC')
  have hwW : (⟨w⟩ : CocountableInterval) ∈ W := hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩
  exact Set.disjoint_left.1 hAB (hUA hwU) (hWB hwW)

private theorem not_semiregularSpace_ci : ¬ SemiregularSpace CocountableInterval := by
  intro hsr
  let K : Set CocountableInterval := range recipSeq
  have hKo : IsOpen Kᶜ := (isClosed_of_countable (countable_range recipSeq)).isOpen_compl
  have h0K : pt0 ∈ Kᶜ := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  obtain ⟨W, hWreg, h0W, hWK⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0K hKo
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  have hV_cl : CocountableInterval.val ⁻¹' V ⊆ closure W := by
    intro y hyV
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', hV', hyV', C', hC', hsubV'⟩ := hOo y hyO
    obtain ⟨w, hwVV', hwCC'⟩ :=
      exists_mem_diff_countable (hV.inter hV') ⟨y.val, hyV, hyV'⟩ (hC.union hC')
    exact ⟨⟨w⟩, hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩,
      hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩⟩
  have hV_open : IsOpen (CocountableInterval.val ⁻¹' V) := continuous_val.isOpen_preimage V hV
  have hV_int : CocountableInterval.val ⁻¹' V ⊆ interior (closure W) :=
    interior_maximal hV_cl hV_open
  rw [hWreg] at hV_int
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  exact hWK (hV_int hnV) ⟨n, rfl⟩

private theorem eventually_eq_of_tendsto {u : ℕ → CocountableInterval} {x : CocountableInterval}
    (hu : Tendsto u atTop (𝓝 x)) : ∀ᶠ n in atTop, u n = x := by
  let S : Set CocountableInterval := {y | ∃ n, u n = y ∧ y ≠ x}
  have hSc : S.Countable := (countable_range u).mono fun y h ↦ by
    obtain ⟨n, hn, _⟩ := h; exact ⟨n, hn⟩
  have hSo : IsOpen Sᶜ := (isClosed_of_countable hSc).isOpen_compl
  have hxS : x ∈ Sᶜ := fun h ↦ by obtain ⟨_, _, hne⟩ := h; exact hne rfl
  filter_upwards [hu.eventually (hSo.mem_nhds hxS)] with n hn
  by_contra hne
  exact hn ⟨n, rfl, hne⟩

private theorem not_sequentialSpace_ci : ¬ SequentialSpace CocountableInterval := by
  intro hseq
  have hseqCl : IsSeqClosed ({pt0}ᶜ : Set CocountableInterval) := by
    intro u x hu htend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (eventually_eq_of_tendsto htend)
    rw [← hN N le_rfl]
    exact hu N
  have hopen : IsOpen ({pt0} : Set CocountableInterval) := by
    simpa using hseqCl.isClosed.isOpen_compl
  exact uncountable_of_isOpen_nonempty hopen ⟨pt0, rfl⟩ (countable_singleton pt0)

private theorem not_seqCompactSpace_ci : ¬ SeqCompactSpace CocountableInterval := by
  intro hsc
  obtain ⟨x, _, φ, hφ_mono, hφ_tendsto⟩ :=
    (isSeqCompact_univ (X := CocountableInterval)) (x := recipSeq) fun _ ↦ mem_univ _
  have hev := eventually_eq_of_tendsto hφ_tendsto
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have heq : recipSeq (φ N) = recipSeq (φ (N + 1)) :=
    (hN N le_rfl).trans (hN (N + 1) (by omega)).symm
  have hlt : φ N < φ (N + 1) := hφ_mono (Nat.lt_succ_self N)
  exact hlt.ne (recipSeq_injective heq)

private theorem not_separableSpace_ci : ¬ TopologicalSpace.SeparableSpace CocountableInterval := by
  intro hsep
  obtain ⟨D, hDc, hDd⟩ := hsep.exists_countable_dense
  have hDcl : IsClosed D := isClosed_of_countable hDc
  have hDuniv : D = Set.univ := by rw [← hDcl.closure_eq, hDd.closure_eq]
  exact uncountable_univ_ci (hDuniv ▸ hDc)

private theorem not_sigmaCompactSpace_ci : ¬ SigmaCompactSpace CocountableInterval := by
  intro hsc
  have hcov : (univ : Set CocountableInterval) = ⋃ n, compactCovering CocountableInterval n :=
    (iUnion_compactCovering CocountableInterval).symm
  have hc : (univ : Set CocountableInterval).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦ (finite_of_isCompact (isCompact_compactCovering _ n)).countable
  exact uncountable_univ_ci hc

private theorem not_weaklyLocallyCompactSpace_ci :
    ¬ WeaklyLocallyCompactSpace CocountableInterval := by
  intro hwlc
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds pt0
  rw [mem_nhds_iff] at hKmem
  obtain ⟨U, hUK, hUo, h0U⟩ := hKmem
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((finite_of_isCompact hKc).countable.mono hUK)

private theorem not_compactSpace_ci : ¬ CompactSpace CocountableInterval := fun h ↦
  uncountable_univ_ci (finite_of_isCompact h.isCompact_univ).countable

private theorem pt0_mem_closure_compl : pt0 ∈ closure ({pt0}ᶜ : Set CocountableInterval) := by
  rw [mem_closure_iff]
  intro U hUo h0U
  by_contra hnot
  have hsub : U ⊆ {pt0} := fun y hyU ↦ by
    by_contra hne
    exact hnot ⟨y, hyU, hne⟩
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((countable_singleton pt0).mono hsub)

private theorem not_countablyTightSpace_ci : ¬ CountablyTightSpace CocountableInterval := by
  intro hct
  obtain ⟨C, hCsub, hCc, h0C⟩ := hct.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  rw [(isClosed_of_countable hCc).closure_eq] at h0C
  exact hCsub h0C rfl

private theorem not_radialSpace_ci : ¬ RadialSpace CocountableInterval := by
  intro hrad
  obtain ⟨S, hSne, hlin, hwf, hSsub, htend⟩ :=
    hrad.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  have hbound : ∀ n : ℕ, ∃ s : S, ∀ t : S, s ≤ t → t.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set CocountableInterval := {y | y.val.val < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U :=
      (continuous_subtypeVal.comp continuous_val).isOpen_preimage _ isOpen_Iio
    have h0U : pt0 ∈ U := by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity
    have hev := htend.eventually (hUo.mem_nhds h0U)
    rw [Filter.eventually_atTop] at hev
    exact hev
  choose s hs using hbound
  let C : Set CocountableInterval := range (fun n : ℕ ↦ (s n).val)
  have hCc : C.Countable := countable_range _
  have h0C : pt0 ∉ C := by
    rintro ⟨n, hn⟩
    exact hSsub (s n).property hn
  have hev := htend.eventually ((isClosed_of_countable hCc).isOpen_compl.mem_nhds h0C)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨t₀, ht₀⟩ := hev
  have hlt_all : ∀ n : ℕ, t₀.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    have hle : s n ≤ t₀ := by
      by_contra hnot
      have hts : t₀ ≤ s n := le_of_not_ge hnot
      exact ht₀ (s n) hts ⟨n, rfl⟩
    exact hs n t₀ hle
  have hle0 : t₀.val.val.val ≤ 0 := by
    by_contra hpos
    push Not at hpos
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t₀.val.val.val)
    have h1 : 1 / ((n : ℝ) + 1) < t₀.val.val.val := by
      have h2 : 1 / t₀.val.val.val < (n : ℝ) + 1 := by linarith
      have h3 : 1 < ((n : ℝ) + 1) * t₀.val.val.val := (div_lt_iff₀ hpos).1 h2
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2 (by linarith)
    linarith [hlt_all n]
  have heq0 : t₀.val = pt0 := by
    cases t₀ with
    | mk x hx =>
      cases x with
      | mk v =>
        ext; exact le_antisymm hle0 v.property.1
  exact hSsub t₀.property heq0

end PseudocompactSubmetrizableSol

open PseudocompactSubmetrizableSol

/-- `TBE-OP-6999`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
normal. -/
theorem tbe_op_6999 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6999 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7385`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-locally
compact. -/
theorem tbe_op_7385 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7385 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_sigmaCompactSpace_ci h.1⟩

/-- `TBE-OP-7725`: `CocountableInterval` is pseudocompact, submetrizable, and not second
countable. -/
theorem tbe_op_7725 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7725 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7832`: `CocountableInterval` is pseudocompact, submetrizable, and not
Fréchet–Urysohn. -/
theorem tbe_op_7832 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7832 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7837`: `CocountableInterval` is pseudocompact, submetrizable, and not first
countable. -/
theorem tbe_op_7837 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7837 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7908`: `CocountableInterval` is pseudocompact, submetrizable, and not Corson
compact. -/
theorem tbe_op_7908 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7908 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7910`: `CocountableInterval` is pseudocompact, submetrizable, and not dyadic. -/
theorem tbe_op_7910 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7910 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7953`: `CocountableInterval` is pseudocompact, submetrizable, and not radial. -/
theorem tbe_op_7953 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7953 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_radialSpace_ci⟩

/-- `TBE-OP-7954`: `CocountableInterval` is pseudocompact, submetrizable, and not sequential. -/
theorem tbe_op_7954 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7954 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sequentialSpace_ci⟩

/-- `TBE-OP-7981`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
regular. -/
theorem tbe_op_7981 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7981 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8000`: `CocountableInterval` is pseudocompact, submetrizable, and does not have a
σ-locally finite base. -/
theorem tbe_op_8000 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8000 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8001`: `CocountableInterval` is pseudocompact, submetrizable, and not hereditarily
separable. -/
theorem tbe_op_8001 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8001 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦ by
    have _ := h.out Set.univ
    have hsep : TopologicalSpace.IsSeparable (Set.univ : Set CocountableInterval) := by
      rw [← (Homeomorph.Set.univ CocountableInterval).surjective.range_eq]
      exact TopologicalSpace.isSeparable_range (Homeomorph.Set.univ CocountableInterval).continuous
    exact not_separableSpace_ci (TopologicalSpace.isSeparable_univ_iff.1 hsep)⟩

/-- `TBE-OP-8101`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
metrizable. -/
theorem tbe_op_8101 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8101 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8107`: `CocountableInterval` is pseudocompact, submetrizable, and not sequentially
compact. -/
theorem tbe_op_8107 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8107 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_seqCompactSpace_ci⟩

/-- `TBE-OP-8139`: `CocountableInterval` is pseudocompact, submetrizable, and not regular. -/
theorem tbe_op_8139 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8139 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_regularSpace_ci⟩

/-- `TBE-OP-8156`: `CocountableInterval` is pseudocompact, submetrizable, and not separable. -/
theorem tbe_op_8156 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8156 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_separableSpace_ci⟩

/-- `TBE-OP-8240`: `CocountableInterval` is pseudocompact, submetrizable, and not weakly locally
compact. -/
theorem tbe_op_8240 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8240 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_weaklyLocallyCompactSpace_ci⟩

/-- `TBE-OP-8284`: `CocountableInterval` is pseudocompact, submetrizable, and does not have
countable tightness. -/
theorem tbe_op_8284 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8284 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_countablyTightSpace_ci⟩

/-- `TBE-OP-8313`: Disproved — every pseudocompact submetrizable space has cardinality at most
`𝔠 ≤ 2^𝔠`. -/
theorem tbe_op_8313 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8313 := by
  rintro ⟨X, _, hp, hs, hnot⟩
  have hle : #X ≤ 𝔠 := @PseudocompactSpace.card_le_continuum_of_submetrizable X _ hp hs
  exact hnot (hle.trans (Cardinal.cantor 𝔠).le)

/-- `TBE-OP-8323`: `CocountableInterval` is pseudocompact, submetrizable, and not semiregular. -/
theorem tbe_op_8323 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8323 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_semiregularSpace_ci⟩

/-- `TBE-OP-9427`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-compact. -/
theorem tbe_op_9427 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9427 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sigmaCompactSpace_ci⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_003

-- Source: TightPProfiles.lean
section _Consolidated_004

/-!
# Countable tightness and countable dense homogeneity in P-spaces

Hereditary separability and sequentiality each imply countable tightness.
The resulting Alexandrov topology supplies the local and sequential properties
in the first four groups. The last group uses the T₁ separation axiom alone
in addition to the P-space hypothesis.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TightPProfiles

open FrontierMined CompactHausdorff


/-! ### Countably tight P-spaces -/

/-- TBE-OP-7478. Countably tight P-spaces are first countable. -/
theorem op7478 : ¬ Curated100Frontier7478 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8376. Countably tight P-spaces are locally compact. -/
theorem op8376 : ¬ Curated100Frontier8376 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8601. Countably tight P-spaces are Fréchet–Urysohn. -/
theorem op8601 : ¬ Curated100Frontier8601 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9062. Countably tight P-spaces are locally path connected. -/
theorem op9062 : ¬ Curated100Frontier9062 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9395. Countably tight P-spaces are weakly locally compact. -/
theorem op9395 : ¬ Curated100Frontier9395 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9685. Countably tight P-spaces are locally connected. -/
theorem op9685 : ¬ Curated100Frontier9685 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9718. Countably tight P-spaces are core-compact. -/
theorem op9718 : ¬ Curated100Frontier9718 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9906. Countably tight P-spaces are sequential. -/
theorem op9906 : ¬ Curated100Frontier9906 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Hereditarily separable P-spaces -/

/-- TBE-OP-7972. Hereditarily separable P-spaces are first countable. -/
theorem op7972 : ¬ Curated100Frontier7972 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8767. Hereditarily separable P-spaces are locally connected. -/
theorem op8767 : ¬ Curated100Frontier8767 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8935. Hereditarily separable P-spaces are Fréchet–Urysohn. -/
theorem op8935 : ¬ Curated100Frontier8935 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9066. Hereditarily separable P-spaces are sequential. -/
theorem op9066 : ¬ Curated100Frontier9066 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9128. Hereditarily separable P-spaces are locally path connected. -/
theorem op9128 : ¬ Curated100Frontier9128 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9154. Hereditarily separable P-spaces are locally compact. -/
theorem op9154 : ¬ Curated100Frontier9154 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9301. Hereditarily separable P-spaces are weakly locally compact. -/
theorem op9301 : ¬ Curated100Frontier9301 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9580. Hereditarily separable P-spaces are core-compact. -/
theorem op9580 : ¬ Curated100Frontier9580 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-! ### Sequential P-spaces -/

/-- TBE-OP-8215. Sequential P-spaces are first countable. -/
theorem op8215 : ¬ Curated100Frontier8215 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9456. Sequential P-spaces are locally compact. -/
theorem op9456 : ¬ Curated100Frontier9456 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9457. Sequential P-spaces are locally path connected. -/
theorem op9457 : ¬ Curated100Frontier9457 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9570. Sequential P-spaces are weakly locally compact. -/
theorem op9570 : ¬ Curated100Frontier9570 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9581. Sequential P-spaces are core-compact. -/
theorem op9581 : ¬ Curated100Frontier9581 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9588. Sequential P-spaces are Fréchet–Urysohn. -/
theorem op9588 : ¬ Curated100Frontier9588 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9598. Sequential P-spaces are locally connected. -/
theorem op9598 : ¬ Curated100Frontier9598 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Fréchet–Urysohn P-spaces -/

/-- TBE-OP-9103. Fréchet–Urysohn P-spaces are locally compact. -/
theorem op9103 : ¬ Curated100Frontier9103 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9164. Fréchet–Urysohn P-spaces are first countable. -/
theorem op9164 : ¬ Curated100Frontier9164 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9239. Fréchet–Urysohn P-spaces are weakly locally compact. -/
theorem op9239 : ¬ Curated100Frontier9239 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9240. Fréchet–Urysohn P-spaces are locally connected. -/
theorem op9240 : ¬ Curated100Frontier9240 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9260. Fréchet–Urysohn P-spaces are core-compact. -/
theorem op9260 : ¬ Curated100Frontier9260 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9277. Fréchet–Urysohn P-spaces are locally path connected. -/
theorem op9277 : ¬ Curated100Frontier9277 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### T₁ P-spaces -/

/-- TBE-OP-7744. KC P-spaces are countable dense homogeneous. -/
theorem op7744 : ¬ Curated100Frontier7744 := by
  rintro ⟨X, _, _, _, h⟩
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8213. Functionally Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8213 : ¬ Curated100Frontier8213 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8366. Realcompact P-spaces are countable dense homogeneous. -/
theorem op8366 : ¬ Curated100Frontier8366 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8452. Totally disconnected P-spaces are countable dense homogeneous. -/
theorem op8452 : ¬ Curated100Frontier8452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8636. Urysohn P-spaces are countable dense homogeneous. -/
theorem op8636 : ¬ Curated100Frontier8636 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8659. Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8659 : ¬ Curated100Frontier8659 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8705. Fully normal T₁ P-spaces are countable dense homogeneous. -/
theorem op8705 : ¬ Curated100Frontier8705 := by
  rintro ⟨X, _, ⟨-, _⟩, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

end TopologyByExample.OpenProblems.Solutions.TightPProfiles

end
end _Consolidated_004

-- Source: TripleCW.lean
section _Consolidated_005

/-!
# Three consequences of countable k-networks in CW-complexes

The countable chain condition gives countable extent by paracompactness.
The countable direct sum of lines shows that hereditary separability need
not give the Fréchet–Urysohn property.  The Baire problem is also settled here, by a different
argument (via homogeneity and local compactness) from the recorded one in `TbeOp11133`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TripleCW

open FrontierMined CWComplexes PolishSpaces TopologicalSpace

private theorem hereditary {X : Type} [TopologicalSpace X] [CWComplexSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : HereditarilySeparableSpace X := by
  have : ParacompactSpace X := cw_paracompact
  have : LindelofSpace X := lindelofSpace_of_paracompactSpace_of_ccc h
  have : CountableKNetwork X :=
    cw_countableExtent_countableKNetwork countableExtent_of_lindelofSpace
  have : CountableNetwork X := CountableKNetwork.network
  exact CountableNetwork.hereditarilySeparable

/-- Every CW-complex satisfying the countable chain condition is hereditarily separable. -/
theorem op8274 : ¬ Curated100Frontier8274 := by
  rintro ⟨X, t, h, cw, hn⟩
  exact hn (hereditary h)

/-- The countable direct sum is a hereditarily separable non-Fréchet–Urysohn CW-complex. -/
theorem op10841 : Curated100Frontier10841 :=
  ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace,
    TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace⟩

/-- An alternative proof that the same CW-complex is hereditarily separable and fails to be Baire,
via homogeneity and local compactness. -/
theorem op11133 : Curated100Frontier11133 := by
  refine ⟨RealDirectSum, inferInstance, RealDirectSum.cwComplexSpace,
    RealDirectSum.hereditarilySeparableSpace, fun h ↦ ?_⟩
  have : CWComplexSpace RealDirectSum := RealDirectSum.cwComplexSpace
  have : SeparableSpace RealDirectSum := RealDirectSum.separableSpace
  have : SigmaCompactSpace RealDirectSum := cw_separable_sigmaCompact
  have : T2Space RealDirectSum := cw_t2
  have : AdmitsTopologicalGroupStructure RealDirectSum :=
    RealDirectSum.admitsTopologicalGroupStructure
  have : BihomogeneousSpace RealDirectSum := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace RealDirectSum := bihomogeneous_homogeneous
  have : LocallyCompactSpace RealDirectSum := homogeneous_sigmaCompact_t2_baire_locallyCompact
  exact RealDirectSum.not_compactOpenHomeoGroup cw_locallyCompact_compactOpenHomeoGroup

end TopologyByExample.OpenProblems.Solutions.TripleCW

end
end _Consolidated_005

-- Source: TsabanDSpace.lean
section _Consolidated_006

/-!
# Tsaban (2026): consistent negative resolution of the D-space problem under CH

This file formalizes Theorem 1.1 and its main covering-property consequences from
Boaz Tsaban, *A consistent solution of the D-space Problem* (arXiv:2609.08039, September 2026):

Assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), there exists a zero-dimensional (hence regular,
`T₁`, `T₂`, `T₃.₅`), hereditarily Lindelöf (hence Lindelöf, paracompact, subparacompact)
topological space `X` that is not a D-space.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this
gives consistent negative answers under CH to:

* `TBE-OP-0012` (`VanDouwenLindelofDSpace`): van Douwen's Lindelöf D-space problem.
* `TBE-OP-0152` (`EisworthHereditarilyLindelofIsDSpace`): hereditarily Lindelöf D-space problem.
* `TBE-OP-0269` (`GruenhageParacompactDSpace`): paracompact Hausdorff D-space problem.
* `TBE-OP-0978` (`GruenhageSubparacompactDSpace`): regular subparacompact D-space problem.

The construction and its properties live in the library module
`TopologyByExample.Spaces.TsabanDSpace` (the space `TopologyByExample.TsabanSpace`); this file
applies them to the catalogue statements.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TsabanDSpace

open SetTheoreticFlagship Opit2Ch01To17 Forcing

/-- Under CH, `VanDouwenLindelofDSpace` (`TBE-OP-0012`) fails. -/
theorem not_vanDouwen_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenLindelofDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance inferInstance)

/-- Under CH, `EisworthHereditarilyLindelofIsDSpace` (`TBE-OP-0152`) fails. -/
theorem not_eisworth_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthHereditarilyLindelofIsDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance hHL)

/-- Under CH, `GruenhageParacompactDSpace` (`TBE-OP-0269`) fails. -/
theorem not_gruenhageParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageParacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have : ParacompactSpace X := ParacompactSpace.of_regularSpace_of_lindelofSpace
  intro h
  exact hnotD (h X inferInstance this)

/-- Under CH, `GruenhageSubparacompactDSpace` (`TBE-OP-0978`) fails. -/
theorem not_gruenhageSubparacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageSubparacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := Tsaban.exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch hCH
  have hSub : IsSubparacompact X :=
    SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace X
  intro h
  exact hnotD (h X inferInstance inferInstance hSub)

/-- Certified consistency of CH (`𝔠 = ℵ₁`), witnessing that each of the four D-space statements
above is refutable under a hypothesis consistent with ZFC. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TsabanDSpace

end
end _Consolidated_006

-- Source: TwoPoles.lean
section _Consolidated_007

/-!
# The one-point Lindelöf extension of a discrete space with its limit point doubled

Isolate all reals except 0 and 1. At either of these two points take the
cocountable neighbourhoods. The space is a T₁ P-space, so its compact sets
are finite, but the two poles cannot be separated. Every space with only
finitely many nonisolated points is hereditarily paracompact.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TwoPoles

open FrontierMined

private theorem para {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) : ParacompactSpace Y := by
  classical
  refine ⟨fun ι U ho hcov ↦ ?_⟩
  choose a ha using fun y : Y ↦ mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hcov]; trivial)
  let V := ⋃ y ∈ P, U (a y)
  let F (y : Y) := if y ∈ P then U (a y) else if y ∈ V then ∅ else {y}
  have hsub (y : Y) : F y ⊆ U (a y) := by
    unfold F
    split_ifs <;> simp [ha]
  have hp : P ⊆ V := fun y hy ↦ mem_iUnion₂.mpr ⟨y,hy,ha y⟩
  have hv : IsOpen V := isOpen_biUnion fun _ _ ↦ ho _
  refine ⟨Y,F,?_,?_,?_,fun y ↦ ⟨_, hsub y⟩⟩
  · intro y
    unfold F
    split_ifs with hy
    · exact ho _
    · exact isOpen_empty
    · exact hi y hy
  · apply eq_univ_of_forall
    intro y
    by_cases h : y ∈ V
    · obtain ⟨z,hz,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨z,by simpa [F,hz] using h⟩
    · exact mem_iUnion.mpr ⟨y,by simp [F,mt (@hp y) h,h]⟩
  · intro y
    by_cases h : y ∈ V
    · refine ⟨V,hv.mem_nhds h,hf.subset ?_⟩
      rintro z ⟨x,hx,hv⟩
      by_contra hz
      by_cases h' : z ∈ V
      · simp [F,hz,h'] at hx
      · have he : x = z := by simpa [F,hz,h'] using hx
        exact h' (he ▸ hv)
    · refine ⟨{y},(hi y (mt (@hp y) h)).mem_nhds rfl,(hf.insert y).subset ?_⟩
      rintro z ⟨x,hx,(rfl : x = y)⟩
      by_cases hz : z ∈ P
      · exact Or.inr hz
      by_cases h' : z ∈ V
      · simp [F,hz,h'] at hx
      · exact Or.inl (show x = z by simpa [F,hz,h'] using hx).symm

private theorem hereditary {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) :
    HereditarilyParacompactSpace Y := by
  refine ⟨fun S ↦ para (hf.preimage
    (show InjOn (Subtype.val : S → Y) _ from Subtype.val_injective.injOn)) ?_⟩
  intro x hx
  convert (hi x hx).preimage (continuous_subtypeVal (p := (· ∈ S))) using 1
  ext y
  exact (Subtype.val_injective.eq_iff).symm

private def X := ℝ

private def a : X := (0 : ℝ)
private def b : X := (1 : ℝ)
private def P : Set X := {a,b}
private theorem ne : a ≠ b := zero_ne_one (α := ℝ)

private instance : Uncountable X := inferInstanceAs (Uncountable ℝ)

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ P, x ∈ U → Uᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx h := by
    rw [compl_inter]
    exact (hu x hx h.1).union (hv x hx h.2)
  isOpen_sUnion F hF x hx h := by
    obtain ⟨U,hu,hx'⟩ := h
    exact (hF U hu x hx hx').mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

private theorem isolated (x : X) (hx : x ∉ P) : IsOpen ({x} : Set X) :=
  fun _ h (he : _ = x) ↦ (hx (he ▸ h)).elim

private theorem closed {A : Set X} (h : A.Countable) : IsClosed A :=
  isOpen_compl_iff.mp (fun _ _ _ ↦ by simpa using h)

private instance : T1Space X := ⟨fun _ ↦ closed (countable_singleton _)⟩

private instance : HereditarilyParacompactSpace X :=
  hereditary (show P.Finite by simp [P]) isolated

private instance : PSpace X := by
  constructor
  intro U hu
  obtain ⟨s,ho,rfl⟩ := hu.eq_iInter_nat
  intro x hx h
  rw [compl_iInter]
  exact countable_iUnion fun n ↦ ho n x hx (mem_iInter.mp h n)

private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace

private instance : KCSpace X := kcSpace_of_kcSquare

private instance : SequentiallyDiscreteSpace X := by
  constructor
  intro u x h
  have hc : IsClosed (range u \ {x}) := closed ((countable_range u).mono sdiff_subset)
  filter_upwards [h.eventually (hc.isOpen_compl.eventually_mem (by simp))] with n hn
  exact by_contradiction fun he ↦ hn ⟨mem_range_self _,he⟩

private instance : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ P
  · obtain ⟨x,hx⟩ := hs
    have hc : IsClosed (S \ {x}) := closed (((show P.Finite by simp [P]).subset h).countable.mono
      sdiff_subset)
    exact ⟨x,hx,_,hc.isOpen_compl.mem_nhds (by simp),by grind⟩
  obtain ⟨y,hy,hn⟩ := not_subset.mp h
  exact ⟨y,hy,_,(isolated y hn).mem_nhds rfl,inter_subset_left⟩

private theorem inseparable_poles {U : Set X} (ho : IsOpen U) (ha : a ∈ U) :
    b ∈ closure U := by
  apply mem_closure_iff.mpr
  intro V hv hb
  have hc : (V ∩ U)ᶜ.Countable := by
    rw [compl_inter]
    exact (hv b (by simp [P]) hb).union (ho a (by simp [P]) ha)
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h,compl_empty] at hc
  exact not_countable_univ hc

private theorem not_t2 : ¬ T2Space X := by
  intro h
  obtain ⟨U,V,hu,hv,ha,hb,hd⟩ := t2_separation ne
  exact (not_disjoint_iff_nonempty_inter.mpr
    (mem_closure_iff.mp (inseparable_poles hu ha) V hv hb)) hd.symm

private theorem not_normal : ¬ NormalSpace X := fun _ ↦ not_t2 inferInstance

private theorem not_realcompact : ¬ RealcompactSpace X :=
  fun h ↦ not_t2 h.isClosedEmbedding_realEvaluation.isEmbedding.t2Space

private theorem not_semiregular : ¬ SemiregularSpace X := by
  intro h
  obtain ⟨U,hr,ha,hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  have hu := h.isTopologicalBasis.isOpen hr
  have he : interior (closure U) = U := hr
  have ho : IsOpen (closure U) := by
    intro _ _ _
    exact (hu a (by simp [P]) ha).mono (compl_subset_compl.mpr subset_closure)
  exact hsub ((ho.interior_eq.symm.trans he) ▸ inseparable_poles hu ha) rfl

private theorem not_zero : ¬ ZeroDimensionalSpace X := by
  intro h
  obtain ⟨U,hu,ha,hsub⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h).exists_subset_of_mem_open
      (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  exact hsub (hu.isClosed.closure_eq ▸ inseparable_poles hu.isOpen ha) rfl

/-- TBE-OP-7205. KC holds because all compact sets are finite. -/
public theorem op7205 : Curated100Frontier7205 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7307. The square is KC but the poles cannot be separated. -/
public theorem op7307 : Curated100Frontier7307 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7448. A convergent sequence is eventually constant. -/
public theorem op7448 : Curated100Frontier7448 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-7467. Every realcompact space is Hausdorff. -/
public theorem op7467 : Curated100Frontier7467 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7472. Even KC of the square does not yield realcompactness. -/
public theorem op7472 : Curated100Frontier7472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7753. The poles obstruct a real embedding. -/
public theorem op7753 : Curated100Frontier7753 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-8361. Clopen sets cannot separate the two poles. -/
public theorem op8361 : Curated100Frontier8361 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_t2 inferInstance⟩

/-- TBE-OP-8505. Regular open sets cannot separate the poles. -/
public theorem op8505 : Curated100Frontier8505 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-8703. No clopen basis exists at either pole. -/
public theorem op8703 : Curated100Frontier8703 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_zero⟩

/-- TBE-OP-9035. The closure of every neighbourhood of a pole is open. -/
public theorem op9035 : Curated100Frontier9035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-9208. Semiregularity fails despite sequential discreteness. -/
public theorem op9208 : Curated100Frontier9208 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-11124. This scattered T₁ P-space is totally disconnected. -/
public theorem op11124 : Curated100Frontier11124 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TwoPoles

end _Consolidated_007

-- Source: UltrafilterCantorNotSober.lean
section _Consolidated_008

/-!
# Biconnected non-sober witnesses from `CompactUltrafilterCantor`

`TopologyByExample.CompactUltrafilterCantor` is a compact `T₁` biconnected space that is not
strongly connected. Its copy of `ℕ` carries the trace of a free ultrafilter: every open set meeting
it meets it in a member of the ultrafilter, so it is preirreducible and its closure is an
irreducible closed set. In a `T₁` space the closure of a point is the point, so this closed set,
which contains every point of `ℕ`, has no generic point, and the space is not sober. Its underlying
set is `{∞} ⊔ ℕ ⊔ C × C` with `C` the Cantor set, so it has cardinality `𝔠`.

This settles `TBE-OP-11096` (biconnected, cardinality `𝔠`, not sober) and `TBE-OP-10298`
(biconnected, not sober, not strongly connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober

open CompactUltrafilterCantor

/-- The copy of `ℕ` in `CompactUltrafilterCantor` is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range nat : Set CompactUltrafilterCantor) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  have hU := (isOpen_iff.mp hu).1 ⟨m, hmu⟩
  have hV := (isOpen_iff.mp hv).1 ⟨k, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
  exact ⟨nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- `CompactUltrafilterCantor` is not sober. -/
theorem not_soberSpace : ¬SoberSpace CompactUltrafilterCantor := by
  intro _
  have hirr : IsIrreducible (closure (range nat : Set CompactUltrafilterCantor)) :=
    ⟨⟨nat 0, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : nat 0 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : nat 1 ∈ ({x} : Set CompactUltrafilterCantor) := hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (nat 0 : CompactUltrafilterCantor) = nat 1 := h0.trans h1.symm
  cases h01

/-- `CompactUltrafilterCantor` is in bijection with `Option ℕ ⊕ C × C`. -/
def equivSum : CompactUltrafilterCantor ≃ Option ℕ ⊕ ((ℕ → Bool) × (ℕ → Bool)) where
  toFun
    | infty => .inl none
    | nat n => .inl (some n)
    | pt p => .inr (p.fst, p.snd)
  invFun
    | .inl none => infty
    | .inl (some n) => nat n
    | .inr p => pt ⟨p.1, p.2⟩
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with (_ | _) | _ <;> rfl

/-- `CompactUltrafilterCantor` has cardinality `𝔠`. -/
theorem mk_eq_continuum : #CompactUltrafilterCantor = 𝔠 := by
  rw [Cardinal.mk_congr equivSum, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_option]
  simp only [Cardinal.lift_id, Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const,
    Cardinal.mk_nat]
  rw [Cardinal.two_power_aleph0, Cardinal.continuum_mul_self,
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum]
  rw [Cardinal.add_one_eq le_rfl]
  exact Cardinal.aleph0_le_continuum

/-- TBE-OP-11096: a biconnected space of cardinality `𝔠` that is not sober. -/
theorem op11096 : Curated100Frontier11096 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, mk_eq_continuum, not_soberSpace⟩

/-- TBE-OP-10298: a biconnected space that is neither sober nor strongly connected. -/
theorem op10298 : Curated100Frontier10298 :=
  ⟨CompactUltrafilterCantor, inferInstance, biconnectedSpace, not_soberSpace,
    not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterCantorNotSober

end
end _Consolidated_008

-- Source: UltrafilterCoherence.lean
section _Consolidated_009

/-!
# A hyperconnected space with discrete convergent sequences

Attach the free ultrafilter topology to the entire doubled ultrafilter space.
The base keeps its two compact sheets with noncompact intersection. Two
different constant extensions of the identity on the natural numbers control
sequences at the base.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

open FrontierMined

open UltrafilterCap

private abbrev D := DoubleUltrafilter.Space
private abbrev X := UltrafilterCap (univ : Set D)

private theorem large {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    natPt ⁻¹' U ∈ hyperfilter ℕ :=
  (UltrafilterCap.isOpen_iff.mp ho).2 x hx (by cases x <;> trivial)

private instance : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (large hu hx) (large hv hy))
    exact ⟨natPt n, trivial, hn, hn'⟩

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : BiconnectedSpace X := biconnectedSpace inferInstance
private instance : LocallyConnectedSpace X := locallyConnectedSpace_of_preirreducibleSpace

private theorem non_sober : ¬SoberSpace X := by
  intro _
  obtain ⟨x, hx⟩ := QuasiSober.sober (S := (univ : Set X))
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩ isClosed_univ
  change closure {x} = Set.univ at hx
  rw [closure_singleton] at hx
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (hx.symm ▸ mem_univ y))

private theorem saturated (S : Set X) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he : IsEmbedding (basePt : D → X) := isClosedEmbedding_basePt.isEmbedding
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private abbrev N := UltrafilterTopology (hyperfilter ℕ)

private def label (n : ℕ) : X → N :=
  Sum.elim id (fun _ ↦ n)

private theorem continuous_label (n : ℕ) : Continuous (label n) := by
  apply continuous_def.mpr
  intro U ho
  rcases UltrafilterTopology.isOpen_iff.mp ho with h | rfl
  · refine isOpen_of_large ?_ (UltrafilterTopology.mem_filter.mp h)
    exact ho.preimage (continuous_const (X := D) (y := (show N from n)))
  simp

private theorem labels {u : ℕ → X} {x : X} (hu : Tendsto u atTop (𝓝 x)) (n : ℕ) :
    ∀ᶠ k in atTop, label n (u k) = label n x := by
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := N)
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (((continuous_label n).tendsto x).comp hu)

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x hu := by
    have he := (labels hu 0).and (labels hu 1)
    cases x with
    | inl n =>
      filter_upwards [he] with k hk
      cases hu' : u k with
      | inl m =>
        rw [hu'] at hk
        exact congrArg (natPt : ℕ → X) (show m = n from hk.1)
      | inr d =>
        rw [hu'] at hk
        exact (Nat.zero_ne_one ((show 0 = n from hk.1).trans (show 1 = n from hk.2).symm)).elim
    | inr d =>
      let v := Sum.elim (fun _ : ℕ ↦ d) id ∘ u
      have hev : u =ᶠ[atTop] (basePt : D → X) ∘ v := by
        filter_upwards [he] with k hk
        change u k = basePt (Sum.elim (fun _ : ℕ ↦ d) id (u k))
        cases hu' : u k with
        | inl m =>
          rw [hu'] at hk
          exact (Nat.zero_ne_one ((show m = 0 from hk.1).symm.trans (show m = 1 from hk.2))).elim
        | inr z => rfl
      have := DoubleUltrafilter.sequentiallyDiscreteSpace
      have hv : Tendsto v atTop (𝓝 d) :=
        (isClosedEmbedding_basePt (K := univ)).isEmbedding.tendsto_nhds_iff.mpr (hu.congr' hev)
      filter_upwards [hev, SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hv] with k hk hh
      exact hk.trans (congrArg (basePt : D → X) hh)

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem no_seq : ¬HasNontrivialConvergentSequence X := by
  rintro ⟨f, x, hi, ht⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht)
  exact (Nat.ne_of_lt (Nat.lt_succ_self n)) (hi ((hn n le_rfl).trans (hn _ (Nat.le_succ n)).symm))

private theorem countable_coherent (Y : Type) [TopologicalSpace Y] [Countable Y]
    [UniqueSequentialLimitsSpace Y] : CoherentSpace Y where
  isCompact_inter K L hk _ hl _ := by
    refine (Set.to_countable _).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
    intro s hs
    obtain ⟨φ, hf, h⟩ := CountableCoherentCore.exists_subsequence_converging_at_cluster_points s
    have he : ∀ᶠ n in atTop, (s ∘ φ) n ∈ K ∩ L := hf.eventually hs
    obtain ⟨a, ha, hat⟩ := hk.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.1).frequently
    obtain ⟨b, hb, hbt⟩ := hl.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.2).frequently
    obtain rfl := UniqueSequentialLimitsSpace.eq_of_tendsto (h _ hat) (h _ hbt)
    exact ⟨a, ⟨ha, hb⟩, hat.of_comp hf⟩

private theorem small (A : Set X) (hc : IsClosed A) (hs : natPt ⁻¹' A ∉ hyperfilter ℕ) :
    IsMeagre A := by
  suffices IsNowhereDense A from this.isMeagre
  rw [IsNowhereDense, hc.closure_eq]
  exact eq_empty_of_forall_notMem fun _ hx ↦ hs
    (mem_of_superset (large isOpen_interior hx) (preimage_mono interior_subset))

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  have hb : IsMeagre (range (basePt : D → X)) := by
    apply small _ isClosedEmbedding_basePt.isClosed_range
    intro h
    obtain ⟨_, _, he⟩ := Ultrafilter.nonempty_of_mem h
    exact Sum.inr_ne_inl he
  have hn (n : ℕ) : IsMeagre ({natPt n} : Set X) := by
    apply small _ isClosed_singleton
    intro h
    have hc : {n}ᶜ ∈ hyperfilter ℕ :=
      hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite
    obtain ⟨m, hm, he⟩ := Ultrafilter.nonempty_of_mem (inter_mem hc h)
    exact hm (Sum.inl.inj (mem_singleton_iff.mp he))
  refine (hb.union (isMeagre_iUnion hn)).mono ?_
  rintro (n | d) _
  · exact Or.inr (mem_iUnion.mpr ⟨n, rfl⟩)
  exact Or.inl (mem_range_self _)

private theorem weight : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨B, hb, hc⟩ :=
    (CompactHausdorff.separable_regular_weightAtMostContinuum (X := Ultrafilter ℕ)).out
  let A := B ∪ {∅}
  let H := {s : Set ℕ | s ∈ hyperfilter ℕ}
  let basic (p : H × Bool × A) : Set X :=
    natPt '' p.1.val ∪ basePt '' (WithOrigins.chart p.2.1 '' p.2.2.val : Set D)
  refine ⟨range basic, ?_, ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨⟨⟨s, hs⟩, i, ⟨b, h⟩⟩, rfl⟩
      apply isOpen_of_large
      · have hbo : IsOpen b := by
          rcases h with h | he
          · exact hb.isOpen h
          rw [show b = ∅ from he]
          exact isOpen_empty
        have hz : (basePt : D → X) ⁻¹' (natPt '' s) = ∅ := by
          apply eq_empty_of_forall_notMem
          rintro d ⟨n, _, he⟩
          exact Sum.inl_ne_inr he
        simp only [basic, preimage_union, hz, empty_union,
          preimage_image_eq _ (show Function.Injective (basePt : D → X) from Sum.inr_injective)]
        exact (WithOrigins.isOpenEmbedding_chart i).isOpenMap b hbo
      exact mem_of_superset hs fun n hn ↦ Or.inl (mem_image_of_mem _ hn)
    intro x U hx hu
    let s : H := ⟨natPt ⁻¹' U, large hu hx⟩
    have sub : (natPt : ℕ → X) '' s.val ⊆ U := image_preimage_subset _ _
    cases x with
    | inl n =>
      refine ⟨_, mem_range_self (f := basic) (s, false, ⟨∅, Or.inr rfl⟩),
        Or.inl (mem_image_of_mem _ hx), ?_⟩
      simpa [basic] using sub
    | inr d =>
      obtain ⟨v, i, rfl⟩ := WithOrigins.exists_mk d
      obtain ⟨b, h, hv, hbu⟩ := hb.exists_subset_of_mem_open
        (show v ∈ WithOrigins.chart i ⁻¹' ((basePt : D → X) ⁻¹' U) from hx)
        ((UltrafilterCap.isOpen_iff.mp hu).1.preimage (WithOrigins.continuous_chart i))
      exact ⟨_, mem_range_self (f := basic) (s, i, ⟨b, Or.inl h⟩),
        Or.inr (mem_image_of_mem _ (mem_image_of_mem _ hv)),
        union_subset sub (image_subset_iff.mpr (image_subset_iff.mpr hbu))⟩
  have hA : #A ≤ 𝔠 := by
    refine (mk_union_le _ _).trans ?_
    rw [mk_singleton]
    exact (add_le_add hc (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self
  have hH : #H ≤ 𝔠 := by
    apply (mk_set_le H).trans
    simp [mk_set, two_power_aleph0]
  have hB : #Bool ≤ 𝔠 := (show #Bool ≤ ℵ₀ from mk_le_aleph0).trans aleph0_le_continuum
  refine (show #(range basic) ≤ #(H × Bool × A) from mk_range_le).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hH ((mul_le_mul' hB hA).trans_eq continuum_mul_self)).trans_eq
    continuum_mul_self

public section

/-- TBE-OP-7193. Sequentially discrete, not coherent, not second category. -/
theorem op7193 : Curated100Frontier7193 :=
  ⟨X, inferInstance, inferInstance, incoherent, not_not_intro meagre⟩

/-- TBE-OP-7896. Not coherent, not has a nontrivial convergent sequence, not second category. -/
theorem op7896 : Curated100Frontier7896 :=
  ⟨X, inferInstance, incoherent, no_seq, not_not_intro meagre⟩

/-- TBE-OP-8262. Biconnected, sequentially discrete, not coherent. -/
theorem op8262 : Curated100Frontier8262 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8491. Connected, sequentially discrete, not coherent. -/
theorem op8491 : Curated100Frontier8491 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8633. Hyperconnected, sequentially discrete, not coherent. -/
theorem op8633 : Curated100Frontier8633 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8956. Locally connected, sequentially discrete, not coherent. -/
theorem op8956 : Curated100Frontier8956 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8957. Sequentially discrete, strongly connected, not coherent. -/
theorem op8957 : Curated100Frontier8957 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9109. Sequentially discrete, weight at most $\mathfrak{c}$, not coherent. -/
theorem op9109 : Curated100Frontier9109 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-9441. Locally connected, unique sequential limits, not coherent. -/
theorem op9441 : Curated100Frontier9441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9928. Biconnected, unique sequential limits, not coherent. -/
theorem op9928 : Curated100Frontier9928 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10373. Weight at most $\mathfrak{c}$, not coherent, not has a nontrivial convergent
  sequence. -/
theorem op10373 : Curated100Frontier10373 :=
  ⟨X, inferInstance, weight, incoherent, no_seq⟩

/-- TBE-OP-10409. Hyperconnected, unique sequential limits, not coherent. -/
theorem op10409 : Curated100Frontier10409 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10457. Unique sequential limits, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10457 : Curated100Frontier10457 :=
  ⟨X, inferInstance, inferInstance, weight, incoherent⟩

/-- TBE-OP-11097. Biconnected, not coherent, not sober. -/
theorem op11097 : Curated100Frontier11097 :=
  ⟨X, inferInstance, inferInstance, incoherent, non_sober⟩

/-- TBE-OP-8966. Unique sequential limits imply coherence on a countable space. -/
theorem op8966 : ¬Curated100Frontier8966 := by
  rintro ⟨Y, _, hY, hL, h⟩
  exact h (countable_coherent Y)

end

end TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

end _Consolidated_009

-- Source: UltrafilterDoubleNotSober.lean
section _Consolidated_010

/-!
# Ultrafilter-doubled spaces are not sober

`UltrafilterDoubleSpace U` contains an open copy of `ℕ` on which a nonempty set is open exactly
when it belongs to a fixed free ultrafilter. Every open set meeting this copy therefore meets it
in a member of the ultrafilter, so any two such open sets meet inside it: the copy of `ℕ` is
preirreducible, and its closure is an irreducible closed set. That closed set has more than one
point, while in a `T₁` space the closure of a point is the point itself; so it has no generic
point, and a `T₁` ultrafilter-doubled space is not sober.

Such a space is also not extremally disconnected when it is connected and its base space `U` has
two points with disjoint neighbourhoods: an extremally disconnected connected space is
preirreducible, but the copies in the base sheet of two disjoint nonempty open sets of `U` are
disjoint nonempty open sets.

Applied to the ultrafilter-doubled product of Rudin's Dowker space with the rationals, which is
`T₁`, biconnected and fails the countable chain condition, this settles `TBE-OP-10201` (biconnected,
not ccc, not sober) and `TBE-OP-9057` (biconnected, not extremally disconnected, not sober).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

open TopologyByExample
open TopologyByExample.T1NonLocallyConnectedBiconnected
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober

variable {U : Type*} [TopologicalSpace U]

/-- The copy of `ℕ` in an ultrafilter-doubled space is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubleSpace U)) := by
  rintro u v hu hv ⟨_, ⟨m, rfl⟩, hmu⟩ ⟨_, ⟨k, rfl⟩, hkv⟩
  obtain ⟨n, hnu, hnv⟩ := Filter.nonempty_of_mem (Filter.inter_mem
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hu hmu)
    (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hv hkv))
  exact ⟨UltrafilterDoubleSpace.nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- A `T₁` ultrafilter-doubled space is not quasi-sober. -/
theorem not_quasiSober [T1Space (UltrafilterDoubleSpace U)] :
    ¬QuasiSober (UltrafilterDoubleSpace U) := by
  intro _
  have hirr : IsIrreducible (closure (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubleSpace U))) :=
    ⟨⟨_, subset_closure ⟨0, rfl⟩⟩, isPreirreducible_range_nat.closure⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  rw [IsGenericPoint, closure_singleton] at hx
  have h0 : UltrafilterDoubleSpace.nat 0 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨0, rfl⟩
  have h1 : UltrafilterDoubleSpace.nat 1 ∈ ({x} : Set (UltrafilterDoubleSpace U)) :=
    hx ▸ subset_closure ⟨1, rfl⟩
  have h01 : (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubleSpace U) =
      UltrafilterDoubleSpace.nat 1 := h0.trans h1.symm
  cases h01

/-- A preconnected ultrafilter-doubled space over a space with two points having disjoint
neighbourhoods is not extremally disconnected. -/
theorem not_extremallyDisconnected [PreconnectedSpace (UltrafilterDoubleSpace U)] {a b : U}
    {V W : Set U} (hV : IsOpen V) (hW : IsOpen W) (ha : a ∈ V) (hb : b ∈ W)
    (hVW : Disjoint V W) : ¬ExtremallyDisconnected (UltrafilterDoubleSpace U) := by
  intro _
  have := preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace
    (X := UltrafilterDoubleSpace U)
  have hb' := UltrafilterDoubleSpace.isOpenEmbedding_base (U := U)
  obtain ⟨_, -, ⟨v, hvV, rfl⟩, ⟨w, hwW, hvw⟩⟩ :=
    PreirreducibleSpace.isPreirreducible_univ (X := UltrafilterDoubleSpace U) _ _
      (hb'.isOpenMap V hV) (hb'.isOpenMap W hW) ⟨_, trivial, a, ha, rfl⟩
      ⟨_, trivial, b, hb, rfl⟩
  cases hb'.injective hvw
  exact hVW.notMem_of_mem_left hvV hwW

open TopologyByExample.Theorems in
/-- TBE-OP-10201: a biconnected space that fails the countable chain condition and is not
sober. -/
theorem op10201 : Curated100Frontier10201 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have hccc :=
    T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_countableChainCondition
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance,
    UltrafilterDoubledRudinRationals.biconnectedSpace, hccc,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

/-- TBE-OP-9057: a biconnected space that is neither extremally disconnected nor sober. -/
theorem op9057 : Curated100Frontier9057 := by
  have := UltrafilterDoubledRudinRationals.t1Space
  have := UltrafilterDoubledRudinRationals.biconnectedSpace
  obtain ⟨V, W, hV, hW, hpV, hqW, hVW⟩ :=
    t2_separation (X := RudinDowker.Space × ℚ)
      (x := (Classical.arbitrary RudinDowker.Space, 0))
      (y := (Classical.arbitrary RudinDowker.Space, 1)) (by simp)
  exact ⟨UltrafilterDoubledRudinRationals, inferInstance, this,
    not_extremallyDisconnected hV hW hpV hqW hVW,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterDoubleNotSober

end
end _Consolidated_010

-- Source: VanMillEberlein.lean
section _Consolidated_011

/-!
# TBE-OP-7090, 7422 and 7839: van Mill's homogeneous Corson compactum

Van Mill's space [van Mill, *A homogeneous Eberlein compact space which is not metrizable*,
Pacific J. Math. 101 (1982)], in the coordinate model `TopologyByExample.VanMillEberlein.Space`, is
Corson compact, homogeneous and first countable, and it has an uncountable family of pairwise
disjoint nonempty open sets. Hence it is not ccc, not perfectly normal and not metrizable. This
settles three catalogue statements positively:

* `curated100Frontier7090`: Corson compact, homogeneous, not metrizable;
* `curated100Frontier7422`: Corson compact, homogeneous, not perfectly normal;
* `curated100Frontier7839`: Corson compact, homogeneous, not ccc.

The construction and the homogeneity argument are van Mill's; this is a formalization of a
published result.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.VanMillEberlein

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-7090: a Corson compact homogeneous space that is not metrizable. -/
theorem curated100Frontier7090 : Curated100Frontier7090 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_metrizableSpace⟩

/-- TBE-OP-7422: a Corson compact homogeneous space that is not perfectly normal. -/
theorem curated100Frontier7422 : Curated100Frontier7422 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_perfectlyNormalSpace⟩

/-- TBE-OP-7839: a Corson compact homogeneous space that does not satisfy the countable chain
condition. -/
theorem curated100Frontier7839 : Curated100Frontier7839 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_countableChainCondition⟩

end TopologyByExample.VanMillEberlein

end
end _Consolidated_011

-- Source: Wallace/FreeTransport.lean
section _Consolidated_012

/-!
# Transporting a group topology between free abelian groups of the same rank

A free abelian group `G` on a family `ι : ℝ → G` (in the sense of the universal property) is
isomorphic to `Multiplicative (J →₀ ℤ)` whenever `J` has the cardinality of `ℝ`. Pulling back a
Hausdorff countably compact group topology along such an isomorphism gives one on `G`. This
reduces the two catalogue statements on countably compact free abelian groups in ZFC
(Tkachenko's question in Comfort's chapter of *Open Problems in Topology*, Question 3C.1, and
Tomita's question in Pearl's list, S22) to a single topology on `J →₀ ℤ`. That topology is the
one Fraga and Rodrigues construct in ZFC on `ContinuumIndex →₀ ℤ` (arXiv:2608.17317, preprint),
`ContinuumIndex` being the initial ordinal of `𝔠` viewed as a well-ordered type.

## Main results

* `tkachenko_of_topology`: a Hausdorff countably compact group topology on `J →₀ ℤ`, with
  `#J = #ℝ`, gives `TkachenkoFreeAbelianContinuumCountablyCompactZfc`.
* `pearlS22_of_topology`: the same data on any nonempty `J` gives
  `PearlS22FreeAbelianGroupCountablyCompactZfc`.
* `continuumFreeGroup_topology`: the Fraga–Rodrigues topology is a Hausdorff countably compact
  group topology on `ContinuumIndex →₀ ℤ`; `mk_continuumIndex_eq_mk_real`: `#ContinuumIndex = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Topology Cardinal

namespace TopologyByExample.Wallace

variable {J : Type}

/-- The canonical generator `ofAdd (single j 1)` of `Multiplicative (J →₀ ℤ)`. -/
noncomputable def freeGen (j : J) : Multiplicative (J →₀ ℤ) :=
  Multiplicative.ofAdd (Finsupp.single j 1)

/-- The homomorphism out of `Multiplicative (J →₀ ℤ)` sending each generator `freeGen j` to
`f j`. -/
noncomputable def freeLift {G : Type} [CommGroup G] (f : J → G) :
    Multiplicative (J →₀ ℤ) →* G :=
  AddMonoidHom.toMultiplicativeLeft
    (Finsupp.liftAddHom fun j => zmultiplesHom (Additive G) (Additive.ofMul (f j)))

@[simp]
theorem freeLift_freeGen {G : Type} [CommGroup G] (f : J → G) (j : J) :
    freeLift f (freeGen j) = f j := by
  simp [freeLift, freeGen, AddMonoidHom.toMultiplicativeLeft]

/-- Two homomorphisms out of `Multiplicative (J →₀ ℤ)` agreeing on the generators agree. -/
theorem freeHom_ext {H : Type} [Group H] {φ ψ : Multiplicative (J →₀ ℤ) →* H}
    (h : ∀ j, φ (freeGen j) = ψ (freeGen j)) : φ = ψ := by
  refine MonoidHom.ext fun x => ?_
  obtain ⟨x, rfl⟩ := Multiplicative.ofAdd.surjective x
  induction x using Finsupp.induction_linear with
  | zero => simp only [ofAdd_zero, map_one]
  | add a b ha hb => simp only [ofAdd_add, map_mul, ha, hb]
  | single j n =>
    have hs : Multiplicative.ofAdd (Finsupp.single j n) = freeGen j ^ n := by
      rw [freeGen, ← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hs, map_zpow, map_zpow, h]

/-- A group free on `ι : I → G` is isomorphic to `Multiplicative (J →₀ ℤ)` when `I ≃ J`. -/
noncomputable def freeMulEquiv {I G : Type} [CommGroup G] (ι : I → G)
    (hfree : ∀ (H : Type) [CommGroup H] (f : I → H), ∃! φ : G →* H, ∀ i, φ (ι i) = f i)
    (e : I ≃ J) : G ≃* Multiplicative (J →₀ ℤ) :=
  let φ : G →* Multiplicative (J →₀ ℤ) :=
    Classical.choose (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))
  have hφ : ∀ i, φ (ι i) = freeGen (e i) :=
    (Classical.choose_spec (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))).1
  let ψ : Multiplicative (J →₀ ℤ) →* G := freeLift fun j => ι (e.symm j)
  MonoidHom.toMulEquiv φ ψ
    (by
      obtain ⟨_, _, huniq⟩ := hfree G ι
      exact (huniq (ψ.comp φ) fun i => by simp [ψ, hφ]).trans
        (huniq (MonoidHom.id G) fun _ => rfl).symm)
    (freeHom_ext fun j => by simp [ψ, hφ])

/-- Pulling back a Hausdorff countably compact group topology on `Multiplicative (J →₀ ℤ)` along
a group isomorphism `f : G ≃* Multiplicative (J →₀ ℤ)`. -/
theorem exists_topology_of_mulEquiv {G : Type} [CommGroup G]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t)
    (f : G ≃* Multiplicative (J →₀ ℤ)) :
    ∃ tG : TopologicalSpace G,
      @IsTopologicalGroup G tG _ ∧ @T2Space G tG ∧ @CountablyCompactSpace G tG := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  let tG : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hind : IsInducing f := ⟨rfl⟩
  have _ : T2Space (Multiplicative (J →₀ ℤ)) := ht2
  have hcont_symm : Continuous f.symm := by
    rw [hind.continuous_iff]
    simpa using continuous_id
  refine ⟨tG, isTopologicalGroup_induced (f : G →* Multiplicative (J →₀ ℤ)),
    (IsEmbedding.mk hind f.injective).t2Space, ?_⟩
  refine ⟨?_⟩
  have hH : IsCountablyCompact (Set.univ : Set (Multiplicative (J →₀ ℤ))) :=
    isCountablyCompact_univ_iff.mpr (inferInstanceAs (CountablyCompactSpace (J →₀ ℤ)))
  simpa using hH.image hcont_symm

/-- A Hausdorff countably compact group topology on `J →₀ ℤ` with `#J = #ℝ` answers
Tkachenko's question (Comfort, Question 3C.1) as formalized in the catalogue. -/
theorem tkachenko_of_topology (hJ : #J = #ℝ)
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  intro G _ ι hfree
  have e : ℝ ≃ J := (Cardinal.eq.mp hJ.symm).some
  exact exists_topology_of_mulEquiv t htg ht2 hcc (freeMulEquiv ι hfree e)

/-- A Hausdorff countably compact group topology on `J →₀ ℤ`, `J` nonempty, answers Tomita's
question (Pearl, S22) as formalized in the catalogue. -/
theorem pearlS22_of_topology [Nonempty J]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  refine ⟨J, Multiplicative (J →₀ ℤ), inferInstance, inferInstance, freeGen, inferInstance,
    ?_, inferInstance, inferInstanceAs (T2Space (J →₀ ℤ)),
    inferInstanceAs (CountablyCompactSpace (J →₀ ℤ))⟩
  intro H _ f
  refine ⟨freeLift f, freeLift_freeGen f, fun φ hφ => freeHom_ext fun j => ?_⟩
  rw [hφ, freeLift_freeGen]

section Continuum

open TriangularPreprocess

/-- A Hausdorff countably compact group topology on `ContinuumIndex →₀ ℤ` exists
(Fraga–Rodrigues). -/
theorem continuumFreeGroup_topology :
    ∃ t : TopologicalSpace (ContinuumIndex →₀ ℤ),
      @IsTopologicalAddGroup (ContinuumIndex →₀ ℤ) t _ ∧ @T2Space (ContinuumIndex →₀ ℤ) t ∧
        @CountablyCompactSpace (ContinuumIndex →₀ ℤ) t :=
  ⟨continuumFullSeparationPackage.initialTopology,
    continuumFullSeparationPackage.initial_isTopologicalAddGroup,
    continuumFullSeparationPackage.initial_t2Space,
    continuumFullSeparationPackage.initial_countablyCompactSpace⟩

/-- The index type `ContinuumIndex` has the cardinality of `ℝ`. -/
theorem mk_continuumIndex_eq_mk_real : #ContinuumIndex = #ℝ := by
  rw [mk_continuumIndex, Cardinal.mk_real]

instance : Nonempty ContinuumIndex :=
  haveI := continuumIndex_infinite
  inferInstance

end Continuum

end TopologyByExample.Wallace

end
end _Consolidated_012

-- Source: WeightFibres.lean
section _Consolidated_013

/-!
# Bounding cardinality via the Kolmogorov quotient

The quotient has no greater weight. A countable dispersion set leaves
at most one point in each fibre. If there is no nontrivial convergent
sequence, all fibres are finite.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.WeightFibres

open FrontierMined CompactHausdorff

variable {X : Type} [TopologicalSpace X]

private abbrev q : X → SeparationQuotient X := SeparationQuotient.mk

private theorem bound [hw : WeightAtMostContinuum X]
    (hf : ∀ y, (q ⁻¹' ({y} : Set (SeparationQuotient X))).Countable) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B,hb,hs⟩ := hw.out
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    ⟨Set.image q '' B,SeparationQuotient.isOpenQuotientMap_mk.isTopologicalBasis hb,
      mk_image_le.trans hs⟩
  have hn := aleph0_le_continuum.trans (cantor 𝔠).le
  have hl := weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
    (X := SeparationQuotient X)
  exact (mk_le_mk_mul_of_mk_preimage_le q
    (fun y ↦ le_aleph0_iff_set_countable.mpr (hf y))).trans
      ((mul_le_mul' hl hn).trans_eq (mul_eq_self hn))

private theorem dispersion [WeightAtMostContinuum X] [h : HasCountableDispersionSet X] :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply bound
  intro y
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have ht : (F \ S).Subsingleton := by
    apply hd _ (sdiff_subset_compl _ _)
    intro U V hu _ _ hU hV
    obtain ⟨a,ha,hua⟩ := hU
    obtain ⟨b,hb,hvb⟩ := hV
    have hq : Inseparable a b := SeparationQuotient.mk_eq_mk.mp
      ((show q a = y from ha.1).trans (show q b = y from hb.1).symm)
    exact ⟨b,hb,(hq.mem_open_iff hu).mp hua,hvb⟩
  exact (ht.countable.union hs).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun h' ↦ ⟨hx,h'⟩

private theorem sequential [WeightAtMostContinuum X]
    (h : ¬HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 := by
  apply bound
  intro y
  apply Set.Finite.countable
  by_contra hi
  let F := q ⁻¹' ({y} : Set (SeparationQuotient X))
  have : Infinite F := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding F
  apply h
  refine ⟨fun n ↦ (e n).val,(e 0).val,Subtype.val_injective.comp e.injective,?_⟩
  intro U hU
  change ∀ᶠ n in atTop, (e n).val ∈ U
  apply Eventually.of_forall
  intro n
  have he : Inseparable (e n).val (e 0).val := SeparationQuotient.mk_eq_mk.mp
    ((show q (e n).val = y from (e n).property).trans
      (show q (e 0).val = y from (e 0).property).symm)
  exact mem_of_mem_nhds (he.specializes hU)

/-- TBE-OP-9712. A countable dispersion set bounds multiplicities of a countable base. -/
public theorem op9712 : ¬Curated100Frontier9712 := by
  rintro ⟨Y,t,hd,hb,hn⟩
  have := secondCountable_weightAtMostContinuum (X := Y)
  exact hn dispersion

/-- TBE-OP-10928. An anticompact space admits no injective convergent sequence. -/
public theorem op10928 : ¬Curated100Frontier10928 := by
  rintro ⟨Y,t,ha,hw,hn⟩
  apply hn
  apply sequential
  rintro ⟨f,x,hf,ht⟩
  exact (infinite_range_of_injective hf)
    ((ha.finite_of_isCompact _ ht.isCompact_insert_range).subset (subset_insert _ _))

/-- TBE-OP-11028. A countable dispersion set forces countable fibres. -/
public theorem op11028 : ¬Curated100Frontier11028 := by
  rintro ⟨Y,t,hd,hw,hn⟩
  exact hn dispersion

/-- TBE-OP-11030. An infinite fibre would supply an injective convergent sequence. -/
public theorem op11030 : ¬Curated100Frontier11030 := by
  rintro ⟨Y,t,hw,hn,hs⟩
  exact hn (sequential hs)

end TopologyByExample.OpenProblems.Solutions.WeightFibres

end _Consolidated_013

-- Source: WellOrderTails.lean
section _Consolidated_014

/-!
# Noetherian spaces on well-orders

The upper-set topology on a well-order is Noetherian, rigid and a P-space; the countable
ordinals with an upper-set endpoint are Noetherian, rigid, a P-space and not countably tight.
The reusable mathematics lives in `TopologyByExample.Theorems.WellOrderUpperSets` and
`TopologyByExample.Spaces.OmegaOneTopNoetherian`; this file applies it to the catalogue
statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.WellOrderTails

open FrontierMined

private abbrev Big := Topology.WithUpperSet SupercontinuumWellOrder

private theorem big : 2 ^ 𝔠 < #Big := SupercontinuumWellOrder.card_gt

private theorem weight : ¬WeightAtMostContinuum Big :=
  not_weightAtMostContinuum_withUpperSet _ ((cantor 𝔠).trans big)

private theorem continuum_example : Curated100Frontier10946 :=
  ⟨Topology.WithUpperSet ContinuumWellOrder, inferInstance, ContinuumWellOrder.card_eq,
    inferInstance, inferInstance⟩

private abbrev Last := OmegaOneTopNoetherian

private theorem tight : ¬CountablyTightSpace Last := OmegaOneTopNoetherian.not_countablyTightSpace

private theorem seq : ¬SequentialSpace Last := OmegaOneTopNoetherian.not_sequentialSpace

private theorem frechet : ¬FrechetUrysohnSpace Last :=
  OmegaOneTopNoetherian.not_frechetUrysohnSpace

private theorem first : ¬FirstCountableTopology Last :=
  OmegaOneTopNoetherian.not_firstCountableTopology

public section

/-- TBE-OP-9759. Noetherian, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9759 : Curated100Frontier9759 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10194. Alexandrov, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10194 : Curated100Frontier10194 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10216. First countable, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10216 : Curated100Frontier10216 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10340. Noetherian, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10340 : Curated100Frontier10340 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10596. Hereditarily Lindelöf, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10596 : Curated100Frontier10596 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10597. Hereditarily Lindelöf, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10597 : Curated100Frontier10597 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10649. Alexandrov, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10649 : Curated100Frontier10649 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10775. Noetherian, rigid, cardinality at least $\mathfrak{c}$. -/
theorem op10775 : Curated100Frontier10775 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, (lt_trans (cantor _) big).not_gt⟩

/-- TBE-OP-10844. First countable, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10844 : Curated100Frontier10844 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10864. Noetherian, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10864 : Curated100Frontier10864 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10881. Hereditarily Lindelöf, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op10881 : Curated100Frontier10881 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10946. Cardinality equal to $\mathfrak{c}$, Noetherian, rigid. -/
theorem op10946 : Curated100Frontier10946 :=
  continuum_example

/-- TBE-OP-7926. Noetherian, rigid, uncountable tightness. -/
theorem op7926 : Curated100Frontier7926 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-8127. Core-compact, P-space, not first countable. -/
theorem op8127 : Curated100Frontier8127 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8398. Locally compact, P-space, not first countable. -/
theorem op8398 : Curated100Frontier8398 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8798. Core-compact, P-space, not Fréchet–Urysohn. -/
theorem op8798 : Curated100Frontier8798 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8811. Noetherian, P-space, not sequential. -/
theorem op8811 : Curated100Frontier8811 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8812. Noetherian, rigid, not sequential. -/
theorem op8812 : Curated100Frontier8812 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8893. Noetherian, P-space, not Fréchet–Urysohn. -/
theorem op8893 : Curated100Frontier8893 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8936. Locally compact, P-space, not Fréchet–Urysohn. -/
theorem op8936 : Curated100Frontier8936 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9009. Noetherian, P-space, uncountable tightness. -/
theorem op9009 : Curated100Frontier9009 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9085. Locally compact, P-space, uncountable tightness. -/
theorem op9085 : Curated100Frontier9085 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9130. Locally compact, P-space, not sequential. -/
theorem op9130 : Curated100Frontier9130 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9135. Noetherian, rigid, not Fréchet–Urysohn. -/
theorem op9135 : Curated100Frontier9135 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9165. Noetherian, P-space, not first countable. -/
theorem op9165 : Curated100Frontier9165 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9392. Core-compact, P-space, not sequential. -/
theorem op9392 : Curated100Frontier9392 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9584. Hereditarily Lindelöf, rigid, uncountable tightness. -/
theorem op9584 : Curated100Frontier9584 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9728. Noetherian, rigid, not first countable. -/
theorem op9728 : Curated100Frontier9728 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9903. Core-compact, P-space, uncountable tightness. -/
theorem op9903 : Curated100Frontier9903 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

end

end TopologyByExample.OpenProblems.Solutions.WellOrderTails

end _Consolidated_014

-- Source: WindingGroup.lean
section _Consolidated_015

/-!
# Local connectedness of contractible and simply connected groups

A contractible topological group is locally path connected. To see why simple
connectedness is insufficient, wind the real line into a countable product of
circles. The periods 1, 2, 3, ... make the map injective. Paths still lift
continuously to the real line, but the inverse map is discontinuous even at
the identity since the factorials converge there.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace Set Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.WindingGroup

open FrontierMined

noncomputable section

private abbrev T := AddCircle (1 : ℝ)

private def wind : ℝ →+ (ℕ → T) where
  toFun x n := ((x / ((n : ℝ) + 1) : ℝ) : T)
  map_zero' := by ext n; simp
  map_add' x y := by ext n; simp [add_div]

private abbrev G := Multiplicative wind.range

private instance : T2Space G := inferInstanceAs (T2Space wind.range)

private def j (x : ℝ) : G := Multiplicative.ofAdd (wind.rangeRestrict x)

private def coord (n : ℕ) (y : G) : T := y.toAdd.val n

private theorem continuous_coord (n : ℕ) : Continuous (coord n) := by
  exact (continuous_apply n).comp (continuous_subtypeVal.comp continuous_toAdd)

private theorem continuous_j : Continuous j := by
  have h : Continuous wind := continuous_pi fun n ↦
    (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const ((n : ℝ) + 1))
  exact continuous_ofAdd.comp (h.subtype_mk fun x ↦ ⟨x, rfl⟩)

private theorem coord_zero (x : ℝ) : coord 0 (j x) = (x : T) := by
  change (((x / ((0 : ℕ) + 1 : ℝ)) : ℝ) : T) = _
  simp

private theorem bijective_j : Function.Bijective j := by
  constructor
  · intro x y h
    obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
    have hevent (u : ℝ) : ∀ᶠ n : ℕ in atTop, u / ((n : ℝ) + 1) ∈ e.source := by
      have ht : Tendsto (fun n : ℕ ↦ u / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop (tendsto_atTop_mono
          (f := fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ le_add_of_nonneg_right zero_le_one)
          tendsto_natCast_atTop_atTop)
      exact ht.eventually (e.open_source.eventually_mem h0)
    obtain ⟨n, hx, hy⟩ := ((hevent x).and (hevent y)).exists
    apply (div_left_inj₀ (show (n : ℝ) + 1 ≠ 0 by positivity)).mp
    apply e.injOn hx hy
    rw [← he]
    exact congrArg (coord n) h
  · intro y
    obtain ⟨x, hx⟩ := y.toAdd.property
    exact ⟨x, congrArg Multiplicative.ofAdd (Subtype.ext hx)⟩

private theorem coord_smul (n : ℕ) (y : G) : (n + 1) • coord n y = coord 0 y := by
  obtain ⟨x, rfl⟩ := bijective_j.surjective y
  rw [coord_zero]
  change (n + 1) • (((x / ((n : ℝ) + 1)) : ℝ) : T) = _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_add, Nat.cast_one,
    mul_div_cancel₀ _ (by positivity)]

/-- The zeroth coordinate determines a continuous map from a connected space once its
value at a single point is given. Each other coordinate lifts the zeroth coordinate
through a finite covering of the circle. -/
private theorem unique_lift {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → G} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, coord 0 (f x) = coord 0 (g x)) (x₀ : X) (h₀ : f x₀ = g x₀) :
    f = g := by
  have eq (n : ℕ) : coord n ∘ f = coord n ∘ g := by
    apply (AddCircle.isAddQuotientCoveringMap_nsmul_of_ne_zero
      (1 : ℝ) (n + 1)).isCoveringMap.eq_of_comp_eq
      ((continuous_coord n).comp hf) ((continuous_coord n).comp hg) _ x₀
    · exact congrArg (coord n) h₀
    · funext x
      simp only [Function.comp_apply, coord_smul, he]
  funext x
  exact congrArg Multiplicative.ofAdd (Subtype.ext (funext fun n ↦ congrFun (eq n) x))

private theorem path_lift {x y : ℝ} (p : Path (j x) (j y)) :
    ∃ q : Path x y, q.map continuous_j = p := by
  let u : C(I, T) := ⟨coord 0 ∘ p, (continuous_coord 0).comp p.continuous⟩
  have h₀ : u 0 = (x : T) := by change coord 0 (p 0) = _; rw [p.source, coord_zero]
  obtain ⟨v, hv, h⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).exists_path_lifts u x h₀
  have he : j ∘ v = p := by
    apply unique_lift (continuous_j.comp v.continuous) p.continuous _ 0
    · simp [h]
    · intro t
      rw [Function.comp_apply, coord_zero]
      exact congrFun hv t
  have h₁ : v 1 = y := bijective_j.injective ((congrFun he 1).trans p.target)
  exact ⟨⟨v, h, h₁⟩, Path.ext he⟩

private theorem simply : SimplyConnectedSpace G := by
  rw [simply_connected_iff_paths_homotopic']
  refine ⟨bijective_j.surjective.pathConnectedSpace continuous_j, ?_⟩
  intro x y
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  intro p q
  obtain ⟨u, rfl⟩ := path_lift p
  obtain ⟨v, rfl⟩ := path_lift q
  exact (SimplyConnectedSpace.paths_homotopic u v).map ⟨j, continuous_j⟩

private theorem factorial_tendsto :
    Tendsto (fun n : ℕ ↦ j n.factorial) atTop (𝓝 (j 0)) := by
  have ht : Tendsto (fun n : ℕ ↦ wind n.factorial) atTop (𝓝 (wind 0)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    obtain ⟨k, hk⟩ := Nat.dvd_factorial (Nat.succ_pos i) hn
    rw [map_zero, Pi.zero_apply]
    change (0 : T) = (((n.factorial : ℝ) / ((i : ℝ) + 1) : ℝ) : T)
    rw [hk, Nat.cast_mul, Nat.cast_succ, mul_div_cancel_left₀ _ (by positivity)]
    exact (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨k, by simp⟩ |>.symm
  have ht' : Tendsto (fun n : ℕ ↦ wind.rangeRestrict n.factorial) atTop
      (𝓝 (wind.rangeRestrict 0)) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ht
  exact (continuous_ofAdd.tendsto _).comp ht'

private theorem not_local : ¬ LocallyConnectedSpace G := by
  intro h
  obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
  let V := e '' (e.source ∩ Iio 1)
  have hV : IsOpen V := e.isOpen_image_of_subset_source (e.open_source.inter isOpen_Iio)
    inter_subset_left
  have hmem : coord 0 (j 0) ∈ V := ⟨0, ⟨h0, zero_lt_one⟩,
    (congrFun he 0).symm.trans (coord_zero 0).symm⟩
  obtain ⟨U, hUV, hU, hU0, hUc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    h (j 0) _ ((hV.preimage (continuous_coord 0)).mem_nhds hmem)
  have : ConnectedSpace U := isConnected_iff_connectedSpace.mp hUc
  let f : U → G := fun u ↦ j (e.symm (coord 0 u))
  have ht (u : U) : coord 0 u ∈ e.target := by
    obtain ⟨x, hx, heq⟩ := hUV u.property
    rw [← heq]
    exact e.map_source hx.1
  have hf : Continuous f := continuous_j.comp <|
    e.continuousOn_symm.comp_continuous ((continuous_coord 0).comp continuous_subtypeVal) ht
  have eq : f = Subtype.val := by
    apply unique_lift hf continuous_subtypeVal _ ⟨j 0, hU0⟩
    · change j (e.symm (coord 0 (j 0))) = j 0
      rw [coord_zero, congrFun he 0, e.left_inv h0]
    · intro u
      change coord 0 (j _) = coord 0 u
      rw [coord_zero, he, e.right_inv (ht u)]
  obtain ⟨n, hn⟩ := (factorial_tendsto.eventually (hU.eventually_mem hU0)).exists
  obtain ⟨x, hx, heq⟩ := hUV hn
  have hh := congrFun eq ⟨j n.factorial, hn⟩
  change j (e.symm (coord 0 (j n.factorial))) = j n.factorial at hh
  rw [← heq, e.left_inv hx.1] at hh
  exact (not_lt.mpr (show (1 : ℝ) ≤ n.factorial by exact_mod_cast Nat.factorial_pos n))
    ((bijective_j.injective hh) ▸ (show x < 1 from hx.2))

private theorem grp : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩

private theorem homogeneous : HomogeneousSpace G :=
  ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y / x), div_mul_cancel y x⟩⟩

private theorem arc : InjectivelyPathConnectedSpace G := by
  constructor
  intro x y hxy
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  obtain ⟨p, hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := ℝ)).exists_injective_path
    x y (fun h ↦ hxy (congrArg j h))
  exact ⟨p.map continuous_j, bijective_j.injective.comp hp⟩

/-- Adjust a contraction by translation so that the chosen point stays fixed. Compactness
of the time interval keeps all sufficiently nearby trajectories in the prescribed open set. -/
private theorem contractible_group {X : Type} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [ContractibleSpace X] : LocallyPathConnectedSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨a, ⟨H⟩⟩ := id_nullhomotopic X
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hU hx
  let F : I × X → X := fun z ↦ H z / H (z.1, x) * x
  have hf : Continuous F := by unfold F; fun_prop
  have hx' : (univ : Set I) ×ˢ {x} ⊆ F ⁻¹' U := by
    rintro ⟨t,y⟩ ⟨-, rfl : y = x⟩
    simpa [F] using hx
  obtain ⟨s,V,-,hv,hs,hxv,hsub⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hU.preimage hf) hx'
  filter_upwards [hv.mem_nhds (hxv rfl)] with y hy
  let p : Path y x :=
    { toFun t := F (t, y)
      continuous_toFun := hf.comp (continuous_id.prodMk continuous_const)
      source' := by simp [F]
      target' := by simp [F] }
  exact (show JoinedIn U y x from ⟨p, fun t ↦ hsub ⟨hs trivial,hy⟩⟩).symm

/-- TBE-OP-8707. A contractible group is locally path connected. -/
public theorem op8707 : ¬ Curated100Frontier8707 := by
  rintro ⟨X, t, g, h, hn⟩
  have : LocallyPathConnectedSpace X := contractible_group
  exact hn inferInstance

/-- TBE-OP-8736. The winding group is simply connected but fails local connectedness. -/
public theorem op8736 : Curated100Frontier8736 :=
  ⟨G, inferInstance, grp, simply, not_local⟩

/-- TBE-OP-8851. The winding group contains an arc joining each pair of distinct points. -/
public theorem op8851 : Curated100Frontier8851 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), not_local⟩

/-- TBE-OP-8900. Local path connectedness would imply local connectedness. -/
public theorem op8900 : Curated100Frontier8900 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9049. Translation turns a contraction into one fixing a prescribed point. -/
public theorem op9049 : ¬ Curated100Frontier9049 := by
  rintro ⟨X, t, g, h, hn⟩
  exact hn contractible_group

/-- TBE-OP-9113. Local path connectedness fails even with simple connectedness. -/
public theorem op9113 : Curated100Frontier9113 :=
  ⟨G, inferInstance, grp, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9129. Translations give the homogeneous version. -/
public theorem op9129 : Curated100Frontier9129 :=
  ⟨G, inferInstance, homogeneous, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9264. Local arc connectedness would imply local connectedness. -/
public theorem op9264 : Curated100Frontier9264 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9336. The winding group is homogeneous and simply connected. -/
public theorem op9336 : Curated100Frontier9336 :=
  ⟨G, inferInstance, homogeneous, simply, not_local⟩

end

end TopologyByExample.OpenProblems.Solutions.WindingGroup

end _Consolidated_015

-- Source: ZigzagFan.lean
section _Consolidated_016

/-!
# A hereditarily paracompact pseudocompact fan

Take one ray per real number. Each ray consists of alternating vertices and
edges. A vertex has to take its two incident edges into every neighbourhood.
The open singleton edges force every real-valued continuous map to be constant
along a ray by specialization. All rays tend to a common point, so the entire
map is constant.

Every neighbourhood of the common point contains all rays beyond a uniform
finite cutoff. After covering it, the principal neighbourhoods needed elsewhere
are locally finite, even on arbitrary subspaces. Each level of vertices is
uncountable and has no accumulation point anywhere in the space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.ZigzagFan

open FrontierMined

private inductive X
  | tip
  | vertex (a : ℝ) (n : ℕ)
  | edge (a : ℝ) (n : ℕ)

open X

private def star : X → Set X
  | tip => {tip}
  | edge a n => {edge a n}
  | vertex a n => {vertex a n, edge a n, edge a (n + 1)}

private def tail (k : ℕ) : Set X :=
  {x | match x with
    | tip => True
    | edge _ n | vertex _ n => k ≤ n}

private theorem self (x : X) : x ∈ star x := by cases x <;> simp [star]

private theorem tail_mono {n m : ℕ} (h : n ≤ m) : tail m ⊆ tail n := by
  rintro (_|⟨a,k⟩|⟨a,k⟩)
  · exact fun _ ↦ trivial
  · exact fun hk ↦ h.trans hk
  · exact fun hk ↦ h.trans hk

private instance : TopologicalSpace X where
  IsOpen U := (∀ x ∈ U, star x ⊆ U) ∧ (tip ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun x hx ↦ subset_inter (hu.1 x hx.1) (hv.1 x hx.2), fun h ↦ ?_⟩
    obtain ⟨n,hn⟩ := hu.2 h.1
    obtain ⟨m,hm⟩ := hv.2 h.2
    exact ⟨max n m,subset_inter ((tail_mono (le_max_left n m)).trans hn)
      ((tail_mono (le_max_right n m)).trans hm)⟩
  isOpen_sUnion F hF := by
    constructor
    · rintro x ⟨s,hs,hx⟩
      exact ((hF s hs).1 x hx).trans (subset_sUnion_of_mem hs)
    · rintro ⟨s,hs,hx⟩
      obtain ⟨n,hn⟩ := (hF s hs).2 hx
      exact ⟨n,hn.trans (subset_sUnion_of_mem hs)⟩

private theorem star_open (x : X) (hx : x ≠ tip) : IsOpen (star x) := by
  constructor
  · intro y hy
    cases x with
    | tip => contradiction
    | edge a n => simp only [star,mem_singleton_iff] at hy; rw [hy]
    | vertex a n =>
      simp only [star,mem_insert_iff,mem_singleton_iff] at hy
      rcases hy with rfl|rfl|rfl <;> simp [star]
  · intro h
    cases x <;> simp_all [star]

private theorem tail_open (n : ℕ) : IsOpen (tail n) := by
  refine ⟨?_,fun _ ↦ ⟨n,Subset.rfl⟩⟩
  rintro (_|⟨a,m⟩|⟨a,m⟩) hx
  · exact singleton_subset_iff.mpr hx
  · simp only [tail,mem_ofPred_eq] at hx
    simp [star, insert_subset_iff,tail,hx,hx.trans (Nat.le_succ m)]
  · exact singleton_subset_iff.mpr hx

private theorem reaches_tail {x y : X} {n : ℕ} (h : y ∈ star x) (hy : y ∈ tail (n + 1)) :
    x ∈ tail n := by
  cases x with
  | tip => trivial
  | edge a m => exact tail_mono (Nat.le_succ n) (show edge a m ∈ tail (n+1) from
      (show y = edge a m from h) ▸ hy)
  | vertex a m =>
    simp only [star,mem_insert_iff,mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> simp only [tail,mem_ofPred_eq] at * <;> omega

private theorem neighbours (x : X) : {y | (star y ∩ star x).Nonempty}.Finite := by
  have hf (z : X) : {y | z ∈ star y}.Finite := by
    cases z with
    | tip =>
      apply (finite_singleton tip).subset
      intro y
      cases y <;> simp [star]
    | vertex a n =>
      apply (finite_singleton (vertex a n)).subset
      intro y
      cases y <;> simp [star]
      grind
    | edge a n =>
      apply (show ({edge a n, vertex a n, vertex a (n-1)} : Set X).Finite by simp).subset
      intro y
      cases y <;> simp [star] <;> grind
  have hs : (star x).Finite := by cases x <;> simp [star]
  apply (hs.biUnion fun z _ ↦ hf z).subset
  rintro y ⟨z,hy,hx⟩
  exact mem_iUnion₂.mpr ⟨z,hx,hy⟩

private instance : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun ι U ho hcov ↦ ?_⟩⟩
  choose a ha using fun x : S ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
  let A := {x : S | x.val = tip}
  have hf : A.Finite := (finite_singleton tip).preimage Subtype.val_injective.injOn
  let W := ⋃ x ∈ A, U (a x)
  let B (x : S) : Set S := Subtype.val ⁻¹' star x.val
  have hb (x : S) : B x ⊆ U (a x) := by
    obtain ⟨V,hv,he⟩ := isOpen_induced_iff.mp (ho (a x))
    have hx := ha x
    rw [← he] at hx ⊢
    exact preimage_mono (hv.1 x hx)
  let V (x : S) := if x ∈ A then U (a x) else if x ∈ W then ∅ else B x
  refine ⟨S,V,?_,?_,?_,?_⟩
  · intro x
    unfold V
    split_ifs with hx
    · exact ho _
    · exact isOpen_empty
    · exact (star_open x hx).preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ W
    · obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨y,by simpa [V,hy] using h⟩
    exact mem_iUnion.mpr ⟨x,by
      have hn : x ∉ A := fun hx ↦ h (mem_iUnion₂.mpr ⟨x,hx,ha x⟩)
      simpa [V,h,hn,B] using self x.val⟩
  · intro x
    by_cases hx : x ∈ A
    · obtain ⟨D,hd,he⟩ := isOpen_induced_iff.mp (ho (a x))
      have h := ha x
      rw [← he] at h
      obtain ⟨n,hn⟩ := hd.2 (show tip ∈ D by rw [← show x.val = tip from hx]; exact h)
      refine ⟨Subtype.val ⁻¹' tail (n+1), ((tail_open _).preimage continuous_subtypeVal).mem_nhds
        (by change x.val ∈ tail (n+1); rw [show x.val = tip from hx]; trivial),hf.subset ?_⟩
      rintro y ⟨z,hz,ht⟩
      by_contra hy
      by_cases hw : y ∈ W
      · simp [V,hy,hw] at hz
      rw [show V y = B y by simp [V,hy,hw]] at hz
      exact hw (mem_iUnion₂.mpr ⟨x,hx,by rw [← he]; exact hn (reaches_tail hz ht)⟩)
    · have hfin := (neighbours x.val).preimage
        (show InjOn (Subtype.val : S → X) _ from Subtype.val_injective.injOn)
      refine ⟨B x,((star_open x hx).preimage continuous_subtypeVal).mem_nhds (self x.val),
        (hf.union hfin).subset ?_⟩
      rintro y ⟨z,hz,hz'⟩
      by_cases hy : y ∈ A
      · exact Or.inl hy
      by_cases hw : y ∈ W
      · simp [V,hy,hw] at hz
      rw [show V y = B y by simp [V,hy,hw]] at hz
      exact Or.inr ⟨z,hz,hz'⟩
  · intro x
    refine ⟨a x,?_⟩
    unfold V
    split_ifs <;> simp [hb]

private theorem constant (f : C(X, ℝ)) (x : X) : f x = f tip := by
  have he (p q : X) (h : q ∈ star p) : f p = f q := by
    by_contra hn
    have ho := (isClosed_singleton (x := f q)).isOpen_compl.preimage f.continuous
    exact ho.1 p hn h rfl
  have hv (a : ℝ) (n : ℕ) : f (vertex a n) = f (vertex a 0) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [he (vertex a (n+1)) (edge a (n+1)) (by simp [star]),
        ← he (vertex a n) (edge a (n+1)) (by simp [star]),ih]
  have hr (a : ℝ) : f (vertex a 0) = f tip := by
    by_contra hn
    have ho := (isClosed_singleton (x := f (vertex a 0))).isOpen_compl.preimage f.continuous
    obtain ⟨n,h⟩ := ho.2 (Ne.symm hn)
    exact h (show vertex a n ∈ tail n from Nat.le_refl n) (hv a n)
  cases x with
  | tip => rfl
  | vertex a n => exact (hv a n).trans (hr a)
  | edge a n => exact (he (vertex a n) _ (by simp [star])).symm.trans ((hv a n).trans (hr a))

private instance : PseudocompactSpace X where
  bddAbove_and_bddBelow_range f := by
    have h : range f ⊆ {f tip} := by rintro _ ⟨x,rfl⟩; exact constant f x
    exact ⟨(bddAbove_singleton).mono h,(bddBelow_singleton).mono h⟩

private def row (n : ℕ) := range (fun a : ℝ ↦ vertex a n)

private theorem inj (n : ℕ) : Function.Injective (fun a : ℝ ↦ vertex a n) := by
  intro a b h
  exact (vertex.inj h).1

private theorem no_acc (n : ℕ) (x : X) : ¬ AccPt x (𝓟 (row n)) := by
  intro h
  by_cases hx : x = tip
  · subst x
    obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,-⟩ := accPt_iff_nhds.mp h _
      ((tail_open (n + 1)).mem_nhds (show tip ∈ tail _ from trivial))
    exact Nat.not_succ_le_self _ hy
  obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp h _
    ((star_open x hx).mem_nhds (self x))
  cases x <;> simp_all [star]

private theorem not_limit :
    ¬ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x,hx⟩ := h (row 0) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_seq : ¬ SeqCompactSpace X := by
  intro h
  obtain ⟨x,_,hx⟩ := isSeqCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ (row 0)) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_weak : ¬ WeaklyLocallyCompactSpace X := by
  intro h
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds tip
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨n,h⟩ := ho.2 hx
  have hsub : row n ⊆ K := by
    rintro _ ⟨a,rfl⟩
    exact hu (h (show vertex a n ∈ tail n from Nat.le_refl n))
  obtain ⟨x,_,hx⟩ := hk.isCountablyCompact.exists_accPt_of_infinite hsub
    (infinite_range_of_injective (inj n))
  exact no_acc n x hx

private theorem not_lindelof : ¬ LindelofSpace X := by
  intro h
  let U (a : ℝ) := tail 1 ∪ star (vertex a 0)
  have ho (a : ℝ) : IsOpen (U a) := (tail_open _).union (star_open _ (by simp))
  have hc : (univ : Set X) ⊆ ⋃ a, U a := by
    intro x _
    cases x with
    | tip => exact mem_iUnion.mpr ⟨0,Or.inl trivial⟩
    | vertex a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
    | edge a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
  obtain ⟨S,hs,hs'⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  apply not_countable_univ (α := ℝ)
  apply hs.mono
  intro a _
  obtain ⟨b,hb,h⟩ := mem_iUnion₂.mp (hs' (mem_univ (vertex a 0)))
  have he : a = b := by simpa [U,tail,star] using h
  exact he.symm ▸ hb

/-- TBE-OP-8383. The fan has an uncountable closed discrete first row. -/
public theorem op8383 : Curated100Frontier8383 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-8533. Even countable compactness fails. -/
public theorem op8533 : Curated100Frontier8533 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9127. No neighbourhood of the tip is compact. -/
public theorem op9127 : Curated100Frontier9127 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun h ↦ not_weak h.2⟩

/-- TBE-OP-9694. A countable union of compacta would be Lindelöf. -/
public theorem op9694 : Curated100Frontier9694 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-9862. Every neighbourhood of the tip contains a full row. -/
public theorem op9862 : Curated100Frontier9862 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-9863. The first row forces an uncountable subcover. -/
public theorem op9863 : Curated100Frontier9863 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10096. Compact closure would give a compact neighbourhood. -/
public theorem op10096 : Curated100Frontier10096 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_weak inferInstance⟩

/-- TBE-OP-10327. The first row has no accumulation point. -/
public theorem op10327 : Curated100Frontier10327 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_limit⟩

end TopologyByExample.OpenProblems.Solutions.ZigzagFan

end _Consolidated_016

-- Source: LawrenceBoxProduct.lean
section _Consolidated_017

/-!
# Lawrence's theorem on box products of `ω + 1`

L. B. Lawrence (Trans. Amer. Math. Soc. 348 (1996) 187–203) proved in ZFC that the box product
of `ω₁` copies of `ω + 1` is not normal, and that if `2 ^ ℵ₁ = 𝔠` then its `Σ`-product (the
functions equal to `∞` on all but countably many coordinates) is not normal either. Both results
are proved in `TopologyByExample.Lawrence`; this file applies them to the catalogue statements.

* TBE-OP-0268 (normality of `□(ω+1)^{ω₁}`) is refuted.
* TBE-OP-1698 (paracompactness of `□(ω+1)^{ω₁}`) is refuted, since a paracompact Hausdorff
  space is normal.
* TBE-OP-1258 (a paracompact box product of uncountably many non-discrete locally compact
  metrizable spaces) is refuted: such a box product contains a closed copy of the box product of
  `ℵ₁` copies of `ω + 1`, which is not normal.
* TBE-OP-2960 (non-normality of the `Σ`-product) is proved under `2 ^ ℵ₁ = 𝔠`.
* TBE-OP-3404 (paracompactness of the `Σ`-product) is refuted under `2 ^ ℵ₁ = 𝔠`. That
  hypothesis contradicts CH, so this does not address the source's question of whether CH
  implies that the `Σ`-product is paracompact.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct

/-- TBE-OP-0268, refuted (Lawrence): the box product of `ω₁` copies of `ω + 1` is not normal. -/
public theorem not_op0268 : ¬ SetTheoreticFlagship.BoxOmegaPlusOneOmegaOneNormal :=
  Lawrence.not_normalSpace_box_omegaPlusOne

/-- TBE-OP-1698, refuted: the box product of `ω₁` copies of `ω + 1` is not paracompact, since it
is Hausdorff and not normal. -/
public theorem not_op1698 : ¬ Opit1SetTheoretic.RudinBoxOmegaPlusOneOmegaOneParacompact :=
  fun h => not_op0268 (BoxAndShiftImplications.box_normal_of_paracompact h)

/-- A non-isolated point of a metrizable space is the limit of a convergent injective sequence
of other points; the resulting map from `ω + 1` is a closed embedding. -/
public theorem exists_isClosedEmbedding_onePoint_nat {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] (hX : ¬ DiscreteTopology X) :
    ∃ e : OnePoint ℕ → X, IsClosedEmbedding e := by
  let := TopologicalSpace.metrizableSpaceMetric X
  simp only [discreteTopology_iff_isOpen_singleton, Metric.isOpen_iff] at hX
  push Not at hX
  obtain ⟨b, a, hab, ha⟩ := hX
  obtain rfl : a = b := hab
  have hex : ∀ y : {y : X // y ≠ a}, ∃ z : {y : X // y ≠ a}, dist z.val a < dist y.val a / 2 := by
    intro y
    have hy : 0 < dist y.val a / 2 := half_pos (dist_pos.2 y.property)
    obtain ⟨z, hz, hza⟩ := not_subset.1 (ha _ hy)
    exact ⟨⟨z, hza⟩, hz⟩
  choose F hF using hex
  obtain ⟨y₀, hy₀, hy₀a⟩ := not_subset.1 (ha 1 one_pos)
  let s : ℕ → X := fun n => (F^[n] ⟨y₀, hy₀a⟩).val
  have hsucc (n : ℕ) : dist (s (n + 1)) a < dist (s n) a / 2 := by
    simp only [s, iterate_succ_apply']
    exact hF _
  have hbound (n : ℕ) : dist (s n) a ≤ dist y₀ a / 2 ^ n := by
    induction n with
    | zero => simp [s]
    | succ n ih =>
      rw [pow_succ, ← div_div]
      exact (hsucc n).le.trans (div_le_div_of_nonneg_right ih zero_le_two)
  have hne (n : ℕ) : s n ≠ a := (F^[n] ⟨y₀, hy₀a⟩).property
  have hanti : StrictAnti fun n => dist (s n) a := strictAnti_nat_of_succ_lt fun n =>
    (hsucc n).trans (half_lt_self (dist_pos.2 (hne n)))
  have hs_inj : Injective s := fun m n hmn => hanti.injective (by simp only [hmn])
  have hlim : Tendsto s atTop (𝓝 a) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun n => dist_nonneg) hbound ?_
    simp_rw [div_eq_mul_inv, ← inv_pow]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
      (by norm_num)).const_mul (dist y₀ a)
  let e : OnePoint ℕ → X := fun x => OnePoint.elim x a s
  have he : Continuous e := (OnePoint.continuous_iff_from_nat e).2 hlim
  refine ⟨e, he.isClosedEmbedding ?_⟩
  intro x y hxy
  induction x using OnePoint.rec <;> induction y using OnePoint.rec
  · rfl
  · exact absurd hxy.symm (hne _)
  · exact absurd hxy (hne _)
  · exact congrArg _ (hs_inj hxy)

/-- TBE-OP-1258, refuted: a box product of uncountably many non-discrete metrizable spaces is
never paracompact (local compactness is not needed). It contains a closed copy of the box product
of `ℵ₁` copies of `ω + 1`, which is not normal by Lawrence's theorem. -/
public theorem not_op1258 :
    ¬ EncyclopediaAndHandbook.UncountableBoxProductLocallyCompactMetricNormal := by
  rintro ⟨I, X, _, hI, hX, hP⟩
  have (i : I) : MetrizableSpace (X i) := (hX i).2.2
  have he (i : I) : ∃ e : OnePoint ℕ → X i, IsClosedEmbedding e :=
    exists_isClosedEmbedding_onePoint_nat (hX i).1
  choose e he using he
  have hmk : Cardinal.aleph 1 ≤ Cardinal.mk I :=
    Cardinal.aleph_one_le_iff.2 (Cardinal.aleph0_lt_mk_iff.2 hI)
  apply Lawrence.not_normalSpace_box_of_aleph_one_le hmk
  have : ∀ i, T2Space (X i) := fun i => by
    let := TopologicalSpace.metrizableSpaceMetric (X i)
    infer_instance
  let : TopologicalSpace (∀ i, X i) := BoxProduct.boxTopology X
  have : T2Space (∀ i, X i) := BoxProduct.t2Space
  have : ParacompactSpace (∀ i, X i) := hP
  exact @IsClosedEmbedding.normalSpace _ _ (BoxProduct.boxTopology fun _ : I => OnePoint ℕ) _ _ _
    (BoxProduct.isClosedEmbedding_map he)

/-- TBE-OP-2960 under `2 ^ ℵ₁ = 𝔠` (Lawrence): the `Σ`-product of `ω₁` copies of `ω + 1`, as a
subspace of the box product, is not normal. -/
public theorem op2960_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    EncyclopediaAndHandbook.BoxSigmaProductOmegaOneNonNormalZfc :=
  Lawrence.not_normalSpace_sigma_box_omegaPlusOne h

/-- TBE-OP-3404, refuted under `2 ^ ℵ₁ = 𝔠`: the `Σ`-product of `ω₁` copies of `ω + 1` is not
paracompact, since it is Hausdorff and not normal. The hypothesis contradicts CH, so this does
not decide whether CH implies paracompactness. -/
public theorem not_op3404_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ EncyclopediaAndHandbook.ChImpliesBoxSigmaProductOmegaOneParacompact := by
  intro hP
  apply op2960_of_two_pow_aleph_one_eq_continuum h
  let : TopologicalSpace (OmegaOne → OnePoint ℕ) :=
    BoxProduct.boxTopology fun _ : OmegaOne => OnePoint ℕ
  have : T2Space (OmegaOne → OnePoint ℕ) := BoxProduct.t2Space
  have : ParacompactSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne := hP
  exact inferInstanceAs (NormalSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne)

end TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct

end _Consolidated_017

-- Source: ColumnExamples.lean
section _Consolidated_018

/-!
# Pseudocompact and fixed point examples from column refinements

Use a column refinement of the rigid dendrite for the fixed point and rigidity
requirements. For total separation use the same construction over Cantor space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ColumnExamples

open ColumnRefinement FrontierMined

/-- TBE-OP-7350. Rigid, sequentially discrete, not metacompact. -/
public theorem op7350 : Curated100Frontier7350 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.seqDiscrete, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-7463. Rigid, sequentially discrete, not countably metacompact. -/
public theorem op7463 : Curated100Frontier7463 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.seqDiscrete, h.countMeta⟩

/-- TBE-OP-7725. Pseudocompact, submetrizable, not second countable. -/
public theorem op7725 : Curated100Frontier7725 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-7747. Rigid, submetrizable, not countably metacompact. -/
public theorem op7747 : Curated100Frontier7747 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.submetric, h.countMeta⟩

/-- TBE-OP-7798. Rigid, submetrizable, not metacompact. -/
public theorem op7798 : Curated100Frontier7798 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-7832. Pseudocompact, submetrizable, not Fréchet–Urysohn. -/
public theorem op7832 : Curated100Frontier7832 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_frechet⟩

/-- TBE-OP-7837. Pseudocompact, submetrizable, not first countable. -/
public theorem op7837 : Curated100Frontier7837 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_first⟩

/-- TBE-OP-7953. Pseudocompact, submetrizable, not radial. -/
public theorem op7953 : Curated100Frontier7953 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_radial⟩

/-- TBE-OP-7954. Pseudocompact, submetrizable, not sequential. -/
public theorem op7954 : Curated100Frontier7954 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_sequential⟩

/-- TBE-OP-8000. Pseudocompact, submetrizable, no σ-locally finite base. -/
public theorem op8000 : Curated100Frontier8000 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-8001. Pseudocompact, submetrizable, not hereditarily separable. -/
public theorem op8001 : Curated100Frontier8001 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  refine ⟨X, t, h.pseudo, h.submetric, fun hs ↦ h.not_separable ?_⟩
  have := hs.out Set.univ
  exact (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous

/-- TBE-OP-8147. Fixed-point property, Urysohn, not Baire. -/
public theorem op8147 : Curated100Frontier8147 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8156. Pseudocompact, submetrizable, not separable. -/
public theorem op8156 : Curated100Frontier8156 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_separable⟩

/-- TBE-OP-8170. Pseudocompact, submetrizable, not hereditarily Lindelöf. -/
public theorem op8170 : Curated100Frontier8170 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-8179. Fixed-point property, functionally Hausdorff, not Baire. -/
public theorem op8179 : Curated100Frontier8179 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8284. Pseudocompact, submetrizable, uncountable tightness. -/
public theorem op8284 : Curated100Frontier8284 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.tight⟩

/-- TBE-OP-8309. Fixed-point property, submetrizable, not semiregular. -/
public theorem op8309 : Curated100Frontier8309 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.semi⟩

/-- TBE-OP-8323. Pseudocompact, submetrizable, not semiregular. -/
public theorem op8323 : Curated100Frontier8323 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.semi⟩

/-- TBE-OP-8324. Fixed-point property, Hausdorff, not Baire. -/
public theorem op8324 : Curated100Frontier8324 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.not_baire⟩

/-- TBE-OP-8336. Pseudocompact, submetrizable, not Lindelöf. -/
public theorem op8336 : Curated100Frontier8336 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.lindelof⟩

/-- TBE-OP-8346. Pseudocompact, submetrizable, weight above $\mathfrak{c}$. -/
public theorem op8346 : Curated100Frontier8346 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.weight⟩

/-- TBE-OP-8350. Pseudocompact, submetrizable, not metacompact. -/
public theorem op8350 : Curated100Frontier8350 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8506. Fixed-point property, not Baire, not strongly connected. -/
public theorem op8506 : Curated100Frontier8506 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, h.not_strong⟩

/-- TBE-OP-8508. Pseudocompact, submetrizable, uncountably many disjoint nonempty opens. -/
public theorem op8508 : Curated100Frontier8508 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.ccc⟩

/-- TBE-OP-8509. Pseudocompact, submetrizable, not countably metacompact. -/
public theorem op8509 : Curated100Frontier8509 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.countMeta⟩

/-- TBE-OP-8603. Fixed-point property, Urysohn, meagre. -/
public theorem op8603 : Curated100Frontier8603 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8651. Fixed-point property, functionally Hausdorff, meagre. -/
public theorem op8651 : Curated100Frontier8651 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8706. Fixed-point property, submetrizable, not countably metacompact. -/
public theorem op8706 : Curated100Frontier8706 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.countMeta⟩

/-- TBE-OP-8716. Rigid, uncountably many disjoint nonempty opens, not countably metacompact. -/
public theorem op8716 : Curated100Frontier8716 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, h.countMeta⟩

/-- TBE-OP-8766. Fixed-point property, functionally Hausdorff, not semiregular. -/
public theorem op8766 : Curated100Frontier8766 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-8803. Fixed-point property, Hausdorff, meagre. -/
public theorem op8803 : Curated100Frontier8803 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-8823. Rigid, uncountably many disjoint nonempty opens, not countably paracompact. -/
public theorem op8823 : Curated100Frontier8823 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8824. Rigid, uncountably many disjoint nonempty opens, not metacompact. -/
public theorem op8824 : Curated100Frontier8824 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-8863. Fixed-point property, functionally Hausdorff, not countably metacompact. -/
public theorem op8863 : Curated100Frontier8863 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-8932. Fixed-point property, Urysohn, not countably metacompact. -/
public theorem op8932 : Curated100Frontier8932 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-8989. Rigid, not countably metacompact, meagre. -/
public theorem op8989 : Curated100Frontier8989 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.countMeta, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-9034. Fixed-point property, meagre, not strongly connected. -/
public theorem op9034 : Curated100Frontier9034 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, fun hn ↦ hn h.meagre, h.not_strong⟩

/-- TBE-OP-9064. Fixed-point property, submetrizable, meagre. -/
public theorem op9064 : Curated100Frontier9064 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-9163. Fixed-point property, Hausdorff, not countably metacompact. -/
public theorem op9163 : Curated100Frontier9163 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.countMeta⟩

/-- TBE-OP-9252. Pseudocompact, submetrizable, not Baire. -/
public theorem op9252 : Curated100Frontier9252 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, h.not_baire⟩

/-- TBE-OP-9300. Fixed-point property, Urysohn, not semiregular. -/
public theorem op9300 : Curated100Frontier9300 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-9427. Pseudocompact, submetrizable, not σ-compact. -/
public theorem op9427 : Curated100Frontier9427 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.pseudo, h.submetric, fun _ ↦ h.lindelof inferInstance⟩

/-- TBE-OP-9616. Fixed-point property, sequentially discrete, not strongly connected. -/
public theorem op9616 : Curated100Frontier9616 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.seqDiscrete, h.not_strong⟩

/-- TBE-OP-9643. Cardinality equal to $\mathfrak{c}$, submetrizable, weight above
$\mathfrak{c}$. -/
public theorem op9643 : Curated100Frontier9643 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.card, h.submetric, h.weight⟩

/-- TBE-OP-9647. Fixed-point property, submetrizable, no σ-locally finite base. -/
public theorem op9647 : Curated100Frontier9647 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun _ ↦ h.not_first inferInstance⟩

/-- TBE-OP-9688. Fixed-point property, submetrizable, not Fréchet–Urysohn. -/
public theorem op9688 : Curated100Frontier9688 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_frechet⟩

/-- TBE-OP-9704. Fixed-point property, submetrizable, not Baire. -/
public theorem op9704 : Curated100Frontier9704 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_baire⟩

/-- TBE-OP-9726. Fixed-point property, submetrizable, not first countable. -/
public theorem op9726 : Curated100Frontier9726 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_first⟩

/-- TBE-OP-9756. Functionally Hausdorff, pseudocompact, not Baire. -/
public theorem op9756 : Curated100Frontier9756 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, inferInstance, h.pseudo, h.not_baire⟩

/-- TBE-OP-9757. Pseudocompact, totally disconnected, not Baire. -/
public theorem op9757 : Curated100Frontier9757 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, inferInstance, h.not_baire⟩

/-- TBE-OP-9813. Fixed-point property, submetrizable, uncountable tightness. -/
public theorem op9813 : Curated100Frontier9813 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.tight⟩

/-- TBE-OP-9856. Fixed-point property, submetrizable, not metacompact. -/
public theorem op9856 : Curated100Frontier9856 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-9857. Fixed-point property, submetrizable, not sequential. -/
public theorem op9857 : Curated100Frontier9857 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_sequential⟩

/-- TBE-OP-9875. Rigid, not Baire, not countably metacompact. -/
public theorem op9875 : Curated100Frontier9875 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.not_baire, h.countMeta⟩

/-- TBE-OP-10088. Fixed-point property, Hausdorff, not semiregular. -/
public theorem op10088 : Curated100Frontier10088 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, fixed, inferInstance, h.semi⟩

/-- TBE-OP-10120. Pseudocompact, totally separated, not Baire. -/
public theorem op10120 : Curated100Frontier10120 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, sep, h.not_baire⟩

/-- TBE-OP-10175. Functionally Hausdorff, pseudocompact, not countably metacompact. -/
public theorem op10175 : Curated100Frontier10175 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.submetric
  exact ⟨X, t, inferInstance, h.pseudo, h.countMeta⟩

/-- TBE-OP-10176. Pseudocompact, totally separated, not countably metacompact. -/
public theorem op10176 : Curated100Frontier10176 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, sep, h.countMeta⟩

/-- TBE-OP-10207. Cardinality equal to $\mathfrak{c}$, rigid, weight above $\mathfrak{c}$. -/
public theorem op10207 : Curated100Frontier10207 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, h.card, rigid, h.weight⟩

/-- TBE-OP-10219. Fixed-point property, no nontrivial convergent sequence, not strongly
connected. -/
public theorem op10219 : Curated100Frontier10219 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  have := h.anti
  exact ⟨X, t, fixed, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.not_strong⟩

/-- TBE-OP-10224. Fixed-point property, submetrizable, not radial. -/
public theorem op10224 : Curated100Frontier10224 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.submetric, h.not_radial⟩

/-- TBE-OP-10531. Pseudocompact, totally disconnected, not countably metacompact. -/
public theorem op10531 : Curated100Frontier10531 := by
  obtain ⟨X, t, h, sep⟩ := cantor
  exact ⟨X, t, h.pseudo, inferInstance, h.countMeta⟩

/-- TBE-OP-10593. Fixed-point property, not semiregular, not strongly connected. -/
public theorem op10593 : Curated100Frontier10593 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.semi, h.not_strong⟩

/-- TBE-OP-10615. Fixed-point property, not Baire, not metacompact. -/
public theorem op10615 : Curated100Frontier10615 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, fun _ ↦ h.countMeta inferInstance⟩

/-- TBE-OP-10632. Rigid, uncountably many disjoint nonempty opens, not semiregular. -/
public theorem op10632 : Curated100Frontier10632 := by
  obtain ⟨X, t, h, -, rigid⟩ := dendrite
  exact ⟨X, t, rigid, h.ccc, h.semi⟩

/-- TBE-OP-10635. Fixed-point property, not countably metacompact, meagre. -/
public theorem op10635 : Curated100Frontier10635 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.countMeta, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10733. Cardinality equal to $\mathfrak{c}$, sequentially discrete, weight above
$\mathfrak{c}$. -/
public theorem op10733 : Curated100Frontier10733 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.card, h.seqDiscrete, h.weight⟩

/-- TBE-OP-10734. Cardinality equal to $\mathfrak{c}$, no nontrivial convergent sequence,
weight above $\mathfrak{c}$. -/
public theorem op10734 : Curated100Frontier10734 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  have := h.anti
  exact ⟨X, t, h.card, not_hasNontrivialConvergentSequence_of_anticompactSpace, h.weight⟩

/-- TBE-OP-10817. Anticompact, fixed-point property, not strongly connected. -/
public theorem op10817 : Curated100Frontier10817 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, h.anti, fixed, h.not_strong⟩

/-- TBE-OP-10849. Fixed-point property, not metacompact, meagre. -/
public theorem op10849 : Curated100Frontier10849 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, fun _ ↦ h.countMeta inferInstance, fun hn ↦ hn h.meagre⟩

/-- TBE-OP-10880. Fixed-point property, not Baire, not countably metacompact. -/
public theorem op10880 : Curated100Frontier10880 := by
  obtain ⟨X, t, h, fixed, -⟩ := dendrite
  exact ⟨X, t, fixed, h.not_baire, h.countMeta⟩

/-- TBE-OP-10924. Anticompact, cardinality equal to $\mathfrak{c}$, weight above
$\mathfrak{c}$. -/
public theorem op10924 : Curated100Frontier10924 := by
  obtain ⟨X, t, h, -, -⟩ := dendrite
  exact ⟨X, t, h.anti, h.card, h.weight⟩

end TopologyByExample.OpenProblems.Solutions.ColumnExamples

end _Consolidated_018

-- Source: CompactSequenceClosure.lean
section _Consolidated_019


/-!
# Sequential compactness by bounding the closure of a sequence

The Nyikos–Soukup–Veličković coloring only uses ℵ₁ codes. Thus the restricted
coloring axiom available in Model 12 suffices to give countable tightness on
each separable completely normal compactum. Apply Dow–Juhász on the closure
of a sequence, then the tower bound there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined CompactHausdorff Forcing

/-- The same two hypotheses give opposite answers to each of 1342, 1343 and 4870.
The model certificate concerns the hypotheses, with the negative side relative to a
ground model carrying a supercompact cardinal. -/
theorem sequenceClosureSplit :
    (OrdinalCombinatorics.Diamond →
      ChZfcBoundary04CountTightAndNotSeqCompact ∧ ChZfcBoundary05NotSeqCompactAndT5 ∧
      OtherPropsFrontier17T5AndCompactAndNotSeqCompact) ∧
    ((SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) →
      ¬ ChZfcBoundary04CountTightAndNotSeqCompact ∧ ¬ ChZfcBoundary05NotSeqCompactAndT5 ∧
      ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact) := by
  constructor
  · intro h
    exact ⟨⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
      Fedorchuk.countablyTightSpace h, Fedorchuk.not_seqCompactSpace h⟩,
      op1343_of_diamond h, op4870_iff_1343.mpr (op1343_of_diamond h)⟩
  · rintro ⟨hp, ht, ho⟩
    have hn : ¬ ChZfcBoundary05NotSeqCompactAndT5 := by
      rintro ⟨X, _, _, _, hs, _⟩
      exact hs (seqCompact_of_pfa_tower_coloring hp ht ho)
    refine ⟨?_, hn, mt op4870_iff_1343.mp hn⟩
    rintro ⟨X, _, _, _, _, hs⟩
    exact hs (seqCompact_of_pfa_tower_tight hp ht)

end TopologyByExample.OpenProblems.Conditional.OtherProperties

end
end _Consolidated_019

-- Source: TbeOp10374.lean
section _Consolidated_020

/-!
# A homogeneous locally relatively compact space that is not core-compact (TBE-OP-10374)

A compact space is locally relatively compact (the whole space is an open set with compact
closure). The compact homogeneous space that is not core-compact of
`TopologyByExample.OpenProblems.Solutions.FinsetArmTails` therefore settles TBE-OP-10374.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10374

/-- TBE-OP-10374 holds. -/
theorem curated100Frontier10374 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10374 := by
  obtain ⟨X, t, hc, hh, hn⟩ := FinsetArmTails.curated100Frontier9518
  exact ⟨X, t, hh, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10374

end
end _Consolidated_020

-- Source: SakaiSplitInterval.lean
section _Consolidated_021

/-!
# Sakai's counterexample to five function-space embedding statements

The split interval is first countable and Tychonoff. Sakai's theorem excludes both
arbitrary and closed embeddings in a pointwise function space over a Lindelöf domain.
If the function space has countable tightness then its Tychonoff domain is Lindelöf.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval

open Topology CompactHausdorff

/-- The split interval has countable tightness but cannot embed in a pointwise
function space on a Lindelöf space. -/
theorem disproved : ¬ TkachukCpOpenProblems.CountablyTightEmbedsInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf

/-- The same counterexample for the second catalogue formulation. -/
theorem disproved_coLindelof : ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCpOfLindelof :=
  disproved

/-- In particular a closed embedding in a pointwise function space on a Lindelöf
space cannot exist. -/
theorem disproved_closed : ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf.isEmbedding

/-- Countable tightness of the function space forces its domain to be Lindelöf. -/
theorem disproved_tight :
    ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf

/-- Requiring the embedding to be closed also fails for countably tight function spaces. -/
theorem disproved_closed_tight :
    ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf.isEmbedding

end TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval

end
end _Consolidated_021
