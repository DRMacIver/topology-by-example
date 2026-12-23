/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementIn
public import TopologyByExample.Forcing.Iteration.Succ
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.Mathias.Slalom
public import TopologyByExample.Forcing.Mathias.Souslin
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Mathias.Catch
import TopologyByExample.Forcing.Mathias.Tail

/-!
# The Mathias model

Iterate Mathias forcing with countable supports for `ω₂` steps over a model of CH. Each family of
at most `ℵ₁` reals belongs to an intermediate model, and the next Mathias real dominates its
functions and is not split by its sets. The Mathias reals also witness sparse agreement, and so
Borel's conjecture holds. Souslin trees of the ground model remain Souslin.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Mathias

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G)

include hG in
/-- The filter below a coordinate is generic. -/
theorem stage_isGeneric {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    IsGeneric (csIterPoset M (mathiasIterSpec M) hα)
      {p | p ∈ (csIterPoset M (mathiasIterSpec M) hα).P ∧ p ∈ G} :=
  csIter_generic_restrict (mathiasIterSpec M) hα (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (mathiasIterSpec M) hα) hG

/-- The model before a coordinate of the iteration. -/
noncomputable abbrev stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : CTM.{u} :=
  M.extend _ (stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hα))

/-- The iteration adds a Mathias real over each intermediate model. The reals of the final model
are localised in the model obtained by adding it. -/
theorem exists_real {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric (mathiasPoset (stage M hG hα).carrier) H,
      ((stage M hG hα).extend _ hH).carrier ⊆ (M.extend _ hG).carrier ∧
      ∀ f ∈ omegaFunsIn ((stage M hG hα).extend _ hH).carrier,
        ∀ g ∈ omegaFunsIn (M.extend _ hG).carrier,
          ∃ w ∈ omegaFunsIn (stage M hG hα).carrier,
            ∃ A ∈ ((stage M hG hα).extend _ hH).carrier, IsFunction A ∧ dom A = ZFSet.omega ∧
              ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply f n) (apply f n) ∧
                HasInjectionIn ((stage M hG hα).extend _ hH).carrier (apply A n) (apply w n) ∧
                (apply g n ⊆ apply f n → apply g n ∈ apply A n) := by
  let _ := mathiasTreeIteration.{u}
  have hs := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have hJ := stage_isGeneric M hG hi
  have hK := stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hα)
  let s : CSIterSucc.Stage := ⟨M, _, mathiasIterSpec M, α, hα, hi, _, hJ⟩
  have hk : s.K = {p | p ∈ s.pre.P ∧ p ∈ G} := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono (mathiasIterSpec M) s.index_mem (csIter_mem_M (mathiasIterSpec M) hi)
      s.lo_subset h.1
  obtain ⟨H, hH, he, -⟩ := s.split hK hk (mathiasIterStageQ_eval M hα hK)
  have he : (M.extend _ hJ).carrier = ((stage M hG hα).extend _ hH).carrier := he
  have hsub : (M.extend _ hJ).carrier ⊆ (M.extend _ hG).carrier := by
    have h := (csIterInclEmbedding M (mathiasIterSpec M) hi (ZFSet.mem_insert _ _)
      (csIter_subset_kappa (mathiasIterSpec M) hi)).genericExtension_subset G
    rw [csIterInclEmbedding_preimage] at h
    exact h
  refine ⟨H, hH, he ▸ hsub, fun f hf g hg ↦ ?_⟩
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨w, hw, A, hA, hAf, hAd, h⟩ := TreeLocalization.localization M hG hi
    (mem_omegaFunsIn.mpr ⟨he.symm ▸ hfM, hff⟩) hg
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw
  refine ⟨w, mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hK.one_mem hwM, hwf⟩, A,
    he.subset hA, hAf, hAd, fun n hn ↦ ?_⟩
  obtain ⟨h1, ⟨i, hi, hi'⟩, h3⟩ := h n hn
  exact ⟨h1, ⟨i, he.subset hi, hi'⟩, h3⟩

variable (hCH : CHIn M.carrier)
include hCH

