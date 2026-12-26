/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HittingRows.AvoidIteration
import TopologyByExample.Forcing.SouslinFree.Countable.TreeStep
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.BoundedQSet.Tasks
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Uncountable `Q`-sets from avoiding posets without preservation of hitting sets

The avoiding posets, mixed with the iterands of another iteration `T`, give an uncountable `Q`-set
as soon as the iterands of `T` satisfy the isomorphism condition and the names of its conditions are
small. In contrast to `AvoidCoding.IsTame` we do not ask that `T` preserves the sets which meet all
infinite sets of a countable submodel. So `T` may contain Mathias forcing, and `𝔰` may be large.

* `IsSlight.existsQSetIn`: the `Q`-set.
* `IsSlight.no_souslinTree`: there are no Souslin trees if `T` uses the decoded trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel RowHitting ProperPreservation BoundedQSet AvoidCoding
open ProperIteration hiding iter_aleph1 generic_upTo exists_step upTo
open PartitionForcing hiding stagePoset
open PartitionForcing.Different
open Avoid (Codes)

variable {M : CTM.{u}} {B b : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iterands of the iteration `T` satisfy the isomorphism condition, and the names of its
conditions are small. -/
structure IsSlight (T : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The iterands satisfy the isomorphism condition. -/
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  /-- The names of the conditions are small. -/
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- Tame iterations are slight. -/
theorem _root_.TopologyByExample.Forcing.AvoidCoding.IsTame.isSlight
    {T : CSIterSpec M (aleph2In M.carrier)} (h : IsTame T) : IsSlight T := ⟨h.pic, h.small⟩

/-- Mixtures of slight iterations are slight. -/
theorem isSlight_mix {A C : CSIterSpec M (aleph2In M.carrier)} {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (hA : IsSlight A) (hC : IsSlight C) : IsSlight (mix A C hs) where
  pic := CreatureTower.supplies_mix hs hA.pic hC.pic
  small γ P hcc hP := by
    by_cases h : γ ∈ s
    · simp only [mix, ite_eq_left h]
      exact hA.small γ P hcc hP
    · simp only [mix, ite_eq_right h]
      exact hC.small γ P hcc hP

variable {T : CSIterSpec M (aleph2In M.carrier)}

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem IsSlight.allPic (hT : IsSlight T) : AllPic (withAvoid hB hb T) :=
  allPic_mix _ (supplies_avoid_isPicIn hB hb) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem IsSlight.small_withAvoid (hT : IsSlight T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic hB hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withAvoid, mix, ite_eq_left h]
    exact avoidSpec_small hB hb γ P hcc hs
  · simp only [withAvoid, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- **An uncountable `Q`-set.** If the bookkeeping takes all small values arbitrarily late, then the
coded reals form an uncountable `Q`-set in the last model of the mixed iteration. -/
theorem IsSlight.existsQSetIn (hT : IsSlight T) {x i : ZFSet.{u}} (hx : Codes M.carrier x i B)
    (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hAll := hT.allPic hB hb
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have h1M := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hxN := hsub hx.x_mem
  have hxF := isFunction_of_isFunc hx.func
  refine ⟨ran x, ran_mem hxN, fun hc ↦ not_isCountableIn_aleph1In (M := N) ?_, fun y hy ↦ ?_,
    fun A hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hsub h1M) (ran_mem hxN) ⟨x, hxN, ⟨fun z hz ↦ ?_,
      hx.func.2⟩, fun a ha b hb y _ h h' ↦ hx.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hx.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hx.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hsub hyM, hyf⟩
  -- the indices of the reals in `A` have a small name
  let X := ZFSet.sep (fun ξ ↦ ∃ y ∈ A, ZFSet.pair ξ y ∈ x) (aleph1In M.carrier)
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) (hsub h1M)
  have hXm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ξ ∈ X ↔ apply x ξ ∈ A := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, hy, hp⟩ ↦ ?_, fun h ↦ ⟨hξ, _, h, pair_apply hx.func hξ⟩⟩
    rwa [apply_eq_of_mem hxF hp]
  obtain ⟨E, hE, ⟨hE0, hE1⟩, α, hα, hEX⟩ := exists_taskName (hAll.aleph2CC hCH)
    (hT.small_withAvoid hB hb hCH) hG h1M (fun ξ hξ ↦ ordinal_mem_heredCardLtIn h2
      isCardinalIn_aleph2In (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hξ))
    (hasInjectionIn_of_subset h1M fun _ h ↦ h) hX
  by_cases hEe : E = ∅
  · refine ⟨∅, empty_mem N, isCountableIn_empty, fun y hy ↦ iff_of_false (fun hyA ↦ ?_) ?_⟩
    · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
      have hξ1 := (ZFSet.pair_mem_prod.mp (hx.func.1 hξ)).1
      obtain ⟨p, -, hp⟩ := (hEX α hα (fun _ h ↦ h) ξ hξ1).mp
        ((hXm hξ1).mpr (apply_eq_of_mem hxF hξ ▸ hyA))
      exact ZFSet.notMem_empty _ (hEe ▸ hp)
    · rintro ⟨T, hT, -⟩
      exact ZFSet.notMem_empty _ hT
  -- take a late stage at which the bookkeeping gives this name
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs E hE α hα
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hf := isFunction_of_isFunc hbf
  have hev := withAvoid_eval hB hb hf hβ hbβ hEe hE1 hK
  revert hH
  rw [hev]
  intro hH hsubW
  have hMK := subset_genericExtension _ hK.one_mem
  refine exists_family_of_generic hx hMK (hMK h1M) (hMK hB)
    (hMK (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter)
    hH hsubW fun ξ hξ ↦ ?_
  rw [← hXm hξ, hEX β hβ hαβ ξ hξ, AvoidCoding.target, ZFSet.mem_sep, and_iff_right hξ,
    entry_eq hf hbβ]
  exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hK.subset)

/-! ### Souslin trees -/

variable {k : ZFSet.{u}} (hk : k ∈ M.carrier)

/-- The decoded trees together with a slight iteration are slight. -/
theorem IsSlight.withTrees (hT : IsSlight T) : IsSlight (withTrees hb hk T) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hT.pic
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [BoundedQSet.withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [BoundedQSet.withTrees, mix, ite_eq_right h]
      exact hT.small γ P hcc hs

/-- **No Souslin trees.** If the iteration uses the decoded trees at the tagged stages, then there
are no Souslin trees in the last model. -/
theorem IsSlight.no_souslinTree (hT : IsSlight T)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withAvoid hB hb (BoundedQSet.withTrees hb hk T))
      (ZFSet.mem_insert _ _)) G) : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hT' := hT.withTrees hb hk
  have hf := isFunction_of_isFunc hbf
  refine not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT'.allPic hB hb) hCH
    (hT'.small_withAvoid hB hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)

end TopologyByExample.Forcing.BranchingTower
