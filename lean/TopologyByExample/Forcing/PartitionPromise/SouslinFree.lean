/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.PartitionPromise.Avoid
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting

/-!
# No partition into `ℵ₁` closed sets with Souslin's hypothesis

Alternate the forcing with promises with the poset which destroys all Souslin trees. Both are
bounding, so `𝔡 = ℵ₁` in the last model, and both are row preserving, so `non(ℳ) = ℵ₁`. By
genericity all promises are met, and so Cantor space has no partition into `ℵ₁` closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration RowHitting

namespace PartitionPromise

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- An iteration which agrees with that of the forcing with promises at cofinally many stages, the
set of which belongs to the ground model. -/
theorem PromiseStages.of_eq (hE : E ∈ M.carrier)
    (hc : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, β ∈ E ∧ α ⊆ β)
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (h : ∀ β ∈ E, S.stageB β = (promiseSpec M hκ ho).stageB β ∧
      S.stageQP β = (promiseSpec M hκ ho).stageQP β ∧
      S.stageQle β = (promiseSpec M hκ ho).stageQle β ∧
      S.stageQone β = (promiseSpec M hκ ho).stageQone β) : PromiseStages S E where
  mem := hE
  cofinal := hc
  pool := fun β hβ P le ↦ congrFun (congrFun (h β hβ).1 P) le
  eval := fun β hβE hβ K hK ↦ supplies_promise M hκ ho β hβ _ rfl _
    ((csIterStageQ_QP _ hβ).trans (congrFun (congrFun (h β hβE).2.1 _) _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun (congrFun (h β hβE).2.2.1 _) _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun (congrFun (h β hβE).2.2.2 _) _)) K hK

/-- When the forcing with promises alternates with another iterand, it is used at the even
stages. -/
theorem promiseStages_alternate (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (B : CSIterSpec M (aleph2In M.carrier)) :
    PromiseStages (alternate (promiseSpec M hκ ho) B) (evens (aleph2In M.carrier)) := by
  refine .of_eq (evens_mem hκ) (fun α hα ↦ ?_) hκ ho fun β hβ ↦ ?_
  · obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
    exact ⟨β, hβ, he, hαβ⟩
  · simp only [alternate, mix, ite_eq_left hβ, and_self]

/-- What both iterands supply holds at every stage of an alternating iteration. -/
theorem alternate_stage {A B : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (alternate A B) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (alternate A B) hγ).eval hK) := by
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem A.κ_mem) hA hγ he hK
  · exact mix_of_notMem (evens_mem A.κ_mem) hB hγ he hK

/-- Two iterands which give bounding extensions give `𝔡 = ℵ₁` when they alternate. -/
theorem alternate_dominatingNumberEqAleph1In {A B : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hAll : AllPic (alternate A B)) (hA : Supplies A GivesBounding)
    (hB : Supplies B GivesBounding) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate A B) (ZFSet.mem_insert _ _)) G) :
    DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
  (bounding_iteration hAll.proper (fun _ hγ _ hK _ hH ↦ alternate_stage hA hB hγ hK _ hH) _
    (ZFSet.mem_insert _ _) G hG).dominatingNumberEqAleph1In
      (subset_genericExtension _ hG.one_mem) hCH
        (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)

/-- The iterands with promises give bounding extensions. -/
theorem supplies_promise_givesBounding (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (promiseSpec M hκ ho) GivesBounding :=
  (supplies_promise_finitelyDecisive M hκ ho).mono fun _ _ ↦ givesBounding_of_finitelyDecisive

/-- The iterands with promises are row preserving. -/
theorem supplies_promise_rowPreserving (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (promiseSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (supplies_promise_finitelyDecisive M hκ ho).mono fun _ _ ↦ rowPreserving_of_finitelyDecisive

end PartitionPromise

open PartitionPromise

/-- **Souslin's hypothesis with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔠`, where Cantor space is not
a union of `ℵ₁` disjoint nonempty closed sets,** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_noPartition (power : Bool) :
    (withoutTree power true false false false false false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_promise_isPicIn M hκ ho
  refine ⟨promiseSpec M hκ ho, hA, supplies_promise_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hd := alternate_dominatingNumberEqAleph1In hCH hAll (supplies_promise_givesBounding M hκ ho)
    (supplies_treePoset_givesBounding _ _) hG
  have hn := souslinFree_meagreUniformityEqAleph1In hCH (supplies_promise_rowPreserving M hκ ho) hG
  have hP := not_closedPartitionIn_of_avoiding
    ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG)
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl hs, iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro hcov), iff_of_false hf (not_not_intro hn),
    iff_of_false hf hB, iff_of_false hf hP⟩

end TopologyByExample.Forcing
