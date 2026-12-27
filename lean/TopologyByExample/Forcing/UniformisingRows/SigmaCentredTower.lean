/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.ProductComm
public import TopologyByExample.Forcing.NSVTower.CentredModel
public import TopologyByExample.Forcing.NSVTower.CentredSentence
public import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# Towers with `σ`-centred posets

Let `A` be an increasing `ω₁`-tower. For a club `C ⊆ ω₁` the poset `P(A, C)` consists of pairs of
finite sets of intervals `A α \ (A ξ ∪ k)` between consecutive members of `C`, whose unions are
disjoint.

* `ExistsSigmaCentredNSVTowerIn.extend`: a tower for which all `P(A, C)` are `σ`-centred has this
  property in every extension by a ccc poset. A club of the extension contains a club `C₀` of the
  ground model, and `P(A, C)` is contained in `P(A, C₀)`, which is the same set in both models.
* `exists_ctm_sigmaCentredNSVTower`: there is a model of `2^ℵ₁ = ℵ₂` with such a tower.

The model is the ground model of the last iteration in `exists_ctm_st_ma_sigma_centred_nsv`,
and its construction is taken from that proof, which was written by Gemini (Google's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If `C₀ ⊆ C` then `P(A, C)` is contained in `P(A, C₀)`. -/
theorem nsvPosetP_anti {M : Set ZFSet.{u}} [TransitiveModel M] {A C C₀ : ZFSet.{u}}
    (hA : A ∈ M) (hC : C ∈ M) (hC₀ : C₀ ∈ M) (h : C₀ ⊆ C) :
    nsvPosetP M A C ⊆ nsvPosetP M A C₀ := fun p hp ↦ by
  obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hd⟩ := (mem_nsvPoset_P hA hC).mp hp
  have hF {F : ZFSet.{u}} (hF : F ∈ finSubsetsIn M (nsvTriplesIn M C)) :
      F ∈ finSubsetsIn M (nsvTriplesIn M C₀) := by
    obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn (nsvTriplesIn_mem hC)).mp hF
    exact (mem_finSubsetsIn (nsvTriplesIn_mem hC₀)).mpr
      ⟨h1, fun t ht ↦ nsvTriplesIn_anti h (h2 ht), h3⟩
  exact (mem_nsvPoset_P hA hC₀).mpr ⟨F₀, hF hF₀, F₁, hF hF₁, rfl, hd⟩

/-- An increasing `ω₁`-tower remains one in a larger model with the same `ω₁`. -/
theorem IsIncOmega1TowerIn.mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {A : ZFSet.{u}} (h : IsIncOmega1TowerIn M A) :
    IsIncOmega1TowerIn N A := by
  refine ⟨⟨fun z hz ↦ ?_, fun α hα ↦ h.1.2 α (h1 ▸ hα)⟩, fun α hα ↦ h.2.1 α (h1 ▸ hα),
    fun α hα β hβ ↦ h.2.2 α (h1 ▸ hα) β (h1 ▸ hβ)⟩
  obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.1.1 hz)
  obtain ⟨ha, has⟩ := (mem_powersetIn (M := M) omega_mem).mp ha
  exact ZFSet.pair_mem_prod.mpr ⟨h1.symm ▸ hα, (mem_powersetIn omega_mem).mpr ⟨hMN ha, has⟩⟩

