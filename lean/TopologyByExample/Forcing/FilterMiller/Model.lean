/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.FilterMiller.Reaping
public import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.FilterMiller.Real
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.Mathias.Catch
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category

/-!
# The model given by the forcing with big families

Iterate the forcing with big families with countable supports for `ω₂` steps over a model of CH.
Each family of at most `ℵ₁` sets of natural numbers belongs to an intermediate model, and the
next generic real is not split by it, so `𝔰 > ℵ₁`. A P-point of the ground model generates an
ultrafilter in the final model, so `𝔟 = cov(ℳ) = ℵ₁`. Souslin trees of the ground model remain
Souslin.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FilterMiller

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (iterPoset M) G)

/-- The iteration adds a generic real over each intermediate model. -/
theorem exists_real {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hK : IsGeneric (csIterPoset M (iterSpec M) (ZFSet.mem_insert_of_mem _ hα))
      {p | p ∈ (csIterPoset M (iterSpec M) (ZFSet.mem_insert_of_mem _ hα)).P ∧ p ∈ G}) :
    ∃ H, ∃ hH : IsGeneric (fmPoset (M.extend _ hK).carrier) H,
      ((M.extend _ hK).extend _ hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (isLimitOrdinal_aleph2In.2.2 _ hα)
  have hJ := csIter_generic_restrict (iterSpec M) hi (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (iterSpec M) hi) hG
  let s : CSIterSucc.Stage := ⟨M, _, iterSpec M, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono (iterSpec M) s.index_mem (csIter_mem_M (iterSpec M) hi) s.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := s.split hK hk (iterStageQ_eval M hα hK)
  have he : (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := he
  have hsub : (M.extend _ hJ).carrier ⊆ (M.extend _ hG).carrier := by
    have h := (csIterInclEmbedding M (iterSpec M) hi (ZFSet.mem_insert _ _)
      (csIter_subset_kappa (iterSpec M) hi)).genericExtension_subset G
    rw [csIterInclEmbedding_preimage] at h
    exact h
  exact ⟨H, hH, he ▸ hsub⟩

variable (hCH : CHIn M.carrier)
include hCH hG

/-- In the final model `𝔰 > ℵ₁`. -/
theorem not_splittingNumberEqAleph1In :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨S, hS, hSi, h1, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨α, hα, hSα⟩ := csIter_catch_aleph1_set (iterSpec M) hCH (iterSpec_allProper M)
    (iterSpec_isoFixed M) hG hw (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) hS
    (fun f hf ↦ (hSi f hf).1) h1
  obtain ⟨H, hH, hsub⟩ := exists_real M hG hα _
  let R := realSet H
  have hinf : IsInfiniteSubOmega (st R) := by
    refine ⟨st_subset R, fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := realSet_infinite hH (m + 1)
    exact ⟨zfNat a, mem_st.mpr ⟨a, ha, rfl⟩, zfNat_mem_iff.mpr hma⟩
  obtain ⟨Z, hZ, h2, h3⟩ := hsp (st R) ((mem_powersetIn omega_mem).mpr
    ⟨hsub (realSet_mem hH), hinf.1⟩) hinf
  have hZr : Real (M.extend _ (csIter_generic_restrict (iterSpec M) (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert _ _) (csIter_subset_kappa (iterSpec M) (ZFSet.mem_insert_of_mem _ hα))
        hG)).carrier (rd ℕ Z) := real_rd (trans hSα hZ)
  obtain ⟨m, h | h⟩ := realSet_unsplit hH hZr
  · obtain ⟨x, hx, hmx⟩ := h3.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact hxZ (h a ha (zfNat_mem_iff.mp hmx).le)
  · obtain ⟨x, hx, hmx⟩ := h2.2 _ (zfNat_mem_omega m)
    obtain ⟨hx, hxZ⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact h a ha (zfNat_mem_iff.mp hmx).le hxZ

/-- The continuum of the final model is `ℵ₂`. -/
theorem continuumEqAleph2In : ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      fun h ↦ not_splittingNumberEqAleph1In M hG hCH (chIn_implies_splittingNumberEqAleph1In h),
    csIter_continuum_le _ hCH (iterSpec_allProper M) (iterSpec_isoFixed M) hG⟩

end FilterMiller

/-- A model of `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `𝔠 = ℵ₂ < 2^ℵ₁` and a Souslin tree. -/
theorem exists_ctm_filterMiller_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ MillerReapingIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (FilterMiller.iterPoset M)
    (FilterMiller.iterPoset M).one_mem_P
  have hc := FilterMiller.continuumEqAleph2In M hG hCH
  have hr := FilterMiller.iter_reaping M hCH hG
  exact ⟨M.extend _ hG, hc,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (FilterMiller.iterSpec_allProper M) (FilterMiller.iterSpec_isoFixed M) hG) hc.2 hp,
    FilterMiller.not_splittingNumberEqAleph1In M hG hCH, hr, hr.boundingNumberEqAleph1In,
    hr.meagreCoveringEqAleph1In, ⟨T, subset_genericExtension _ hG.one_mem hT,
      FilterMiller.iter_souslin M hT hTS hG⟩⟩

end TopologyByExample.Forcing
