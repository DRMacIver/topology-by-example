/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Collapse
public import TopologyByExample.Forcing.PowerCollapse.Realised
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.JointProfiles.Keep
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows
import all TopologyByExample.Forcing.Universe.Realised

/-!
# The last step of the constructions of universes

Many combinations of the thirteen properties are realised in two steps. First an extension `W` of a
ground model gives the cardinal invariants their values. Then either `W` itself is the required
model, or one more forcing is needed: a Souslin tree, to remove the uncountable `Q`-sets, or the
collapse of the power set of `ω₁` to `ω₂`, to obtain `2^ℵ₁ = 𝔠`. The relation `LastStep W N` says
that `N` is obtained from `W` in one of these three ways. The last step adds no reals and preserves
`𝔠 = ℵ₂`, so a principle about reals which holds in `W` also holds in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- What an iterand supplies holds at each stage of the iteration. -/
theorem ProperIteration.Supplies.stage {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies S Φ) (γ : ZFSet.{u})
    (hγ : γ ∈ κ) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hγ).eval hK) :=
  h γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ) (csIterStageQ_Qone _ hγ) K hK

/-- The model `N` is `W`, or an extension of `W` by a Souslin tree, or the extension of `W` by the
collapse of the power set of `ω₁` to `ω₂`. -/
inductive LastStep (W : CTM.{u}) : CTM.{u} → Prop
  | refl : LastStep W W
  | souslinTree {S : ZFSet.{u}} (hS : S ∈ W.carrier) (hT : IsBinarySouslinTreeIn W.carrier S)
      {G : Set ZFSet.{u}} (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
      LastStep W (W.extend _ hG)
  | collapse {G : Set ZFSet.{u}} (hG : IsGeneric (collapseAleph2Poset W.carrier
      (powersetIn W.carrier (aleph1In W.carrier)) (powersetIn_mem aleph1In_mem)) G) :
      LastStep W (W.extend _ hG)

namespace LastStep

variable {W N : CTM.{u}}

/-- The last step adds no reals and preserves `ω₁`. -/
theorem sameReals (h : LastStep W N) : SameReals W.carrier N.carrier := by
  cases h with
  | refl => exact ⟨subset_rfl, rfl, rfl⟩
  | souslinTree hS hT hG => exact sameReals_souslinTree W hS hT hG
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).sameReals

