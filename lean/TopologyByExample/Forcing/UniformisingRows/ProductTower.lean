/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Principles.MartinTower
public import TopologyByExample.Forcing.UniformisingRows.ProductParts
import TopologyByExample.Forcing.Boolean.ChainCondition
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.UniformisingRows.CodedTower

/-!
# A tower with Martin's axiom from a ccc product

Let `B` be an increasing `ω₁`-tower in `V₀` and let `A α = B α ∩ c` be a tower in `V`. Let `Π` be
the finite support product of the posets of `A` for the clubs of `V₀`, and let `U` be a poset of
`V`. We consider a model `N` of the axiom `ProductMartin` for the poset `U × Π`.

* `ProductMartin.isSigmaCentredIn_nsvPoset`: the posets of the clubs of `V₀` are `σ`-centred in `N`.
* `ProductMartin.existsMartinNSVTowerIn`: all restrictions of the posets of `A` satisfy Martin's
  axiom for `ℵ₁` dense sets.
* `ProductMartin.hasCCC_prod`: if `U` is trivial, then every ccc poset of `N` has ccc product
  with `U × Π`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

variable {V₀ V N : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V] [TransitiveModel N]
  {A B c : ZFSet.{u}} {hV : V₀ ⊆ V} {hB : B ∈ V₀} {hc : c ∈ V} {U T : ForcingPoset V}
  {I : ZFSet.{u}} {s : Prop}

/-- The two sets of a value of a condition are finite and are separated by the tower `A`. -/
private theorem value_mem_nsvPosetP (hA : ∀ α ∈ aleph1In V₀, apply A α = apply B α ∩ c)
    (hVN : V₀ ⊆ N) (h1 : aleph1In N = aleph1In V₀) (hcω : c ⊆ ZFSet.omega) (hAN : A ∈ N)
    {C n q G₀ G₁ : ZFSet.{u}} (hC : C ∈ V₀) (hCN : C ∈ N) (hq : q ∈ nsvProdP V₀ B c)
    (hz : ZFSet.pair (ZFSet.pair C n) (ZFSet.pair G₀ G₁) ∈ q) :
    ZFSet.pair G₀ G₁ ∈ (nsvPoset N A C hAN hCN).P := by
  obtain ⟨hqr, hqc⟩ := mem_nsvProdP.mp hq
  obtain ⟨hqf, hqt⟩ := mem_nsvProdRaw.mp hqr
  obtain ⟨-, hqs, -⟩ := (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hqf
  obtain ⟨hG₀, hG₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqs hz)).2
  obtain ⟨hs₀, hs₁⟩ := hqt _ (mem_dom.mpr ⟨_, hz⟩) C n rfl G₀ G₁ hz
  have hT : nsvTriplesIn N C = nsvTriplesIn V₀ C := by
    ext t
    simp only [mem_nsvTriplesIn, h1]
  have hF {G : ZFSet.{u}} (hG : G ∈ finSubsetsIn V₀ (nsvAllTriples V₀))
      (hs : G ⊆ nsvTriplesIn V₀ C) : G ∈ finSubsetsIn N (nsvTriplesIn N C) := by
    obtain ⟨h, -, h'⟩ := (mem_finSubsetsIn nsvAllTriples_mem).mp hG
    rw [hT, finSubsetsIn_eq_of_subset hVN (nsvTriplesIn_mem hC)]
    exact (mem_finSubsetsIn (nsvTriplesIn_mem hC)).mpr ⟨h, hs, h'⟩
  -- the numbers in a basic set of `A` belong to `c` and to the basic set of `B`
  have hbasic {t ξ α k m : ZFSet.{u}} (ht : t ∈ nsvTriplesIn V₀ C)
      (he : t = ZFSet.pair (ZFSet.pair ξ α) k) (hm : m ∈ nsvBasicSet A ξ α k) :
      m ∈ c ∧ NSVBasicHit B t m := by
    obtain ⟨ξ', hξ, α', hα, k', -, he', -⟩ := mem_nsvTriplesIn.mp ht
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨h1, h2, h3⟩ := nsvBasicSet_mem_iff.mp hm
    rw [hA α hα, ZFSet.mem_inter] at h1
    rw [hA ξ hξ, ZFSet.mem_inter] at h2
    exact ⟨h1.2, ξ, α, k, he, nsvBasicSet_mem_iff.mpr ⟨h1.1, fun h ↦ h2 ⟨h, h1.2⟩, h3⟩⟩
  refine (mem_nsvPoset_P hAN hCN).mpr ⟨G₀, hF hG₀ hs₀, G₁, hF hG₁ hs₁, rfl, ?_⟩
  intro t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ h₀ ξ₁ α₁ k₁ h₁ m hm₀ hm₁
  obtain ⟨hmc, h2⟩ := hbasic (hs₀ ht₀) h₀ hm₀
  obtain ⟨-, h3⟩ := hbasic (hs₁ ht₁) h₁ hm₁
  exact hqc m (ZFSet.mem_sep.mpr ⟨hcω hmc, _, _, _, hz, t₀, ht₀, t₁, ht₁, h2, h3⟩) hmc

