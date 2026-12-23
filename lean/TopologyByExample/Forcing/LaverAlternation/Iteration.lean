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
    F.IsLocalizing (withTrees hb hk (laverIterSpec M)) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) (isLocalizing_laver F).pic
  localizes := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦ ?_)
      (isLocalizing_laver F).localizes
    exact localizesIn_of_slalom (V := (M.extend P hK).carrier)
      (subset_genericExtension P hK.one_mem)
      (supplies_tree_slalom M hk hb β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact (isLocalizing_laver F).small γ P hcc hs

variable {F} {T : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration of splitting posets and suitable iterands is of the required kind if Laver forcing
is used at the stages where the bookkeeping gives the empty set. -/
private theorem isAlternation (hT : F.IsLocalizing T) (hb : b ∈ M.carrier)
    (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hTI : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q)
    (hTL : ∀ β (hβ : β ∈ aleph2In M.carrier), ZFSet.pair β ∅ ∈ b → ∀ K
      (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M (F.withSplitting hb T) hβ).eval hK =
          laverPoset (M.extend _ hK).carrier) :
    IsAlternation F (F.withSplitting hb T) := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic hb
  have hL : ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ K
      (hK : IsGeneric (csIterPoset M (F.withSplitting hb T) (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M (F.withSplitting hb T) hβ).eval hK =
          laverPoset (M.extend _ hK).carrier := fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    exact ⟨β, hβ, hαβ, hTL β hβ hβb⟩
  refine ⟨hAll, fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
    fun N hN _ _ hd hg _ ↦ .split hd hg rfl) hTI hγ hK _, hL, fun β hβ G hG ↦ hT.avoiding hb hβ hG,
    fun G hG ↦ ?_⟩
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun _ K hK ↦ h K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hc, hp⟩ := hT.last_model_of_not_ch hb hGCH hbf hbs hG fun h ↦
    hn (exists_notMeagre h)
  exact ⟨hQ, hcov, hbd, hd, hn, hc, hp⟩

/-- **The iteration of Laver forcing and splitting posets.** All Souslin trees of the first model
are Souslin trees in the last model. -/
theorem exists_alternation_souslin (hGCH : GCHIn M.carrier) (F : SplittingPoset M) :
    ∃ S, IsAlternation F S ∧ ∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W → ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        IsBinarySouslinTreeIn (M.extend _ hG).carrier W := by
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  have hT := isLocalizing_laver F
  refine ⟨F.withSplitting hb (laverIterSpec M), isAlternation hT hb hGCH hbf hbs
    (supplies_laver.mono fun _ _ h _ ↦ .laver h) (fun β hβ hβb K hK ↦ mix_of_notMem _
      supplies_laver hβ (fun hs ↦ ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl) hK),
    fun W hW hWT G hG ↦ ?_⟩
  exact souslin_iteration_of_step (hT.allPic hb).proper (fun γ hγ K hK H hH hTK ↦
    F.withSplitting_stage hb (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.souslin N hN hd hg)
      (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG

/-- **The iteration of Laver forcing, splitting posets and Souslin trees.** There are no Souslin
trees in the last model. -/
theorem exists_alternation_noSouslin (hGCH : GCHIn M.carrier) (F : SplittingPoset M) :
    ∃ S, IsAlternation F S ∧ ∀ G (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
      ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hT := isLocalizing_laverTrees F hb hk
  refine ⟨F.withSplitting hb (withTrees hb hk (laverIterSpec M)), isAlternation hT hb hGCH hbf hbs
    (supplies_withTrees hb hk ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_)
      (supplies_laver.mono fun _ _ h _ ↦ .laver h)) (fun β hβ hβb K hK ↦ ?_), fun G hG ↦
    not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT.allPic hb) hCH
      (hT.small_conditions hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG⟩
  · by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · exact .tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
        (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
          (hg := hg) h)
    · exact .one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
        (hc := hc) (hg := hg) h)
  · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
    have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
    refine supplies_laver β hβ _ rfl _ ?_ ?_ ?_ K hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_right ht]
        rfl)
  · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
    have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
    refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by
        simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs, ite_eq_left ht]
        rfl)

end TopologyByExample.Forcing.LaverAlternation