/-- Families of at most `ℵ₁` functions belong to a model before some coordinate. -/
theorem exists_stage_funs {F : ZFSet.{u}} (hF : F ∈ (M.extend _ hG).carrier)
    (hs : F ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (h1 : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, F ∈ (stage M hG hα).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  exact csIter_catch_aleph1_set (mathiasIterSpec M) hCH (mathiasIterSpec_allProper M)
    (mathiasIterSpec_isoFixed M) hG hww (hasInjectionIn_trans hww hw aleph1In_mem
      hasInjectionIn_omega_prod_omega (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)))
    hF (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) h1

include hG in
/-- In the Mathias model `𝔟 > ℵ₁`. -/
theorem not_boundingNumberEqAleph1In : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, h1, hs, hunb⟩
  obtain ⟨α, hα, hFα⟩ := exists_stage_funs M hG hCH hF hs h1
  obtain ⟨H, hH, hsub, -⟩ := exists_real M hG hα
  obtain ⟨hr, hrf⟩ := mem_omegaFunsIn.mp (real_mem_omegaFunsIn (stage M hG hα) hH)
  obtain ⟨f, hf, hn⟩ := hunb _ (mem_omegaFunsIn.mpr ⟨hsub hr, hrf⟩)
  obtain ⟨m, hm, h⟩ := real_dominates hH
    (mem_omegaFunsIn.mpr ⟨trans hFα hf, (mem_omegaFunsIn.mp (hs hf)).2⟩)
  exact hn ⟨m, hm, fun n hω hmn ↦
    (isOrdinal_omega.mem (apply_mem_codomain hrf hω)).isTransitive _ (h n hω hmn)⟩

include hG in
/-- In the Mathias model `𝔰 > ℵ₁`. -/
theorem not_splittingNumberEqAleph1In :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨S, hS, hSi, h1, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨α, hα, hSα⟩ := csIter_catch_aleph1_set (mathiasIterSpec M) hCH
    (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) hS (fun f hf ↦ (hSi f hf).1) h1
  have hSα : S ∈ (stage M hG hα).carrier := hSα
  obtain ⟨H, hH, hsub, -⟩ := exists_real M hG hα
  obtain ⟨hr, hrf⟩ := mem_omegaFunsIn.mp (real_mem_omegaFunsIn (stage M hG hα) hH)
  have hri := isFunction_of_isFunc hrf
  let d := real (stage M hG hα).carrier H
  have hd {n} (hn : n ∈ ZFSet.omega) : apply d n ∈ ZFSet.omega := apply_mem_codomain hrf hn
  have hran {y} : y ∈ ran d ↔ ∃ n ∈ ZFSet.omega, y = apply d n := by
    refine mem_ran.trans ⟨fun ⟨n, hn⟩ ↦ ⟨n, (ZFSet.pair_mem_prod.mp (hrf.1 hn)).1,
      (apply_eq_of_mem hri hn).symm⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨n, pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)⟩
  have hge (n : ℕ) : zfNat n ⊆ apply d (zfNat n) := by
    induction n with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      have h := real_strictMono hH (zfNat_mem_omega (n + 1)) (zfNat_mem_iff.mpr n.lt_succ_self)
      obtain ⟨a, ha⟩ := mem_omega_iff.mp (hd (zfNat_mem_omega n))
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (hd (zfNat_mem_omega (n + 1)))
      change apply d _ ∈ apply d _ at h
      rw [ha, hb, zfNat_mem_iff] at h
      rw [ha, zfNat_subset_iff] at ih
      rw [hb, zfNat_subset_iff]
      omega
  have hinf : IsInfiniteSubOmega (ran d) := by
    refine ⟨fun y hy ↦ ?_, fun m hm ↦ ?_⟩
    · obtain ⟨n, hn, rfl⟩ := hran.mp hy
      exact hd hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hran.mpr ⟨_, zfNat_mem_omega (m + 1), rfl⟩,
      hge (m + 1) (zfNat_mem_iff.mpr m.lt_succ_self)⟩
  -- A subset of the range which omits a tail of the values is finite.
  have hfin {Y m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hY : Y ⊆ ran d)
      (h : ∀ n ∈ ZFSet.omega, m ⊆ n → apply d n ∉ Y) : ¬ IsInfiniteSubOmega Y := by
    rintro ⟨-, hi⟩
    obtain ⟨y, hy, hmy⟩ := hi _ (hd hm)
    obtain ⟨n, hn, rfl⟩ := hran.mp (hY hy)
    refine h n hn ?_ hy
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    refine zfNat_subset_iff.mpr (le_of_not_gt fun hji ↦ ?_)
    exact ZFSet.mem_asymm hmy
      (real_strictMono hH (zfNat_mem_omega i) (zfNat_mem_iff.mpr hji))
  obtain ⟨Z, hZ, h2, h3⟩ := hsp (ran d)
    ((mem_powersetIn omega_mem).mpr ⟨ran_mem (hsub hr), hinf.1⟩) hinf
  obtain ⟨m, hm, h | h⟩ := real_homogeneous hH (trans hSα hZ)
  · exact hfin hm (fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1)
      (fun n hn hmn hy ↦ (ZFSet.mem_sdiff.mp hy).2 (h n hn hmn)) h3
  · exact hfin hm (fun _ hy ↦ (ZFSet.mem_inter.mp hy).1)
      (fun n hn hmn hy ↦ h n hn hmn (ZFSet.mem_inter.mp hy).2) h2

