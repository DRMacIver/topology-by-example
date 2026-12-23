/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Forcing.Precaliber.Universe
import TopologyByExample.OpenProblems.Resolved.AlphaImplicationsLaver
import TopologyByExample.OpenProblems.Resolved.CompletelyNormalCompactTriples
import TopologyByExample.OpenProblems.Resolved.CorsonSouslinQ.Answers
import TopologyByExample.OpenProblems.Resolved.FrontierConsequences
import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
import TopologyByExample.OpenProblems.Resolved.MillerSolutions
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer045
import TopologyByExample.OpenProblems.Resolved.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH
import TopologyByExample.OpenProblems.Resolved.RemainderTrivialUnderOCA
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import TopologyByExample.OpenProblems.Resolved.UniverseRules
import TopologyByExample.OpenProblems.Solutions.QueryEngineIndependence
import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
import TopologyByExample.Theorems.CompactSequenceClosure
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.UniverseProperties.ClosedPartition
import TopologyByExample.Theorems.UniverseProperties.MengerProducts
import TopologyByExample.Theorems.UniverseProperties.SigmaCentredTower
import Mathlib.Topology.Instances.CantorSet

/-!
# Topological properties of universes: rules

The rules of `notes/forcing/universe-properties.yaml` as theorems about the propositions of
`UniverseProperty`. A theorem is named after its rule: `BN_imp_not_L` is the rule `BN => ~L`. The
continuum hypothesis is written `𝔠 = ℵ₁` and called `ch` in names. The rules marked `published`
there which need more than the library has are not stated.

The rules with conclusion `C`, `L`, `N` or `K` and hypothesis `Co` use the theorem of Todorčević and
Veličković that Martin's axiom holds at `ℵ₁` if every ccc poset of size at most `ℵ₁` has precaliber
`ℵ₁`.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics UniversePrinciple OpenProblems.Solutions

/-! ### Inequalities between cardinals -/

private theorem aleph_two_le {κ : Cardinal.{0}} (h : ℵ₁ < κ) : (ℵ_ 2 : Cardinal.{0}) ≤ κ := by
  have : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by
    rw [succ_aleph, one_add_one_eq_two]
  exact this ▸ Order.succ_le_of_lt h

/-! ### Rules with conclusion `BN` to `Pa` and set-theoretic hypotheses -/

/-- Rule `ch => BN`. -/
theorem ch_imp_BN (h : (𝔠 : Cardinal.{0}) = ℵ₁) : BN := BN_iff.mpr h