namespace ProductMartin

/-- The posets of the tower are `σ`-centred. -/
theorem isSigmaCentredIn_nsvPoset
    (hM : ProductMartin V N (prodPoset U (nsvProdPoset V₀ V hV hB hc)) I s)
    (h1 : aleph1In V = aleph1In V₀) (hcω : c ⊆ ZFSet.omega)
    (hA : ∀ α ∈ aleph1In V₀, apply A α = apply B α ∩ c) (hAV : A ∈ V) {C : ZFSet.{u}}
    (hC : C ∈ clubsIn V₀) (hAN : A ∈ N) (hCN : C ∈ N) :
    IsSigmaCentredIn N (nsvPoset N A C hAN hCN) := by
  have hVN := hM.subset
  have hC₀ : C ∈ V₀ := (mem_clubsIn.mp hC).1
  have hCV := hV hC₀
  have h1N := aleph1In_mem (M := N)
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hP : (nsvPoset N A C hAN hCN).P = nsvPosetP V A C :=
    nsvPosetP_eq_of_aleph1_eq hVN hM.aleph1 hCV
  have hPV : nsvPosetP V A C ∈ V := nsvPosetP_mem hAV hCV
  have hJV : ({C} : ZFSet.{u}) ∈ V := singleton_mem hCV
  have hJi : HasInjectionIn V ({C} : ZFSet.{u}) (aleph1In V) :=
    ⟨ZFSet.prod {C} {∅}, prod_mem hJV (singleton_mem (empty_mem V)), ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸
        omega_subset_aleph1In ZFSet.omega_zero⟩, fun a ha ↦
          ⟨∅, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩, fun b hb ↦
            ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩, fun a ha b hb _ _ _ _ ↦
              (ZFSet.mem_singleton.mp ha).trans (ZFSet.mem_singleton.mp hb).symm⟩
  obtain ⟨e, he, hcop, hpart⟩ := exists_copies_isPart hV hB hc
  obtain ⟨hS, hred⟩ := hpart _ hJV
  -- the condition `q` has a value at `(C, n)` which is stronger than `x`
  let K (n x q : ZFSet.{u}) := ∃ i v, ZFSet.pair i v ∈ q ∧ i = ZFSet.pair C n ∧
    ∃ G₀ G₁, v = ZFSet.pair G₀ G₁ ∧ ∃ F₀ F₁, x = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁
  have hK (n x q k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ i v, ZFSet.pair i v ∈ ρ q ∧ i = ZFSet.pair (ρ k) (ρ n) ∧ ∃ G₀ G₁, v = ZFSet.pair G₀ G₁ ∧
        ∃ F₀ F₁, ρ x = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁) :=
    PureDelta0.bex_pair_mem q ((PureDelta0.isPair (k + 2) (n + 2) 1).and (PureDelta0.bex_pair 0
      (PureDelta0.bex_pair (x + 4) ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))
  have hKle {n x q r : ZFSet.{u}} (h : K n x q) (hrq : ZFSet.pair r q ∈ nsvProdLe V₀ B c) :
      K n x r := by
    obtain ⟨_, _, hz, rfl, G₀, G₁, rfl, F₀, F₁, rfl, h2, h3⟩ := h
    obtain ⟨H₀, H₁, hz, h4, h5⟩ := (mem_nsvProdLe.mp hrq).2.2 _ _ _ hz
    exact ⟨_, _, hz, rfl, H₀, H₁, rfl, F₀, F₁, rfl, fun _ h ↦ h4 (h2 h), fun _ h ↦ h5 (h3 h)⟩
  obtain ⟨H, hH, hHS, hH1, hd, hm⟩ := hS.exists_filter hM
    (hcop.hasCCC_prod he hS hVN hM.thin) (hasInjectionIn_nsvPart hV h1 hB hc hJV hJi) (hVN hPV)
    (hM.aleph1 ▸ (hasInjectionIn_nsvPosetP hAV hCV).in_larger_model hVN)
    (R := fun x q ↦ ∃ n ∈ ZFSet.omega, K n x q)
    (((PureDelta0.bex 2 (hK 0 1 2 4)).toDefinable2 (M := N) [ZFSet.omega, C]
      (by simp [hωN, hCN])).of_iff fun _ _ ↦ Iff.rfl) fun x hx q hq ↦ by
        obtain ⟨-, F₀, -, F₁, -, rfl, -⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨r, hr, hrq⟩ := (nsvProd_dense_sep hV h1 hB hc hA hC hx).2 q (hS.subset hq)
        obtain ⟨hrP, n, hn, G₀, G₁, hz, h2, h3⟩ := ZFSet.mem_sep.mp hr
        obtain ⟨r', hr', hle, hJr⟩ := hred r hrP
        exact ⟨r', hr', hle q hq hrq, n, hn, _, _, hJr C (ZFSet.mem_singleton.mpr rfl) n _ hz, rfl,
          G₀, G₁, rfl, F₀, F₁, rfl, h2, h3⟩
  obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable (M := N) (hVN hPV) hωN
    (P := fun x n ↦ ∃ q ∈ H, K n x q)
      (((PureDelta0.bex 2 (hK 2 1 0 4)).toDefinable2 (M := N) [H, C]
        (by simp [hH, hCN])).of_iff fun _ _ ↦ Iff.rfl) fun x hx ↦ by
          obtain ⟨q, hq, n, hn, h⟩ := hm x hx
          exact ⟨n, hn, q, hq, h⟩
  refine isSigmaCentredIn_iff_exists_colouring.mpr ⟨f, hf, hP ▸ hff, fun n hn F hF hFn ↦ ?_⟩
  rw [mem_finSubsetsIn_iff (nsvPoset N A C hAN hCN).P_mem] at hF
  obtain ⟨r, hr, hrF⟩ := exists_mem_filter_forall (Q := nsvProdPoset V₀ V hV hB hc) hH1 hd
    (K := K n) (fun x q r h hrq ↦ hKle h hrq) hF.2 fun x hx ↦ by
      have h := hfe x (hP ▸ hF.1 hx)
      rwa [apply_eq_of_mem (isFunction_of_isFunc hff) (hFn x hx)] at h
  have hrP := hS.subset (hHS hr)
  have hrf := ((mem_finPartialFunsIn (M := V₀) nsvProdIdx_mem nsvAllConds_mem).mp
    (mem_nsvProdRaw.mp (mem_nsvProdP.mp hrP).1).1).2.2.1
  by_cases hFe : ∃ x, x ∈ F
  swap
  · exact ⟨_, (nsvPoset N A C hAN hCN).one_mem_P, fun x hx ↦ (hFe ⟨x, hx⟩).elim⟩
  obtain ⟨x, hx⟩ := hFe
  obtain ⟨_, _, hz, rfl, G₀, G₁, rfl, -⟩ := hrF x hx
  have hG := value_mem_nsvPosetP hA (fun _ h ↦ hVN (hV h)) (hM.aleph1.trans h1) hcω hAN hC₀ hCN hrP
    hz
  refine ⟨_, hG, fun y hy ↦ ?_⟩
  obtain ⟨_, _, hz', rfl, G₀', G₁', rfl, F₀, F₁, rfl, h2, h3⟩ := hrF y hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrf.2 _ _ _ hz hz')
  exact (nsvPoset_le_iff hAN hCN hG (hF.1 hy)).mpr ⟨h2, h3⟩

