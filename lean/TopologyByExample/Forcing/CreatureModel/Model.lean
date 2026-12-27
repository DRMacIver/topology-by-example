/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureModel.Iteration
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin

/-!
# Partners of the splitting posets

We iterate splitting posets and Miller forcing with countable support. Miller forcing can be used at
the stages without a task, also together with the Souslin trees of the intermediate models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation CreatureQSet

variable {M : CTM.{u}} (F : SplittingPoset M) {b k : ZFSet.{u}}

/-- The slalom property gives localization for all classes. -/
theorem localizesIn_of_slalom {M V W : Set ZFSet.{u}} [TransitiveModel M]
    (hMV : M ⊆ V) (h : Slalom V W) (𝒲 : WidthClass M) (𝓑 : (ℕ → ℕ) → Prop) :
    LocalizesIn 𝒲 𝓑 V W := by
  intro c γ hc hg h1 _ X hX _ _ _ _ f hf hfun _
  exact h c γ ⟨hMV hc.mem, hc.func, hc.val⟩ hg h1 X (hMV hX) f hf hfun

/-- Miller forcing can be used together with splitting posets. -/
theorem isPartner_miller : F.IsPartner (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  localizes := by
    intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
    exact ((supplies_miller_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  rows := fun _ _ _ ↦ supplies_miller.mono fun _ _ h ↦ h ▸
    RowHitting.RowPreservingFor.on (RowHitting.rowPreserving_miller _)
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees can be used together with an iteration at the stages without a task. -/
theorem _root_.TopologyByExample.Forcing.isLocalizing_withTrees {F : SplittingPoset M}
    (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : F.IsLocalizing A) :
    F.IsLocalizing (withTrees hb hk A) where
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

/-- Souslin trees can be used together with a partner of the splitting posets. -/
theorem _root_.TopologyByExample.Forcing.isPartner_withTrees {F : SplittingPoset M}
    (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) {A : CSIterSpec M (aleph2In M.carrier)}
    (hA : F.IsPartner A) : F.IsPartner (withTrees hb hk A) where
  toIsLocalizing := isLocalizing_withTrees hb hk hA.toIsLocalizing
  rows p hpM hp := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK ↦ ?_) (hA.rows p hpM hp)
    exact rowPreservingOn_intervals (supplies_tree_isPicIn M hk hb β hβ P ho Q h₁ h₂ h₃ K hK).proper
      (supplies_tree_givesBounding M hk hb β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp

/-- Souslin trees and Miller forcing can be used together with splitting posets. -/
theorem isPartner_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    F.IsPartner (withTrees hb hk (millerIterSpec M)) :=
  isPartner_withTrees hb hk (isPartner_miller F)

/-- At a stage with the empty set as its value the iterands of `R` are used. -/
theorem _root_.TopologyByExample.Forcing.sameStage_withSplitting {F : SplittingPoset M}
    (hb : b ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)} (hB : IsBookkeeping M b)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
    SameStage (F.withSplitting hb R) R β :=
  sameStage_tasks hb hB hβ h

end TopologyByExample.Forcing.CreatureModel
