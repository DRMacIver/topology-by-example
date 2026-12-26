/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.SouslinFree
public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# No partition into `ℵ₁` closed sets with a large uniformity

We combine the forcing with promises and the forcing with wide trees. Both are bounding, so
`𝔡 = ℵ₁` in the last model. The wide trees make the reals of cofinally many intermediate models
meagre, so `non(ℳ) > ℵ₁`. By genericity all promises are met, and so Cantor space has no partition
into `ℵ₁` closed sets. Both forcings preserve Souslin trees, and so we obtain a model with a
Souslin tree and `2^ℵ₁ > 𝔠`. If the iteration also uses the poset which destroys Souslin trees, then
Souslin's hypothesis holds in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration

namespace PartitionPromise

/-- A poset which makes Cantor space of the ground model meagre adds a real, by the Baire category
theorem in the extension. -/
theorem addsReal_of_makesMeagre {N : CTM.{u}} {Q : ForcingPoset N.carrier} (h : MakesMeagre N Q) :
    AddsReal N Q := by
  refine addsReal_of_function fun H hH ↦ ?_
  obtain ⟨ℱ, hℱ, hc, hn, hcov⟩ := h H hH
  obtain ⟨x, hx, hxn⟩ := baire_avoid_countable_nwd hℱ hc hn
  obtain ⟨hx, hp⟩ := mem_cantorRealsIn.mp hx
  refine ⟨x, hx, ⟨fun z hz ↦ ?_, hp.2⟩, fun hxN ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  · obtain ⟨T, hT, hxT⟩ := hcov x (mem_cantorRealsIn.mpr ⟨hxN, hp⟩)
    exact hxn T hT hxT

variable {M : CTM.{u}} (hκ : aleph2In M.carrier ∈ M.carrier)
  (ho : ZFSet.IsOrdinal (aleph2In M.carrier))

/-- When the forcing with promises is used at limit stages, the wide trees at the other even stages,
and a third iterand at the odd stages, all promises are met. -/
theorem promiseStages_limitMix (B C : CSIterSpec M (aleph2In M.carrier)) :
    PromiseStages (alternate (limitMix (promiseSpec M hκ ho) B) C)
      (limits (aleph2In M.carrier)) := by
  refine .of_eq (supplies_promise M hκ ho) (limits_mem hκ) (fun α hα ↦ ?_) fun β hβ ↦ ?_
  · obtain ⟨β, hβ, hαβ, hl⟩ := exists_limit_stage hα
    exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨hβ, hl⟩, hαβ⟩
  · obtain ⟨hβ', hl⟩ := ZFSet.mem_sep.mp hβ
    have he := mem_evens_of_isLimitOrdinal hβ' hl
    simp only [alternate, limitMix, mix, ite_eq_left hβ, ite_eq_left he, and_self]

/-- When the iterands at the even stages which are not limits are the forcing with promises, all
promises are met. -/
theorem promiseStages_nonlimit_of_supplies {B : CSIterSpec M (aleph2In M.carrier)}
    (hB : Supplies B fun N Q ↦ Q = promisePoset N.carrier)
    (A C : CSIterSpec M (aleph2In M.carrier)) : PromiseStages (alternate (limitMix A B) C)
      (evens (aleph2In M.carrier) \ limits (aleph2In M.carrier)) := by
  refine .of_eq hB (sdiff_mem (evens_mem aleph2In_mem) (limits_mem aleph2In_mem)) (fun α hα ↦ ?_)
    fun β hβ ↦ ?_
  · obtain ⟨γ, hγ, hαγ, hl⟩ := exists_limit_stage hα
    have hsucc := (isLimitOrdinal_aleph2In (M := M.carrier)).2.2
    have h1 := hsucc γ hγ
    have h2 := hsucc _ h1
    refine ⟨_, h2, ZFSet.mem_sdiff.mpr ⟨(succ_mem_evens h1 h2).mpr fun h ↦
      (succ_mem_evens hγ h1).mp h (mem_evens_of_isLimitOrdinal hγ hl), fun h ↦
        ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))⟩,
      fun x hx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hαγ hx))⟩
  · obtain ⟨he, hl⟩ := ZFSet.mem_sdiff.mp hβ
    simp only [alternate, limitMix, mix, ite_eq_right hl, ite_eq_left he, and_self]

