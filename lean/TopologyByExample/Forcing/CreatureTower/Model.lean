/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.CreatureTower.Assembly
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts

/-!
# Partners of the posets which split graphs along a tower

We iterate the prolongation of a tower, posets which split graphs along the sets of the tower, and
Miller forcing, with countable support. Miller forcing can be used at the odd stages without a task,
also together with the Souslin trees of the intermediate models. The posets which split graphs exist
over models of GCH.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace CreatureTower

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation CreatureQSet

variable {M : CTM.{u}} {b k : ZFSet.{u}}

namespace SplittingAlong

/-- Miller forcing can be used at the odd stages without a task. -/
theorem isPartner_miller : IsPartner (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  localizes := fun _ β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦
    ((supplies_miller_hasLaverProperty β hβ P ho Q h₁ h₂ h₃ K hK H hH).of_subset
      (subset_genericExtension P hK.one_mem)).localizesIn _ _
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees and Miller forcing can be used at the odd stages without a task. -/
theorem isPartner_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    IsPartner (withTrees hb hk (millerIterSpec M)) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) isPartner_miller.pic
  localizes 𝓑 := by
    refine supplies_withTrees hb hk (fun β hβ P ho Q h₁ h₂ h₃ K hK H hH ↦ ?_)
      (isPartner_miller.localizes 𝓑)
    exact CreatureModel.localizesIn_of_slalom (V := (M.extend P hK).carrier)
      (subset_genericExtension P hK.one_mem)
      (supplies_tree_slalom M hk hb β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact isPartner_miller.small γ P hcc hs

/-- The iteration uses the trees at the tagged stages if the bookkeeping gives the empty set at even
stages. -/
theorem usesTrees_iter {D : Params M.carrier} (F : SplittingAlong D) (hb : b ∈ M.carrier)
    (hk : k ∈ M.carrier) {R : CSIterSpec M (aleph2In M.carrier)} (hf : IsFunction b)
    (hbe : ∀ β ∈ evens (aleph2In M.carrier), ∀ x, ZFSet.pair β x ∈ b → x = ∅) :
    UsesTrees hb hk (F.iter hb (withTrees hb hk R)) :=
  usesTrees_of_sameStage hb hk fun β hβ c hc h0 ↦
    (SameStage.mix_right (evens_mem aleph2In_mem) fun he ↦
        ZFSet.notMem_empty _ (hbe β he c hc ▸ h0)).trans
      ((SameStage.mix_right _ fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0).trans
        (.mix_left _ ((mem_tagged hf hβ hc).mpr h0)))

end SplittingAlong

end CreatureTower

/-- Over a model of GCH there are posets which split graphs along the sets of a tower. -/
theorem UniverseProfile.exists_splittingAlong (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ D : CreatureQSet.Params M.carrier, Nonempty (CreatureTower.SplittingAlong D) := by
  obtain ⟨D⟩ := CreatureQSet.exists_params (gchIn_implies_chIn hGCH)
  exact ⟨D, (CreatureTower.treeFacts D).nonempty_splittingAlong⟩

end TopologyByExample.Forcing
