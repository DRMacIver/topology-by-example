/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.Combinatorics.SouslinTree.Diamond
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate

/-!
# Choosing whether the final model contains a Souslin tree

Leave a Souslin tree of the ground model intact, or insert tree iterands to destroy
every candidate. Both schedules retain all the stages at which the bookkeeping gives
the empty set. The same choice applies to any coding poset with small conditions
satisfying the isomorphism condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open PartitionForcing hiding stagePoset

/-- Iterands which preserve Souslin trees leave a Souslin tree of the ground model. -/
theorem existsSouslinTree_of_stages {M : CTM.{u}} (hM : IsGround M.carrier false)
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesSouslin (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  obtain ⟨W, hW, hWT⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact ⟨W, subset_genericExtension _ hG.one_mem hW, souslin_iteration_of_step hAll.proper
    (fun γ hγ K hK H hH hTK ↦ h γ hγ K hK H hH W (subset_genericExtension _ hK.one_mem hW) hTK)
    hW hWT _ (ZFSet.mem_insert _ _) G hG⟩

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-! ### The iterands at the stages without a task -/

section Fillers

variable {A R S : CSIterSpec M (aleph2In M.carrier)}

/-- If the iterands of `R` are used at the stages with the empty set as value, then they are used at
arbitrarily late stages. -/
theorem UsesAtEmpty.cofinally (h : UsesAtEmpty b S R) (hB : IsBookkeeping M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ) : Cofinally S Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 ∅ small_empty α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦ (h β hβ hβb).stage hR hβ hK⟩

/-- **Iterations with or without Souslin trees.** Suppose that the iterands of `R` can be used at
the stages without a task, also together with Souslin trees, and that no iterand destroys a Souslin
tree. Then there is a generic extension with a Souslin tree, and there is one without Souslin trees
if the trees are used as iterands. In both cases the iterands of `R` are used at the stages with the
empty set as value, and the iterands at the stages without a task have each property shared by the
trees and the iterands of `R`. The argument `sh` chooses between the two iterations. -/
theorem exists_filler {P : CSIterSpec M (aleph2In M.carrier) → Prop}
    (hM : IsGround M.carrier false) (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) (hR : P R)
    (hRt : ∀ k (hk : k ∈ M.carrier), P (withTrees hb hk R))
    (hAll : ∀ T, P T → AllPic (mix A T (tasks_mem hb)))
    (hs : ∀ T, P T → (csIterPoset M (mix A T (tasks_mem hb)) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier)
    (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M (mix A R (tasks_mem hb)) (ZFSet.mem_insert_of_mem _ hγ)) K),
      PreservesSouslin (M.extend _ hK) ((csIterStageQ M (mix A R (tasks_mem hb)) hγ).eval hK))
    (sh : Bool) :
    ∃ T, P T ∧ UsesAtEmpty b (mix A T (tasks_mem hb)) R ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies R Φ →
        (∀ k (hk : k ∈ M.carrier), Supplies (treeSpec M hk hb) Φ) → Supplies T Φ) ∧
      ∃ G, ∃ hG : IsGeneric (csIterPoset M (mix A T (tasks_mem hb)) (ZFSet.mem_insert _ _)) G,
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  cases sh
  · obtain ⟨G, hG, -⟩ := exists_generic M
      (csIterPoset M (mix A R (tasks_mem hb)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    exact ⟨R, hR, fun _ ↦ sameStage_tasks hb hB, fun _ h _ ↦ h, G, hG,
      iff_of_false Bool.false_ne_true (not_not_intro (existsSouslinTree_of_stages hM (hAll R hR)
        hS hG))⟩
  · obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
    have hT := hRt k hk
    obtain ⟨G, hG, -⟩ := exists_generic M
      (csIterPoset M (mix A (withTrees hb hk R) (tasks_mem hb)) (ZFSet.mem_insert _ _))
      (ForcingPoset.one_mem_P _)
    exact ⟨_, hT, fun _ hβ h ↦ (sameStage_tasks hb hB hβ h).trans
        (sameStage_withTrees hb hk hB hβ h), fun _ h h' ↦ supplies_withTrees hb hk (h' k hk) h, G,
      hG, iff_of_true rfl (not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hAll _ hT) hM.ch
        (hs _ hT) (usesTrees_mix hb hk (isFunction_of_isFunc hB.1)) hB.1 hB.2 hG)⟩

end Fillers

end TopologyByExample.Forcing
