/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff
public import TopologyByExample.StudyCertificates.CompactLaws
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Operators.Sum
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov

/-!
# Large sequentially compact spaces of countable tightness under diamond

The terminal-fibre construction settles the positive side of TBE-OP-4844.
We vary complete normality, density and connectedness, using the compact
study's finite cover to certify the full profiles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles

open Slices.CompactHausdorff Slices.CompactHausdorff.Witnesses

-- These premises belong to the calling study. A global instance would assert them unconditionally.
set_option linter.concreteInstances false
variable [StudyInputs]
open CompactHausdorff FrontierMined OrdinalCombinatorics

/-- The bit order is the order in the 28-property study. -/
def word (n h s c z k : Bool) : Nat :=
  13320 + (if n then 131072 else 0) + (if h then 262144 else 0) +
    (if s then 32 else 0) + (if c then 64 else 0) +
    (if z then 1048576 else 0) + (if k then 134217728 else 0)

/-- The profile with complete normality, hereditary separability, separability,
ccc, zero-dimensionality and connectedness given by the six arguments. -/
def Realised (n h s c z k : Bool) : Prop :=
  (fun i : Fin 28 ↦ (word n h s c z k).testBit i.val) ∈ realisedRows

private def Base (n h s c z : Bool) (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧ Nonempty X ∧ WeightAtMostContinuum X ∧
  CountablyTightSpace X ∧ SeqCompactSpace X ∧ (CompletelyNormalSpace X ↔ n = true) ∧
  (HereditarilySeparableSpace X ↔ h = true) ∧ (SeparableSpace X ↔ s = true) ∧
  (studyProperty X 6 ↔ c = true) ∧ (ZeroDimensionalSpace X ↔ z = true)

omit [StudyInputs] in
private theorem coord {X : Type} [TopologicalSpace X] {r : Fin 28 → Bool}
    (h : studyRow X = r) (i : Fin 28) : studyProperty X i ↔ r i = true := by
  rw [← h]
  classical
  exact decide_eq_true_iff.symm

set_option maxRecDepth 8192 in
set_option maxHeartbeats 3000000 in
-- Propagate the distinguishing properties and check the encoding of the free flags.
omit [StudyInputs] in
private theorem unique_word (r : Fin 28 → Bool) (hr : Compatible r)
    (h2 : r 2 = false) (h3 : r 3 = true) (h10 : r 10 = true) (h12 : r 12 = true) :
    r = fun i ↦ (word (r 17) (r 18) (r 5) (r 6) (r 20) (r 27)).testBit i.val := by
  obtain ⟨a, laws⟩ := hr
  have facts : r 0 = false ∧ r 1 = false ∧ r 2 = false ∧ r 3 = true ∧ r 4 = false ∧ r 7 = false ∧
      r 8 = false ∧ r 9 = false ∧ r 10 = true ∧ r 11 = false ∧ r 12 = true ∧
      r 13 = true ∧ r 14 = false ∧ r 15 = false ∧ r 16 = false ∧ r 19 = false ∧
      r 21 = false ∧ r 22 = false ∧ r 23 = false ∧ r 24 = false ∧ r 25 = false ∧
      r 26 = false := by
    grind only
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21⟩ := facts
  apply Slices.CompactHausdorff.ext
  simp only [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17,
      h18, h19, h20, h21]
  generalize r 17 = b17, r 18 = b18, r 5 = b5, r 6 = b6, r 20 = b20, r 27 = b27
  revert b17 b18 b5 b6 b20 b27
  decide +kernel

variable {n h s c z k : Bool} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem realise (b : Base n h s c z X) (hb : ¬CardinalityAtMostContinuum X)
    (hk : PreconnectedSpace X ↔ k = true) : Realised n h s c z k := by
  obtain ⟨hc, ht, _, hw, hct, hq, h17, h18, h5, h6, h20⟩ := b
  let r := Witnesses.studyRow X
  have hi : Witnesses.studyRow X = r := rfl
  have laws := compatible X
  have he := unique_word r laws (Bool.eq_false_iff.mpr (mt (coord hi 2).mpr hb))
    ((coord hi 3).mp hw) ((coord hi 10).mp hct) ((coord hi 12).mp hq)
  rw [Bool.eq_iff_iff.mpr ((coord hi 17).symm.trans h17),
    Bool.eq_iff_iff.mpr ((coord hi 18).symm.trans h18),
    Bool.eq_iff_iff.mpr ((coord hi 5).symm.trans h5),
    Bool.eq_iff_iff.mpr ((coord hi 6).symm.trans h6),
    Bool.eq_iff_iff.mpr ((coord hi 20).symm.trans h20),
    Bool.eq_iff_iff.mpr ((coord hi 27).symm.trans hk)] at he
  refine ⟨X, _, ⟨hc, ht⟩, hi.trans ?_⟩
  exact he

omit [StudyInputs] in
private theorem both {a b : Bool} : (a = true ∧ b = true) ↔ (a && b) = true := by
  simp only [Bool.and_eq_true]

omit [StudyInputs] in
private theorem add {n' h' s' c' z' : Bool} (x : Base n h s c z X)
    (y : Base n' h' s' c' z' Y) :
    Base (n && n') (h && h') (s && s') (c && c') (z && z') (X ⊕ Y) := by
  obtain ⟨_, _, _, wx, tx, qx, nx, hx, sx, cx, zx⟩ := x
  obtain ⟨_, _, _, wy, ty, qy, ny, hy, sy, cy, zy⟩ := y
  exact ⟨inferInstance, inferInstance, inferInstance, weightAtMostContinuum_sum_iff.mpr ⟨wx, wy⟩,
    countablyTightSpace_sum_iff.mpr ⟨tx, ty⟩, seqCompactSpace_sum_iff.mpr ⟨qx, qy⟩,
    completelyNormalSpace_sum_iff.trans ((and_congr nx ny).trans both),
    hereditarilySeparableSpace_sum_iff.trans ((and_congr hx hy).trans both),
    separableSpace_sum_iff.trans ((and_congr sx sy).trans both),
    ccc_sum_iff.trans ((and_congr cx cy).trans both),
    zeroDimensionalSpace_sum_iff.trans ((and_congr zx zy).trans both)⟩

private theorem partner (i : PartnerSpace)
    (h3 : witnessRows i 3 = true) (h10 : witnessRows i 10 = true)
    (h12 : witnessRows i 12 = true) (h13 : witnessRows i 13 = true) :
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      Base (witnessRows i 17) (witnessRows i 18) (witnessRows i 5)
        (witnessRows i 6) (witnessRows i 20) Z := by
  obtain ⟨Z, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  have hq : HasNontrivialConvergentSequence Z := (coord hr 13).mpr h13
  obtain ⟨_, y, _⟩ := hq.out
  exact ⟨Z, t, hc, ht, ⟨y⟩, (coord hr 3).mpr h3, (coord hr 10).mpr h10,
    (coord hr 12).mpr h12, coord hr 17, coord hr 18, coord hr 5, coord hr 6, coord hr 20⟩

private theorem cone (b : Base n h s c true X) (hb : ¬CardinalityAtMostContinuum X) :
    Realised false h s c false true := by
  obtain ⟨_, _, _, hw, ht, hq, _, hh, hs, hc, _⟩ := b
  have : CompactSpace (UniformCone X) := UniformCone.compactSpace
  exact realise (X := UniformCone X)
    ⟨inferInstance, inferInstance, inferInstance, uniformCone_weightAtMostContinuum_iff.mpr hw,
      uniformCone_countablyTight_iff.mpr ht, uniformCone_seqCompact_iff.mpr hq,
      iff_of_false (uniformCone_not_completelyNormal_of_not_perfectlyNormal
        (fun _ ↦ hb small)) (by decide), uniformCone_hereditarilySeparable_iff.trans hh,
      uniformCone_separable_iff.trans hs, uniformCone_ccc_iff.trans hc,
      iff_of_false uniformCone_not_zeroDimensional (by decide)⟩
    (mt uniformCone_cardinalityAtMostContinuum_iff.mp hb) (iff_of_true inferInstance rfl)

private def Seed (n : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Base n true true true true X ∧
    ¬ CardinalityAtMostContinuum X

omit [StudyInputs] in
private theorem seed (d : Diamond) : Seed true := by
  obtain ⟨X, t, hc, ht, hz, hh, hn, hq, hb⟩ := Fedorchuk.exists_large_seqCompact d
  have : SeparableSpace X := hereditarilySeparable_separable
  have hne : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp
  exact ⟨X, t, ⟨hc, ht, hne, separable_regular_weightAtMostContinuum,
    hereditarilySeparable_countablyTight, hq, iff_of_true hn rfl, iff_of_true hh rfl,
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true hz rfl⟩, hb⟩

private theorem seed_product (d : Diamond) : Seed false := by
  obtain ⟨X, t, ⟨_, _, _, _, _, _, _, hh, _, _, hz⟩, hb⟩ := seed d
  have : HereditarilySeparableSpace X := hh.mpr rfl
  have : ZeroDimensionalSpace X := hz.mpr rfl
  obtain ⟨Y, u, ⟨hc, ht⟩, hr⟩ := witnessRows_realised .cantor
  have : MetrizableSpace Y := (coord hr 4).mpr rfl
  have : ZeroDimensionalSpace Y := (coord hr 20).mpr rfl
  have hq : HasNontrivialConvergentSequence Y := (coord hr 13).mpr rfl
  obtain ⟨f, y, hf, hy⟩ := hq.out
  have : Nonempty Y := ⟨y⟩
  have hex : ∃ N, ∀ n : ℕ, f (n + N) ≠ y := by
    by_cases h : y ∈ range f
    · obtain ⟨j, rfl⟩ := h
      exact ⟨j+1, fun n h ↦ by have := hf h; omega⟩
    exact ⟨0, fun n hh ↦ h ⟨_, hh⟩⟩
  obtain ⟨N, hN⟩ := hex
  have : HereditarilySeparableSpace (X × Y) :=
    product_hereditarilySeparable_of_secondCountable_right
  have : SeparableSpace (X × Y) := hereditarilySeparable_separable
  have hp : ¬PerfectlyNormalSpace X := fun _ ↦ hb small
  exact ⟨X × Y, inferInstance, ⟨inferInstance, inferInstance, inferInstance,
    separable_regular_weightAtMostContinuum, hereditarilySeparable_countablyTight,
    inferInstance, iff_of_false
      (not_completelyNormalSpace_prod hp (hy.comp (Filter.tendsto_add_atTop_nat N)) hN)
      (by decide), iff_of_true inferInstance rfl, iff_of_true inferInstance rfl,
    iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true (zeroDimensionalSpace_prod_iff.mpr ⟨inferInstance, inferInstance⟩) rfl⟩,
    fun h ↦ hb (cardinalityAtMostContinuum_prod_iff.mp h).1⟩

private def Partner (h s c : Bool) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), Base true h s c true Y

omit [StudyInputs] in
private theorem suslin (d : Diamond) : Partner false false true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinDoubleArrow.Conditional.compactSpace (h := st)
  have := SuslinDoubleArrow.Conditional.t2Space (h := st)
  have := SuslinDoubleArrow.Conditional.firstCountableTopology (h := st)
  have hn := SuslinDoubleArrow.Conditional.not_separableSpace (h := st)
  exact ⟨SuslinDoubleArrow.ConditionalSpace st, inferInstance, inferInstance, inferInstance,
    SuslinDoubleArrow.Conditional.nonempty,
    SuslinDoubleArrow.weightAtMostContinuum (SuslinLine.chosenLine st),
    sequential_countablyTight, inferInstance,
    iff_of_true (SuslinDoubleArrow.completelyNormalSpace (SuslinLine.chosenLine st)) rfl,
    iff_of_false (fun _ ↦ hn hereditarilySeparable_separable) (by decide),
    iff_of_false hn (by decide),
    iff_of_true SuslinDoubleArrow.Conditional.countableChainCondition rfl,
    iff_of_true SuslinDoubleArrow.Conditional.zeroDimensionalSpace rfl⟩

omit [StudyInputs] in
private theorem extension (d : Diamond) : Partner false true true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinParovicenkoZeroDim.compactSpace (h := st)
  have := SuslinParovicenkoZeroDim.t2Space (h := st)
  have := SuslinParovicenkoZeroDim.firstCountableTopology (h := st)
  have := SuslinParovicenkoZeroDim.separableSpace (h := st)
  exact ⟨SuslinParovicenkoZeroDim.Space st, inferInstance, inferInstance, inferInstance,
    SuslinParovicenkoZeroDim.nonempty, SuslinParovicenkoZeroDim.weightAtMostContinuum,
    sequential_countablyTight, inferInstance,
    iff_of_true SuslinParovicenkoZeroDim.completelyNormalSpace rfl,
    iff_of_false SuslinParovicenkoZeroDim.not_hereditarilySeparableSpace (by decide),
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_true SuslinParovicenkoZeroDim.zeroDimensionalSpace rfl⟩

/-- Two disconnected shapes for each normality flag and one connected cone. -/
def Five (h s c : Bool) : Prop :=
  Realised true h s c true false ∧ Realised true h s c false false ∧
    Realised false h s c true false ∧ Realised false h s c false false ∧
    Realised false h s c false true

private theorem shapes (a : Seed n) (p : Partner h s c) :
    Realised n h s c true false ∧ Realised n h s c false false ∧
      Realised false h s c false true := by
  obtain ⟨X, t, x, hx⟩ := a
  obtain ⟨Y, u, y⟩ := p
  obtain ⟨Z, v, z⟩ := partner .interval rfl rfl rfl rfl
  have xy : Base n h s c true (X ⊕ Y) := by simpa using add x y
  have zi : Base true true true true false Z := z
  have xyz : Base n h s c false ((X ⊕ Y) ⊕ Z) := by simpa using add xy zi
  have hxy : ¬ CardinalityAtMostContinuum (X ⊕ Y) :=
    fun h ↦ hx (cardinalityAtMostContinuum_sum_iff.mp h).1
  have := x.2.2.1
  have := y.2.2.1
  have := zi.2.2.1
  exact ⟨realise xy hxy (iff_of_false not_preconnectedSpace_sum (by decide)),
    realise xyz (fun h ↦ hxy (cardinalityAtMostContinuum_sum_iff.mp h).1)
      (iff_of_false not_preconnectedSpace_sum (by decide)), cone xy hxy⟩

private theorem five (d : Diamond) (p : Partner h s c) : Five h s c := by
  obtain ⟨a, b, e⟩ := shapes (seed d) p
  obtain ⟨f, g, _⟩ := shapes (seed_product d) p
  exact ⟨a, b, f, g, e⟩

/-- Twenty profiles, in order of increasing density restrictions. -/
theorem twenty (d : Diamond) :
    Five false false false ∧ Five false false true ∧ Five false true true ∧ Five true true true :=
  ⟨five d (partner .fort rfl rfl rfl rfl), five d (suslin d), five d (extension d),
    five d (partner .cantor rfl rfl rfl rfl)⟩

private def ConnectedPartner (h s c : Bool) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), Base true h s c false Y ∧ PreconnectedSpace Y

private theorem connectedPartner (i : PartnerSpace)
    (h3 : witnessRows i 3 = true) (h10 : witnessRows i 10 = true)
    (h12 : witnessRows i 12 = true) (h13 : witnessRows i 13 = true)
    (h17 : witnessRows i 17 = true) (h20 : witnessRows i 20 = false)
    (h27 : witnessRows i 27 = true) :
    ConnectedPartner (witnessRows i 18) (witnessRows i 5) (witnessRows i 6) := by
  obtain ⟨Z, t, ⟨hc, ht⟩, hr⟩ := witnessRows_realised i
  have hq : HasNontrivialConvergentSequence Z := (coord hr 13).mpr h13
  obtain ⟨_, y, _⟩ := hq.out
  exact ⟨Z, t, ⟨hc, ht, ⟨y⟩, (coord hr 3).mpr h3, (coord hr 10).mpr h10,
    (coord hr 12).mpr h12, iff_of_true ((coord hr 17).mpr h17) rfl, coord hr 18,
    coord hr 5, coord hr 6, iff_of_false (mt (coord hr 20).mp (Bool.eq_false_iff.mp h20))
      (by decide)⟩, (coord hr 27).mpr h27⟩

omit [StudyInputs] in
private theorem interval (d : Diamond) : ConnectedPartner false false true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  let Y := SuslinProductCone.Interval st
  have hn : ¬ SeparableSpace Y := SuslinProductCone.interval_not_separable st
  have : FirstCountableTopology Y :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : HereditarilyLindelofSpace Y :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have hz : ¬ ZeroDimensionalSpace Y := by
    intro _
    obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
    obtain ⟨U, hu, hx, hs⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton hxy
    exact hs (hu.eq_univ ⟨x, hx⟩ ▸ mem_univ y) rfl
  exact ⟨Y, inferInstance, ⟨inferInstance, inferInstance, inferInstance,
    compact_t2_cardinalityAtMostContinuum_weight small, sequential_countablyTight,
    inferInstance, iff_of_true inferInstance rfl,
    iff_of_false (fun _ ↦ hn hereditarilySeparable_separable) (by decide),
    iff_of_false hn (by decide),
    iff_of_true countableChainCondition_of_hereditarilyLindelofSpace rfl,
    iff_of_false hz (by decide)⟩, inferInstance⟩

omit [StudyInputs] in
private theorem suslinCone (d : Diamond) : ConnectedPartner false true true := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond d
  have := SuslinParovicenkoCone.compactSpace (h := st)
  have := SuslinParovicenkoCone.t2Space (h := st)
  have := SuslinParovicenkoCone.connectedSpace (h := st)
  have := SuslinParovicenkoCone.firstCountableTopology (h := st)
  have := SuslinParovicenkoCone.separableSpace (h := st)
  exact ⟨SuslinParovicenkoCone.Space st, inferInstance, ⟨inferInstance, inferInstance,
    inferInstance, SuslinParovicenkoCone.weightAtMostContinuum,
    sequential_countablyTight, inferInstance,
    iff_of_true SuslinParovicenkoCone.completelyNormalSpace rfl,
    iff_of_false SuslinParovicenkoCone.not_hereditarilySeparableSpace (by decide),
    iff_of_true inferInstance rfl, iff_of_true countableChainCondition_of_separableSpace rfl,
    iff_of_false SuslinParovicenkoCone.not_zeroDimensionalSpace (by decide)⟩, inferInstance⟩

private theorem connected (d : Diamond) (p : ConnectedPartner h s c) :
    Realised true h s c false true := by
  obtain ⟨X, t, hc, ht, hk, hh, hn, hq, hb⟩ := ConnectedFedorchuk.exists_large_seqCompact d
  obtain ⟨Y, u, ⟨cy, ty, ey, wy, tty, qy, ny, hy, sy, cc, zy⟩, ky⟩ := p
  have : SeparableSpace X := hereditarilySeparable_separable
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp
  have := hasClosedPoint_of_t1Space (X := X)
  have := hasClosedPoint_of_t1Space (X := Y)
  have := ClosedPointWedge.compactSpace_iff.mpr ⟨hc, cy⟩
  have := ClosedPointWedge.t2Space_iff.mpr ⟨ht, ty⟩
  have := ClosedPointWedge.hasClosedPoint (X := X) (Y := Y)
  exact realise (X := ClosedPointWedge X Y)
    ⟨inferInstance, inferInstance, nonempty_of_hasClosedPoint,
      wedge_weightAtMostContinuum_iff.mpr ⟨separable_regular_weightAtMostContinuum, wy⟩,
      wedge_countablyTight_iff.mpr ⟨hereditarilySeparable_countablyTight, tty⟩,
      ClosedPointWedge.seqCompactSpace_iff.mpr ⟨hq, qy⟩,
      iff_of_true (ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨hn, ny.mpr rfl⟩) rfl,
      wedge_hereditarilySeparable_iff.trans ((and_iff_right hh).trans hy),
      ClosedPointWedge.separableSpace_iff.trans
        ((and_iff_right (inferInstance : SeparableSpace X)).trans sy),
      wedge_ccc_iff.trans ((and_iff_right countableChainCondition_of_separableSpace).trans cc),
      iff_of_false (fun hz ↦ Bool.false_ne_true
        (zy.mp (ClosedPointWedge.zeroDimensionalSpace_iff.mp hz).2)) (by decide)⟩
    (fun he ↦ hb (wedge_cardinalityAtMostContinuum_iff.mp he).1)
    (iff_of_true (ClosedPointWedge.preconnectedSpace_iff.mpr ⟨hk, ky⟩) rfl)

/-- Four completely normal continua complete the large, countably tight,
sequentially compact sector of weight at most the continuum. -/
theorem four (d : Diamond) :
    Realised true false false false false true ∧ Realised true false false true false true ∧
    Realised true false true true false true ∧ Realised true true true true false true :=
  ⟨connected d (connectedPartner .star rfl rfl rfl rfl rfl rfl rfl),
    connected d (interval d), connected d (suslinCone d),
    connected d (connectedPartner .interval rfl rfl rfl rfl rfl rfl rfl)⟩

omit [StudyInputs] in
private theorem allShapes (a : Five h s c) (b : Realised true h s c false true)
    (hk : k = true → z = false) : Realised n h s c z k := by
  obtain ⟨p, q, r, t, u⟩ := a
  cases k
  · cases n <;> cases z <;> assumption
  · rw [hk rfl]
    cases n <;> assumption

private theorem allFlags (d : Diamond) (hh : h = true → s = true)
    (hs : s = true → c = true) (hk : k = true → z = false) : Realised n h s c z k := by
  obtain ⟨p, q, r, t⟩ := twenty d
  obtain ⟨a, b, e, f⟩ := four d
  cases h
  · cases s
    · cases c
      · exact allShapes p a hk
      · exact allShapes q b hk
    · rw [hs rfl]
      exact allShapes r e hk
  · rw [hs (hh rfl), hh rfl]
    exact allShapes t f hk

/-- Any compatible profile in this sector occurs under diamond and is excluded by PFA. -/
theorem sector (r : Fin 28 → Bool) (hrule : Compatible r) (hb : r 2 = false)
    (hw : r 3 = true) (ht : r 10 = true) (hq : r 12 = true) :
    (Diamond → r ∈ realisedRows) ∧ (SetTheory.PFA → r ∉ realisedRows) := by
  constructor
  · intro d
    have ha := hrule
    obtain ⟨a, laws⟩ := ha
    have he := allFlags (n := r 17) (h := r 18)
      (s := r 5) (c := r 6)
      (k := r 27) (z := r 20) d
      (by grind only) (by grind only) (by grind only)
    unfold Realised at he
    exact (unique_word r hrule hb hw ht hq).symm ▸ he
  · rintro hp ⟨X, _, ⟨_, _⟩, hr⟩
    have : CountablyTightSpace X := (coord hr 10).mpr ht
    have : WeightAtMostContinuum X := (coord hr 3).mpr hw
    exact Bool.eq_false_iff.mp hb ((coord hr 2).mp
      (pfa_compact_t2_countablyTight_weightAtMostContinuum_cardAtMostContinuum hp))

end TopologyByExample.OpenProblems.Solutions.LargeSequentialProfiles