/-- If `C₀ ⊆ C` and `P(A, C₀)` is `σ`-centred in a smaller model with the same `ω₁`, then `P(A, C)`
is `σ`-centred. -/
theorem nsvIsSigmaCentredIn.mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {A C C₀ : ZFSet.{u}} (hA : A ∈ M) (hC₀ : C₀ ∈ M)
    (hAN : A ∈ N) (hC : C ∈ N) (hs : C₀ ⊆ C) (h : nsvIsSigmaCentredIn M (nsvPoset M A C₀ hA hC₀)) :
    nsvIsSigmaCentredIn N (nsvPoset N A C hAN hC) := by
  obtain ⟨g, hg, hgf, hgc⟩ := h
  have hP : nsvPosetP N A C₀ = nsvPosetP M A C₀ := nsvPosetP_eq_of_aleph1_eq hMN h1 hC₀
  have hsub : nsvPosetP N A C ⊆ nsvPosetP M A C₀ :=
    hP ▸ nsvPosetP_anti hAN hC (hMN hC₀) hs
  have hPN : nsvPosetP N A C ∈ N := nsvPosetP_mem hAN hC
  have hT := nsvTriplesIn_mem (M := N) hC
  refine ⟨restrict g (nsvPosetP N A C), restrict_mem (hMN hg) hPN, ⟨fun z hz ↦ ?_, fun p hp ↦ ?_⟩,
    fun n hn F hF hFn ↦ ?_⟩
  · obtain ⟨hz, p, hp, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hgf.1 hz)).2⟩
  · obtain ⟨y, hy, hu⟩ := hgf.2 p (hsub hp)
    exact ⟨y, mem_restrict.mpr ⟨hy, p, hp, y, rfl⟩, fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩
  · obtain ⟨hFM, hFP, hFf⟩ := (mem_finSubsetsIn hPN).mp hF
    have hPM : nsvPosetP M A C₀ ∈ M := nsvPosetP_mem hA hC₀
    have hF' : F ∈ finSubsetsIn M (nsvPosetP M A C₀) := by
      rw [← finSubsetsIn_eq_of_subset hMN hPM]
      exact (mem_finSubsetsIn (hMN hPM)).mpr ⟨hFM, fun p hp ↦ hsub (hFP hp), hFf⟩
    obtain ⟨r, hr, hrF⟩ := hgc n hn F hF' fun p hp ↦ (mem_restrict.mp (hFn p hp)).1
    obtain ⟨U₀, hU₀, U₁, hU₁, rfl, hd⟩ := (mem_nsvPoset_P hA hC₀).mp hr
    -- keep the intervals which belong to `C`
    have hU {U : ZFSet.{u}} (hU : U ∈ finSubsetsIn M (nsvTriplesIn M C₀)) :
        U ∩ nsvTriplesIn N C ∈ finSubsetsIn N (nsvTriplesIn N C) := by
      have hU' : U ∈ finSubsetsIn N (nsvTriplesIn M C₀) := by
        rw [finSubsetsIn_eq_of_subset hMN (nsvTriplesIn_mem hC₀)]
        exact hU
      obtain ⟨h1, -, h2⟩ := (mem_finSubsetsIn (hMN (nsvTriplesIn_mem hC₀))).mp hU'
      have h3 : U ∩ nsvTriplesIn N C ∈ N := inter_mem h1 hT
      exact (mem_finSubsetsIn hT).mpr ⟨h3, fun t ht ↦ (ZFSet.mem_inter.mp ht).2,
        isFiniteIn_of_subset h3 h1 (fun t ht ↦ (ZFSet.mem_inter.mp ht).1) h2⟩
    have hq : ZFSet.pair (U₀ ∩ nsvTriplesIn N C) (U₁ ∩ nsvTriplesIn N C) ∈
        (nsvPoset N A C hAN hC).P := (mem_nsvPoset_P hAN hC).mpr
      ⟨_, hU hU₀, _, hU hU₁, rfl, fun t ht t' ht' ↦
        hd t (ZFSet.mem_inter.mp ht).1 t' (ZFSet.mem_inter.mp ht').1⟩
    refine ⟨_, hq, fun p hp ↦ ?_⟩
    have hpP := hFP hp
    have hpr := hrF p hp
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, -⟩ := (mem_nsvPoset_P hAN hC).mp hpP
    obtain ⟨h2, h3⟩ := (nsvPoset_le_iff hA hC₀ hr (hsub hpP)).mp hpr
    exact (nsvPoset_le_iff hAN hC hq hpP).mpr
      ⟨fun t ht ↦ ZFSet.mem_inter.mpr ⟨h2 ht, ((mem_finSubsetsIn hT).mp hF₀).2.1 ht⟩,
        fun t ht ↦ ZFSet.mem_inter.mpr ⟨h3 ht, ((mem_finSubsetsIn hT).mp hF₁).2.1 ht⟩⟩

