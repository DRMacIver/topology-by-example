/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.SilverModels.Described
public import TopologyByExample.Forcing.BranchingTower.Separated
public import TopologyByExample.Forcing.BranchingTower.RandomReal
import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.BranchingTower.Escape

/-!
# The stages of the iteration over a branching tower

Consider the iteration in which the tasks are the coding posets over a branching tower and the
posets destroying a partition into closed sets. The posets for the tasks preserve the rows used for
escaping pairs at each stage with the first uncountable cardinal of the ground model. At the stages
without a task we use random forcing at the stages in a given set and Silver forcing at the others,
if necessary together with Souslin trees.

* `task_keepsEscape`: the posets for the tasks.
* `randomSilver`, `isBackdrop_randomSilver`: random forcing and Silver forcing at the stages without
  a task.
* `withTasks_keepsEscape`: all iterands of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialGluing PartitionForcing.Different BoundedQSet
open TrivialInPowerRows Silver RowHitting PartitionPromise AvoidCoding

variable {M : CTM.{u}} {b k T P : ZFSet.{u}}

/-! ### The posets for the tasks -/

/-- The poset for a task over a separated tower preserves the rows used for escaping pairs. -/
theorem mixPoset_keepsEscape {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) {B A e c g : ZFSet.{u}} (hI : aleph1In V ∈ W)
    (hB : B ∈ W) (hA : A ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W) (hP : P ∈ V)
    (hsep : Separated (aleph1In V) A P) :
    KeepsEscape W (mixPoset W hI hB hA he hc hg) := by
  by_cases h : ∅ ∈ c
  · rw [mixPoset_code h]
    have key {I : ZFSet.{u}} (hI : I ∈ W) (he' : aleph1In W = I) {Y : ZFSet.{u}} (hY : Y ∈ W) :
        KeepsEscape W (codePoset W hI hB hA he hY) := by
      subst he'
      exact codePoset_keepsEscape_of_extension hVW h1 hP hsep
    exact key hI h1 _
  · rw [mixPoset_thin h]
    exact (rowPreserving_of_finitelyDecisive
      (PartitionForcing.thinPoset_finitelyDecisive _ _)).keepsEscape

variable (D : Ground M.carrier) (hb : b ∈ M.carrier)

/-- The iterands for the tasks preserve the rows used for escaping pairs, in the models with the
first uncountable cardinal of the ground model. -/
theorem task_keepsEscape (hP : P ∈ M.carrier) (hsep : Separated (aleph1In M.carrier) D.A P) :
    Supplies (spec M D hb) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → KeepsEscape N.carrier Q := by
  intro β hβ R ho Q h₁ h₂ h₃ K hK h1
  have := (M.extend R hK).model
  rw [eval_eq_stagePoset D hb (TransitiveModel.trans aleph2In_mem hβ) R ho Q h₁ h₂ h₃ hK]
  exact mixPoset_keepsEscape (W := (M.extend R hK).carrier)
    (subset_genericExtension R hK.one_mem) h1 _ _ _ _ _ _ hP hsep

/-- **All iterands preserve the rows used for escaping pairs**, if this holds for the iterands at
the stages without a task and the tower is separated. -/
theorem withTasks_keepsEscape {R : CSIterSpec M (aleph2In M.carrier)} (hR : IsBackdrop R)
    (hRk : Supplies R fun N Q ↦ KeepsEscape N.carrier Q) (hP : P ∈ M.carrier)
    (hsep : Separated (aleph1In M.carrier) D.A P) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withTasks D hb R) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M (withTasks D hb R) hγ).eval hK) :=
  withTasks_stage D hb (Φ := fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → KeepsEscape N.carrier Q)
    (task_keepsEscape D hb hP hsep) (hRk.mono fun _ _ h _ ↦ h) hγ hK
      (iter_aleph1 (hR.allPic D hb).proper _ hK)

/-! ### Random forcing and Silver forcing -/

/-- The iteration which uses random forcing at the stages in `T` and Silver forcing at the
others. -/
noncomputable abbrev randomSilver (hT : T ∈ M.carrier) : CSIterSpec M (aleph2In M.carrier) :=
  mix (randomSpec M) (niceSilver M) hT

/-- Random forcing and Silver forcing can be used at the stages without a task. -/
theorem isBackdrop_randomSilver (hT : T ∈ M.carrier) : IsBackdrop (randomSilver hT) where
  pic := CreatureTower.supplies_mix hT (supplies_random_isPicIn M)
    (supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h)
  bounding := CreatureTower.supplies_mix hT (supplies_random_givesBounding M)
    supplies_niceSilver_givesBounding
  small γ R hcc hs := by
    by_cases h : γ ∈ T
    · simp only [randomSilver, mix, ite_eq_left h]
      exact randomSpec_small M γ R hcc hs
    · simp only [randomSilver, mix, ite_eq_right h]
      exact niceSilver_small γ R hcc hs

/-- Random forcing and Silver forcing preserve the rows used for escaping pairs. -/
theorem randomSilver_keepsEscape (hT : T ∈ M.carrier) :
    Supplies (randomSilver hT) fun N Q ↦ KeepsEscape N.carrier Q :=
  CreatureTower.supplies_mix hT (supplies_random_keepsEscape M)
    (supplies_niceSilver_finitelyDecisive.mono fun _ _ h ↦
      (rowPreserving_of_finitelyDecisive h).keepsEscape)

/-- Random forcing and Silver forcing preserve Souslin trees. -/
theorem randomSilver_preservesSouslin (hT : T ∈ M.carrier) :
    Supplies (randomSilver hT) PreservesSouslin :=
  CreatureTower.supplies_mix hT (supplies_random_preservesSouslin M)
    supplies_niceSilver_preservesSouslin

/-- The decoded Souslin trees preserve the rows used for escaping pairs. -/
theorem withTrees_keepsEscape (hk : k ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)}
    (hR : Supplies R fun N Q ↦ KeepsEscape N.carrier Q) :
    Supplies (withTrees hb hk R) fun N Q ↦ KeepsEscape N.carrier Q :=
  supplies_withTrees hb hk ((supplies_tree_rowPreserving hb hk).mono fun _ _ h ↦ h.keepsEscape) hR

end TopologyByExample.Forcing.BranchingTower