/-- When the forcing with promises is used at the even stages which are not limits, all promises are
met. -/
theorem promiseStages_nonlimit (A C : CSIterSpec M (aleph2In M.carrier)) :
    PromiseStages (alternate (limitMix A (promiseSpec M hκ ho)) C)
      (evens (aleph2In M.carrier) \ limits (aleph2In M.carrier)) :=
  promiseStages_nonlimit_of_supplies (supplies_promise M hκ ho) A C

/-- A model with a Souslin tree in which `𝔡 = ℵ₁ < non(ℳ)`, `𝔠 = ℵ₂ < 2^ℵ₁`, and Cantor space has no
partition into `ℵ₁` closed sets. -/
theorem exists_ctm_noPartition_uniformity_large_power :
    ∃ N : CTM.{u}, ExistsBinarySouslinTreeIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ ClosedPartitionIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let A := promiseSpec M hκ ho
  let B := wideSpec M hκ ho
  have hAll : AllPic (alternate A B) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  have hFD := supplies_promise_finitelyDecisive M hκ ho
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate A B) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hTG := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (hFD.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
      (supplies_wide_preservesSouslin M hκ ho) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hT)) hT hTS _ (ZFSet.mem_insert _ _) G hG
  exact ⟨M.extend _ hG, ⟨T, subset_genericExtension _ hG.one_mem hT, hTG⟩,
    hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left,
    hAll.not_powerAleph1EqContinuumIn hCH hG hp,
    alternate_dominatingNumberEqAleph1In hCH hAll (supplies_promise_givesBounding M hκ ho)
      (supplies_wide_givesBounding M hκ ho) hG,
    hAll.not_meagreUniformity hCH hG (supplies_wide_makesMeagre M hκ ho).cofinally_right,
    not_closedPartitionIn_of_avoiding ((promiseStages_alternate hκ ho B).avoiding hCH hAll hG)⟩

end PartitionPromise

open PartitionPromise

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ > 𝔠`, there is a Souslin tree, and Cantor space is
not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_noPartition_uniformity_power :
    (withTree true true false false false true false false).Realised.{u} := by
  obtain ⟨N, hT, hc, hp, hd, hn, hP⟩ := exists_ctm_noPartition_uniformity_large_power.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  refine realised_of_power N ?_ hT
  constructor <;> simp [withTree, *]

/-- **Souslin's hypothesis with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)`, where Cantor space is not a
union of `ℵ₁` disjoint nonempty closed sets,** is realised, with `2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`. -/
theorem realised_noSouslin_noPartition_uniformity (power : Bool) :
    (withoutTree power true false false false true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_limitMix (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  have hw := supplies_wide_makesMeagre M hκ ho
  refine ⟨limitMix (promiseSpec M hκ ho) (wideSpec M hκ ho), hA,
    supplies_limitMix (supplies_promise_addsReal M hκ ho)
      (hw.mono fun _ _ ↦ addsReal_of_makesMeagre), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hd := alternate_dominatingNumberEqAleph1In hCH hAll
    (supplies_limitMix (supplies_promise_givesBounding M hκ ho)
      (supplies_wide_givesBounding M hκ ho)) (supplies_treePoset_givesBounding _ _) hG
  have hn := hAll.not_meagreUniformity hCH hG hw.cofinally_nonlimit
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_limitMix hκ ho _ _).avoiding hCH hAll hG)
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl hs, iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro hcov), iff_of_true rfl hn, iff_of_false hf hB,
    iff_of_false hf hP⟩

end UniverseProfile

end TopologyByExample.Forcing
