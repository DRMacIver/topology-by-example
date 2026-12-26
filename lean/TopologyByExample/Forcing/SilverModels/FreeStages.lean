/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.SilverModels.Models
public import TopologyByExample.Forcing.SilverModels.Described
import TopologyByExample.Forcing.CreatureModel.LocalTests
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.CreatureTower.Book
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# Two iterands at the stages without a task

In the iterations which give an uncountable `Q`-set the splitting posets are used at the stages with
a task, and another iteration is used at the stages without a task. We choose a bookkeeping function
which gives the empty set at all even stages. Since it also gives the empty set at arbitrarily late
odd stages, two iterands can alternate at the stages without a task, and both are used at
arbitrarily late stages. This also holds if the trees given by the bookkeeping function are used.

We show that Silver forcing can be used in this way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-! ### Stages at which two iterations agree -/

/-- The iterations `S` and `R` use the same names at the stage `β`. -/
structure SameStage (S R : CSIterSpec M (aleph2In M.carrier)) (β : ZFSet.{u}) : Prop where
  qp : S.stageQP β = R.stageQP β
  qle : S.stageQle β = R.stageQle β
  qone : S.stageQone β = R.stageQone β

namespace SameStage

variable {S R T : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}

/-- Agreement of iterations at a stage is transitive. -/
theorem trans (h : SameStage S R β) (h' : SameStage R T β) : SameStage S T β :=
  ⟨h.qp.trans h'.qp, h.qle.trans h'.qle, h.qone.trans h'.qone⟩

/-- The mixed iteration agrees with the first one on the set. -/
theorem mix_left {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : β ∈ s) : SameStage (mix S R hs) S β := by
  constructor <;> simp only [mix, ite_eq_left h]

/-- The mixed iteration agrees with the second one outside the set. -/
theorem mix_right {s : ZFSet.{u}} (hs : s ∈ M.carrier) (h : β ∉ s) :
    SameStage (mix S R hs) R β := by
  constructor <;> simp only [mix, ite_eq_right h]

/-- What `R` supplies holds at the stages at which `S` agrees with `R`. -/
theorem stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : SameStage S R β)
    (hR : Supplies R Φ) (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) :=
  hR β hβ _ rfl _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) K hK

end SameStage

/-! ### Bookkeeping -/

/-- The bookkeeping function gives the empty set at even stages, and at arbitrarily late odd
stages. -/
structure SplitsFreeStages (M : CTM.{u}) (b : ZFSet.{u}) : Prop where
  even : ∀ β ∈ evens (aleph2In M.carrier), β ∈ aleph2In M.carrier → ZFSet.pair β ∅ ∈ b
  odd : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
    β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β ∅ ∈ b

/-- Over a model of GCH there is a bookkeeping function which gives the empty set at even stages and
at arbitrarily late odd stages. -/
theorem exists_splitsFreeStages (hGCH : GCHIn M.carrier) :
    ∃ b ∈ M.carrier, IsBookkeeping M b ∧ SplitsFreeStages M b := by
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := CreatureTower.exists_oddBook_empty hGCH
  refine ⟨b, hb, ⟨hbf, fun x hx α hα ↦ ?_⟩, fun β he hβ ↦ ?_, fun α hα ↦ hbs ∅ small_empty α hα⟩
  · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
    exact ⟨β, hβ, hαβ, h⟩
  · obtain ⟨x, hx, -⟩ := hbf.2 β hβ
    exact hbe β he x hx ▸ hx

section Cofinally

