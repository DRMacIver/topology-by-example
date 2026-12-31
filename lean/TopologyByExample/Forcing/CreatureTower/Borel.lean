/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Selective
public import TopologyByExample.Forcing.CreatureTower.Sparse
public import TopologyByExample.Forcing.Principles.BorelConjecture
public import TopologyByExample.Forcing.Principles.SparseAgreement
import TopologyByExample.Forcing.Laver.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# Borel's conjecture from a tower

Let a countable support iteration of length `ω₂` over a model of the continuum hypothesis add a
tower, with cofinally many ordinary stages. Suppose that the last model localizes functions along
each generic set `T` of the tower over the model of the next stage: functions bounded by the next
element of `T` lie in slaloms whose widths are in the ground model. Then the last model has the
sparse agreement property, so it satisfies Borel's conjecture. The iterands at the other stages
need not have the Laver property.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit ProperIteration ProperPreservation

variable {M : CTM.{u}} {E O : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The last model localizes functions along each set of the tower over the model of the stage
after the one which adds it. -/
@[expose] def CapturesTower (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u})
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : Prop :=
  ∀ ξ ∈ aleph2In M.carrier, ξ ∈ E →
    ∀ (hs : insert ξ ξ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (hJ : IsGeneric (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ G}),
      CapturesAlong M.carrier (M.extend _ hJ).carrier (M.extend _ hG).carrier
        (coordSet (genericSet (P S (ZFSet.mem_insert _ _)) G) ξ)

namespace SelectiveSteps

variable (hS : SelectiveSteps S E O)

include hS

/-- The extension by the ordinary Mathias generic is the model at the next
stage, and the last model captures functions along its generic set. -/
theorem after_ordinary (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβO : β ∈ O) :
    let hK := generic_upTo hG hβ
    let N := M.extend _ hK
    let hJ := generic_upTo hG (isLimitOrdinal_aleph2In.2.2 _ hβ)
    ∃ H, ∃ hH : IsGeneric (coidealPoset (hS.selective β hβ (hS.ordinary_subset hβO) _ hK)) H,
      (M.extend _ hJ).carrier = (N.extend _ hH).carrier ∧
      (N.extend _ hH).carrier ⊆ (M.extend _ hG).carrier ∧
      CapturesAlong M.carrier (N.extend _ hH).carrier (M.extend _ hG).carrier
        (towerSet N.carrier H) := by
  intro hK N hJ
  have hβE := hS.ordinary_subset hβO
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (isLimitOrdinal_aleph2In.2.2 _ hβ)
  obtain ⟨H, hH, he, hle, hc⟩ := exists_coord_ordinary hS.toUsesSteps hG hβ hβO hβ
    (hS.selective β hβ hβE)
  have hcap := hL β hβ hβE hd hJ
  rw [he hd hJ, hc] at hcap
  exact ⟨H, hH, he hd hJ, hle, hcap⟩

/-- **Sparse agreement from a tower.** -/
theorem sparseAgreementIn
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    SparseAgreementIn (M.extend _ hG).carrier := by
  intro X hX hs hi hbd hsep
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨α, hα, hαX⟩ := (hAll.chStages hCH).exists_stage_family hG hww
    (hasInjectionIn_trans hww hw aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))) hX
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  obtain ⟨β, hβ, hαβ, hβO⟩ := hcof α hα
  obtain ⟨H, hH, -, hle, hcap⟩ := hS.after_ordinary hG hL hβ hβO
  have hXK := hαX β hβ hαβ
  have hK := generic_upTo hG hβ
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier := upTo_subset hG hβ
  have hr := mem_omegaFunsIn.mp (Coideal.real_mem_omegaFunsIn _ _ hH)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hle hr.1, hr.2⟩, fun g hg ↦ ?_⟩
  obtain ⟨C, hC, ⟨i, hi, hi'⟩, h⟩ := exists_avoiding (M.extend _ hK) hH hMK hle hcap hXK
    (fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hXK hx, (mem_omegaFunsIn.mp (hs hx)).2⟩) hbd hsep hg
  exact ⟨C, hin hC, ⟨i, hin hi, hi'⟩, h⟩

/-- **Borel's conjecture from a tower.** -/
theorem borelIn
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    BorelIn (M.extend _ hG).carrier :=
  BorelIn.of_sparseAgreement (hS.sparseAgreementIn hcof hAll hCH hG hL)

end SelectiveSteps

/-- **Sparse agreement from a tower.** -/
theorem sparseAgreementIn_of_tower (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    SparseAgreementIn (M.extend _ hG).carrier :=
  (hS.of_spaced hE).sparseAgreementIn hcof hAll hCH hG hL

/-- **Borel's conjecture from a tower.** -/
theorem borelIn_of_tower (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    BorelIn (M.extend _ hG).carrier :=
  (hS.of_spaced hE).borelIn hcof hAll hCH hG hL

end TopologyByExample.Forcing.CreatureTower
