/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Model
public import TopologyByExample.Forcing.PowerCollapse.Collapse
public import TopologyByExample.Forcing.SubOstaszewski.Construct
public import TopologyByExample.Forcing.SubOstaszewski.Iteration
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.LargePower.Ground
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.LargePower.Ground

/-!
# Models with a dense system of neighbourhoods and large cardinal invariants

A dense system of neighbourhoods from the diamond principle survives the addition of Cohen reals,
the finite support iterations which give Martin's axiom for σ-centred posets, large splitting and
bounding numbers, or a small splitting number with a large bounding number, and also the collapse
of `2^ℵ₁`. In all these models there is a dense system of neighbourhoods, hence a sub-Ostaszewski
space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel

/-- Dense systems persist to a larger model with the same sequences of length `ω₁`. -/
theorem ExistsDenseSystemIn.of_noNewAleph1Sequences {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hN : NoNewAleph1Sequences M N) (h : ExistsDenseSystemIn M) :
    ExistsDenseSystemIn N := by
  obtain ⟨T, hT, hd⟩ := h
  refine ⟨T, hN.subset hT, hd.mono hN.subset hN.aleph1In_eq fun Y hY hYs hYc ↦ ?_⟩
  have hYM : Y ∈ powersetIn M (aleph1In M) :=
    hN.powersetIn_aleph1In_eq ▸ (mem_powersetIn aleph1In_mem).mpr ⟨hY, hYs⟩
  obtain ⟨hYM, hYs⟩ := (mem_powersetIn aleph1In_mem).mp hYM
  rw [hN.aleph1In_eq]
  exact hd.2.2.2 Y hYM hYs fun hc ↦ hYc (hN.up hc)

/-- Cohen's poset has property K. -/
theorem hasPropertyKIn_cohenPoset {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}
    (hκ : κ ∈ M) : HasPropertyKIn M (cohenPoset M κ hκ) :=
  fun _ hρ hρf ↦ cohenPoset_precaliber_aleph1 hκ hρ hρf

/-- Adding Cohen reals preserves the existence of a dense system. -/
theorem ExistsDenseSystemIn.extend_cohenPoset (M : CTM.{u}) (h : ExistsDenseSystemIn M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    ExistsDenseSystemIn (M.extend _ hG).carrier :=
  h.extend_of_propertyK M _ (cohenPoset_hasCCC hκ) (hasPropertyKIn_cohenPoset hκ) hG

/-- Martin's axiom for σ-centred posets with `𝔠 = ℵ₂` is consistent with a dense system. -/
theorem exists_ctm_denseSystem_martinAxiomSigmaCentred :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      MartinAxiomSigmaCentredIn N.carrier ∧ ContinuumEqAleph2In N.carrier := by
  obtain ⟨M, -, hGCH, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hTd⟩ := existsDenseSystemIn_of_diamondIn hD.2
  obtain ⟨S, hS, hSS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD.2
  obtain ⟨b, hb, hbf, hbs, hbh⟩ := b3_exists_sigmaCentred_book (M := M.carrier) hGCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hMA : b3MAaleph1SigmaCentred (M.extend P hG).carrier :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M hb hbf hbh hG
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA
      (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2 hGCH hG).1⟩
  have hst (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) hGood K hK :=
    (b3_fsIter_isSigmaCentred_iff M hb hbf (ZFSet.mem_insert_of_mem _ hβ)
      (apply_mem_codomain hbf hβ) hGood.1).mp (hbs β hβ hGood) K hK
  exact ⟨M.extend P hG, ⟨T, hsub hT, hTd.fsIter M hb hbf hT hst hκ hG⟩, ⟨S, hsub hS,
    fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf hst hκ hG hS hSS⟩,
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA hc, hc⟩

/-- A model of the continuum hypothesis with `2^ℵ₁ > ℵ₂`, a dense system and a Souslin tree. -/
theorem exists_ctm_denseSystem_ch_large_power :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ ExistsDenseSystemIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (aleph2In M.carrier) := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, hD, hS, -⟩ := exists_ctm_model5a_full.{u}
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  refine ⟨M, hCH, existsDenseSystemIn_of_diamondIn hD, hS, fun h ↦
    not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_⟩
  exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
    (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
      (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem h1) aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP h1 hCH) h))

