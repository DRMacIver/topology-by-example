/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Tame
public import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.LadderRows.TameReals
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.ProperPreservation.Iterate

/-!
# Borel's conjecture from properness, the chain condition and CH at the stages

A countable support iteration of length `ω₂` of proper posets with the Laver property, in which
Laver or Mathias reals are added cofinally often, gives Borel's conjecture as soon as it has the
`ℵ₂`-chain condition and forces CH at every stage before the last. The proof is that for iterands
with the isomorphism condition, which uses only these properties.

The argument adapts that for the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver. This file was written by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit ProperIteration
open PartitionForcing hiding generic_upTo upTo_subset iter_aleph1

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Sparse agreement.** If all iterands have the Laver property and avoiding reals are added
cofinally often, then the last model has the sparse agreement property. -/
theorem AllLaver.sparseAgreementIn_of_tame (hS : AllLaver S) (hAll : Tame S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SparseAgreementIn (M.extend _ hG).carrier := by
  intro X hX hs hi hbd hsep
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  obtain ⟨α, hα, hαX⟩ := hAll.exists_stage_family hG hww
    (hasInjectionIn_trans hww hw aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1))) hX
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  obtain ⟨β, hβ, hαβ, hΦ⟩ := hav α hα
  have hsβ : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hsβ
  have hdk := csIter_subset_kappa S hd
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) hdk hG
  obtain ⟨hK, H, hH, he⟩ := exists_split_restrict (S := S) hβ hd hJ
  have hXK := hαX β hβ hαβ
  rw [extend_congr (generic_upTo hG hβ) hK (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1,
    csIterP_mono S (trans aleph2In_mem hβ) (trans aleph2In_mem hsβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩)] at hXK
  have hloc := laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) _ hd hdk G hG
  have hle := restrict_extension_subset (S := S) (hd := hd) (hk := ZFSet.mem_insert _ _) hdk hG
  rw [he] at hloc hle
  obtain ⟨r, hr, hr'⟩ := hΦ hβ _ hK H hH
  obtain ⟨w, hw', hsl⟩ := Localizes.exists_slalom (L := M.carrier)
    (V := ((M.extend _ hK).extend _ hH).carrier) (W := (M.extend _ hG).carrier) hle hloc
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw'
  obtain ⟨hrN, hrf⟩ := mem_omegaFunsIn.mp hr
  have hin : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hH.one_mem).trans hle
  refine ⟨r, mem_omegaFunsIn.mpr ⟨hle hrN, hrf⟩, fun g hg ↦ ?_⟩
  obtain ⟨A, hA, hAf, hAd, hsl⟩ := hsl r hr g hg
  obtain ⟨C, hC, ⟨i, hi, hi'⟩, h⟩ := hr' X hXK
    (fun x hx ↦ mem_omegaFunsIn.mpr ⟨trans hXK hx, (mem_omegaFunsIn.mp (hs hx)).2⟩) hbd hsep
    A hA hAf hAd w (mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hK.one_mem hwM, hwf⟩)
    fun n hn ↦ ⟨(hsl n hn).1, (hsl n hn).2.1⟩
  refine ⟨C, hin hC, ⟨i, hin hi, hi'⟩, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := h x hx hxC
  refine ⟨m, hm, fun n hn hmn he ↦ h n hn hmn ?_⟩
  rw [he]
  exact (hsl n hn).2.2 (he ▸ hbd x hx _ (apply_mem_codomain hrf hn))

/-- **Borel's conjecture.** Let a countable support iteration of length `ω₂` have proper iterands
with the Laver property, the `ℵ₂`-chain condition and CH at every stage before the last. If avoiding
reals are added cofinally often, then Borel's conjecture holds in the last model. -/
theorem AllLaver.borelIn_of_tame (hS : AllLaver S) (hAll : Tame S)
    (hav : Cofinally S AddsAvoiding)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BorelIn (M.extend _ hG).carrier :=
  BorelIn.of_sparseAgreement (hS.sparseAgreementIn_of_tame hAll hav hG)

end TopologyByExample.Forcing.ProperPreservation