/-- Martin's axiom for the restricted posets of a club which contains a club of `V`. -/
theorem martinForRestrictedNSVIn (h : ProductMartin V N T I s) {C₀ C : ZFSet.{u}}
    (hA : A ∈ V) (hC₀ : C₀ ∈ V) (hC : C ∈ N) (hCC : C₀ ⊆ C)
    (hc : IsSigmaCentredIn N (nsvPoset N A C₀ (h.subset hA) (h.subset hC₀))) :
    MartinForRestrictedNSVIn N A C := by
  intro S₀ h₀ S₁ h₁ D hD hdense
  have hAN := h.subset hA
  have hC₀N := h.subset hC₀
  have hFin := finSubsetsIn_mem (nsvTriplesIn_mem hC)
  have hFN {F : ZFSet.{u}} (hF : F ∈ finSubsetsIn N (nsvTriplesIn N C)) := trans hFin hF
  have ho : (nsvPoset N A C hAN hC).one ∈ restrictedP N A C S₀ S₁ :=
    (mem_restrictedP hAN hC).mpr ⟨(nsvPoset N A C hAN hC).one_mem_P, ZFSet.empty_subset _,
      ZFSet.empty_subset _⟩
  have hP {F₀ F₁ : ZFSet.{u}} := mem_restrictedP (S₀ := S₀) (S₁ := S₁) (F₀ := F₀) (F₁ := F₁) hAN hC
  have hle {F₀ F₁ H₀ H₁ : ZFSet.{u}} (hF : IsRestrictedNSVIn N A C S₀ S₁ F₀ F₁)
      (hH : IsRestrictedNSVIn N A C S₀ S₁ H₀ H₁) :
      ((nsvPoset N A C hAN hC).restrictTo _ (restrictedP_mem hAN hC h₀ h₁)
        (restrictedP_subset hAN hC) ho).Le (ZFSet.pair F₀ F₁) (ZFSet.pair H₀ H₁) ↔
          H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ := by
    rw [ForcingPoset.restrictTo_le_iff, hP, hP, and_iff_right hF, and_iff_right hH,
      nsvPoset_le_iff hAN hC hF.1 hH.1]
  have hR : Definable2 N (fun ξ p ↦ ∃ F₀ ∈ finSubsetsIn N (nsvTriplesIn N C),
      ∃ F₁ ∈ finSubsetsIn N (nsvTriplesIn N C), p = ZFSet.pair F₀ F₁ ∧
        ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D) :=
    ((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 3).and
      (PureDelta0.tripleMem 2 1 0 5)))).toDefinable2 (M := N)
        [finSubsetsIn N (nsvTriplesIn N C), D] (by simp [hFin, hD])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨G, hG, hGP, hG1, hGu, hGd, hGm⟩ := h.exists_filter_centred
    (isReduct_restricted h.subset h.aleph1 hA hC₀ hAN hC hCC h₀ h₁ ho)
    (hasInjectionIn_nsvPosetP hA hC₀) ((isReduct_restricted (fun _ h ↦ h) rfl hAN hC₀N hAN hC hCC
      h₀ h₁ ho).isSigmaCentredIn (fun _ h ↦ h) hc) aleph1In_mem
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) hR fun ξ hξ p hp ↦ by
      obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hF⟩ := exists_of_mem_restrictedP hAN hC hp
      obtain ⟨H₀, -, H₁, -, hH, hHD, hs⟩ := hdense ξ hξ F₀ (hFN hF₀) F₁ (hFN hF₁) hF
      obtain ⟨_, h2, _, h3, he, -⟩ := exists_of_mem_restrictedP hAN hC (hP.mpr hH)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨_, (hle hH hF).mpr hs, _, h2, _, h3, rfl, hHD⟩
  refine ⟨G, hG, ⟨∅, empty_mem N, ∅, empty_mem N, hP.mp ho, hG1⟩,
    fun F₀ _ F₁ _ hF hFG H₀ _ H₁ _ hH hHG ↦ ?_,
    fun F₀ _ F₁ _ hF H₀ _ H₁ _ hH hs hFG ↦ hGu _ hFG _ (hP.mpr hH) ((hle hF hH).mpr hs),
    fun ξ hξ ↦ ?_⟩
  · obtain ⟨r, hr, h2, h3⟩ := hGd _ hFG _ hHG
    obtain ⟨K₀, hK₀, K₁, hK₁, rfl, hK⟩ := exists_of_mem_restrictedP hAN hC (hGP hr)
    exact ⟨K₀, hFN hK₀, K₁, hFN hK₁, hK, hr, (hle hK hF).mp h2, (hle hK hH).mp h3⟩
  · obtain ⟨_, hq, F₀, hF₀, F₁, hF₁, rfl, hD⟩ := hGm ξ hξ
    exact ⟨F₀, hFN hF₀, F₁, hFN hF₁, hP.mp (hGP hq), hq, hD⟩

