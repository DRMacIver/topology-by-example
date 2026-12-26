/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepSelective
public import TopologyByExample.Forcing.CreatureTower.Bounds
public import TopologyByExample.Forcing.CreatureTower.Borel
import all TopologyByExample.Forcing.CreatureTower.Formula
import all TopologyByExample.Forcing.CreatureTower.Selective
import all TopologyByExample.Forcing.CreatureTower.Bounds
import all TopologyByExample.Forcing.CreatureTower.Borel
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.CreatureTower.Laver
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Models obtained by prolonging a tower in different ways

Consider an iteration of length `ω₂` which prolongs a tower, with cofinally many ordinary stages.
If the iterands at the stages outside the tower localize functions for the bounds given by the last
set of the tower, then the last model localizes functions along each set of the tower and satisfies
Borel's conjecture. What Mathias forcing relative to a selective coideal adds occurs cofinally
often. Souslin trees are preserved if the other iterands preserve them.

The proofs are those for the case in which all stages are ordinary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias PPointLimit ProperIteration ProperPreservation CreatureTower
open CreatureQSet hiding tower Avoiding

variable {M : CTM.{u}} {E O : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}}

section Stage

variable (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)

include hS hE

/-- At the stages in `E` the iterand prolongs the tower. -/
theorem UsesSteps.stage {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E)
    {K : Set ZFSet.{u}} (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Prolongs (M.extend _ hK) ((csIterStageQ M S hβ).eval hK)
      (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem _ hβ)) K)) :=
  hS.step β hβ hβE K hK (selectiveAt hS hE β hβ hβE K hK)

/-- What Mathias forcing relative to a selective coideal has occurs cofinally. -/
theorem UsesSteps.cofinally {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) H (hH : Coideal N.carrier H), Φ N (towerPoset hH))
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O) :
    Cofinally S Φ := fun α hα ↦
  let ⟨β, hβ, hαβ, hβO⟩ := hcof α hα
  ⟨β, hβ, hαβ, fun hβ K hK ↦ by
    rw [hS.ordinary β hβ hβO K hK, stepPoset_pos
      (selectiveAt hS hE β hβ (hS.ordinary_subset hβO) K hK)]
    exact h _ _ _⟩

/-- A Souslin tree of the ground model remains Souslin if the iterands at the stages outside `E`
preserve it. -/
theorem UsesSteps.preserves_souslin {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (hB : ∀ β (hβ : β ∈ aleph2In M.carrier), β ∉ E → ∀ K
      (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) H
      (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H),
        IsBinarySouslinTreeIn (M.extend _ hK).carrier T →
          IsBinarySouslinTreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine PartitionForcing.Different.souslin_iteration_of_step hS.proper
    (fun γ hγ K hK H hH h ↦ ?_) hT hTS _ (ZFSet.mem_insert _ _) G hG
  by_cases hγE : γ ∈ E
  · exact (hS.stage hE hγ hγE hK).souslin H hH T (subset_genericExtension _ hK.one_mem hT) h
  · exact hB γ hγ hγE K hK H hH h

/-- The decoded sets are infinite. -/
theorem coordSet_infinite {ξ γ : ZFSet.{u}} {hγ : γ ∈ insert (aleph2In M.carrier) _}
    (hξγ : ξ ∈ γ) (hξE : ξ ∈ E) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hγ) G) :
    IsInfiniteSubOmega (coordSet (genericSet (P S hγ) G) ξ) := by
  have hξ := csIter_subset_kappa S hγ hξγ
  obtain ⟨H, hH, hP, -, -, he⟩ := exists_coord hS hG hξ hξE hξγ (selectiveAt hS hE ξ hξ hξE)
  exact he ▸ hP.inf _ hH

/-- **Localization along a tower.** If the iterands outside `E` localize functions for the bounds
given by the last set of the tower, then the last model localizes functions along each set of the
tower. -/
theorem capturesTower (hB : LocalizesBelow S E) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : CapturesTower S E hG := by
  intro ξ hξ hξE hs hJ
  have hξs : ξ ∈ insert ξ ξ := ZFSet.mem_insert _ _
  let 𝓑 := nextBounds (P S hs) (trans aleph2In_mem hξ) fun G hG ↦
    coordSet_infinite hS hE hξs hξE hG
  have hsub := csIter_subset_kappa S hs
  have hstep : StepsLocalize (widths M.carrier) S hs 𝓑 := by
    intro γ hγ hdγ K hK H hH
    have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
    have hξγ : ξ ∈ γ := hdγ hξs
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    by_cases hγE : γ ∈ E
    · refine Localizes.localizesIn (fun c γ hc hg h1 X hX ↦ ?_) _ _
      exact (hS.stage hE hγ hγE hK).laver H hH c γ ⟨hMK hc.mem, hc.func, hc.val⟩ hg h1 X (hMK hX)
    · obtain ⟨δ, hδγ, hδE, hmax, h⟩ := hB γ hγ hγE K hK H hH
      refine h _ fun b hb ↦ ?_
      have hb : Bounding (coordSet (genericSet (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ K}) ξ) b := hb
      rw [coordSet_restrict hS hdγ hK hξ hξE hξs] at hb
      exact hb.prod_le (coordSet_almostSubset hS (fun η hη hηE _ ↦ selectiveAt hS hE η hη hηE) hK
        hδγ hδE hξγ hξE (hmax ξ hξγ hξE))
  have h := between_iteration (𝒲 := widths M.carrier) hS.proper _ (ZFSet.mem_insert _ _) _ hs 𝓑
    hstep hsub G hG
  obtain ⟨γ, hγ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hc := coordSet_restrict (hδ := hs) hS hsub hG hξ hξE hξs
  rw [← hc]
  refine .of_localizesIn h (coordSet_infinite hS hE hξs hξE hJ) hγ grows_s'
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' fun b hb ↦ ⟨0, hb⟩

end Stage

/-- **Sparse agreement from a tower.** -/
theorem sparseAgreementIn_of_tower (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)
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
  obtain ⟨β, hβ, hαβ, hβE⟩ := hcof α hα
  have hβO := hβE
  have hβE := hS.ordinary_subset hβO
  have hXK := hαX β hβ hαβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (isLimitOrdinal_aleph2In.2.2 _ hβ)
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) (csIter_subset_kappa S hd) hG
  obtain ⟨H, hH, he, hle, hc⟩ := exists_coord_ordinary hS hG hβ hβO hβ (selectiveAt hS hE β hβ hβE)
  have hcap := hL β hβ hβE hd hJ
  rw [he hd hJ, hc] at hcap
  have hK := generic_upTo hG hβ
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hH.one_mem).trans hle
  have hr := mem_omegaFunsIn.mp (real_mem_extend _ _ hH)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hle hr.1, hr.2⟩, fun g hg ↦ ?_⟩
  obtain ⟨C, hC, ⟨i, hi, hi'⟩, h⟩ := exists_avoiding (M.extend _ hK) hH hMK hle hcap hXK
    (fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hXK hx, (mem_omegaFunsIn.mp (hs hx)).2⟩) hbd hsep hg
  exact ⟨C, hin hC, ⟨i, hin hi, hi'⟩, h⟩

/-- **Borel's conjecture from a tower.** -/
theorem borelIn_of_tower (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    BorelIn (M.extend _ hG).carrier :=
  BorelIn.of_sparseAgreement (sparseAgreementIn_of_tower hS hE hcof hAll hCH hG hL)

end TopologyByExample.Forcing.FilterLaver.Iteration
