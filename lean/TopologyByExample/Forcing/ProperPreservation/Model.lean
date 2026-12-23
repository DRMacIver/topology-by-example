/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.TotallyProper
public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperModels.TreeIterand
public import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.TreeIteration.Laver
import TopologyByExample.Forcing.TreeIteration.Miller
import TopologyByExample.Forcing.ProperPreservation.Category
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import all TopologyByExample.Forcing.ProperModels.TreeIterand

/-!
# The Laver property of alternating iterations

Laver forcing, Miller forcing, Mathias forcing and the poset of countable trees with promises have
the Laver property. A countable support iteration of proper posets with the Laver property over a
model of CH satisfies `cov(ℳ) = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing ProperIteration RowHitting

section OneStep

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Laver forcing has the Laver property. -/
theorem hasLaverProperty_laver : HasLaverProperty (laverPoset V) :=
  let _ := laverTreeIteration.{u}
  hasLaverProperty_poset

/-- Miller forcing has the Laver property. -/
theorem hasLaverProperty_miller : HasLaverProperty (millerPoset V) :=
  let _ := millerTreeIteration.{u}
  hasLaverProperty_poset

/-- Mathias forcing has the Laver property. -/
theorem hasLaverProperty_mathias : HasLaverProperty (mathiasPoset V) :=
  let _ := mathiasTreeIteration.{u}
  hasLaverProperty_poset

/-- A poset with one condition is totally proper. -/
theorem totallyProper_of_subsingleton {Q : ForcingPoset V} (h : ∀ p ∈ Q.P, p = Q.one) :
    TotallyProper V Q := by
  intro θ _ _ _ _ N _ _ _ T hT hTN
  refine ⟨T, Q.le_refl _ hT, fun D _ hs hd ↦ ?_⟩
  obtain ⟨d, hd, -⟩ := hd T hT
  obtain rfl : d = T := (h d (hs hd)).trans (h T hT).symm
  exact ⟨d, hd, hTN, Q.le_refl _ hT⟩

/-- The tree poset has the Laver property. -/
theorem hasLaverProperty_orderPoset (w : ZFSet.{u}) :
    HasLaverProperty (TreePoset.orderPoset V w) := by
  by_cases hw : w = aleph1In V
  · rw [hw, TreePoset.orderPoset_aleph1]
    exact hasLaverProperty_of_totallyProper totallyProper_treePoset
  · have h {p} (hp : p ∈ (TreePoset.orderPoset V w).P) : p = ZFSet.pair ∅ ∅ :=
      ZFSet.mem_singleton.mp (orderPoset_eq hw ▸ hp)
    exact hasLaverProperty_of_totallyProper <| totallyProper_of_subsingleton fun p hp ↦
      (h hp).trans (h (TreePoset.orderPoset V w).one_mem_P).symm

end OneStep

variable {M : CTM.{u}}

/-- The Laver iterand has the Laver property. -/
theorem supplies_laver_hasLaverProperty :
    Supplies (laverIterSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_laver.mono fun _ _ h ↦ h ▸ hasLaverProperty_laver

/-- The Miller iterand has the Laver property. -/
theorem supplies_miller_hasLaverProperty :
    Supplies (millerIterSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_miller.mono fun _ _ h ↦ h ▸ hasLaverProperty_miller

/-- The Mathias iterand has the Laver property. -/
theorem supplies_mathias_hasLaverProperty :
    Supplies (mathiasIterSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ hasLaverProperty_mathias

/-- The tree iterand has the Laver property. -/
theorem supplies_treePoset_hasLaverProperty {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (TreePoset.iterSpec M hκ ho) fun _ Q ↦ HasLaverProperty Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ hasLaverProperty_orderPoset _

/-- Every iterand of the iteration has the Laver property. -/
@[expose] def AllLaver {κ : ZFSet.{u}} (S : CSIterSpec M κ) : Prop :=
  ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
    HasLaverProperty ((csIterStageQ M S hγ).eval hK)

/-- If both iterands have the Laver property, then so do all iterands of the alternating
iteration. -/
theorem allLaver_alternate {A B : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun _ Q ↦ HasLaverProperty Q) (hB : Supplies B fun _ Q ↦ HasLaverProperty Q) :
    AllLaver (alternate A B) := by
  intro γ hγ K hK
  by_cases hs : γ ∈ evens (aleph2In M.carrier)
  exacts [mix_of_mem _ hA hγ hs hK, mix_of_notMem _ hB hγ hs hK]

/-- Stage zero of an iteration adds nothing. -/
theorem extend_zero {κ : ZFSet.{u}} {S : CSIterSpec M κ} (h : ∅ ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S h) G) : (M.extend _ hG).carrier = M.carrier := by
  refine (genericExtension_subset_of_mem _ hG.subset (fun _ h ↦ h) ?_).antisymm
    (subset_genericExtension _ hG.one_mem)
  have he : genericSet (P S h) G = (P S h).P := ZFSet.ext fun p ↦ by
    rw [mem_genericSet hG.subset]
    exact ⟨fun hp ↦ hG.subset hp, fun hp ↦
      ((stage_zero hp).trans (stage_zero (P S h).one_mem_P).symm) ▸ hG.one_mem⟩
  exact he ▸ (P S h).P_mem

/-- The extension by a countable support iteration of proper posets with the Laver property has
the Laver property. -/
theorem AllLaver.localizes {κ : ZFSet.{u}} {S : CSIterSpec M κ} (hS : AllLaver S)
    (hprop : CSIterAllProper M S) (h0 : ∅ ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G) :
    Localizes M.carrier M.carrier (M.extend _ hG).carrier := by
  have h := laver_iteration hprop hS κ (ZFSet.mem_insert _ _) ∅ h0 (ZFSet.empty_subset _) G hG
  rwa [extend_zero] at h

/-- **Countable support iterations with the Laver property.** Over a model of CH, a countable
support iteration of length `ω₂` of proper posets with the Laver property gives `cov(ℳ) = ℵ₁`. -/
theorem AllLaver.meagreCoveringEqAleph1In {S : CSIterSpec M (aleph2In M.carrier)}
    (hS : AllLaver S) (hprop : CSIterAllProper M S) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  (hS.localizes hprop (ZFSet.mem_insert_of_mem _
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In ZFSet.omega_zero)))
    hG).meagreCoveringEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
    (iter_aleph1 hprop (ZFSet.mem_insert _ _) hG)

/-- Alternating a poset with the Laver property, such as Laver, Miller or Mathias forcing, with the
tree poset gives `cov(ℳ) = ℵ₁`. -/
theorem meagreCoveringEqAleph1In_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAL : Supplies A fun _ Q ↦ HasLaverProperty Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  (allLaver_alternate hAL (supplies_treePoset_hasLaverProperty hκ ho)).meagreCoveringEqAleph1In
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)).proper hCH hG

end TopologyByExample.Forcing.ProperPreservation