/-- Rule `~ch => ~BN`. -/
theorem not_ch_imp_not_BN (h : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬BN := fun hb ↦ h (BN_iff.mp hb)

/-- Rule `continuum-power-aleph-one => ~X`. -/
theorem two_pow_aleph_one_eq_imp_not_X (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬X :=
  fun hx ↦ (X_iff.mp hx).ne' h

/-- Rule `~continuum-power-aleph-one => X`. -/
theorem not_two_pow_aleph_one_eq_imp_X (h : ¬(2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : X := by
  refine X_iff.mpr (lt_of_le_of_ne ?_ (Ne.symm h))
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)

/-- Rule `splitting-number-aleph-one => D`. -/
theorem splittingNumber_eq_imp_D (h : splittingNumber = ℵ₁) : D := D_iff.mpr h

/-- Rule `~splitting-number-aleph-one => ~D`. -/
theorem not_splittingNumber_eq_imp_not_D (h : ¬splittingNumber = ℵ₁) : ¬D :=
  fun hd ↦ h (D_iff.mp hd)

/-- Rule `tower-number-aleph-one => ~C`. -/
theorem towerNumber_eq_imp_not_C (h : towerNumber = ℵ₁) : ¬C := fun hc ↦ (C_iff.mp hc).ne' h

/-- Rule `~tower-number-aleph-one => C`. -/
theorem not_towerNumber_eq_imp_C (h : ¬towerNumber = ℵ₁) : C :=
  C_iff.mpr (aleph_one_le_towerNumber.lt_of_ne' h)

/-- Rule `bounding-number-aleph-one => ~Hu`. -/
theorem boundingNumber_eq_imp_not_Hu (h : boundingNumber = ℵ₁) : ¬Hu :=
  fun hc ↦ (Hu_iff.mp hc).ne' h

/-- Rule `~bounding-number-aleph-one => Hu`. -/
theorem not_boundingNumber_eq_imp_Hu (h : ¬boundingNumber = ℵ₁) : Hu :=
  Hu_iff.mpr (aleph_one_le_boundingNumber.lt_of_ne' h)

/-- Rule `dominating-number-aleph-one => ~Me`. -/
theorem dominatingNumber_eq_imp_not_Me (h : dominatingNumber = ℵ₁) : ¬Me :=
  fun hc ↦ (Me_iff.mp hc).ne' h

/-- Rule `~dominating-number-aleph-one => Me`. -/
theorem not_dominatingNumber_eq_imp_Me (h : ¬dominatingNumber = ℵ₁) : Me :=
  Me_iff.mpr (aleph_one_le_dominatingNumber.lt_of_ne' h)

/-- Rule `meagre-covering-aleph-one => ~R`. -/
theorem meagreCoveringNumber_eq_imp_not_R (h : meagreCoveringNumber = ℵ₁) : ¬R :=
  fun hc ↦ (R_iff.mp hc).ne' h

/-- Rule `~meagre-covering-aleph-one => R`. -/
theorem not_meagreCoveringNumber_eq_imp_R (h : ¬meagreCoveringNumber = ℵ₁) : R :=
  R_iff.mpr (aleph_one_le_meagreCoveringNumber.lt_of_ne' h)

/-- Rule `meagre-uniformity-aleph-one => ~M`. -/
theorem meagreUniformityNumber_eq_imp_not_M (h : meagreUniformityNumber = ℵ₁) : ¬M :=
  fun hc ↦ (M_iff.mp hc).ne' h

/-- Rule `~meagre-uniformity-aleph-one => M`. -/
theorem not_meagreUniformityNumber_eq_imp_M (h : ¬meagreUniformityNumber = ℵ₁) : M :=
  M_iff.mpr (aleph_one_le_meagreUniformityNumber.lt_of_ne' h)

/-- Rule `borel-conjecture => Z`. -/
theorem BC_imp_Z (h : BC) : Z := Z_iff.mpr h

/-- Rule `martins-axiom-aleph-one => Co`. -/
theorem MA1_imp_Co (h : MA1) : Co :=
  fun _ _ _ hs ↦ CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable h hs

/-- Rule `ch => ~Co`. -/
theorem ch_imp_not_Co (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬Co := fun hc ↦
  KunenChCorson.not_metrizableSpace (h := h)
    (hc _ inferInstance KunenChCorson.countableChainCondition)

/-- Rule `binary-souslin-tree => ~O`. -/
theorem SouslinTree_imp_not_O (h : SouslinTree) : ¬O := fun ho ↦ O_iff.mp ho h

/-- Rule `martins-axiom-aleph-one => O`. -/
theorem MA1_imp_O (h : MA1) : O :=
  O_iff.mpr (SetTheory.not_existsBinarySouslinTree_of_maAlephOne h)

/-- Rule `ch => Pa`. -/
theorem ch_imp_Pa (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Pa :=
  Pa_iff.mpr (intervalAlephOnePartition_of_ch h)

/-! ### Rules between the properties with a translation -/

/-- Rule `BN => X`. -/
theorem BN_imp_X (h : BN) : X := X_iff.mpr (BN_iff.mp h ▸ cantor _)

/-- Rule `BN => D`. -/
theorem BN_imp_D (h : BN) : D := D_iff.mpr
  ((splittingNumber_le_continuum.trans (BN_iff.mp h).le).antisymm aleph_one_le_splittingNumber)

/-- Rule `BN => ~C`. -/
theorem BN_imp_not_C (h : BN) : ¬C := fun hc ↦
  ((C_iff.mp hc).trans_le TopologyByExample.towerNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => ~Me`. -/
theorem BN_imp_not_Me (h : BN) : ¬Me := fun hc ↦
  ((Me_iff.mp hc).trans_le dominatingNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => ~M`. -/
theorem BN_imp_not_M (h : BN) : ¬M := fun hc ↦
  ((M_iff.mp hc).trans_le meagreUniformityNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => Pa`. -/
theorem BN_imp_Pa (h : BN) : Pa := ch_imp_Pa (BN_iff.mp h)

/-- Rule `X => E`. -/
theorem X_imp_E (h : X) : E :=
  (TopologicalAlternatives.of_continuum_lt_two_pow_aleph_one (X_iff.mp h)).1

/-- Rule `C => ~E`. -/
theorem C_imp_not_E (h : C) : ¬E := TopologicalAlternatives.restrictions.2.1 h

/-- Rule `C => ~D`. -/
theorem C_imp_not_D (h : C) : ¬D := fun hd ↦
  ((C_iff.mp h).trans_le towerNumber_le_splittingNumber).ne' (D_iff.mp hd)

/-- Rule `C => Hu`. -/
theorem C_imp_Hu (h : C) : Hu :=
  Hu_iff.mpr ((C_iff.mp h).trans_le CardinalCharacteristics.towerNumber_le_boundingNumber)

/-- Rule `C => R`. -/
theorem C_imp_R (h : C) : R :=
  TopologicalAlternatives.smallLindelofRothberger_of_smallNormalCompactness h

private theorem lt_splittingNumber (h : ¬D) : ℵ₁ < splittingNumber :=
  aleph_one_le_splittingNumber.lt_of_ne' fun hs ↦ h (D_iff.mpr hs)

/-- Rule `~D => M`. -/
theorem not_D_imp_M (h : ¬D) : M :=
  M_iff.mpr ((lt_splittingNumber h).trans_le splittingNumber_le_meagreUniformityNumber)

/-- Rule `~D => Me`. -/
theorem not_D_imp_Me (h : ¬D) : Me :=
  Me_iff.mpr ((lt_splittingNumber h).trans_le splittingNumber_le_dominatingNumber)

/-- Rule `Hu => M`. -/
theorem Hu_imp_M (h : Hu) : M :=
  M_iff.mpr ((Hu_iff.mp h).trans_le boundingNumber_le_meagreUniformityNumber)

/-- Rule `Hu => Me`. -/
theorem Hu_imp_Me (h : Hu) : Me :=
  Me_iff.mpr ((Hu_iff.mp h).trans_le boundingNumber_le_dominatingNumber)

/-- Rule `R => Me`. -/
theorem R_imp_Me (h : R) : Me :=
  Me_iff.mpr ((R_iff.mp h).trans_le meagreCoveringNumber_le_dominatingNumber)

/-- Rule `R => ~Z`. -/
theorem R_imp_not_Z (h : R) : ¬Z := TopologicalAlternatives.restrictions.2.2 h

/-- Rule `Z => Hu`. -/
theorem Z_imp_Hu (h : Z) : Hu := not_boundingNumber_eq_imp_Hu fun hb ↦
  TopologicalAlternatives.not_metrizableRothbergerCountable_of_bounding hb h

/-- Rule `Pa => ~Me`. A partition of the unit interval into `ℵ₁` closed sets gives `𝔡 = ℵ₁`. -/
theorem Pa_imp_not_Me (h : Pa) : ¬Me :=
  dominatingNumber_eq_imp_not_Me (Pa_iff.mp h).dominatingNumber_eq

/-- Rule `Co => O`. -/
theorem Co_imp_O (h : Co) : O := O_iff.mpr fun ht ↦
  Co_iff.mp h (existsCccComplex_of_existsBinarySouslinTree ht)

private theorem lt_towerNumber (h : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ℵ₁ < towerNumber :=
  aleph_one_le_towerNumber.lt_of_ne' fun ht ↦ hn (h.symm.trans ht)

/-- Rule `martins-axiom-sigma-centred, ~ch => ~Pa`, from `𝔱 = 𝔠`. -/
theorem TC_and_not_ch_imp_not_Pa (h : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬Pa := fun hp ↦
  Pa_imp_not_Me hp (Hu_imp_Me (C_imp_Hu (C_iff.mpr (lt_towerNumber h hn))))

/-! ### Perfectly normal and hereditarily separable compacta: `L`, `N`, `K` -/

/-- Rule `ch => ~L`. -/
theorem ch_imp_not_L (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬L := fun hl ↦
  KunenChCorson.not_separableSpace (h := h)
    (hl _ inferInstance inferInstance inferInstance)

/-- Rule `BN => ~L`. -/
theorem BN_imp_not_L (h : BN) : ¬L := ch_imp_not_L (BN_iff.mp h)

/-- Rule `binary-souslin-tree => ~L`. -/
theorem SouslinTree_imp_not_L (h : SouslinTree) : ¬L := fun hl ↦
  SuslinDoubleArrow.Conditional.not_separableSpace (h := h)
    (hl _ SuslinDoubleArrow.Conditional.compactSpace SuslinDoubleArrow.Conditional.t2Space
      SuslinDoubleArrow.Conditional.perfectlyNormalSpace)

/-- Rule `L => O`. -/
theorem L_imp_O (h : L) : O := O_iff.mpr fun ht ↦ SouslinTree_imp_not_L ht h

/-- Rule `martins-axiom-aleph-one => L`. -/
theorem MA1_imp_L (h : MA1) : L := fun X _ _ _ _ ↦ by
  have := CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable (X := X) h
  exact CompactHausdorff.hereditarilySeparable_separable

/-- Rule `C => N`. -/
theorem C_imp_N (h : C) : N :=
  N_iff_catalogue.mpr (OpenProblems.UniverseRules.not_op4864_of_lt_towerNumber (C_iff.mp h))

private theorem MA1_imp_C (h : MA1) : C :=
  (TopologicalAlternatives.of_maAlephOne h).2.1

/-- Rule `martins-axiom-aleph-one => N`. -/
theorem MA1_imp_N (h : MA1) : N := C_imp_N (MA1_imp_C h)

/-- Rule `diamond => ~N`. -/
theorem Dia_imp_not_N (h : Dia) : ¬N := fun hn ↦ N_iff_catalogue.mp hn
  (PerfectNormal.faithful4864.mp (PerfectNormal.diamond_witness (Forcing.diamondIn_univ_iff.mpr h)))

/-- Rule `martins-axiom-aleph-one => K`. -/
theorem MA1_imp_K (h : MA1) : K := (TopologicalAlternatives.of_maAlephOne h).2.2.2.1

/-- Rule `K => Hu`. -/
theorem K_imp_Hu (h : K) : Hu := not_boundingNumber_eq_imp_Hu fun hb ↦
  TopologicalAlternatives.not_perfectlyNormal_of_boundingNumber_eq hb h

/-- Rule `Co => martins-axiom-aleph-one`, by the theorem of Todorčević and Veličković. -/
theorem Co_imp_MA1 (h : Co) : MA1 :=
  CccPrecaliber.martinsAxiomKappa_aleph_one_iff_not_existsCccComplex.mpr (Co_iff.mp h)

/-- Rule `Co => C`. -/
theorem Co_imp_C (h : Co) : C := MA1_imp_C (Co_imp_MA1 h)

/-- Rule `Co => L`. -/
theorem Co_imp_L (h : Co) : L := MA1_imp_L (Co_imp_MA1 h)

/-- Rule `Co => N`. -/
theorem Co_imp_N (h : Co) : N := MA1_imp_N (Co_imp_MA1 h)

/-- Rule `Co => K`. -/
theorem Co_imp_K (h : Co) : K := MA1_imp_K (Co_imp_MA1 h)

/-! ### Sequences and tightness in compacta: `T`, `A`, `B`, `J`, `V`, `I` -/

/-- Rule `tower-number-continuum => T`. -/
theorem TC_imp_T (h : TC) : T := fun _ _ _ _ hX ↦
  CompactHausdorff.towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact h hX

/-- Rule `splitting-number-aleph-one, continuum-power-aleph-one => ~T`. -/
theorem splittingNumber_eq_and_two_pow_aleph_one_eq_imp_not_T (hs : splittingNumber = ℵ₁)
    (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬T := fun h ↦ by
  have := (T_iff_library.mp h).lt_two_pow_splittingNumber
  rw [hs, hc] at this
  exact this.false

/-- Rule `X => T`. -/
theorem X_imp_T (h : X) : T := T_iff_library.mpr
  (TopologicalAlternatives.of_continuum_lt_two_pow_aleph_one (X_iff.mp h)).2

/-- Rule `pfa, tower-number-continuum => A`. -/
theorem PF_and_TC_imp_A (hp : PF) (ht : TC) : A := fun _ _ _ _ _ ↦
  CompactHausdorff.sequential_of_pfa_tower_t2_weaklyLocallyCompact hp ht

/-- Rule `diamond => ~A`. -/
theorem Dia_imp_not_A (h : Dia) : ¬A := fun ha ↦
  A_iff_catalogue.mp ha (QueryEngineIndependence.op1340_of_diamond h)

/-- Rule `pfa, tower-number-continuum => B`. -/
theorem PF_and_TC_imp_B (hp : PF) (ht : TC) : B := fun _ _ _ _ _ ↦
  CompactHausdorff.seqCompact_of_pfa_tower_coloring hp ht (SetTheory.ocaAleph1_of_pfa hp)

/-- Rule `diamond => ~B`. -/
theorem Dia_imp_not_B (h : Dia) : ¬B := fun hb ↦ B_iff_catalogue.mp hb
  (OpenProblems.Resolved.QueryEngineHalfAwardsDiamondA.tbe_op_1343 h)

/-- Rule `E => J`. -/
theorem E_imp_J (h : E) : J :=
  separableCompletelyNormalTightness_of_no_qSet (E_iff.mp h)

/-- Rule `X => J`. -/
theorem X_imp_J (h : X) : J := E_imp_J (X_imp_E h)

/-- Rule `oca => J`. -/
theorem OC_imp_J (h : OC) : J :=
  separableCompletelyNormalTightness_of_ocaAlephOne (SetTheory.ocaAleph1_of_oca h)

/-- Rule `martins-axiom-aleph-one, nsv-tower => ~J`. -/
theorem MA1_and_NT_imp_not_J (h : MA1) (ht : NT) : ¬J := by
  obtain ⟨A, hA, hC⟩ := ht
  exact not_separableCompletelyNormalTightness_iff.mpr
    ⟨A, hA, GammaNSpace.completelyNormalSpace_gammaN_of_maAlephOne_ccc h hA hC⟩

/-- Rule `sigma-centred-nsv-tower, martins-axiom-sigma-centred, ~ch => ~J`, from `𝔱 = 𝔠`. -/
theorem NS_and_TC_and_not_ch_imp_not_J (h : NS) (ht : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬J :=
  GammaNSpace.not_separableCompletelyNormalTightness_of_lt_towerNumber (lt_towerNumber ht hn) h

/-- Rule `cohen-two-columns => V`. -/
theorem CT_imp_V (h : CT) : V :=
  OpenProblems.UniverseRules.not_op4999_iff.mp (FrontierConsequences.not_op4999 h)

/-- Rule `tower-number-continuum => ~V`. -/
theorem TC_imp_not_V (h : TC) : ¬V := not_separableSeqCompactCardinality_of_towerNumber_eq h

/-- Rule `X => ~V`. -/
theorem X_imp_not_V (h : X) : ¬V := not_separableSeqCompactCardinality_of_lt_two_pow (X_iff.mp h)

/-- Rule `diamond => ~V`. -/
theorem Dia_imp_not_V (h : Dia) : ¬V :=
  not_separableSeqCompactCardinality_of_ch (OrdinalCombinatorics.Diamond.continuum_hypothesis h)

/-- Rule `BN => I`. -/
theorem BN_imp_I (h : BN) : I := TbeOp0562.of_ch (BN_iff.mp h)

/-- Rule `splitting-number-aleph-one, ~ch => ~I`. -/
theorem splittingNumber_eq_and_not_ch_imp_not_I (hs : splittingNumber = ℵ₁)
    (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬I := TbeOp0562.not_of_small_splitting hs hn

/-- Rule `D, ~BN => ~I`. -/
theorem D_and_not_BN_imp_not_I (hd : D) (hb : ¬BN) : ¬I :=
  splittingNumber_eq_and_not_ch_imp_not_I (D_iff.mp hd) fun h ↦ hb (BN_iff.mpr h)

/-! ### Collectionwise Hausdorff spaces and Corson compacta: `F`, `Hp` -/

/-- Rule `diamond-for-stationary-systems => F`. -/
theorem DS_imp_F (h : DS) : F := FleissnerAlephOneCwh.op3688 h

/-- Rule `F => E`. The Niemytzki plane over an uncountable `Q`-set is normal, and its axis is not
separated. -/
theorem F_imp_E (h : F) : E := by
  refine E_iff.mpr fun ⟨Q, hQ, hQs⟩ ↦ ?_
  have hc : ℵ₁ ≤ #Q := by
    rw [← succ_aleph0, Order.succ_le_iff]
    exact not_le.mp fun h ↦ hQ (le_aleph0_iff_set_countable.mp h)
  obtain ⟨P, hPQ, hP⟩ := le_mk_iff_exists_subset.mp hc
  let e : (ℕ → Bool) → ℝ := fun x ↦ (cantorSetHomeomorphNatToBool.symm x).val
  have he : IsClosedEmbedding e := isClosed_cantorSet.isClosedEmbedding_subtypeVal.comp
    cantorSetHomeomorphNatToBool.symm.isClosedEmbedding
  have hR : IsRealQSet (e '' P) := fun S hS ↦ by
    obtain ⟨K, hK, hKS⟩ := hQs.mono hPQ (e ⁻¹' S) fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := hS hx
      exact he.injective hxy ▸ hy
    refine ⟨fun n ↦ e '' K n, fun n ↦ he.isClosedMap _ (hK n), ?_⟩
    simp only [← image_inter he.injective, ← image_iUnion, ← hKS]
    exact (image_preimage_eq_of_subset (hS.trans (image_subset_range e P))).symm
  have hcard : #(e '' P) = ℵ₁ := (mk_image_eq he.injective).trans hP
  have := NiemytzkiOver.normalSpace hR
  exact NiemytzkiQSet.not_separated_axisOver hcard (h (NiemytzkiOver (e '' P)) this inferInstance
    inferInstance _ NiemytzkiOver.isClosed_axisOver NiemytzkiOver.isDiscrete_axisOver
    (NiemytzkiOver.mk_axisOver.trans hcard).le)

/-- Rule `martins-axiom-sigma-centred, ~ch => ~F`, from `𝔱 = 𝔠`. -/
theorem TC_and_not_ch_imp_not_F (h : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬F := fun hf ↦
  C_imp_not_E (C_iff.mpr (lt_towerNumber h hn)) (F_imp_E hf)

/-- Rule `diamond-for-stationary-systems => Hp`. -/
theorem DS_imp_Hp (h : DS) : Hp := Hp_iff_catalogue.mpr
  (OpenProblems.Resolved.CompletelyNormalCompactTriples.not_op4813 h)

/-- Rule `~O, ~E => ~Hp`. -/
theorem not_O_and_not_E_imp_not_Hp (ho : ¬O) (he : ¬E) : ¬Hp := fun h ↦
  Hp_iff_catalogue.mp h (CorsonSouslinQ.exists_corsonCompactum
    (not_not.mp fun ht ↦ ho (O_iff.mpr ht)) (not_not.mp fun hq ↦ he (E_iff.mpr hq)))

/-- Rule `binary-souslin-tree, martins-axiom-sigma-centred, continuum-aleph-two => ~Hp`, from
`𝔱 = 𝔠`. -/
theorem SouslinTree_and_TC_and_C2_imp_not_Hp (hs : SouslinTree) (ht : TC) (hc : C2) : ¬Hp := by
  refine not_O_and_not_E_imp_not_Hp (SouslinTree_imp_not_O hs)
    (C_imp_not_E (C_iff.mpr (lt_towerNumber ht fun h ↦ ?_)))
  exact (aleph_lt_aleph.mpr one_lt_two).ne (h.symm.trans hc)

/-! ### Menger products, `α`-spaces and the remainder: `Mp`, `Al`, `Tr` -/

/-- If `𝔡 ≤ 𝔯` then `Mp` fails. -/
theorem dominatingNumber_le_reapingNumber_imp_not_Mp (h : dominatingNumber ≤ reapingNumber) :
    ¬Mp := fun hm ↦ by
  refine ScaleSets.not_mengerProductive_of_dominatingNumber_le_reapingNumber h
    (CoverGames.mengerProductive_iff_real.mpr fun A B hA hB ↦ ?_)
  exact TbeOp0145.isMengerSpace_iff_wins.mp
    (hm A B (TbeOp0145.isMengerSpace_iff_wins.mpr hA) (TbeOp0145.isMengerSpace_iff_wins.mpr hB))

/-- Rule `dominating-number-aleph-one => ~Mp`. -/
theorem dominatingNumber_eq_imp_not_Mp (h : dominatingNumber = ℵ₁) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp (h.trans_le aleph_one_le_reapingNumber)

/-- Rule `~Me => ~Mp`. -/
theorem not_Me_imp_not_Mp (h : ¬Me) : ¬Mp :=
  dominatingNumber_eq_imp_not_Mp (not_not.mp fun hd ↦ h (not_dominatingNumber_eq_imp_Me hd))

/-- Rule `tower-number-continuum => ~Mp`. -/
theorem TC_imp_not_Mp (h : TC) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <| (dominatingNumber_le_continuum.trans h.ge).trans
    (CardinalCharacteristics.towerNumber_le_boundingNumber.trans boundingNumber_le_reapingNumber)

/-- A maximal reaping number rules out the Menger product property. -/
theorem RC_imp_not_Mp (h : reapingNumber = 𝔠) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp (dominatingNumber_le_continuum.trans h.ge)

/-- A dominating family of size at most ℵ₂ bounds the splitting number. -/
theorem D2_imp_S2 (h : dominatingNumber ≤ ℵ_ 2) : splittingNumber ≤ ℵ_ 2 :=
  splittingNumber_le_dominatingNumber.trans h

/-- A dominating family of size at most ℵ₂ and a large bounding number rule out
the Menger product property. -/
theorem D2_Hu_imp_not_Mp (h : dominatingNumber ≤ ℵ_ 2) (hb : Hu) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    (h.trans ((aleph_two_le (Hu_iff.mp hb)).trans boundingNumber_le_reapingNumber))

/-- The analogous conclusion follows when the covering number for category is large. -/
theorem D2_R_imp_not_Mp (h : dominatingNumber ≤ ℵ_ 2) (hr : R) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    (h.trans ((aleph_two_le (R_iff.mp hr)).trans ScaleSets.meagreCoveringNumber_le_reapingNumber))

/-- Rule `~bounding-number-aleph-one, continuum-aleph-two => ~Mp`. -/
theorem not_boundingNumber_eq_and_C2_imp_not_Mp (h : ¬boundingNumber = ℵ₁) (hc : C2) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <|
    (dominatingNumber_le_continuum.trans hc.le).trans
      ((aleph_two_le (aleph_one_le_boundingNumber.lt_of_ne' h)).trans
        boundingNumber_le_reapingNumber)

/-- Rule `~meagre-covering-aleph-one, continuum-aleph-two => ~Mp`. -/
theorem not_meagreCoveringNumber_eq_and_C2_imp_not_Mp (h : ¬meagreCoveringNumber = ℵ₁)
    (hc : C2) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <|
    (dominatingNumber_le_continuum.trans hc.le).trans
      ((aleph_two_le (aleph_one_le_meagreCoveringNumber.lt_of_ne' h)).trans
        ScaleSets.meagreCoveringNumber_le_reapingNumber)

/-- Rule `BN => ~Mp`. -/
theorem BN_imp_not_Mp (h : BN) : ¬Mp := not_Me_imp_not_Mp (BN_imp_not_Me h)

/-- Rule `miller-principles => Mp`. -/
theorem MR_and_MG_and_MB_imp_Mp (hr : MR) (hg : MG) (hb : MB) : Mp :=
  Miller.productive ⟨hr, hg, hb⟩

/-- Rule `~Hu => ~Al`. -/
theorem not_Hu_imp_not_Al (h : ¬Hu) : ¬Al :=
  OpenProblems.UniverseRules.not_twoOne_of_boundingNumber_eq
    (not_not.mp fun hb ↦ h (not_boundingNumber_eq_imp_Hu hb))

/-- Rule `BN => ~Al`. -/
theorem BN_imp_not_Al (h : BN) : ¬Al := not_Hu_imp_not_Al fun hh ↦ BN_imp_not_Me h (Hu_imp_Me hh)

/-- Rule `laver-principles => Al`. -/
theorem SH_and_Hu_imp_Al (hs : SH) (hh : Hu) : Al :=
  OpenProblems.AlphaImplications.twoOne_of_laver ⟨hs, (Hu_iff.mp hh).ne'⟩

/-- Rule `oca => Tr`. -/
theorem OC_imp_Tr (h : OC) : Tr := Forcing.OCAZFC.trivial_autohomeo_of_oca h

/-- Rule `BN => ~Tr`. -/
theorem BN_imp_not_Tr (h : BN) : ¬Tr := fun ht ↦
  have ⟨g, hg⟩ := RemainderCH.exists_not_isTrivial_of_ch (BN_iff.mp h)
  hg (ht g)

end TopologyByExample.UniverseProperty