/-- The last step preserves `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In (h : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) :
    ContinuumEqAleph2In N.carrier := by
  cases h with
  | refl => exact hc
  | souslinTree hS hT hG =>
    have h2 : aleph2In (W.extend _ hG).carrier = aleph2In W.carrier :=
      ccc_alephNatIn_eq W _ (b3SouslinTreePoset_hasCCC _ hS hT) hG 2
    unfold ContinuumEqAleph2In
    rw [souslinTree_powersetIn_omega_eq W hS hT hG, h2]
    exact ⟨(souslinTree_hasInjectionIn_iff W hS hT hG aleph2In_mem
      (powersetIn_mem omega_mem)).mpr hc.1, (souslinTree_hasInjectionIn_iff W hS hT hG
      (powersetIn_mem omega_mem) aleph2In_mem).mpr hc.2⟩
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).continuumEqAleph2In hc

/-- The last step does not change whether `𝔡 = ℵ₁`. -/
theorem dominatingNumberEqAleph1In_iff (h : LastStep W N) :
    DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_dominatingNumberEqAleph1In_iff W hS hT hG
  | collapse hG =>
    exact (collapseAleph2_noNewAleph1Sequences W _ hG).dominatingNumberEqAleph1In_iff

/-- The last step preserves bounded localisation. -/
theorem boundedLocalizationIn (h : LastStep W N) (hW : BoundedLocalizationIn W.carrier) :
    BoundedLocalizationIn N.carrier :=
  h.sameReals.boundedLocalizationIn hW

/-- The last step preserves the slalom property. -/
theorem slalomPropertyIn (h : LastStep W N) (hW : SlalomPropertyIn W.carrier) :
    SlalomPropertyIn N.carrier :=
  h.sameReals.slalomPropertyIn hW

end LastStep

/-- Two Souslin trees with ccc product give a last step which removes the uncountable
`Q`-sets. -/
theorem SouslinPairIn.exists_lastStep (W : CTM.{u}) (h : SouslinPairIn W.carrier) :
    ∃ N, LastStep W N ∧ RemovesQSets W.carrier N.carrier := by
  obtain ⟨S, T, hS, hT, hSS, hTT, hc⟩ := h
  obtain ⟨G, hG, -⟩ := exists_generic W (b3SouslinTreePoset S hS hSS) (ForcingPoset.one_mem_P _)
  exact ⟨W.extend _ hG, .souslinTree hS hSS hG, {
    ch := souslinTree_chIn_iff W hS hSS hG
    power := souslinTree_powerAleph1EqContinuumIn_iff W hS hSS hG
    splitting := souslinTree_splittingNumberEqAleph1In_iff W hS hSS hG
    tower := souslinTree_towerNumberEqAleph1In W hS hSS hG
    bounding := souslinTree_boundingNumberEqAleph1In_iff W hS hSS hG
    dominating := souslinTree_dominatingNumberEqAleph1In_iff W hS hSS hG
    covering := souslinTree_meagreCoveringEqAleph1In_iff W hS hSS hG
    uniformity := souslinTree_meagreUniformityEqAleph1In_iff W hS hSS hG
    noQSet := souslinTree_not_existsQSetIn W hS hSS hG
    not_borel := fun h h' ↦ h (borelIn_of_souslinTree W hS hSS hG h')
    borel := fun hb h ↦ souslinTree_borelIn W hS hSS hG h hb
    souslin := ⟨T, subset_genericExtension _ hG.one_mem hT,
      b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree W _ hT hTT hc hG⟩
    partition := souslinTree_closedPartitionIn W hS hSS hG }⟩

namespace UniverseProfile

variable {s b d c n B P : Bool}

/-- A model with a Souslin tree and `2^ℵ₁ > 𝔠` has the profile of its cell. -/
theorem holds_of_power {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : (withTree true s b d c n B P).Cell M) (hT : ExistsBinarySouslinTreeIn M) :
    (withTree true s b d c n B P).Holds M := by
  have hQ : ¬ ExistsQSetIn M := fun hQ ↦ h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  exact h.holds hT hQ (tower hQ) rfl rfl rfl rfl

/-- A model with a pair of Souslin trees whose product is ccc has the profile of its cell after
forcing with one of the trees. -/
theorem exists_of_pair (W : CTM.{u}) (h : (withTree false s b d c n B P).Cell W.carrier)
    (hT : SouslinPairIn W.carrier) (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, LastStep W N ∧ (withTree false s b d c n B P).Holds N.carrier := by
  obtain ⟨N, hWN, hN⟩ := hT.exists_lastStep
  refine ⟨N, hWN, (h.removesQSets hN hB fun hv ↦ ?_).holds hN.souslin hN.noQSet
    (tower hN.noQSet) rfl rfl rfl rfl⟩
  exact not_closedPartitionIn_of_not_dominatingNumberEqAleph1In fun hd ↦
    h.largeDominating.mp (hP hv) (hN.dominating.mp hd)

/-- A model with neither a Souslin tree nor an uncountable `Q`-set has the profile of its cell. -/
theorem holds_withoutTree {power : Bool} {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : (withoutTree power s b d c n B P).Cell M) (hT : ¬ ExistsBinarySouslinTreeIn M)
    (hQ : ¬ ExistsQSetIn M) : (withoutTree power s b d c n B P).Holds M :=
  holds_of_cell h (by simp [withoutTree, hT]) (by simp [withoutTree, withTree, hQ]) (tower hQ)
    rfl rfl

/-- A model with an uncountable `Q`-set and `𝔱 = ℵ₁` has the profile of its cell. -/
theorem holds_withQSet {sh : Bool} {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : (withQSet s b d c n B P sh).Cell M) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn M)
    (hQ : ExistsQSetIn M) (ht : TowerNumberEqAleph1In M) :
    (withQSet s b d c n B P sh).Holds M :=
  holds_of_cell h hT (by simp [withQSet, hQ]) ht rfl rfl

/-- If a model of `𝔠 = ℵ₂` and `2^ℵ₁ > 𝔠` has the profile `v`, then after the collapse of the power
set of `ω₁` it has the profile which differs from `v` only in that `2^ℵ₁ = 𝔠`. -/
theorem exists_of_collapse {v : UniverseProfile} (W : CTM.{u}) (hv : v.largePower = true)
    (h : v.Holds W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ ({v with largePower := false} : UniverseProfile).Holds N.carrier := by
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  obtain ⟨G, hG, -⟩ := exists_generic W (collapseAleph2Poset W.carrier _ hA)
    (ForcingPoset.one_mem_P _)
  have hN := collapseAleph2_noNewAleph1Sequences W hA hG
  have hp : PowerAleph1EqContinuumIn (W.extend _ hG).carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hG) (hN.continuumEqAleph2In hc).1
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ ↦ h.largePower.mp hv hQ.powerAleph1EqContinuumIn
  have hQ : ¬ ExistsQSetIn (W.extend _ hG).carrier := fun hQ ↦ hQW (hN.existsQSetIn hQ)
  have hM {M : CTM.{u}} (hQ : ¬ ExistsQSetIn M.carrier) : ¬ MartinAxiomAleph1In M.carrier :=
    fun h ↦ hQ (existsQSetIn_of_martinAxiomAleph1In h)
  exact ⟨W.extend _ hG, .collapse hG, {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := by simp [hp]
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeTower := h.largeTower.trans (not_congr (iff_of_true (tower hQW) (tower hQ)))
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    noQSet := h.noQSet.trans (iff_of_true hQW hQ)
    borel := h.borel.trans hN.borelIn_iff.symm
    martin := h.martin.trans (iff_of_false (hM hQW) (hM hQ))
    souslinHypothesis :=
      h.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm }⟩

/-- A model of `𝔠 = ℵ₂` with a Souslin tree and `2^ℵ₁ > 𝔠` has the profile of its cell, with
either value of `2^ℵ₁ > 𝔠`, after a last step. -/
theorem exists_withTree_of_power (power : Bool) (W : CTM.{u})
    (h : (withTree true s b d c n B P).Cell W.carrier) (hT : ExistsBinarySouslinTreeIn W.carrier)
    (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ (withTree power s b d c n B P).Holds N.carrier := by
  have hW := holds_of_power h hT
  cases power
  · exact exists_of_collapse W rfl hW hc
  · exact ⟨W, .refl, hW⟩

/-- A model of `𝔠 = ℵ₂ < 2^ℵ₁` without Souslin trees has the profile of its cell, with either value
of `2^ℵ₁ > 𝔠`, after a last step. -/
theorem exists_withoutTree_of_power (power : Bool) (W : CTM.{u})
    (h : (withoutTree true s b d c n B P).Cell W.carrier)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ (withoutTree power s b d c n B P).Holds N.carrier := by
  have hW := holds_withoutTree h hT fun hQ ↦ h.largePower.mp rfl hQ.powerAleph1EqContinuumIn
  cases power
  · exact exists_of_collapse W rfl hW hc
  · exact ⟨W, .refl, hW⟩

end UniverseProfile

/-- The values of `𝔰 = ℵ₁`, of `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, of Borel's conjecture and of the
partition of Cantor space into `ℵ₁` closed sets. -/
structure InvariantValues (N : Set ZFSet.{u}) [TransitiveModel N] (s b d c n B P : Bool) :
    Prop where
  splitting : s ↔ SplittingNumberEqAleph1In N
  bounding : b ↔ ¬ BoundingNumberEqAleph1In N
  dominating : d ↔ ¬ DominatingNumberEqAleph1In N
  covering : c ↔ ¬ MeagreCoveringEqAleph1In N
  uniformity : n ↔ ¬ MeagreUniformityEqAleph1In N
  borel : B ↔ BorelIn N
  partition : P ↔ ClosedPartitionIn N

