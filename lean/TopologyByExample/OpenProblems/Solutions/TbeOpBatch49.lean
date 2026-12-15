/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SeparationVariants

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
