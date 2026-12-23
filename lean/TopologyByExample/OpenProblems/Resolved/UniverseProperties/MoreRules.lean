/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamily
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
public import TopologyByExample.Theorems.UniverseProperties.ClubDominating
public import TopologyByExample.Theorems.UniverseProperties.MonotoneFreeInjection
public import TopologyByExample.Theorems.UniverseProperties.SplittingColumns
public import TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum
import TopologyByExample.OpenProblems.Resolved.Opit1SetTheoretic
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import TopologyByExample.Theorems.UniverseProperties.SmallHittingSplitting
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Topological properties of universes: further rules

Rules of `notes/forcing/universe-properties.yaml` and of the lists in
`notes/forcing/universe-principles/`, as theorems about the propositions of `UniverseProperty` and
`UniversePrinciple`. A theorem is named after its rule: `C2_and_NB_and_T_imp_X` is the rule
`C2, NB, T => X`. The principles `MF`, `DL`, `BE`, `NE`, `NB` and `SC` are defined here.

The rule from `MA1` to `Hp` applies the theorem of Gruenhage and Koszmider (*The Arkhangel'skiĭ–Tall
problem under Martin's Axiom*, Fund. Math. 149 (1996), 275–285), formalised under the direction of
Lucas Wiman (`OpenProblems.Solutions.TbeOp3691.proved`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open CardinalCharacteristics

/-! ### The principles -/

namespace UniversePrinciple

/-- `MF`: some injection from an uncountable set of reals into the reals is monotone on no
uncountable set. -/
@[expose] def MF : Prop := ExistsMonotoneFreeInjection

/-- `DL`: some family of at most `𝔠` functions from `ω₁` to `ω₁` bounds every such function on a
club. -/
@[expose] def DL : Prop := NSVTowers.ClubDominatingContinuum

/-- `BE`: `𝔟 = 𝔠`. -/
@[expose] def BE : Prop := boundingNumber = 𝔠

/-- `NE`: `cov(𝒩) = 𝔠`. -/
@[expose] def NE : Prop := nullCoveringNumber = 𝔠

/-- `NB`: there is no tower of length `ω₂`. -/
@[expose] def NB : Prop := ¬ExistsTowerOfLength (ℵ_ 2)

/-- `SC`: the splitting columns condition. -/
@[expose] def SC : Prop := SplittingColumns

end UniversePrinciple

open UniversePrinciple

private theorem aleph_two_le {κ : Cardinal.{0}} (h : ℵ₁ < κ) : (ℵ_ 2 : Cardinal.{0}) ≤ κ := by
  have : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  exact this ▸ Order.succ_le_of_lt h

private theorem le_aleph_one {κ : Cardinal.{0}} (h : κ < ℵ_ 2) : κ ≤ ℵ₁ :=
  le_of_not_gt fun h' ↦ (aleph_two_le h').not_gt h

/-! ### Rules for the properties -/

namespace UniverseProperty

/-- Rule `A, J => B`. -/
theorem A_and_J_imp_B (hA : A) (hJ : J) : B := by
  intro X _ _ _ _
  open CompactHausdorff in
  refine compact_t2_completelyNormal_sequentiallyCompact_of_tightness_and_mooreMrowka
    ?_ hA
  exact fun Y _ _ _ _ _ ↦ hJ Y

/-- `Al` fails if some space has the property `α₂` but not `α₁`. -/
private theorem not_Al_of_exists (h : ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ Alpha.Space .two X ∧ ¬Alpha.Space .one X) : ¬Al := fun hAl ↦ by
  obtain ⟨X, _, -, h2, h1⟩ := h
  exact h1 (hAl X h2)

/-- Rule `Al => ~Mp`. -/
theorem Al_imp_not_Mp (h : Al) : ¬Mp := fun hMp ↦ by
  have hlt : reapingNumber < dominatingNumber :=
    lt_of_not_ge fun hle ↦ dominatingNumber_le_reapingNumber_imp_not_Mp hle hMp
  exact not_Al_of_exists (Alpha.exists_two_not_one_of_boundingNumber_lt
    (boundingNumber_le_reapingNumber.trans_lt hlt)) h

/-- Rule `Al, C2 => D`. -/
theorem Al_and_C2_imp_D (h : Al) (hc : C2) : D := by
  refine D_iff.mpr (le_antisymm (le_of_not_gt fun hs ↦ ?_) aleph_one_le_splittingNumber)
  exact not_Al_of_exists (Alpha.exists_two_not_one_of_boundingNumber_le_splittingNumber
    ((boundingNumber_le_continuum.trans hc.le).trans (aleph_two_le hs))) h

/-- Rule `T, ~Hu => X`. -/
theorem T_and_not_Hu_imp_X (hT : T) (h : ¬Hu) : X := by
  have hb : distributivityNumber ≤ ℵ₁ :=
    distributivityNumber_le_boundingNumber.trans (le_of_not_gt fun hb ↦ h (Hu_iff.mpr hb))
  exact X_iff.mpr ((T_iff_library.mp hT).lt_two_pow_distributivityNumber.trans_le
    (power_le_power_left two_ne_zero hb))

/-- `MA1` implies `Hp`. By the theorem of Gruenhage and Koszmider, under `MA(ℵ₁)` the open subspaces
of a completely normal Corson compactum, which are normal, locally compact and metalindelöf, are
paracompact. -/
theorem MA1_imp_Hp (h : MA1) : Hp := by
  intro X _ _ _ _ _
  rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hU
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.mp inferInstance U
  refine OpenProblems.Solutions.TbeOp3691.proved h U inferInstance hU.locallyCompactSpace
    inferInstance fun 𝒰 h𝒰 hcov ↦ ?_
  have hO (V : 𝒰) : ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V.val :=
    isOpen_induced_iff.mp (h𝒰 V.val V.property)
  choose O hO hOV using hO
  obtain ⟨κ, W, hW, hWref, hWc, hWcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰)
      (U := fun V ↦ O V ∩ U) fun V ↦ (hO V).inter hU
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k, fun x ↦ hWc x.val, fun k ↦
    ⟨(hW k).preimage continuous_subtypeVal, ?_⟩, Set.eq_univ_of_forall fun x ↦ ?_⟩
  · obtain ⟨V, hV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOV V ▸ (hV hx).1⟩
  · obtain ⟨V, hV, hx⟩ := Set.mem_sUnion.mp (hcov.symm ▸ Set.mem_univ x)
    have hxO : x ∈ Subtype.val ⁻¹' O ⟨V, hV⟩ := (hOV ⟨V, hV⟩).symm ▸ hx
    have hxU : x.val ∈ ⋃ V : 𝒰, O V ∩ U := Set.mem_iUnion.mpr ⟨⟨V, hV⟩, hxO, x.property⟩
    rw [← hWcov] at hxU
    simpa using hxU

