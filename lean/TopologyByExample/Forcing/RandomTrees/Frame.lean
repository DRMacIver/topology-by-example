/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.RandomTrees.Principle
public import TopologyByExample.Forcing.RandomTrees.Supplies
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.OmegaOneRandom.FanIterate
import TopologyByExample.Forcing.RandomTrees.AlternatingIdeals

/-!
# Alternating with the poset for all good ideals

Let an iterand satisfy the isomorphism condition and add reals. We use the poset for all good
ideals at the even stages of a countable support iteration of length `ω₂`, among them all limit
stages, and the given iterand at the odd stages. Over a model of CH with `2^ℵ₁ > ℵ₂` the last model
satisfies the principle for directed ideals and `𝔠 = ℵ₂ < 2^ℵ₁`. The poset for all good ideals is
totally proper, so the usual preservation properties of the given iterand pass to the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration ProperPreservation RowHitting PartitionPromise
  PartitionForcing PartitionForcing.Different

/-- What is needed of a model in order to obtain, by adding random reals, models of `𝔠 = ℵ₂ < 2^ℵ₁`
without Souslin trees. -/
structure IsIdealGround (W : Set ZFSet.{u}) [TransitiveModel W] : Prop where
  /-- The principle for directed ideals holds. -/
  principle : IdealPrincipleIn W
  /-- The continuum is `ℵ₂`. -/
  continuum : ContinuumEqAleph2In W
  /-- The power of `ℵ₁` is larger than the continuum. -/
  power : ¬ PowerAleph1EqContinuumIn W

variable {M : CTM.{u}}

/-- The iteration which uses the poset for all good ideals at the even stages and the given iterand
at the odd stages. -/
@[expose] noncomputable def withIdeals (B : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate (idealSpec M B.κ_mem B.κ_ord) B

variable {B : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- What the given iterand and all totally proper posets have holds at every stage. -/
theorem withIdeals_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hB : Supplies B Φ)
    (hT : ∀ (N : CTM.{u}) (Q : ForcingPoset N.carrier), TotallyProper N.carrier Q → Φ N Q)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withIdeals B) hγ).eval hK) :=
  alternate_stage ((supplies_ideal_totallyProper _ _).mono hT) hB hγ hK

/-- The iterands satisfy the isomorphism condition if the given one does. -/
theorem allPic_withIdeals (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) :
    AllPic (withIdeals B) :=
  allPic_alternate (supplies_ideal_isPicIn _ _) hB

/-- **The common part of the models.** If the given iterand satisfies the isomorphism condition and
adds reals, then the last model satisfies the principle for directed ideals and
`𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem isIdealGround_withIdeals (hM : IsGround M.carrier true)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) (hBr : Supplies B AddsReal)
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) :
    IsIdealGround (M.extend _ hG).carrier where
  principle := idealPrincipleIn_alternate _ _ hM.ch hB hG
  continuum := (allPic_withIdeals hB).continuumEqAleph2In hM.ch hG hBr.cofinally_right
  power := (allPic_withIdeals hB).not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl)

/-- If the given iterand is row preserving, then `non(ℳ) = ℵ₁` in the last model. -/
theorem withIdeals_meagreUniformityEqAleph1In (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ RowPreserving N.carrier Q)
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
  csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
    (fun _ hγ _ hK ↦ withIdeals_stage hB (fun _ _ h ↦ h.rowPreserving) hγ hK)
    (ZFSet.mem_insert _ _) hG

/-- If the given iterand has the Laver property, then `cov(ℳ) = ℵ₁` in the last model. -/
theorem withIdeals_meagreCoveringEqAleph1In (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) (hBL : Supplies B fun _ Q ↦ HasLaverProperty Q)
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  (allLaver_alternate ((supplies_ideal_totallyProper _ _).mono fun _ _ ↦
    hasLaverProperty_of_totallyProper) hBL).meagreCoveringEqAleph1In (allPic_withIdeals hB).proper
      hCH hG

/-- If the given iterand gives bounding extensions, then `𝔡 = ℵ₁` in the last model. -/
theorem withIdeals_dominatingNumberEqAleph1In (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q) (hBb : Supplies B GivesBounding)
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) :
    DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
  alternate_dominatingNumberEqAleph1In hCH (allPic_withIdeals hB)
    ((supplies_ideal_totallyProper _ _).mono fun _ _ ↦ givesBounding_of_totallyProper) hBb hG

section Lines

open PartitionTight

variable {C D A e X : ZFSet.{u}} (h : PartitionQSet.Lines M.carrier C D A e X)
  (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
  (hBl : Supplies B fun N Q ↦ PreservesLines N.carrier Q C (Index M.carrier) D X)

include h hB hBl

/-- If the given iterand preserves the lines of a partition, then the last model has a partition of
the Cantor space into `ℵ₁` closed sets. -/
theorem withIdeals_closedPartitionIn
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) :
    ClosedPartitionIn (M.extend _ hG).carrier :=
  h.closedPartitionIn (allPic_withIdeals hB).proper (fun _ hγ _ hK ↦
    withIdeals_stage hBl (fun _ _ ↦ preservesLines_of_totallyProper) hγ hK) hG

/-- The partition survives if we add random reals to the last model. -/
theorem withIdeals_closedPartitionIn_random
    (hG : IsGeneric (csIterPoset M (withIdeals B) (ZFSet.mem_insert _ _)) G) {κ : ZFSet.{u}}
    (hκ : κ ∈ (M.extend _ hG).carrier) (hω : ZFSet.omega ⊆ κ) {H : Set ZFSet.{u}}
    (hH : IsGeneric (randomPoset (M.extend _ hG).carrier κ hκ hω) H) :
    ClosedPartitionIn ((M.extend _ hG).extend _ hH).carrier :=
  h.closedPartitionIn_random (allPic_withIdeals hB).proper (fun _ hγ _ hK ↦
    withIdeals_stage hBl (fun _ _ ↦ preservesLines_of_totallyProper) hγ hK) hG hκ hω hH

end Lines

end TopologyByExample.Forcing.RandomTrees
