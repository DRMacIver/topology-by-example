/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessModels.IterateLines
public import TopologyByExample.Forcing.TightnessModels.SeparateTowers
public import TopologyByExample.Forcing.TightnessModels.TowerTasks
import TopologyByExample.Forcing.TightnessModels.UniformiseIn

/-!
# Coding forcings for towers at the stages without a task

At the stages at which a bookkeeping function gives the empty set we use the coding forcing for the
tower which a second function describes, or the iterands of another iteration `W`. If the iteration
has bounding extensions, then a tower of the ground model stays a tower, and all sets of indices can
be separated for all towers of the last model. So there is a uniformising tower in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

variable {M : CTM.{u}} {e b b' : ZFSet.{u}} (he : e ∈ M.carrier) (hb' : b' ∈ M.carrier)

/-- The iteration which uses the coding forcings for towers, and the iterands of `W` at the other
stages. -/
noncomputable abbrev withTowers (W : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  withLines he (empty_mem M.carrier) hb' W

/-- A property of the coding forcings and of the iterands of `W` is supplied by the mixed
iteration. -/
theorem supplies_withTowers {W : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (towerSpec M he hb') Φ)
    (h' : Supplies W Φ) : Supplies (withTowers he hb' W) Φ :=
  supplies_withLines he _ hb' h h'

/-- The coding forcings for towers together with another iteration can be used at the stages without
a task. -/
theorem isBackdrop_withTowers {W : CSIterSpec M (aleph2In M.carrier)} (hW : IsBackdrop W) :
    IsBackdrop (withTowers he hb' W) :=
  isBackdrop_withLines he _ hb' hW

variable {S W : CSIterSpec M (aleph2In M.carrier)}

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then every small
set with the element `∅` describes the coding forcing of arbitrarily late stages of `S`. -/
theorem servesTowers_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (withTowers he hb' W) β) : ServesTowers he hb' S :=
  servesLines_of_sameStage he _ hb' hf hS

/-- If `S` uses the iterands of the mixed iteration at the stages without a task, then what `W`
supplies occurs at arbitrarily late stages of `S`. -/
theorem cofinally_of_sameStage (hf : ServesFreeStages M b b')
    (hS : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage S (withTowers he hb' W) β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hW : Supplies W Φ) : Cofinally S Φ :=
  cofinally_of_sameStage_lines he _ hb' hf hS hW

/-! ### The last model -/

/-- **A uniformising tower in the last model.** The iteration is proper and new functions are
dominated by old ones, and every small set describes the coding forcing of arbitrarily late stages.
-/
theorem existsUniformisingTowerIn_of_servesTowers (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesTowers he hb' S) (hcode : IsCode e) {B A : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hT : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) B A) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hdom : ∀ f ∈ omegaFunsIn (M.extend _ hG).carrier, ∃ g ∈ omegaFunsIn M.carrier,
      ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n) :
    ExistsUniformisingTowerIn (M.extend _ hG).carrier := by
  refine existsUniformisingTowerIn_of_separates (B₀ := B) (A₀ := A) ?_
    (subset_genericExtension _ hG.one_mem hB) (h1.symm ▸ hT.extend_of_dominated hdom)
  unfold SeparatesTowersIn
  rw [h1]
  exact fun B hB A hA Y hY hBK hAK hYI hT ↦
    separates_of_towers he hb' hprop hcc hPs hst hcode hG hB hA hY hBK hAK hYI hT

end TopologyByExample.Forcing.TowerCoding