variable {F : SplittingPoset M} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
  {A B R : CSIterSpec M (aleph2In M.carrier)} {β : ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- At a stage with the empty set as its value the iterands of `R` are used. -/
theorem sameStage_withSplitting (hB : IsBookkeeping M b) (hβ : β ∈ aleph2In M.carrier)
    (h : ZFSet.pair β ∅ ∈ b) : SameStage (F.withSplitting hb R) R β :=
  .mix_right _ fun hs ↦ ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl

/-- At a stage with the empty set as its value the trees are not used. -/
theorem sameStage_withTrees (hB : IsBookkeeping M b) (hβ : β ∈ aleph2In M.carrier)
    (h : ZFSet.pair β ∅ ∈ b) : SameStage (withTrees hb hk R) R β :=
  .mix_right _ fun hs ↦
    ZFSet.notMem_empty _ ((mem_tagged (isFunction_of_isFunc hB.1) hβ h).mp hs)

/-- If `S` agrees with the alternating iteration at the stages without a task, then both iterands
are used at arbitrarily late stages. -/
theorem SplitsFreeStages.cofinally {S : CSIterSpec M (aleph2In M.carrier)}
    (hB : SplitsFreeStages M b) (h : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage S (alternate A B) β) :
    (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies A Φ → Cofinally S Φ) ∧
      ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies B Φ → Cofinally S Φ := by
  constructor
  · intro Φ hA α hα
    obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦
      ((h β hβ (hB.even β he hβ)).trans (.mix_left _ he)).stage hA hβ hK⟩
  · intro Φ hA α hα
    obtain ⟨β, hβ, hαβ, he, h0⟩ := hB.odd α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦
      ((h β hβ h0).trans (.mix_right _ he)).stage hA hβ hK⟩

end Cofinally

/-! ### Iterands which can be used together with splitting posets -/

section Partners

variable {F : SplittingPoset M} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
  {A B : CSIterSpec M (aleph2In M.carrier)}

/-- Two iterations can alternate at the stages without a task. -/
theorem isLocalizing_alternate (hA : F.IsLocalizing A) (hB : F.IsLocalizing B) :
    F.IsLocalizing (alternate A B) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  localizes := CreatureTower.supplies_mix _ hA.localizes hB.localizes
  small γ P hcc hs := by
    by_cases h : γ ∈ evens (aleph2In M.carrier)
    · simp only [alternate, mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [alternate, mix, ite_eq_right h]
      exact hB.small γ P hcc hs

/-- Souslin trees can be used together with an iteration at the stages without a task. -/
theorem isLocalizing_withTrees (hA : F.IsLocalizing A) : F.IsLocalizing (withTrees hb hk A) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hA.pic
  localizes := supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (supplies_tree_slalom M hk hb β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _) hA.localizes
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact hA.small γ P hcc hs

/-- Two partners of the splitting posets can alternate. -/
theorem isPartner_alternate (hA : F.IsPartner A) (hB : F.IsPartner B) :
    F.IsPartner (alternate A B) where
  toIsLocalizing := isLocalizing_alternate hA.toIsLocalizing hB.toIsLocalizing
  rows p hpM hp := CreatureTower.supplies_mix _ (hA.rows p hpM hp) (hB.rows p hpM hp)

/-- Souslin trees can be used together with a partner of the splitting posets. -/
theorem isPartner_withTrees (hA : F.IsPartner A) : F.IsPartner (withTrees hb hk A) where
  toIsLocalizing := isLocalizing_withTrees hb hk hA.toIsLocalizing
  rows p hpM hp := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ ?_) (hA.rows p hpM hp)
    exact rowPreservingOn_intervals (supplies_tree_isPicIn M hk hb β hβ P ho Q h₁ h₂ h₃ K hK).proper
      (supplies_tree_givesBounding M hk hb β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp

/-- Two companions of the splitting posets can alternate. -/
theorem isCompanion_alternate (hA : FiniteNorm.IsCompanion F A)
    (hB : FiniteNorm.IsCompanion F B) : FiniteNorm.IsCompanion F (alternate A B) where
  toIsLocalizing := isLocalizing_alternate hA.toIsLocalizing hB.toIsLocalizing
  almostBounding := CreatureTower.supplies_mix _ hA.almostBounding hB.almostBounding

/-- Souslin trees can be used together with a companion of the splitting posets. -/
theorem isCompanion_withTrees (hA : FiniteNorm.IsCompanion F A) :
    FiniteNorm.IsCompanion F (withTrees hb hk A) where
  toIsLocalizing := isLocalizing_withTrees hb hk hA.toIsLocalizing
  almostBounding := supplies_withTrees hb hk
    ((supplies_tree_givesBounding M hk hb).mono fun _ _ ↦ .of_givesBounding) hA.almostBounding

end Partners

/-! ### Silver forcing -/

namespace Silver

/-- The iterand is finitely decisive. -/
theorem supplies_niceSilver_finitelyDecisive :
    Supplies (niceSilver M) fun N Q ↦ FinitelyDecisive N.carrier Q :=
  supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ silver_finitelyDecisive h

/-- The iterand gives bounding extensions. -/
theorem supplies_niceSilver_givesBounding : Supplies (niceSilver M) GivesBounding :=
  supplies_niceSilver_finitelyDecisive.mono fun _ _ ↦ givesBounding_of_finitelyDecisive

/-- The iterand preserves Souslin trees. -/
theorem supplies_niceSilver_preservesSouslin : Supplies (niceSilver M) PreservesSouslin :=
  supplies_niceSilver_finitelyDecisive.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive

/-- The iterand splits the infinite sets of the previous model. -/
theorem supplies_niceSilver_addsSplitting : Supplies (niceSilver M) AddsSplitting :=
  supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ addsSplitting_silver h

variable (F : SplittingPoset M)

/-- Silver forcing can be used together with splitting posets. -/
theorem isPartner_silver : F.IsPartner (niceSilver M) where
  pic := supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h
  localizes β hβ P ho Q h₁ h₂ h₃ K hK _ hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      ((supplies_niceSilver_finitelyDecisive β hβ P ho Q h₁ h₂ h₃ K hK).slalom hH) _ _
  small := niceSilver_small
  rows _ hpM hp := fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    rowPreservingOn_intervals
      (supplies_niceSilver_finitelyDecisive β hβ P ho Q h₁ h₂ h₃ K hK).isProper
      (supplies_niceSilver_givesBounding β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp

/-- Silver forcing can be used together with splitting posets and iterands which add unsplit
reals. -/
theorem isCompanion_silver : FiniteNorm.IsCompanion F (niceSilver M) where
  toIsLocalizing := (isPartner_silver F).toIsLocalizing
  almostBounding := supplies_niceSilver_givesBounding.mono fun _ _ ↦ .of_givesBounding

end Silver

end TopologyByExample.Forcing