/-- `𝔠 = ℵ₂ < 2^ℵ₁` and `𝔟 = 𝔰 = ℵ₂` are consistent with a dense system. -/
theorem exists_ctm_denseSystem_splitting :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTd⟩, ⟨S, hS, hSS⟩, hp⟩ := exists_ctm_denseSystem_ch_large_power.{u}
  obtain ⟨e, he, hes, he0⟩ := b3_exists_eStems (M := M.carrier)
  obtain ⟨b, hb, hbf, hbook⟩ := b3_exists_book7b M hCH he hes he0
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hs := b3_book7b_not_splittingNumberEqAleph1In M hb hbf he hes.1
    (fun α hα ↦ ⟨(hbook α hα).1, (hbook α hα).2.2.2⟩) hG
  have hB := b3_book7b_not_boundingNumberEqAleph1In M hb hbf he hes.1
    (fun α hα ↦ ⟨(hbook α hα).1, (hbook α hα).2.2.2⟩) hG
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h), ccc_aleph2In_eq M P hccc hG ▸
        b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
          (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG⟩
  have hst (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (hGood : FSStageGood M.carrier β (fsIterLe M.carrier b β) (apply b β)) K hK :=
    (b3_fsIter_isSigmaCentred_iff M hb hbf (ZFSet.mem_insert_of_mem _ hβ)
      (apply_mem_codomain hbf hβ) hGood.1).mp (hbook β hβ).2.2.1 K hK
  exact ⟨M.extend P hG, ⟨T, hsub hT, hTd.fsIter M hb hbf hT hst hκ hG⟩, ⟨S, hsub hS,
    fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf hst hκ hG hS hSS⟩, hc,
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hc.2 hp,
    hs, hB⟩

/-- `𝔠 = ℵ₂ < 2^ℵ₁`, `𝔰 = ℵ₁` and `𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` are consistent with a dense
system. -/
theorem exists_ctm_denseSystem_hechler :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTd⟩, ⟨S, hS, hSS⟩, hp⟩ := exists_ctm_denseSystem_ch_large_power.{u}
  obtain ⟨b, hb, hbf, hbook⟩ := Hechler.exists_book M hCH
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  have hbook' (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :=
    let ⟨h1, h2⟩ := hbook β hβ
    (⟨h1, fun K hK ↦ (h2 K hK).2⟩ : _ ∧ _)
  have hsplit := Hechler.eventuallySplits_iteration M hb hbf hA hs hbook' _ hκ G hG
  rw [← ccc_aleph1In_eq M P hccc hG] at hsplit
  obtain ⟨hB, hC⟩ := Hechler.not_bounding_and_not_meagreCovering M hb hbf hA hs hbook' hG
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h), ccc_aleph2In_eq M P hccc hG ▸
        b3_ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
          (b3_hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG⟩
  have hst (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
      (_ : FSStageGood M.carrier β (fsIterLe M.carrier b β) (apply b β)) K hK :=
    ((hbook β hβ).choose_spec K hK).1
  exact ⟨M.extend P hG, ⟨T, hsub hT, hTd.fsIter M hb hbf hT hst hκ hG⟩, ⟨S, hsub hS,
    fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf hst hκ hG hS hSS⟩, hc,
    not_powerAleph1EqContinuumIn_of_extension M P hG (ccc_alephNatIn_eq M P hccc hG) hc.2 hp,
    hsplit.splittingNumberEqAleph1In (hsub hA), hB, hC,
    fun h ↦ hB (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)⟩

/-- The previous model after the collapse of `2^ℵ₁` to `𝔠`. -/
theorem exists_ctm_denseSystem_hechler_collapse :
    ∃ N : CTM.{u}, ExistsDenseSystemIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hd, hS, hc, -, hs, hB, hC, hU⟩ := exists_ctm_denseSystem_hechler.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (powerCollapsePoset M.carrier) (ForcingPoset.one_mem_P _)
  have hN := collapseAleph2_noNewAleph1Sequences M _ hG
  have hp := powerCollapse_powerAleph1EqContinuumIn hc hG
  exact ⟨M.extend _ hG, hd.of_noNewAleph1Sequences hN, hN.existsBinarySouslinTreeIn_iff.mpr hS,
    hN.continuumEqAleph2In hc, hp, hN.splittingNumberEqAleph1In_iff.mpr hs,
    mt hN.boundingNumberEqAleph1In_iff.mp hB, mt hN.meagreCoveringEqAleph1In_iff.mp hC,
    mt hN.meagreUniformityEqAleph1In_iff.mp hU⟩

end TopologyByExample.Forcing.SubOstaszewski