/-- Rule `Co => Hp`. -/
theorem Co_imp_Hp (h : Co) : Hp := MA1_imp_Hp (Co_imp_MA1 h)

end UniverseProperty

/-! ### Rules for the principles -/

namespace UniversePrinciple

open UniverseProperty

/-- Rule `SH => D`. -/
theorem SH_imp_D (h : SH) : D := D_iff.mpr (Alpha.SmallHitting.splittingNumber_eq h)

/-- Rule `C => MG`. -/
theorem C_imp_MG (h : C) : MG :=
  SelectionPrinciples.millerGrouping_of_lt_towerNumber (C_iff.mp h)

/-- Rule `C2, Mp => MR`. -/
theorem C2_and_Mp_imp_MR (hc : C2) (h : Mp) : MR := by
  have hlt : reapingNumber < dominatingNumber :=
    lt_of_not_ge fun hle ↦ dominatingNumber_le_reapingNumber_imp_not_Mp hle h
  exact SelectionPrinciples.millerReaping_iff.mpr (le_antisymm
    (le_aleph_one (hlt.trans_le (dominatingNumber_le_continuum.trans hc.le)))
    aleph_one_le_reapingNumber)

/-- Rule `NS => DL`. -/
theorem NS_imp_DL (h : NS) : DL :=
  NSVTowers.clubDominatingContinuum_of_existsSigmaCentredNSVTower h

/-- Rule `BN => ~DL`. -/
theorem BN_imp_not_DL (h : BN) : ¬DL :=
  NSVTowers.not_clubDominatingContinuum_of_ch (BN_iff.mp h)

/-- Rule `BN => MF`. -/
theorem BN_imp_MF (h : BN) : MF := existsMonotoneFreeInjection_of_ch (BN_iff.mp h)

/-- Rule `MF => ~O1`. -/
theorem MF_imp_not_O1 (h : MF) : ¬O1 := ExistsMonotoneFreeInjection.not_ocaAleph1 h

/-- Rule `TC => BE`. -/
theorem TC_imp_BE (h : TC) : BE :=
  boundingNumber_le_continuum.antisymm (h.ge.trans towerNumber_le_boundingNumber)

/-- Rule `BN => BE`. -/
theorem BN_imp_BE (h : BN) : BE := TC_imp_BE (BN_imp_TC h)

/-- Rule `BN => NE`. -/
theorem BN_imp_NE (h : BN) : NE :=
  nullCoveringNumber_le_continuum.antisymm
    ((BN_iff.mp h).trans_le aleph_one_le_nullCoveringNumber)

/-- Rule `C2, Hu => BE`. -/
theorem C2_and_Hu_imp_BE (hc : C2) (h : Hu) : BE :=
  boundingNumber_le_continuum.antisymm (hc.le.trans (aleph_two_le (Hu_iff.mp h)))

/-- The two-column principle fails if `𝔟 = 𝔠`. -/
theorem BE_imp_not_CT (h : BE) : ¬CT :=
  CompactHausdorff.Cohen.not_hypothesis_of_boundingNumber_eq_continuum h

/-- Rule `C2, CT => ~Hu`. -/
theorem C2_and_CT_imp_not_Hu (hc : C2) (h : CT) : ¬Hu := fun hHu ↦
  BE_imp_not_CT (C2_and_Hu_imp_BE hc hHu) h

/-- Rule `NE => ~CT`. -/
theorem NE_imp_not_CT (h : NE) : ¬CT :=
  CompactHausdorff.Cohen.not_hypothesis_of_nullCoveringNumber_eq_continuum h

/-- Rule `CT => ~NE`. -/
theorem CT_imp_not_NE (h : CT) : ¬NE := fun hN ↦ NE_imp_not_CT hN h

/-- Rule `C2, NB, T => X`. -/
theorem C2_and_NB_and_T_imp_X (hc : C2) (hN : NB) (hT : T) : X :=
  X_iff.mpr ((T_iff_library.mp hT).lt_two_pow_aleph_one_of_not_tower hc hN)

/-- Rule `SC => V`. -/
theorem SC_imp_V (h : SC) : V := V_iff_library.mpr h.separableSeqCompactCardinality

/-- Rule `TF => ~V`: a large tower family gives a separable sequentially compact compactum of
cardinality above the continuum. -/
theorem TF_imp_not_V (h : TopologyByExample.LargeTowerFamily) : ¬V :=
  fun hV ↦ h.not_separableSeqCompactCardinality (V_iff_library.mp hV)

end UniversePrinciple

end TopologyByExample
