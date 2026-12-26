/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureModel.Iteration
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals

/-!
# Laver forcing together with splitting posets

We iterate splitting posets and Laver forcing with countable support, as given by a bookkeeping
function. In the last model there is an uncountable `Q`-set, `cov(ℳ) = ℵ₁` and
`𝔟 = 𝔠 = 2^ℵ₁ = ℵ₂`. Each Souslin tree of the first model is still a Souslin tree. If in addition
the Souslin trees of the intermediate models are used as iterands, then there are no Souslin trees
in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverAlternation

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation CreatureModel
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} (F : SplittingPoset M) {b k : ZFSet.{u}}

/-- The posets used in the iteration: Laver forcing, the splitting posets, Souslin trees, and the
poset with one condition. -/
inductive IsIterand (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) (Q : ForcingPoset N.carrier) : Prop
  | laver (h : Q = laverPoset N.carrier)
  | split {d g : ZFSet.{u}} (hd : d ∈ N.carrier) (hg : g ∈ N.carrier)
      (h : Q = F.E.poset N.carrier hN hd hg)
  | tree {T : ZFSet.{u}} (hT : T ∈ N.carrier) (hTS : IsBinarySouslinTreeIn N.carrier T)
      (h : Q = b3SouslinTreePoset T hT hTS)
  | one (h : Q = onePoset N.carrier)

/-- The properties of the last model of the iteration. -/
structure LastModel (N : CTM.{u}) : Prop where
  qSet : ExistsQSetIn N.carrier
  covering : MeagreCoveringEqAleph1In N.carrier
  not_bounding : ¬BoundingNumberEqAleph1In N.carrier
  not_dominating : ¬DominatingNumberEqAleph1In N.carrier
  not_uniformity : ¬MeagreUniformityEqAleph1In N.carrier
  continuum : ContinuumEqAleph2In N.carrier
  power : PowerAleph1EqContinuumIn N.carrier

/-- An iteration of length `ω₂` of Laver forcing, splitting posets and Souslin trees, in which
Laver forcing is used arbitrarily late. -/
structure IsAlternation (S : CSIterSpec M (aleph2In M.carrier)) : Prop where
  allPic : AllPic S
  stage : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      IsIterand F (M.extend _ hK) (subset_genericExtension _ hK.one_mem)
        ((csIterStageQ M S hγ).eval hK)
  laver : ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = laverPoset (M.extend _ hK).carrier
  avoiding : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) G
    (hG : IsGeneric (csIterPoset M S hβ) G),
      CreatureQSet.Avoiding (M.extend _ hG).carrier F.s' F.x
  last : ∀ G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G), LastModel (M.extend _ hG)

