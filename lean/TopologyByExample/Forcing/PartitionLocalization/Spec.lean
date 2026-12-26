/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionLocalization.Localize
public import TopologyByExample.Forcing.PartitionLocalization.Souslin
public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.CreatureTower.Described
public import TopologyByExample.Forcing.PartitionQSet.Partition
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Fat trees as iterands

The poset of fat trees is described by one formula in all models. So there are countable support
iterations which use it at given stages, and the properties of the poset hold at these stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureQSet CreatureQSet.Params PartitionTight

/-- The formula for the conditions. -/
def FatOn (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, t ∈ ρ 2) ∧ (∃ t ∈ T, t = t) ∧
  (∀ t ∈ T, ∀ s ∈ ρ 2, (∀ a ∈ s, a ∈ t) → s ∈ T) ∧ (∀ t ∈ T, ∃ v ∈ T, ZFSet.pair t v ∈ ρ 4) ∧
    ∀ n ∈ ρ 8, ∃ k ∈ ρ 8, ∀ t ∈ T, (∀ i ∈ k, ZFSet.pair i t ∈ ρ 3) →
      ∃ B ∈ ρ 6, ZFSet.pair n (ZFSet.pair t B) ∈ ρ 7 ∧ ∀ v ∈ B, v ∈ T

/-- The formula for the order. -/
def OrderOn (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  FatOn ρ (ρ 0) ∧ FatOn ρ (ρ 1) ∧ ρ 0 ⊆ ρ 1

/-- The order is given by a formula. -/
theorem pure_orderOn : PureFormula (OrderOn.{u}) := by
  unfold OrderOn FatOn
  repeat' first
    | with_reducible exact (pair_pair_mem _ _ _ _).toPureFormula
    | with_reducible refine CanjarIteration.pure_bex _ ?_
    | with_reducible refine CanjarIteration.pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The parameters of the formula. -/
def consts (D : Params M) : ℕ → ZFSet.{u}
  | 2 => D.full
  | 3 => lenSet D
  | 4 => sucSet D
  | 6 => famSet D
  | 7 => bigSet D
  | _ => ZFSet.omega

theorem consts_mem (D : Params M) (i : ℕ) : consts D i ∈ M := by
  unfold consts
  split
  exacts [D.full_mem, lenSet_mem D, sucSet_mem D, famSet_mem D, bigSet_mem D, omega_mem]

/-- The formula describes the order of the poset of fat trees. -/
theorem orderOn_iff (D : Params M) (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N)
    {c g σ τ : ZFSet.{u}} (hσ : σ ∈ N) (hτ : τ ∈ N) :
    OrderOn N (assign (consts D) c g σ τ) ↔ (fatPoset D hN).Le σ τ := by
  rw [fatPoset_le hN, ← fatF_iff hσ, ← fatF_iff hτ]
  exact Iff.rfl

/-- The poset of fat trees, given by a formula. -/
def fatDescribed (D : Params M) : Described M where
  form := OrderOn
  par := consts D
  X := D.full
  one := D.full
  pure := pure_orderOn
  par_mem := consts_mem D
  X_mem := D.full_mem
  one_mem := D.full_mem
  one_subset := fun _ h ↦ h
  poset := fun _ _ hN _ _ _ _ ↦ fatPoset D hN
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦ ((mem_fatPoset hN).mp hp).tree.sub
  form_iff := fun N _ hN _ _ _ _ _ hσ _ hτ ↦ orderOn_iff D N hN hσ hτ

/-- The parameters for the submodels, as one set. -/
def code (D : Params M) : ZFSet.{u} :=
  ZFSet.pair D.full (ZFSet.pair (lenSet D) (ZFSet.pair (famSet D) (bigSet D)))

theorem code_mem (D : Params M) : code D ∈ M :=
  pair_mem D.full_mem (pair_mem (lenSet_mem D) (pair_mem (famSet_mem D) (bigSet_mem D)))

/-- Submodels which contain the code contain the parameters. -/
theorem hasParams_of_code {D : Params M} {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ N : ZFSet.{u}} (hN : ArithModel W θ N) (h : code D ∈ N) : HasParams D N := by
  have hp {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) :=
    elemSubmodel_pair_proj_mem hN.model.mem hN.model.regular hN.model.elem.2.2 h
  obtain ⟨h1, h2⟩ := hp h
  obtain ⟨h2, h3⟩ := hp h2
  obtain ⟨h3, h4⟩ := hp h3
  exact ⟨h1, h2, h3, h4⟩

end

variable {M : CTM.{u}} (D : Params M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration with the posets of fat trees. -/
abbrev fatSpec : CSIterSpec M (aleph2In M.carrier) := (fatDescribed D).spec hb

/-- The posets of fat trees satisfy the isomorphism condition. -/
theorem supplies_isPicIn : Supplies (fatSpec D hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ ↦ fatPoset_isPicIn hN

/-- The posets of fat trees give bounding extensions. -/
theorem supplies_givesBounding : Supplies (fatSpec D hb) GivesBounding :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ ↦ fatPoset_bounding hN

/-- The posets of fat trees preserve Souslin trees. -/
theorem supplies_preservesSouslin : Supplies (fatSpec D hb) PreservesSouslin :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ ↦ fatPoset_souslin hN

/-- The posets of fat trees make the reals meagre. -/
theorem supplies_makesMeagre : Supplies (fatSpec D hb) MakesMeagre :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ ↦ fatPoset_meagre hN

/-- The iterand localizes functions for the widths and the bounds of the ground model. -/
def Localizes (M : CTM.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), LocalizesIn (widths M.carrier) (CreatureQSet.Bound M.carrier) N.carrier
    (N.extend Q hH).carrier

/-- The posets of fat trees localize functions. -/
theorem supplies_localizes : Supplies (fatSpec D hb) (Localizes M) :=
  (fatDescribed D).supplies_spec hb fun _ hN _ _ _ _ H hH ↦
    fatPoset_localizes hN _ (fun _ hb ↦ hb.prod_le) H hH

/-- The posets of fat trees preserve the lines of a partition. -/
theorem supplies_preservesLines {C Ω B X : ZFSet.{u}}
    (hX : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], ∀ θ N, ArithModel W θ N → X ∈ N →
      code D ∈ N) :
    Supplies (fatSpec D hb) fun N Q ↦ PreservesLines N.carrier Q C Ω B X :=
  (fatDescribed D).supplies_spec hb fun N hN _ _ _ _ ↦ preservesLines hN fun θ N' hN' h ↦
    hasParams_of_code hN' (hX N.carrier θ N' hN' h)

/-- The posets of fat trees can be used at the stages without a task. -/
theorem isBackdrop_fatSpec : IsBackdrop (fatSpec D hb) where
  pic := supplies_isPicIn D hb
  bounding := supplies_givesBounding D hb
  small := fun _ _ hcc hs ↦ by
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hF := finSeqs_mem_of_mem (M := M.carrier) hω
    exact (fatDescribed D).names_small hcc hs
      (fun t ht ↦ small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
        omega_mem_aleph2 omega_small) (full_sub ht))
      (hasInjectionIn_trans D.full_mem hF aleph1In_mem
        (hasInjectionIn_of_subset D.full_mem fun _ h ↦ full_sub h)
        (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))))

end TopologyByExample.Forcing.PartitionLocalization