namespace InvariantValues

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s b d c n B P : Bool}

/-- The values determine the cell with a Souslin tree. -/
theorem cell_withTree (h : InvariantValues N s b d c n B P) (power : Bool)
    (hc : ContinuumEqAleph2In N) (hp : power ↔ ¬ PowerAleph1EqContinuumIn N) :
    (UniverseProfile.withTree power s b d c n B P).Cell N :=
  ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc), hp, h.splitting,
    h.bounding, h.dominating, h.covering, h.uniformity, h.borel, h.partition⟩

/-- The values determine the cell without Souslin trees. -/
theorem cell_withoutTree (h : InvariantValues N s b d c n B P) (power : Bool)
    (hc : ContinuumEqAleph2In N) (hp : power ↔ ¬ PowerAleph1EqContinuumIn N) :
    (UniverseProfile.withoutTree power s b d c n B P).Cell N :=
  ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc), hp, h.splitting,
    h.bounding, h.dominating, h.covering, h.uniformity, h.borel, h.partition⟩

end InvariantValues

/-- The ground models of the iterations: the diamond principle holds, and either GCH holds or
`2^ℵ₁ > ℵ₂`. -/
structure IsGround (M : Set ZFSet.{u}) [TransitiveModel M] (power : Bool) : Prop where
  diamond : DiamondIn M
  gch : power = false → GCHIn M
  large : power = true → ¬ HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)

