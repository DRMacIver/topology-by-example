/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniformisingRows.CodedMartin
import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.UniformisingRows.CodedStep
import TopologyByExample.Forcing.UniformisingRows.NamedBook
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model

/-!
# A model of the forcing axiom for reducts with `non(ℳ) = ℵ₁`

Let `V` be a model of `2^ℵ₁ = ℵ₂`; the continuum hypothesis is not needed. Add `ω₁` Cohen reals to
`V`, and iterate `ω₂` times with finite supports, using all posets on `ω₁` whose compatibility
relation is coded in `V`. In the last model the forcing axiom for reducts of `σ`-centred posets of
size `ℵ₁` in `V` holds, and the `ω₁` Cohen reals are not meagre.

* `exists_coded_iteration`: the model. The parameter `s` says whether Souslin trees are used, too.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A poset whose order is coded in an inner model is `σ`-centred. -/
private theorem isSigmaCentredIn_of_codedBy {V N : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel N] (Q : ForcingPoset N) (hQ : Q.P ∈ V) {H e : ZFSet.{u}} (hH : H ∈ N)
    (he : e ∈ N) (h : CodedBy H (b3FinSubsetsIn V Q.P) Q.P Q.le e) : IsSigmaCentredIn N Q := by
  obtain ⟨g, hg, hgt, hgc⟩ := h.centred
  have hR : Definable2 N (fun ξ n ↦ ∃ a ∈ Q.P, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair a n ∈ g) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.pair_mem 0 2 5))).toDefinable2
      (M := N) [Q.P, e, g] (by simp [Q.P_mem, he, trans hH hg])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨c, hc, hcf, hcR⟩ := exists_selector_of_definable Q.P_mem omega_mem hR fun ξ hξ ↦ by
    obtain ⟨a, ha, -⟩ := h.func.2 ξ hξ
    have haP := (ZFSet.pair_mem_prod.mp (h.func.1 ha)).2
    obtain ⟨n, hn, han⟩ := hgt a haP
    exact ⟨n, hn, a, haP, ha, han⟩
  refine isSigmaCentredIn_of_colours Q hQ hc hcf fun n hn A hA hAn ↦ hgc n hn A hA fun ξ hξ ↦ ?_
  have hξP := ((mem_finSubsetsIn_iff hQ).mp hA).1 hξ
  exact apply_eq_of_mem (isFunction_of_isFunc hcf) (hAn ξ hξ) ▸ hcR ξ hξP

