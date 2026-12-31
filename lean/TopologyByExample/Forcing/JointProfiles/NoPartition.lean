/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.Reaping
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Iterations with a Souslin tree and their profiles

The countable support iterations of length `ω₂` of filter Miller forcing and of the forcing with
promises, over a model of the diamond principle, keep the Souslin trees of the ground model. The
theorems give the ground model, the generic filter and the last model, with either value of
`2^ℵ₁ > 𝔠`, together.

In the iterations of the forcing with promises the ground model satisfies `2^ℵ₁ > ℵ₂`, and the last
step for `2^ℵ₁ = 𝔠` is a collapse. If no wide trees are used, the extension has the slalom property
over the ground model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing PartitionForcing.Different PartitionPromise
  UniverseProfile

/-- **The filter Miller model with its profile.** The model `N` is obtained by a last step from the
extension of `M` by the iteration of filter Miller forcing. -/
theorem exists_filterMiller_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (FilterMiller.iterPoset M) G) (N : CTM.{u}),
      IsGround M.carrier power ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power false false true false true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (FilterMiller.iterPoset M) (ForcingPoset.one_mem_P _)
  have hCH := hM.ch
  have hc := FilterMiller.continuumEqAleph2In M hG hCH
  have hr : MillerReapingIn (M.extend _ hG).carrier := FilterMiller.iter_reaping M hCH hG
  have hs := FilterMiller.not_splittingNumberEqAleph1In M hG hCH
  obtain ⟨N, hN, h⟩ := exists_withTree_of_iteration hM (S := FilterMiller.iterSpec M)
    FilterMiller.supplies_isPicIn.stage (fun _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ FilterMiller.iter_souslin M hT hTS hG) hc
    (.of_reaping hs hr) (by simp) (by simp)
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

/-- An iteration over a ground model with `2^ℵ₁ > ℵ₂` which keeps a Souslin tree gives both profiles
with a Souslin tree. -/
private theorem exists_tree_of_iteration (power : Bool) {s b d c n B P : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier true) {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hv : InvariantValues (M.extend _ hG).carrier s b d c n B P) :
    ∃ N, LastStep (M.extend _ hG) N ∧ NoNewAleph1Sequences (M.extend _ hG).carrier N.carrier ∧
      (withTree power s b d c n B P).Holds N.carrier := by
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact exists_withTree_noNewAleph1Sequences power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT T hTM hTS⟩ hc

/-- **Small invariants without partitions, with a Souslin tree and the profile.** The model `N` is
obtained by a last step from the extension of `M` by the iteration of the forcing with promises,
which has the slalom property over `M`. The last step adds no sequences of length `ω₁`. -/
theorem exists_noPartition_tree_preserving (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (promiseSpec M aleph2In_mem isOrdinal_aleph2In) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ Slalom M.carrier (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      NoNewAleph1Sequences (M.extend _ hG).carrier N.carrier ∧
      (withTree power true false false false false false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (promiseSpec M hκ ho) := (supplies_promise_isPicIn M hκ ho).stage
  have hFD := (supplies_promise_finitelyDecisive M hκ ho).stage
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (promiseSpec M hκ ho)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsl := slalom_iteration hFD _ (ZFSet.mem_insert _ _) G hG
  have hc := hAll.continuumEqAleph2In hCH hG fun α hα ↦ ⟨α, hα, fun _ h ↦ h, fun hβ K hK ↦
    (supplies_promise_addsReal M hκ ho).stage α hβ K hK⟩
  obtain ⟨N, hN, hWN, h⟩ := exists_tree_of_iteration power hM hAll hG
    (fun T hT hTS ↦ souslin_iteration hFD hT hTS _ (ZFSet.mem_insert _ _) G hG) hc
    (.of_dominating (hsl.dominatingNumberEqAleph1In hsub hCH h1)
      (iff_of_false Bool.false_ne_true
        (not_not_intro (hsl.meagreUniformityEqAleph1In hsub hCH h1)))
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        ((promiseStages_promiseSpec hκ ho).avoiding hCH hAll hG))))
  exact ⟨M, G, hG, N, hM, hsl, hc, hN, hWN, h⟩

/-- The slalom extension and the two possible power sets, with a Souslin tree. -/
theorem exists_noPartition_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (promiseSpec M aleph2In_mem isOrdinal_aleph2In) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ Slalom M.carrier (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧ LastStep (M.extend _ hG) N ∧
      (withTree power true false false false false false false).Holds N.carrier := by
  obtain ⟨M, G, hG, N, hM, hsl, hc, hN, -, h⟩ := exists_noPartition_tree_preserving.{u} power
  exact ⟨M, G, hG, N, hM, hsl, hc, hN, h⟩

/-- **`𝔡 = ℵ₁ < non(ℳ)` without partitions, with a Souslin tree and the profile.** The model `N` is
obtained by a last step from the extension of `M` by the iteration which alternates the forcing
with promises with wide trees. -/
theorem exists_noPartition_uniformity_tree (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M
        (alternate (promiseSpec M aleph2In_mem isOrdinal_aleph2In)
          (wideSpec M aleph2In_mem isOrdinal_aleph2In)) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      IsGround M.carrier true ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      LastStep (M.extend _ hG) N ∧
      (withTree power true false false false true false false).Holds N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (alternate (promiseSpec M hκ ho) (wideSpec M hκ ho)) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (promiseSpec M hκ ho)
    (wideSpec M hκ ho)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left
  obtain ⟨N, hN, -, h⟩ := exists_tree_of_iteration power hM hAll hG
    (fun T hT hTS ↦ souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
      alternate_stage ((supplies_promise_finitelyDecisive M hκ ho).mono
          fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
        (supplies_wide_preservesSouslin M hκ ho) hγ hK H hH T
        (subset_genericExtension _ hK.one_mem hT)) hT hTS _ (ZFSet.mem_insert _ _) G hG) hc
    (.of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_promise_givesBounding M hκ ho) (supplies_wide_givesBounding M hκ ho) hG)
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (supplies_wide_makesMeagre M hκ ho).cofinally_right))
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding
        ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG))))
  exact ⟨M, G, hG, N, hM, hc, hN, h⟩

end TopologyByExample.Forcing
