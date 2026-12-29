/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.SequentialModels.FarReflect
public import TopologyByExample.Forcing.SequentialModels.FreeIteration
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.SymmetricSystems.Size

/-!
# A model of Martin's axiom for a Souslin tree with free sequences

There is a model with a Souslin tree `S` in which Martin's axiom holds for the posets whose product
with `S` is ccc, such that in the extension by a branch of `S` each splitting relation of being far
between sets of natural numbers has a free sequence of length `ω₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration StageReflect MillerReflect CodedMartin CoherentTree

/-- Preserve a given tree closed under prefix replacement while obtaining Martin's axiom
for the posets whose product with the tree is ccc. In each branch extension every
splitting relation of being far has a free sequence. -/
theorem exists_ctm_martinAxiomFor_free_of_tree {M : CTM.{u}} (hGCH : GCHIn M.carrier)
    (hD : DiamondStatIn M.carrier) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) (hm : SelfTree.Patching S) :
    ∃ (V : CTM.{u}) (hSV : S ∈ V.carrier) (hTV : IsBinarySouslinTreeIn V.carrier S),
      aleph1In V.carrier = aleph1In M.carrier ∧
      MartinAxiomFor V.carrier (souslinTreePoset S hSV hTV) ∧ ¬ CHIn V.carrier ∧
      ContinuumEqAleph2In V.carrier ∧ PowerAleph1EqContinuumIn V.carrier ∧
      ∀ d (hd : IsGeneric (souslinTreePoset S hSV hTV) d),
        SplittingFarHasFreeSequenceIn (V.extend _ hd).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨D⟩ := exists_guides (M := M) hD
  obtain ⟨θ, Λ, f, h, hC⟩ := exists_isCode (souslinTreePoset S hS hT)
    (souslinTree_empty_and_inj hS hT).2
  have hΛ := hC.mem'
  obtain ⟨b, hb, hbk, hbe⟩ := exists_nearBook hGCH
  let T := mixed D hS hΛ hb
  have hsup := supplies_choice D hS
  have hpic : Supplies (D.choice hS).orders.spec fun N Q ↦ IsPicIn N.carrier Q :=
    hsup.mono fun _ _ h ↦ h.1
  have hkeep : Supplies (D.choice hS).orders.spec fun N Q ↦ IsBinarySouslinTreeIn N.carrier S →
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier S :=
    hsup.mono fun _ _ h ↦ h.2
  have hAll : AllPic T := allPic_withMartin hΛ hb hC hpic
  have hPs : (full T).P ⊆ PartitionForcing.Small M.carrier :=
    small_withMartin hΛ hb hAll hCH (D.choice hS).orders.names_small
  have hcc := hAll.aleph2CC hCH
  have hprop := hAll.isProper_stage (ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier))
  -- The guesses.
  obtain ⟨c, hcM, ⟨hcf, hcs⟩, hc⟩ :=
    exists_list_of_small (S := T) hGCH D.W_mem D.isListing D.e_mem D.isPairing hPs
  obtain ⟨ν, -, -, hν, hant⟩ := exists_guessing_relations (S := T) hAll hCH D.g_mem D.isGuessing
    D.e_mem D.isPairing hcM hcf hcs D.i_mem D.isTripling
  obtain ⟨G, hG, -⟩ := exists_generic M (full T) (full T).one_mem_P
  let V := finalModel hG
  obtain ⟨hSV, hTV, hMA⟩ := martinAxiomFor_withMartin hΛ hb hS hT hC hCH hpic
    (D.choice hS).orders.names_small hkeep hbk.1 hbk.2 hG
  -- The cardinal invariants.
  have hMAs : MartinAxiomAleph1SigmaCentredIn V.carrier := fun Q hQ ↦
    hMA Q (prod_hasCCC_of_sigmaCentred Q _ hQ (souslinTreePoset_hasCCC S hSV hTV))
  have hnCH : ¬ CHIn V.carrier := fun h ↦
    ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMAs
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn V.carrier (aleph2In V.carrier) (powersetIn V.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  have hc2 : ContinuumEqAleph2In V.carrier := ⟨h2, hAll.continuum_le hCH hG⟩
  have hsize : HasInjectionIn M.carrier (full T).P (aleph2In M.carrier) :=
    hasInjectionIn_trans (full T).P_mem PartitionForcing.small_mem aleph2In_mem
      (hasInjectionIn_of_subset (full T).P_mem hPs)
        (SymmetricSystems.hered_card (hGCH _ aleph1In_mem isCardinalIn_aleph1In
          omega_subset_aleph1In))
  have hp : PowerAleph1EqContinuumIn V.carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powersetIn_aleph1_le_of_size M (full T) hGCH hprop hcc hsize hG) h2
  have hSC := ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMAs hc2
  have ht : ¬ TowerNumberEqAleph1In V.carrier := fun h ↦
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hnCH h
      (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn
        (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hSC))
  refine ⟨V, hSV, hTV, proper_preserves_aleph1 M _ hprop hG, hMA, hnCH, hc2, hp,
    fun d hd ↦ ?_⟩
  have hst : ∀ α (hα : α ∈ aleph2In M.carrier), IsBinarySouslinTreeIn (stage hG hα).carrier S :=
    fun α hα ↦ souslin_withMartin hΛ hb hS hT hC hAll hkeep (ZFSet.mem_insert_of_mem _ hα)
      (ProperIteration.generic_upTo hG hα)
  exact splittingFarHasFreeSequenceIn_of_step hG hAll hCH hS hm hst hTV (hant G hG)
    (fun α hα ↦ (hν α hα).1) (fun α hα hcb ↦ hasFreeSequenceOver_mixed D hS hΛ hb hGCH hbk hbe hAll
      hPs hc hν hG hα (ne_succ_of_countablyBounded (ground_subset hG (trans aleph2In_mem hα)) hcb)
        (hst α hα)) ht hd

/-- **Martin's axiom for a Souslin tree and free sequences.** There is a model of `𝔠 = 2 ^ ℵ₁ = ℵ₂`
with a coherent Souslin tree `S` such that Martin's axiom at `ℵ₁` holds for the posets whose product
with `S` is ccc, and such that in each extension by a generic branch of `S` every splitting relation
of being far has a free sequence. -/
theorem exists_ctm_martinAxiomFor_free :
    ∃ (V : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ V.carrier) (hT : IsBinarySouslinTreeIn V.carrier S),
      Coherent S ∧ MartinAxiomFor V.carrier (souslinTreePoset S hS hT) ∧ ¬ CHIn V.carrier ∧
      ContinuumEqAleph2In V.carrier ∧ PowerAleph1EqContinuumIn V.carrier ∧
      ∀ d (hd : IsGeneric (souslinTreePoset S hS hT) d),
        SplittingFarHasFreeSequenceIn (V.extend _ hd).carrier := by
  obtain ⟨M, hL, hGCH, -, hdia⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hS, hT, hm⟩ := exists_closedUnderMerging hdia
  obtain ⟨V, hSV, hTV, -, h⟩ := exists_ctm_martinAxiomFor_free_of_tree hGCH
    (diamondStatIn_of_satisfies_axL hL) hS hT (hm.patching hS hT)
  exact ⟨V, S, hSV, hTV, hm.coherent hS hT, h⟩

end TopologyByExample.Forcing.NamedOrder