/-- Laver forcing can be used at the stages without a task. -/
theorem isLocalizing_laver : F.IsLocalizing (laverIterSpec M) where
  pic := supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  localizes β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    ((supplies_laver_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  small _ _ hcc hs _ hτ := small_niceName hcc hs hτ

/-- Souslin trees and Laver forcing can be used at the stages without a task. -/
theorem isLocalizing_laverTrees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    F.IsLocalizing (withTrees hb hk (laverIterSpec M)) :=
  isLocalizing_withTrees hb hk (isLocalizing_laver F)

variable {F} {T : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration of splitting posets and suitable iterands is of the required kind if Laver forcing
is used at the stages where the bookkeeping gives the empty set. -/
private theorem isAlternation (hT : F.IsLocalizing T) (hb : b ∈ M.carrier)
    (hGCH : GCHIn M.carrier) (hB : IsBookkeeping M b)
    (hTI : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q)
    (hTL : UsesAtEmpty b T (laverIterSpec M)) :
    IsAlternation F (F.withSplitting hb T) := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic hb
  have hL : ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ K
      (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M (F.withSplitting hb T) hβ).eval hK =
          laverPoset (M.extend _ hK).carrier := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 ∅ small_empty α hα
    exact ⟨β, hβ, hαβ, fun K hK ↦
      ((sameStage_withSplitting hb hB hβ hβb).trans (hTL β hβ hβb)).stage supplies_laver hβ hK⟩
  refine ⟨hAll, fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
    fun N hN _ _ hd hg _ ↦ .split hd hg rfl) hTI hγ hK _, hL, fun β hβ G hG ↦ hT.avoiding hb hβ hG,
    fun G hG ↦ ?_⟩
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun _ K hK ↦ h K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hB.1 hB.2 hG fun h ↦
    hn (exists_notMeagre h)
  exact ⟨hQ, hcov, hbd, hd, hn, hc, hp⟩

/-- **The iteration of Laver forcing and splitting posets.** All Souslin trees of the first model
are Souslin trees in the last model. -/
theorem isAlternation_laver (hGCH : GCHIn M.carrier) (F : SplittingPoset M) (hb : b ∈ M.carrier)
    (hB : IsBookkeeping M b) : IsAlternation F (F.withSplitting hb (laverIterSpec M)) ∧
      ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W → ∀ G
        (hG : IsGeneric (csIterPoset M (F.withSplitting hb (laverIterSpec M))
          (ZFSet.mem_insert _ _)) G), IsBinarySouslinTreeIn (M.extend _ hG).carrier W := by
  have hT := isLocalizing_laver F
  refine ⟨isAlternation hT hb hGCH hB (supplies_laver.mono fun _ _ h _ ↦ .laver h)
    fun _ _ _ ↦ .refl _ _, fun W hW hWT G hG ↦ ?_⟩
  exact souslin_iteration_of_step (hT.allPic hb).proper (fun γ hγ K hK H hH hTK ↦
    F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG

/-- **The iteration of Laver forcing, splitting posets and Souslin trees.** There are no Souslin
trees in the last model. -/
theorem isAlternation_laverTrees (hGCH : GCHIn M.carrier) (F : SplittingPoset M)
    (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hB : IsBookkeeping M b) :
    IsAlternation F (F.withSplitting hb (withTrees hb hk (laverIterSpec M))) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M (F.withSplitting hb (withTrees hb hk (laverIterSpec M)))
        (ZFSet.mem_insert _ _)) G), ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hT := isLocalizing_laverTrees F hb hk
  have hCH := gchIn_implies_chIn hGCH
  refine ⟨isAlternation hT hb hGCH hB (supplies_withTrees hb hk
    ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_)
      (supplies_laver.mono fun _ _ h _ ↦ .laver h)) fun _ ↦ sameStage_withTrees hb hk hB,
    fun G hG ↦ not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
      (hT.small_conditions hb hCH) (usesTrees_mix hb hk (isFunction_of_isFunc hB.1)) hB.1 hB.2 hG⟩
  by_cases h : IsTask N.carrier (aleph1In M.carrier)
      (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
  · exact .tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
      (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
        (hg := hg) h)
  · exact .one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
      (hc := hc) (hg := hg) h)

/-- There is an iteration of Laver forcing and splitting posets which keeps all Souslin trees of the
first model. -/
theorem exists_alternation_souslin (hGCH : GCHIn M.carrier) (F : SplittingPoset M) :
    ∃ S, IsAlternation F S ∧ ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W → ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        IsBinarySouslinTreeIn (M.extend _ hG).carrier W :=
  let ⟨_, hb, hB⟩ := PartitionForcing.exists_book hGCH
  ⟨_, isAlternation_laver hGCH F hb hB⟩

/-- There is an iteration of Laver forcing, splitting posets and Souslin trees with no Souslin trees
in the last model. -/
theorem exists_alternation_noSouslin (hGCH : GCHIn M.carrier) (F : SplittingPoset M) :
    ∃ S, IsAlternation F S ∧ ∀ G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  let ⟨_, hb, hB⟩ := PartitionForcing.exists_book hGCH
  let ⟨_, hk, hkf⟩ := exists_digitCode M.carrier
  ⟨_, isAlternation_laverTrees hGCH F hb hk hkf hB⟩

end TopologyByExample.Forcing.LaverAlternation