/-- The tower `A` has `σ`-centred posets in `N`, and all restrictions of its posets
satisfy Martin's axiom for `ℵ₁` dense sets. -/
theorem existsMartinNSVTowerIn
    (hM : ProductMartin V N (prodPoset U (nsvProdPoset V₀ V hV hB hc)) I s)
    (h1 : aleph1In V = aleph1In V₀) (hcω : c ⊆ ZFSet.omega)
    (hA : ∀ α ∈ aleph1In V₀, apply A α = apply B α ∩ c) (hAV : A ∈ V)
    (hAt : IsIncOmega1TowerIn V A)
    (hclub : ∀ C ∈ N, IsClubIn N C → ∃ C₀ ∈ V₀, IsClubIn V₀ C₀ ∧ C₀ ⊆ C) :
    ExistsMartinNSVTowerIn N := by
  refine ⟨A, hM.subset hAV, hAt.mono hM.subset hM.aleph1, fun C hC hCc ↦ ?_⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := hclub C hC hCc
  have h := hM.isSigmaCentredIn_nsvPoset h1 hcω hA hAV (mem_clubsIn.mpr ⟨hC₀, hC₀c⟩)
    (hM.subset hAV) (hM.subset (hV hC₀))
  exact ⟨(isReduct_nsvPoset (fun _ h ↦ h) rfl _ _ _ hC hC₀C).isSigmaCentredIn (fun _ h ↦ h) h,
    hM.martinForRestrictedNSVIn hAV (hV hC₀) hC hC₀C h⟩