/-- **The iteration.** Let `V` be a model of `2^ℵ₁ = ℵ₂`. There is a larger model `N` with the same
`ω₁` which satisfies the forcing axiom for reducts of `σ`-centred posets of size `ℵ₁` in `V`, with
`2^ℵ₁ ≤ ℵ₂` and `non(ℳ) = ℵ₁`. If `s` is false then the Souslin trees of `V` are Souslin trees of
`N`. -/
theorem exists_coded_iteration (s : Prop) (V : CTM.{u})
    (hpow : HasInjectionIn V.carrier (powersetIn V.carrier (aleph1In V.carrier))
      (aleph2In V.carrier)) :
    ∃ N : CTM.{u}, ∃ I ∈ N.carrier, IsCountableIn N.carrier I ∧
      CodedMartin V.carrier N.carrier I s ∧
      (∀ C ∈ N.carrier, IsClubIn N.carrier C → ∃ C₀ ∈ V.carrier, IsClubIn V.carrier C₀ ∧ C₀ ⊆ C) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) (aleph2In N.carrier) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) ∧
      MeagreUniformityEqAleph1In N.carrier ∧
      (¬ s → ∀ T ∈ V.carrier, IsBinarySouslinTreeIn V.carrier T →
        IsBinarySouslinTreeIn N.carrier T) := by
  -- Add `ω₁` Cohen reals.
  obtain ⟨G₀, hG₀, -⟩ := exists_generic V (addOne V) (addOne V).one_mem_P
  have hVM : V.carrier ⊆ (V.extend _ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
  have hccc₀ : HasCCC V.carrier (addOne V) := cohenPoset_hasCCC aleph1In_mem
  have h1M : aleph1In (V.extend _ hG₀).carrier = aleph1In V.carrier :=
    ccc_aleph1In_eq V _ hccc₀ hG₀
  have hpowM := (ccc_aleph2_poset_pow1To2_of_pow1To2 V (addOne V) hccc₀
    (hasInjectionIn_trans (addOne V).P_mem aleph1In_mem aleph2In_mem
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)) (hasInjectionIn_of_subset aleph1In_mem
          (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))) hpow hG₀).2
  have hclub₀ := fun C ↦ ccc_club_contains_ground_club V _ hccc₀ hG₀ (C := C)
  have hd := cohenData_in hG₀
  have hesc := cohenData_escapes hG₀
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG₀
  have hdW := cohenData_W hG₀
  have hdL := cohenData_L hG₀
  have hdZ := cohenData_Z hG₀
  have hdF := cohenData_F hG₀
  have hTree₀ : ∀ T ∈ V.carrier, IsBinarySouslinTreeIn V.carrier T →
      IsBinarySouslinTreeIn (V.extend _ hG₀).carrier T := fun T hT hST ↦
    cohenPoset_preserves_binarySouslinTree V aleph1In_mem hG₀ hT hST
  generalize cohenData hG₀ = d at *
  generalize V.extend _ hG₀ = M at *
  have hω : ZFSet.omega.{u} ∈ V.carrier := omega_mem
  have hF := b3FinSubsetsIn_mem hω
  have hFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F) := by
    rw [hdF]
    exact (isCountableIn_prod rndBinSeqs_mem hF isCountableIn_rndBinSeqs
      (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        isCountableIn_omega)).in_larger_model hVM
  have hW : d.W = aleph1In M.carrier := hdW.trans h1M.symm
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have h1 := aleph1In_mem (M := V.carrier)
  have h11 := prod_mem h1 h1
  have hω1 : ZFSet.omega ⊆ aleph1In V.carrier := omega_subset_aleph1In
  have h01 : ∅ ∈ aleph1In V.carrier := hω1 ZFSet.omega_zero
  -- The iteration.
  obtain ⟨H, hHd⟩ : ∃ H, H = powersetIn V.carrier
    (ZFSet.prod (aleph1In V.carrier) (aleph1In V.carrier)) := ⟨_, rfl⟩
  have hH : H ∈ V.carrier := hHd ▸ powersetIn_mem h11
  have hFn := b3FinSubsetsIn_mem h1
  obtain ⟨Ψ, hΨ, hΨi⟩ := exists_codedNice_formula.{u} s
  have hp := codedParam_mem (hVM hH) (hVM hFn) hI (hVM h1)
  replace hΨi := hΨi H (b3FinSubsetsIn V.carrier (aleph1In V.carrier))
    (ZFSet.prod rndBinSeqs d.F) (aleph1In V.carrier)
  generalize codedParam H (b3FinSubsetsIn V.carrier (aleph1In V.carrier))
    (ZFSet.prod rndBinSeqs d.F) (aleph1In V.carrier) = p at hp hΨi
  obtain ⟨book, hb, hbf, hgood, hhit⟩ :=
    FSBook.exists_book_always M hpowM (Φ := FSBook.Witnessed Ψ) (.ex hΨ) hp
  let B : Book M := ⟨book, hb, hbf⟩
  have hB (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) : ∃ e ∈ (M.extend _ hK).carrier,
        CodedNice H (b3FinSubsetsIn V.carrier (aleph1In V.carrier)) (ZFSet.prod rndBinSeqs d.F) s
          (M.extend _ hK).carrier (aleph1In V.carrier) (B.rel hβ K) e := by
    obtain ⟨e, he, h⟩ := hgood β hβ hg K hK
    rw [h1M] at h
    exact ⟨e, he, (hΨi _ _ _).mp h⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hccc : HasCCC M.carrier (B.poset B.index_top) :=
    fsIter_hasCCC M B.mem B.func _ B.index_top
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hVN := hVM.trans hMN
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hdN := hd.mono hMN
  obtain ⟨hc, hp1⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hccc hasInjectionIn_fsDomain_aleph2 hpowM hG
  refine ⟨M.extend _ hG, _, hMN hI, hFc.in_larger_model hMN,
    ⟨hVN, h1N.trans h1M, fun Q hQ hQc hQr J hJN hJi Δ hΔ hdense ↦ ?_⟩, fun C hC hCc ↦ ?_, hc, hp1,
      ?_, fun hs T hT hST ↦ ?_⟩
  · rw [h1N] at hQ hJi
    refine FSBook.exists_filter_witness (M := M) hb hbf hΨ hp hhit
      (fun N N' hNN X Y h ↦ ?_) (fun α hα K hK ↦ ?_) (fun N R hR ↦ ?_) hG Q hQ
        (fun π hπ l _ hπf hπ0 hπs hls hl ↦ ?_) hJN hJi hΔ hdense
    · rw [h1M] at h ⊢
      exact (hΨi _ _ _).mpr (((hΨi _ _ _).mp h).anti hNN)
    · have hs := subset_genericExtension (FSBook.before M hb hbf hα) hK.one_mem
      have h0 : ({∅} : ZFSet.{u}) ∈ M.carrier := by
        simpa using insert_mem (empty_mem M.carrier) (empty_mem M.carrier)
      refine ⟨ZFSet.prod (aleph1In V.carrier) {∅}, hs (prod_mem (hVM h1) h0), ?_⟩
      rw [h1M]
      refine (hΨi _ _ _).mpr (codedNice_full s _ h01
        (fun A hA ↦ ((mem_finSubsetsIn_iff h1).mp hA).1) ?_ ?_)
      · exact hHd ▸ (mem_powersetIn h11).mpr ⟨h11, fun _ h ↦ h⟩
      · refine hHd ▸ (mem_powersetIn h11).mpr ⟨prod_mem h1 hω, fun z hz ↦ ?_⟩
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hω1 hb⟩
    · obtain ⟨e, -, h⟩ := hR
      rw [h1M] at h ⊢
      exact ((hΨi _ _ _).mp h).1
    · rw [h1M] at hπf hπs hls hl ⊢
      obtain ⟨Y, hY, hYs, h⟩ := exists_codedNice hVN hdN (h1N.trans h1M) (hW.trans h1N.symm)
        (hMN hI) Q hQc hQr hπ hπf hπ0 hπs hls hl
      exact ⟨Y, hY, hYs, (hΨi _ _ _).mpr (hHd ▸ h)⟩
  · obtain ⟨C₁, hC₁, hC₁c, h⟩ := ccc_club_contains_ground_club M _ hccc hG hC hCc
    obtain ⟨C₀, hC₀, hC₀c, h'⟩ := hclub₀ C₁ hC₁ hC₁c
    exact ⟨C₀, hC₀, hC₀c, h'.trans h⟩
  · have h := Book.escapes_extend_coded (B := B) hVM h1M hd hW hdZ hdF hFc (hVM hj) hJ hH
      (fun β hβ hg K hK ↦ by
        obtain ⟨e, he, -, h⟩ := hB β hβ hg K hK
        rw [h1M]
        exact h.imp (fun h ↦ ⟨e, he, h⟩) fun h ↦ h.2) hesc _ B.index_top G hG
    refine h.meagreUniformityEqAleph1In hdN (hW.trans h1N.symm) ?_ ?_ ?_
    · rw [hdL]
      exact fun x hx ↦ have h := mem_cantorRealsIn.mp hx; mem_cantorRealsIn.mpr ⟨hMN h.1, h.2⟩
    · rw [hdZ]
      exact (mem_powersetIn hω).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω
  · refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg K hK ↦ ?_) B.index_top hG (hVM hT) (hTree₀ T hT hST)
    obtain ⟨e, he, -, h⟩ := hB β hβ hg K hK
    have h := h.resolve_right fun h ↦ hs h.1
    have hP : aleph1In M.carrier ∈ V.carrier := h1M ▸ h1
    rw [← h1M] at h
    exact isSigmaCentredIn_of_codedBy (V := V.carrier) _ hP
      (subset_genericExtension _ hK.one_mem (hVM hH)) he h

end TopologyByExample.Forcing
