/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Avoid
public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.BoundedQSet.Ground
public import TopologyByExample.Forcing.BoundedQSet.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Cardinals
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.BoundedQSet.Uniformity
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# An uncountable `Q`-set with `𝔡 = non(ℳ) = ℵ₁`

Start with a model of GCH with a Souslin tree. Iterate `ω₂` times with countable support the
forcings which code a set of countable ordinals and the forcings which add a point outside a given
family of closed sets. In the result `𝔡 = non(ℳ) = ℵ₁ < 𝔠 = 2^ℵ₁ = ℵ₂`, there are an uncountable
`Q`-set and a Souslin tree, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace BoundedQSet

open TransitiveModel PartitionForcing ProperIteration PartitionForcing.Different

/-- The forcings for the tasks can also be used at the stages without a task. -/
theorem isBackdrop_spec {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}}
    (hb : b ∈ M.carrier) : IsBackdrop (spec M D hb) where
  pic := supplies_task_isPicIn D hb
  bounding := supplies_task_givesBounding D hb
  small := fun _ _ ↦ mixData_small M D

/-- A model with an uncountable `Q`-set and a Souslin tree in which point-countable families of
closed sets omit points, with `𝔡 = non(ℳ) = ℵ₁` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_qSet :
    ∃ N : CTM.{u}, ExistsQSetIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨B, A, e, S⟩ := exists_setting hCH
  let D : Ground M.carrier := ⟨B, A, e, S.memB, S.memA, S.meme⟩
  have hT : IsBackdrop (spec M D hb) := isBackdrop_spec D hb
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (withTasks D hb (spec M D hb)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hQ, ha, hc, hp, hd⟩ := hT.last_model D hb S hGCH hbf hbs hG
  have hAll := hT.allPic D hb
  have hsub := subset_genericExtension _ hG.one_mem
  have hs := slalom_iteration_of_proper hAll.proper (fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_slalom D hb) (supplies_task_slalom D hb) hγ hK H hH) _
      (ZFSet.mem_insert _ _) G hG
  have hWS := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH hTK ↦
    withTasks_stage D hb (supplies_task_preservesSouslin D hb)
      (supplies_task_preservesSouslin D hb) hγ hK H hH W
        (subset_genericExtension _ hK.one_mem hW) hTK) hW hWT _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, hQ, ⟨W, hsub hW, hWS⟩, ha, hc, hp, hd,
    hs.meagreUniformityEqAleph1In hsub hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)⟩

end BoundedQSet

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁` with `2^ℵ₁ = 𝔠 > ℵ₁`, there are an uncountable `Q`-set and a
Souslin tree, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_qSet_noPartition :
    (withQSet true false false false false false false false).Realised.{u} := by
  obtain ⟨M, hQ, hT, ha, hc, hp, hd, hn⟩ := BoundedQSet.exists_ctm_qSet.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := BoundedQSet.not_closedPartitionIn_of_avoiding ha
  refine realised_withQSet M ?_ (by simp [hT]) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb)
  constructor <;> simp [withQSet, withTree, *]

open TransitiveModel ProperIteration BoundedQSet PartitionForcing PartitionForcing.Different in
/-- The uniformity of the meagre ideal after an iteration in which all iterands have the slalom
property, or in which the reals of earlier models become meagre at arbitrarily late stages. -/
theorem uniformity_iff {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hCH : CHIn M.carrier) (n : Bool)
    (h : if n then Cofinally S MakesMeagre else
      ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
        (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
        Slalom (M.extend _ hK).carrier ((M.extend _ hK).extend _ hH).carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  cases n
  · have hs := slalom_iteration_of_proper hAll.proper h _ (ZFSet.mem_insert _ _) G hG
    exact iff_of_false Bool.false_ne_true (not_not_intro (hs.meagreUniformityEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)))
  · exact iff_of_true rfl (hAll.not_meagreUniformity hCH hG h)

end UniverseProfile

end TopologyByExample.Forcing
