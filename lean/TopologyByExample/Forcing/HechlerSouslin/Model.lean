/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Profile
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.HechlerSouslin.Preserve
import TopologyByExample.Forcing.HechlerSouslin.Stages
import TopologyByExample.Forcing.HechlerSouslin.Trees
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.QSet
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Souslin's hypothesis with a small splitting number and a large bounding number

Over a constructible model with a coherent Souslin tree `S`, iterate Hechler forcing and the
posets with countable traces whose product with `S` is ccc. An eventually splitting sequence of the
ground model survives, so that `𝔰 = ℵ₁`, while `𝔟` and `cov(ℳ)` become `ℵ₂`. Forcing with `S` then
destroys all Souslin trees and all uncountable `Q`-sets, and keeps these values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel CoherentTree Hechler

/-- If copies of Hechler forcing are used cofinally often, then neither the bounding number nor the
covering number of the meagre ideal is `ℵ₁`. -/
private theorem not_bounding_and_not_meagreCovering (M : CTM.{u}) {book A : ZFSet.{u}}
    (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hA : A ∈ M.carrier) (hs : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
      AlwaysCopy M hb hbf (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨E, hEM, hE, hE'⟩ : ∃ E ∈ M.carrier, Often (· ∈ E) ∧ Often (· ∉ E) := by
    obtain ⟨ξ, hξ, h⟩ := hs _ hw fun m hm ↦
      ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, ZFSet.omega_succ hm⟩
    have hη := succ_mem_aleph1 hξ
    obtain ⟨h1, h2⟩ := h _ hη (ZFSet.mem_insert _ _)
    exact ⟨_, sec_mem hA hw (TransitiveModel.trans aleph1In_mem hη),
      h1.mono fun j hj h ↦ ZFSet.mem_sep.mpr ⟨hj, h.1⟩,
      h2.mono fun j hj h h' ↦ h.1 (ZFSet.mem_sep.mp h').2⟩
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  -- a Hechler stage after the one which contains a given family
  have hlate (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hβ hG)).carrier ⊆
          (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hα hG)).carrier ∧
        AlwaysCopy M hb hbf (apply book α) hα := by
    obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
    have hs := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
    refine ⟨α, hα, fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert_of_mem _ hβ) hs (FilteredBook.isGeneric_stage M hb hbf hβ hG)
        (FilteredBook.isGeneric_stage M hb hbf hα hG) (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩,
        fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩), hc⟩
    exact fsDomain_mono (trans aleph2In_mem hβ) (trans aleph2In_mem hα) hs h.2
  constructor
  · rintro ⟨F, hF, hFi, hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hG hF
      (fun f hf ↦ (mem_powersetIn (hsub hww)).mpr ⟨(mem_omegaFunsIn.mp (hFs hf)).1,
        (mem_omegaFunsIn.mp (hFs hf)).2.1⟩) hFi
    obtain ⟨α, hα, hβα, hc⟩ := hlate β hβ
    obtain ⟨⟨h, hh, hd⟩, -⟩ := exists_reals M hb hbf hα
      (hc.stageGood M hb hbf (apply_mem_codomain hbf hα)).1 hc hEM hE hE' hG
        (FilteredBook.isGeneric_stage M hb hbf hα hG)
    obtain ⟨f, hf, hn⟩ := hFu h hh
    exact hn (hd f (mem_omegaFunsIn.mpr ⟨hβα (hFβ f hf), (mem_omegaFunsIn.mp (hFs hf)).2⟩))
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨α, hα, hβα, hc⟩ := hlate β hβ
    obtain ⟨-, c, hcr, hd⟩ := exists_reals M hb hbf hα
      (hc.stageGood M hb hbf (apply_mem_codomain hbf hα)).1 hc hEM hE hE' hG
        (FilteredBook.isGeneric_stage M hb hbf hα hG)
    obtain ⟨T, hT, hcT⟩ := hFc c hcr
    exact hd T (hβα (hFβ T hT)) (hFn T hT) hcT

/-- There is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with a coherent Souslin tree `S`, in which `𝔰 = ℵ₁`,
neither `𝔟` nor `cov(ℳ)` is `ℵ₁`, and Martin's axiom at `ℵ₁` holds for the posets with countable
traces and a ccc product with `S`. -/
private theorem exists_ctm_martinAxiomTraces :
    ∃ (N : CTM.{u}) (S : ZFSet.{u}) (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S),
      Coherent S ∧ MartinAxiomTraces N.carrier (b3SouslinTreePoset S hS hT) ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨S, hS, hT, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨b, hb, hbf, hbook, hhit, hcof⟩ := exists_mixed_book M hGCH hCH pureFormula_adm hS
    fun T O h ↦ by
      obtain ⟨ξ, -, h⟩ := Admissible.nonempty h
      exact ZFSet.notMem_empty _ h
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hTN : IsBinarySouslinTreeIn N S := stage_souslin hb hbf hbook hS hT hκ hG
  have hsplit := eventuallySplits_mixed M hb hbf hA hs (fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h
    · exact ⟨stageGood_of_always hb hbf hbook hS hT hβ hF h, fun K hK ↦
        .inr (Admissible.traces (h K hK))⟩
    · exact ⟨(h.stageGood M hb hbf hF).1, fun K hK ↦ .inl (h K hK)⟩) _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hB, hC⟩ := not_bounding_and_not_meagreCovering M hb hbf hA hs hcof hG
  have hnCH : ¬ CHIn N := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨M.extend P hG, S, hsN hS, hTN, coherent_of_merging hS hT hm,
    fun Q hQc hQt hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦
      exists_filter hb hbf hbook hhit hS hT hG hQ hQc hQt h𝒟 h𝒟i h𝒟d, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 h2, hsplit.splittingNumberEqAleph1In (hsN hA), hB, hC⟩

/-- **Souslin's hypothesis with `𝔰 = ℵ₁ < 𝔟`.** There is a model of `𝔠 = 2^ℵ₁ = ℵ₂` with no Souslin
tree and no uncountable `Q`-set, in which the splitting number is `ℵ₁`, and neither the bounding
number nor the covering number of the meagre ideal is `ℵ₁`. -/
theorem exists_ctm_noSouslin_noQSet :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨N, S, hS, hT, hc, hMA, hc2, hp, hs, hB, hC⟩ := exists_ctm_martinAxiomTraces.{u}
  let P := b3SouslinTreePoset S hS hT
  obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
  refine ⟨N.extend P hG, ?_, (souslinTree_powerAleph1EqContinuumIn_iff N hS hT hG).mpr hp,
    (souslinTree_splittingNumberEqAleph1In_iff N hS hT hG).mpr hs,
    fun h ↦ hB ((souslinTree_boundingNumberEqAleph1In_iff N hS hT hG).mp h),
    fun h ↦ hC ((souslinTree_meagreCoveringEqAleph1In_iff N hS hT hG).mp h),
    souslinTree_not_existsQSetIn N hS hT hG, not_existsBinarySouslinTreeIn N hS hT hc hMA hG⟩
  unfold ContinuumEqAleph2In at hc2 ⊢
  rw [souslinTree_powersetIn_omega_eq N hS hT hG,
    ccc_aleph2In_eq N P (b3SouslinTreePoset_hasCCC S hS hT) hG]
  exact ⟨(souslinTree_hasInjectionIn_iff N hS hT hG aleph2In_mem (powersetIn_mem omega_mem)).mpr
    hc2.1, (souslinTree_hasInjectionIn_iff N hS hT hG (powersetIn_mem omega_mem)
      aleph2In_mem).mpr hc2.2⟩

end TopologyByExample.Forcing.HechlerSouslin