include hG in
/-- In the Mathias model each separated family of at most `ℵ₁` functions has a reindexing with
sparse agreement. -/
theorem sparseAgreementIn : SparseAgreementIn (M.extend _ hG).carrier := by
  intro X hX hs h1 hbd hsep
  obtain ⟨α, hα, hXα⟩ := exists_stage_funs M hG hCH hX hs h1
  obtain ⟨H, hH, hsub, htail⟩ := exists_real M hG hα
  have hf := real_mem_omegaFunsIn (stage M hG hα) hH
  obtain ⟨hr, hrf⟩ := mem_omegaFunsIn.mp hf
  have hXs : X ⊆ omegaFunsIn (stage M hG hα).carrier :=
    fun _ hx ↦ mem_omegaFunsIn.mpr ⟨trans hXα hx, (mem_omegaFunsIn.mp (hs hx)).2⟩
  have hin : (stage M hG hα).carrier ⊆ (M.extend _ hG).carrier :=
    (subset_genericExtension _ hH.one_mem).trans hsub
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hsub hr, hrf⟩, fun g hg ↦ ?_⟩
  obtain ⟨w, hw, A, hA, hAf, hAd, hsl⟩ := htail _ hf g hg
  obtain ⟨C, hC, -, ⟨i, hi, hi'⟩, h⟩ := avoid (stage M hG hα) hH hXα hXs hbd hsep hA hAf hAd hw
    fun n hn ↦ ⟨(hsl n hn).1, (hsl n hn).2.1⟩
  refine ⟨C, hin hC, ⟨i, hin hi, hi'⟩, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := h x hx hxC
  refine ⟨m, hm, fun n hn hmn he ↦ h n hn hmn ?_⟩
  rw [he]
  exact (hsl n hn).2.2 (he ▸ hbd x hx _ (apply_mem_codomain hrf hn))

include hG in
/-- The continuum of the Mathias model is `ℵ₂`. -/
theorem continuumEqAleph2In : ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      fun h ↦ not_boundingNumberEqAleph1In M hG hCH (chIn_implies_boundingNumberEqAleph1In h),
    csIter_continuum_le _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG⟩

end Mathias

/-- The Mathias model over a constructible model, with a pair of Souslin trees. -/
theorem exists_ctm_mathias_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ BorelIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  obtain ⟨h1, -, -⟩ := csIter_cardinal_upper_bounds _ (mathiasIterPoset_hasAleph2CC M hCH)
    (fun _ _ _ ↦ rfl) (mathiasIterPoset_isProper M) hGCH hG
  have hc := Mathias.continuumEqAleph2In M hG hCH
  exact ⟨M.extend _ hG, hN _ (subset_genericExtension _ hG.one_mem)
      (csIter_alephNatIn_eq _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG 1)
      (mathiasIter_preserves_binarySouslinTree M hW hWT hG), hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 hc.1,
    Mathias.not_splittingNumberEqAleph1In M hG hCH, Mathias.not_boundingNumberEqAleph1In M hG hCH,
    BorelIn.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH)⟩

/-- The Mathias model over a model of CH with `2^ℵ₁ > ℵ₂`, with a Souslin tree. -/
theorem exists_ctm_mathias_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      BorelIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  have hc := Mathias.continuumEqAleph2In M hG hCH
  exact ⟨M.extend _ hG, hc,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG) hc.2 hp,
    Mathias.not_splittingNumberEqAleph1In M hG hCH, Mathias.not_boundingNumberEqAleph1In M hG hCH,
    BorelIn.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH),
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      mathiasIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

end TopologyByExample.Forcing
