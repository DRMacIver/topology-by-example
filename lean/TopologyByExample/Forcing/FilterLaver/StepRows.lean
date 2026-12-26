/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.FilterLaver.StepAssembly
public import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.CreatureTower.Model
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Universe.Partition

/-!
# Filled sequential families with a `Q`-set and Borel's conjecture

There is a model with an uncountable `Q`-set in which Borel's conjecture holds, `cov(ℳ) = ℵ₁`, the
numbers `𝔰`, `𝔟` and `non(ℳ)` are larger, and every sequential family of `ℵ₁` sets of natural
numbers has an infinite pseudo-intersection. Souslin trees can exist or not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

namespace FilterLaver.Iteration

open PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration ProperPreservation
open CreatureTower SplittingAlong
open CreatureQSet hiding Avoiding tower

/-- The properties of the last model for one choice of the iterands at the free stages. -/
private theorem realised (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨W, hW, hWS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F⟩ := (treeFacts D).nonempty_splittingAlong
  obtain ⟨c, hc, hcl, hcs⟩ := exists_stationary_book hGCH (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨J, hJ, hJc⟩ := exists_isCoding M.carrier
  obtain ⟨b, hb, hbf, hbs, hbe⟩ := exists_oddBook_empty hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hf := isFunction_of_isFunc hbf
  have hE := evens_mem (aleph2In_mem (M := M.carrier))
  have hne : (aleph1In M.carrier).Nonempty :=
    ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  have hA := isEvenPart_fillSpec aleph1In_mem hne hJ hJc hc hE hcl
  have key {T : CSIterSpec M (aleph2In M.carrier)} (hT : IsPartner T) {G : Set ZFSet.{u}}
      (hG : IsGeneric (csIterPoset M (iter (fillSpec hE aleph1In_mem hne hJ hJc hc) F hb T)
        (ZFSet.mem_insert _ _)) G)
      (hs : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
      ∃ N : CTM.{u}, (withQSet false true true false true true false sh).Holds N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier := by
    obtain ⟨hQ, hB, hcov, hn, hbd, hsp, hcc, -⟩ := last_model hb hA hT hGCH hbf hbs hG
    have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
    have h0 := Bool.false_ne_true
    have hV : InvariantValues (M.extend _ hG).carrier false true true false true true false :=
      ⟨iff_of_false h0 hsp, iff_of_true rfl hbd, iff_of_true rfl hd,
        iff_of_false h0 (not_not_intro hcov), iff_of_true rfl hn, iff_of_true rfl hB,
        iff_of_false h0 (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩
    exact ⟨M.extend _ hG, hV.holds_withQSet hcc hQ
      (towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov) hs, hcc,
      sequentialFamiliesFilledIn_mix hCH hE hne hJ hJc hc hcl hcs (hT.pic_odd hb)
        (small_conditions hb hA hT hCH) hG⟩
  cases sh with
  | false =>
    have hT := isPartner_miller (M := M)
    obtain ⟨G, hG, -⟩ := Forcing.exists_generic M (csIterPoset M
      (iter (fillSpec hE aleph1In_mem hne hJ hJc hc) F hb (millerIterSpec M))
        (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    exact key hT hG (iff_of_false Bool.false_ne_true (not_not_intro
      ⟨W, subset_genericExtension _ hG.one_mem hW, preserves_souslin hb hA hT
        (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N) hG hW hWS⟩))
  | true =>
    have hT := isPartner_trees hb hk
    obtain ⟨G, hG, -⟩ := Forcing.exists_generic M (csIterPoset M
      (iter (fillSpec hE aleph1In_mem hne hJ hJc hc) F hb (withTrees hb hk (millerIterSpec M)))
        (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    refine key hT hG (iff_of_true rfl ?_)
    refine not_existsBinarySouslinTreeIn_of_trees hb hk hkf (allPic hb hA hT) hCH
      (small_conditions hb hA hT hCH) (fun β hβ x hx h0 K hK ↦ ?_) hbf (fun x hx α hα ↦ ?_) hG
    · have he : β ∉ evens (aleph2In M.carrier) := fun he ↦
        ZFSet.notMem_empty _ (hbe β he x hx ▸ h0)
      have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hx).mp h).2 h0
      have ht : β ∈ tagged M b := (mem_tagged hf hβ hx).mpr h0
      refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [iter, oddSpec, withTrees, mix, ite_eq_right he, ite_eq_right hs,
            ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [iter, oddSpec, withTrees, mix, ite_eq_right he, ite_eq_right hs,
            ite_eq_left ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [iter, oddSpec, withTrees, mix, ite_eq_right he, ite_eq_right hs,
            ite_eq_left ht]
          rfl)
    · obtain ⟨β, hβ, hαβ, -, h⟩ := hbs x hx α hα
      exact ⟨β, hβ, hαβ, h⟩

end FilterLaver.Iteration

/-- **Filled sequential families with a `Q`-set, Borel's conjecture and a Souslin tree.** In one
model `cov(ℳ) = ℵ₁`, the numbers `𝔰`, `𝔟`, `𝔡`, `non(ℳ)` are larger than `ℵ₁`, Borel's conjecture
holds, there are an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`, and all sequential families
of `ℵ₁` sets of natural numbers have infinite pseudo-intersections. -/
theorem realised_borel_qset_tree_filled : ∃ N : CTM.{u},
    (withQSet false true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier :=
  FilterLaver.Iteration.realised false

/-- **Filled sequential families with a `Q`-set, Borel's conjecture and no Souslin trees.** In one
model `cov(ℳ) = ℵ₁`, the numbers `𝔰`, `𝔟`, `𝔡`, `non(ℳ)` are larger than `ℵ₁`, Borel's conjecture
holds, there is an uncountable `Q`-set and there are no Souslin trees, `𝔠 = ℵ₂`, and all sequential
families of `ℵ₁` sets of natural numbers have infinite pseudo-intersections. -/
theorem realised_borel_qset_noTree_filled : ∃ N : CTM.{u},
    (withQSet false true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier :=
  FilterLaver.Iteration.realised true

assert_standard_axioms realised_borel_qset_tree_filled
assert_standard_axioms realised_borel_qset_noTree_filled

end TopologyByExample.Forcing
