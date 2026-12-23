/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HittingRows.AvoidIteration
public import TopologyByExample.Forcing.UnseparatedSteps.FreeBook
public import TopologyByExample.Forcing.FarRelationRows.AtStages
import all TopologyByExample.Forcing.BoundedQSet.Tasks
import all TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests

/-!
# An uncountable `Q`-set in the iteration with free sequences

Fix `ℵ₁` reals of the ground model, coded by an almost disjoint family. Consider the iteration which
adds free sequences for guessed relations and destroys guessed Souslin trees. At the other stages we
use avoiding posets for the subfamilies given by a bookkeeping function, and the iterands of `T` at
those stages at which the function gives no subfamily. If the function takes every small value at
arbitrarily late free stages, then the coded reals form an uncountable `Q`-set in the last model,
and the iterands of `T` occur at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperPreservation BoundedQSet FarRelationRows AvoidCoding
open ProperIteration hiding iter_aleph1 generic_upTo exists_step upTo
open PartitionForcing hiding stagePoset
open PartitionForcing.Different
open Avoid (Codes)
open NamedOrder (IsCopy)

variable {M : CTM.{u}} (D : FarRelationRows.Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- **The free stages.** At a stage of none of the three reserved kinds the iterand is a copy of the
iterand of `A` over the same model. -/
theorem exists_free_copy (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (withFree D (withTree D A))
      (ZFSet.mem_insert_of_mem _ hβ)) K) :
    ∃ Q : ForcedPosetData M (csIterPoset M (withFree D (withTree D A))
        (ZFSet.mem_insert_of_mem _ hβ)),
      (Q.qP = A.stageQP β (csIterPoset M (withFree D (withTree D A))
          (ZFSet.mem_insert_of_mem _ hβ)).P
          (csIterPoset M (withFree D (withTree D A)) (ZFSet.mem_insert_of_mem _ hβ)).le ∧
        Q.qLe = A.stageQle β (csIterPoset M (withFree D (withTree D A))
          (ZFSet.mem_insert_of_mem _ hβ)).P
          (csIterPoset M (withFree D (withTree D A)) (ZFSet.mem_insert_of_mem _ hβ)).le ∧
        Q.qOne = A.stageQone β (csIterPoset M (withFree D (withTree D A))
          (ZFSet.mem_insert_of_mem _ hβ)).P
          (csIterPoset M (withFree D (withTree D A)) (ZFSet.mem_insert_of_mem _ hβ)).le) ∧
      ∃ π, IsCopy ((csIterStageQ M (withFree D (withTree D A)) hβ).eval hK) (Q.eval hK) π := by
  obtain ⟨h, h', ht⟩ := h
  have hA' := supplies_withTree_isPicIn (B := D) hA
  obtain ⟨hcc, hs', hpw, -, -, h2⟩ := stage_facts (allPic_withFree D hA') hGCH
    (small_withFree D hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ := (withTree D A).stage_forced β hβ
    (csIterPoset M (withFree D (withTree D A)) (ZFSet.mem_insert_of_mem _ hβ)) rfl
  have h₁' := h₁
  have h₂' := h₂
  simp only [withTree, mix, ite_eq_right ht] at h₁' h₂' h₃
  refine ⟨Q, ⟨h₁', h₂', h₃⟩, ?_⟩
  rw [eval_rest hβ hK h h']
  exact exists_isCopy hβ _ rfl hK hcc hs' hpw h2 Q h₁ h₂ (hs β hβ _ rfl Q h₁' h₂' h₃ K hK)

variable {T : CSIterSpec M (aleph2In M.carrier)} {B b : ZFSet.{u}} (hB : B ∈ M.carrier)
  (hb : b ∈ M.carrier)

/-- The iteration with free sequences, without Souslin trees, with the avoiding posets given by the
bookkeeping function and with the iterands of `T`. -/
@[expose] noncomputable def withFreeAvoid (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) := withFree D (withTree D (withAvoid hB hb T))

section Stages

variable (hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
  (hs : Supplies T fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)

include hT in
/-- The iterands of the mixture satisfy the isomorphism condition. -/
theorem supplies_withAvoid_isPicIn : Supplies (withAvoid hB hb T) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mix _ (supplies_avoid_isPicIn hB hb) hT

include hs in
/-- The conditions of the mixture are small. -/
theorem supplies_withAvoid_small :
    Supplies (withAvoid hB hb T) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_mix _ (supplies_avoid_small hB hb) hs

include hT in
/-- All iterands satisfy the isomorphism condition. -/
theorem allPic_withFreeAvoid : AllPic (withFreeAvoid D hB hb T) :=
  allPic_withFree D (supplies_withTree_isPicIn (supplies_withAvoid_isPicIn hB hb hT))

include hT hGCH hs

/-- **The iterands of `T` occur at arbitrarily late stages.** -/
theorem cofinally_withFreeAvoid (hbf : IsFreeBook M b)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies T Φ)
    (hc : PassesToCopies Φ) : Cofinally (withFreeAvoid D hB hb T) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hfree, hβb⟩ := hbf.2 ∅ PartitionForcing.small_empty α hα
  have ht : β ∉ tasks M b :=
    fun h ↦ ((mem_tasks (isFunction_of_isFunc hbf.1) hβ hβb).mp h).1 rfl
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := exists_free_copy D (supplies_withAvoid_isPicIn hB hb hT) hGCH
    (supplies_withAvoid_small hB hb hs) hβ hfree hK
  simp only [withAvoid, mix, ite_eq_right ht] at h₁ h₂ h₃
  exact hc _ _ _ _ C (hΦ β hβ _ rfl Q h₁ h₂ h₃ K hK)

/-- **The coding stages.** If the bookkeeping gives a task at a free stage, then the iterand is a
copy of the avoiding poset for this task. -/
theorem exists_task_copy (hf : IsFunction b) {β E : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (h : β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M) (hE : ZFSet.pair β E ∈ b) (h0 : E ≠ ∅)
    (h1 : tag ∉ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withFreeAvoid D hB hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    ∃ π, IsCopy ((csIterStageQ M (withFreeAvoid D hB hb T) hβ).eval hK)
      ((avoidData hB).stagePoset _ hK hb (trans aleph2In_mem hβ)) π := by
  have ht : β ∈ tasks M b := (mem_tasks hf hβ hE).mpr ⟨h0, h1⟩
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := exists_free_copy D (supplies_withAvoid_isPicIn hB hb hT) hGCH
    (supplies_withAvoid_small hB hb hs) hβ h hK
  simp only [withAvoid, mix, ite_eq_left ht] at h₁ h₂ h₃
  exact ⟨π, (avoidData hB).eval_eq hb (trans aleph2In_mem hβ) _ rfl Q h₁ h₂ h₃ hK ▸ C⟩

/-- **An uncountable `Q`-set.** If the bookkeeping takes all small values at arbitrarily late free
stages, then the coded reals form an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_withFreeAvoid {x i : ZFSet.{u}} (hx : Codes M.carrier x i B)
    (hbf : IsFreeBook M b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withFreeAvoid D hB hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hCH := gchIn_implies_chIn hGCH
  have hAll := allPic_withFreeAvoid D hB hb hT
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
    (small_withFree D (supplies_withTree_isPicIn (supplies_withAvoid_isPicIn hB hb hT)) hGCH) hG h1M
    (fun ξ hξ ↦ ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hξ))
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
  -- take a late free stage at which the bookkeeping gives this name
  obtain ⟨β, hβ, hαβ, hfree, hbβ⟩ := hbf.2 E hE α hα
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hf := isFunction_of_isFunc hbf.1
  obtain ⟨π, C⟩ := exists_task_copy D hB hb hT hGCH hs hf hβ hfree hbβ hEe hE1 hK
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  have hMK := subset_genericExtension _ hK.one_mem
  refine exists_family_of_generic hx hMK (hMK h1M) (hMK hB)
    (hMK (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter)
    hH' (he ▸ hsubW) fun ξ hξ ↦ ?_
  rw [← hXm hξ, hEX β hβ hαβ ξ hξ, AvoidCoding.target, ZFSet.mem_sep, and_iff_right hξ,
    entry_eq hf hbβ]
  exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hK.subset)

end Stages

end TopologyByExample.Forcing.FarQSetRows