theorem IsGround.ch {M : Set ZFSet.{u}} [TransitiveModel M] {power : Bool}
    (h : IsGround M power) : CHIn M :=
  diamondIn_implies_chIn h.diamond

/-- There are ground models of both kinds. -/
theorem exists_isGround (power : Bool) : ∃ M : CTM.{u}, IsGround M.carrier power := by
  cases power
  · obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
    exact ⟨M, hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  · obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, hD, -⟩ := exists_ctm_model5a_full.{u}
    refine ⟨M, hD, fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ h ↦ ?_⟩
    have hP := powersetIn_mem (M := M.carrier) omega_mem
    have hκ := aleph1In_mem (M := M.carrier)
    refine not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_
    exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
      (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
        (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem hκ) aleph2In_mem
          (hasInjectionIn_powersetIn_of_hasInjectionIn hP hκ hCH) h))

open ProperIteration in
/-- **Profiles with a Souslin tree.** Let `W` be the last model of an iteration over a ground model
which preserves Souslin trees and satisfies `𝔠 = ℵ₂`. After a last step it has the profile given by
its invariants. -/
theorem exists_withTree_of_iteration {power s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hSt : ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hv : InvariantValues (M.extend _ hG).carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, LastStep (M.extend _ hG) N ∧
      (UniverseProfile.withTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨W, hW, hWT, hN⟩ := diamondIn_exists_souslinPair_code hM.diamond
  have hsub := subset_genericExtension _ hG.one_mem
  cases power
  · obtain ⟨h1, -, -⟩ := csIter_cardinal_upper_bounds _ (hAll.aleph2CC hM.ch) hSt
      (hAll.isProper_stage (ZFSet.mem_insert _ _)) (hM.gch rfl) hG
    have hp : PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
      hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
        h1 hc.1
    exact UniverseProfile.exists_of_pair _ (hv.cell_withTree false hc (by simp [hp]))
      (hN _ hsub (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG) (hT W hW hWT)) hB hP
  · exact ⟨_, .refl, UniverseProfile.holds_of_power (hv.cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl))))
      ⟨W, hsub hW, hT W hW hWT⟩⟩

open ProperIteration in
/-- **Profiles without Souslin trees.** Alternate an iterand with the poset destroying Souslin
trees, over a ground model with `2^ℵ₁ > ℵ₂`. After a last step the last model has the profile given
by its invariants, with either value of `2^ℵ₁ > 𝔠`. -/
theorem exists_withoutTree_of_iteration (power : Bool) {s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier true) {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAr : Supplies A AddsReal)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G)
    (hv : InvariantValues (M.extend _ hG).carrier s b d c n B P) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧ ∃ N, LastStep (M.extend _ hG) N ∧
      (UniverseProfile.withoutTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨hc, hpc, hS, -⟩ := souslinFree_spec hM.ch (hM.large rfl) hA hAr hG
  exact ⟨hc, UniverseProfile.exists_withoutTree_of_power power _
    (hv.cell_withoutTree true hc (iff_of_true rfl hpc)) hS hc⟩

end TopologyByExample.Forcing