/-- If `U` is trivial, then every ccc poset in `N` has ccc product with `U × Π`. -/
theorem hasCCC_prod
    (hM : ProductMartin V N (prodPoset U (nsvProdPoset V₀ V hV hB hc)) I s)
    (h1 : aleph1In V = aleph1In V₀) (hU : ∀ x ∈ U.P, x = U.one)
    (hcover : ∀ F ∈ N, ∀ Z ∈ V, F ⊆ Z → HasInjectionIn N F (aleph1In N) →
      ∃ C ∈ V, HasInjectionIn V C (aleph1In V) ∧ C ⊆ Z ∧ F ⊆ C)
    (Y : ForcingPoset N) (hY : HasCCC N Y) :
    HasCCC N (prodPoset Y
      ((prodPoset U (nsvProdPoset V₀ V hV hB hc)).lift hM.subset)) := by
  have hVN := hM.subset
  set Q := nsvProdPoset V₀ V hV hB hc with hQ
  let S := Y.P
  have hS : S ∈ N := Y.P_mem
  have h1N := aleph1In_mem (M := N)
  have hQP := hVN Q.P_mem
  have hUP := hVN U.P_mem
  intro A hA hanti
  by_contra hu
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hff := isFunction_of_isFunc hfi.1
  -- the conditions of `Q` which occur in `ℵ₁` members of the antichain belong to one part
  let X := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ a ∈ A, ZFSet.pair ξ a ∈ f ∧
    ∃ t b, a = ZFSet.pair t b ∧ ∃ x p', b = ZFSet.pair x p' ∧ p' = p) Q.P
  have hX : X ∈ N := sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.bex 3
    ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.eq 0 6)))))).toDefinable1 (M := N) [aleph1In N, A, f]
        (by simp [h1N, hA, hf])).of_iff fun _ _ ↦ Iff.rfl) hQP
  have hXi : HasInjectionIn N X (aleph1In N) := by
    obtain ⟨g, hg, hgf, hge⟩ := exists_selector_of_definable (M := N) hX h1N
      (P := fun p ξ ↦ ∃ a ∈ A, ZFSet.pair ξ a ∈ f ∧
        ∃ t b, a = ZFSet.pair t b ∧ ∃ x p', b = ZFSet.pair x p' ∧ p' = p)
      (((PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.bex_pair 0
        (PureDelta0.bex_pair 0 (PureDelta0.eq 0 5))))).toDefinable2 (M := N) [A, f]
          (by simp [hA, hf])).of_iff fun _ _ ↦ Iff.rfl) fun p hp ↦ (ZFSet.mem_sep.mp hp).2
    refine ⟨g, hg, hgf, fun p hp p' hp' ξ _ h h' ↦ ?_⟩
    obtain ⟨a, -, ha, t, b, rfl, x, _, rfl, rfl⟩ := hge p hp
    obtain ⟨a', -, ha', t', b', rfl, x', _, rfl, rfl⟩ := hge p' hp'
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h] at ha
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) h'] at ha'
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hff.2 _ _ _ ha ha')).2).2
  obtain ⟨D, hD, hDi, hDQ, hXD⟩ := hcover X hX Q.P Q.P_mem ZFSet.sep_subset hXi
  obtain ⟨J, hJ, hJi, hDJ⟩ := exists_nsvPart hD hDi hDQ
  obtain ⟨e, he, hcop, hpart⟩ := exists_copies_isPart hV hB hc
  have hP := (hpart J hJ).1
  have hc1 := hcop.hasCCC_prod he hP hVN hM.thin
  have hsc := hcop.isSigmaCentredIn he hP hM hc1 (hasInjectionIn_nsvPart hV h1 hB hc hJ hJi)
  -- the product of `Y`, `U` and the part is ccc
  let R := (prodPoset U hP.poset).lift hVN
  have hW : HasCCC N (prodPoset Y R) := by
    have hr : Definable2 N (fun x y ↦ ∃ t ∈ S, ∃ b ∈ R.P, ∃ x' ∈ U.P, ∃ p ∈ hP.poset.P,
        x = ZFSet.pair t b ∧ b = ZFSet.pair x' p ∧ y = ZFSet.pair p t) :=
      ((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.bex 8
        ((PureDelta0.isPair 3 2 4).and ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.isPair 0 3 5))))))).toDefinable2 (M := N) [S, R.P, U.P, hP.poset.P]
            (by simp [hS, R.P_mem, hUP, hVN hP.poset.P_mem])).of_iff fun _ _ ↦ Iff.rfl
    refine HasCCC.of_relation (prod_hasCCC_of_sigmaCentred (hP.poset.lift hVN) Y
      hsc hY) hr (fun x hx ↦ ?_) ?_
    · obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨x', hx', p, hp, rfl⟩ := ZFSet.mem_prod.mp hb
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, t, ht, _, hb, x', hx', p, hp, rfl, rfl, rfl⟩
    · rintro x - x' - y - y' - ⟨t, ht, b, hb, z, hz, p, hp, rfl, rfl, rfl⟩
        ⟨t', ht', b', hb', z', hz', p', hp', rfl, rfl, rfl⟩ hyy
      obtain ⟨h2, h3⟩ := (prodPoset_compat_iff (P := hP.poset.lift hVN) (Q := Y)
        hp ht hp' ht').mp hyy
      refine (prodPoset_compat_iff (P := Y) (Q := R) ht hb ht' hb').mpr ⟨h3,
        (prodPoset_compat_iff (P := U) (Q := hP.poset) hz hp hz' hp').mpr ⟨?_, h2⟩⟩
      rw [hU z hz, hU z' hz']
      exact ⟨_, U.one_mem_P, U.le_refl _ U.one_mem_P, U.le_refl _ U.one_mem_P⟩
  -- the members of the antichain which belong to this product
  let A' := A ∩ (prodPoset Y R).P
  have hA' : A' ∈ N := inter_mem hA (prodPoset Y R).P_mem
  have hAc : IsCountableIn N A' := hW A' hA' ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    fun x hx y hy hne hxy ↦ by
      obtain ⟨hxA, hxP⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hyA, hyP⟩ := ZFSet.mem_inter.mp hy
      obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp hxP
      obtain ⟨t', ht', b', hb', rfl⟩ := ZFSet.mem_prod.mp hyP
      obtain ⟨z, hz, p, hp, rfl⟩ := ZFSet.mem_prod.mp hb
      obtain ⟨z', hz', p', hp', rfl⟩ := ZFSet.mem_prod.mp hb'
      obtain ⟨h2, h3⟩ := (prodPoset_compat_iff (P := Y) (Q := R) ht hb ht' hb').mp hxy
      obtain ⟨h3, r, hr, h4, h5⟩ :=
        (prodPoset_compat_iff (P := U) (Q := hP.poset) hz hp hz' hp').mp h3
      have hpQ := hP.subset hp
      have hpQ' := hP.subset hp'
      exact hanti.2 _ hxA _ hyA hne ((prodPoset_compat_iff (P := Y)
        (Q := (prodPoset U Q).lift hVN) ht (ZFSet.pair_mem_prod.mpr ⟨hz, hpQ⟩) ht'
          (ZFSet.pair_mem_prod.mpr ⟨hz', hpQ'⟩)).mpr ⟨h2,
          (prodPoset_compat_iff (P := U) (Q := Q) hz hpQ hz' hpQ').mpr
            ⟨h3, r, hP.subset hr, (hP.le_iff.mp h4).2.2, (hP.le_iff.mp h5).2.2⟩⟩)⟩
  refine not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn h1N hA'
    ⟨f, hf, ⟨fun z hz ↦ ?_, hfi.1.2⟩, fun x hx y hy z hz ↦
      hfi.2 x hx y hy z (ZFSet.mem_inter.mp hz).1⟩ hAc)
  obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
  refine ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_inter.mpr ⟨ha, ?_⟩⟩
  obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 ha)
  obtain ⟨x, hx, p, hp, rfl⟩ := ZFSet.mem_prod.mp hb
  exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, hDJ (hXD (ZFSet.mem_sep.mpr
    ⟨hp, ξ, hξ, _, ha, hz, t, _, rfl, x, p, rfl, rfl⟩))⟩⟩

/-- If `U` is trivial, then the product of `U × Π` with a Souslin
tree of `N` is ccc in `N`. -/
theorem hasCCC_souslinTree_prod
    (hM : ProductMartin V N (prodPoset U (nsvProdPoset V₀ V hV hB hc)) I s)
    (h1 : aleph1In V = aleph1In V₀) (hU : ∀ x ∈ U.P, x = U.one)
    (hcover : ∀ F ∈ N, ∀ Z ∈ V, F ⊆ Z → HasInjectionIn N F (aleph1In N) →
      ∃ C ∈ V, HasInjectionIn V C (aleph1In V) ∧ C ⊆ Z ∧ F ⊆ C)
    (S : ZFSet.{u}) (hS : S ∈ N) (hST : IsBinarySouslinTreeIn N S) :
    HasCCC N (prodPoset (souslinTreePoset S hS hST)
      ((prodPoset U (nsvProdPoset V₀ V hV hB hc)).lift hM.subset)) :=
  hM.hasCCC_prod h1 hU hcover _ (souslinTreePoset_hasCCC S hS hST)

end ProductMartin

end TopologyByExample.Forcing