/-- A tower whose posets `P(A, C)` are all `σ`-centred remains one in extensions by ccc posets. -/
theorem ExistsSigmaCentredNSVTowerIn.extend (M : CTM.{u})
    (h : ExistsSigmaCentredNSVTowerIn M.carrier) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ExistsSigmaCentredNSVTowerIn (M.extend P hG).carrier := by
  obtain ⟨A, hA, hAt, hAs⟩ := h
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P hP hG
  refine ⟨A, hs hA, hAt.mono hs h1, fun C hC hCc ↦ ?_⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M P hP hG hC hCc
  exact (hAs C₀ hC₀ hC₀c).mono hs h1 hA hC₀ (hs hA) hC hC₀C

/-- There is a model of `2^ℵ₁ = ℵ₂` with an increasing `ω₁`-tower whose posets `P(A, C)` are all
`σ`-centred. -/
theorem exists_ctm_sigmaCentredNSVTower : ∃ M : CTM.{u},
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) ∧
      ExistsSigmaCentredNSVTowerIn M.carrier := by
  obtain ⟨M₀, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, hB, hBt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH)
  -- one Cohen real
  have hn : zfNat.{u} 1 ∈ M₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  let P := cohenPoset M₀.carrier (zfNat 1) hn
  have hP : HasCCC M₀.carrier P := cohenPoset_hasCCC hn
  have hPi : HasInjectionIn M₀.carrier P.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans P.P_mem omega_mem aleph2In_mem cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨G, hG, -⟩ := exists_generic M₀ P P.one_mem_P
  let M₁ := M₀.extend P hG
  have hs : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ P hP hG
  have hp := (ccc_aleph2_poset_cardinal_bounds M₀ P hP hPi hGCH hG).2.1
  obtain ⟨A, hA, hAt, hAe⟩ := exists_cohen_intersected_tower M₀ hB hBt hG
  have hc : cohenReal1 M₀ hG ∈ M₁.carrier := cohenReal1_mem M₀ hG
  -- the product of the posets for all clubs
  let Q := nsvProdPoset M₀.carrier M₁.carrier hs hB hc
  have hQ : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hB hBt hG
  obtain ⟨H, hH, -⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have hs' : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1' : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hQ hH
  refine ⟨M₂, (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hQ
    (hasInjectionIn_nsvProdPoset_aleph2 hs hGCH (ccc_aleph2In_eq M₀ P hP hG) hB hc) hp hH).2,
    A, hs' hA, hAt.mono hs' h1', fun C hC hCc ↦ ?_⟩
  obtain ⟨C₁, hC₁, hC₁c, hC₁C⟩ := ccc_club_contains_ground_club M₁ Q hQ hH hC hCc
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M₀ P hP hG hC₁ hC₁c
  obtain ⟨X, hX, hXs⟩ := nsvProdPoset_generic_separates M₁ hs h1 hB hc
    (fun n hn ↦ ((mem_cohenReal1_iff M₀ hG).mp hn).1) hA hAe hH (mem_clubsIn.mpr ⟨hC₀, hC₀c⟩)
  refine nsvPoset_isSigmaCentredIn_of_separating_seq (hs' hA) hC hX fun F₀ F₁ hF ↦
    hXs F₀ F₁ ?_
  rw [← nsvPosetP_eq_of_aleph1_eq hs' h1' (hs hC₀)]
  exact nsvPosetP_anti (hs' hA) hC (hs' (hs hC₀)) (fun _ h ↦ hC₁C (hC₀C h)) hF

end TopologyByExample.Forcing
