/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# An uncountable `Q`-set with `𝔡 = ℵ₁ < non(ℳ)`

In the iteration for the tasks we use the forcing with wide trees at the stages without a task. It
is bounding, preserves Souslin trees and makes the reals of the preceding model meagre. So in the
last model `𝔡 = ℵ₁ < non(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂`, there are an uncountable `Q`-set and a Souslin tree,
and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing ProperIteration PartitionForcing.Different TreePoset

/-- The iteration with wide trees can be used at the stages without a task. -/
theorem isBackdrop_wide (M : CTM.{u}) :
    IsBackdrop (wideSpec M aleph2In_mem isOrdinal_aleph2In) where
  pic := supplies_wide_isPicIn M _ _
  bounding := supplies_wide_givesBounding M _ _
  small := fun _ _ hcc hs ↦ niceN_small hcc hs (checkN_mem base_mem)
    checkN_base_small.1 checkN_base_small.2

/-- A model with an uncountable `Q`-set and a Souslin tree in which point-countable families of
closed sets omit points, with `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qSet_uniformity :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ ¬MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, C⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let T := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hT : IsBackdrop T := isBackdrop_wide M
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb C hGCH hbf hbs hG
  have hAll := hT.allPic D hb
  have hS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
    withTasks_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_wide_preservesSouslin M _ _) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
  refine ⟨M.extend _ hG, hQ, ⟨W, subset_genericExtension _ hG.one_mem hW, hS⟩, ha, hc, hp, hd,
    hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦
    mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ (fun hs ↦ ?_) hK⟩
  exact ((mem_tasks (isFunction_of_isFunc hbf) hβ hβb).mp hs).1 rfl

end BoundedQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ = 𝔠`, there are an uncountable `Q`-set and a
Souslin tree, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_noPartition_uniformity :
    (withQSet true false false false true false false false).Realised.{u} := by
  obtain ⟨M, hQ, hT, ha, hc, hp, hd, hn⟩ := BoundedQSet.exists_ctm_qSet_uniformity.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := BoundedQSet.not_closedPartitionIn_of_avoiding ha
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
