/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SuslinNSVModel
public import TopologyByExample.Forcing.InternalForms.MartinTowerIn
public import TopologyByExample.Forcing.UniformisingRows.CodedMartin
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.UniformisingRows.SigmaCentredTower

/-!
# A tower of an inner model in a model of the axiom for reducts

Let `V` be an inner model of `N` with the same `ω₁`, such that each club of `N` contains a club of
`V`. If `V` has an increasing `ω₁`-tower whose posets are `σ`-centred, and `N` satisfies the forcing
axiom for reducts of `σ`-centred posets of size `ℵ₁` in `V`, then all restrictions of the posets
of the tower satisfy Martin's axiom for `ℵ₁` dense sets in `N`.

* `CodedMartin.martinForRestrictedNSVIn`: the axiom for one club.
* `CodedMartin.existsMartinNSVTowerIn`: the tower.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {I : ZFSet.{u}} {s : Prop}

/-- The restriction of the order of a poset to a set of conditions. -/
private noncomputable def subPoset (Q : ForcingPoset N) (S : ZFSet.{u}) (hS : S ∈ N)
    (hSP : S ⊆ Q.P) (h1 : Q.one ∈ S) : ForcingPoset N where
  P := S
  le := ZFSet.sep (· ∈ Q.le) (ZFSet.prod S S)
  one := Q.one
  P_mem := hS
  le_mem := sep_mem_of_definable (DefinablePred.mem_const Q.le_mem 0) (prod_mem hS hS)
  one_mem := Q.one_mem
  one_mem_P := h1
  le_subset := ZFSet.sep_subset
  le_refl p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, Q.le_refl p (hSP hp)⟩
  le_trans p q r hpq hqr := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h3, h4⟩ := ZFSet.mem_sep.mp hqr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h1).1,
      (ZFSet.pair_mem_prod.mp h3).2⟩, Q.le_trans h2 h4⟩
  le_one p hp := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h1⟩, Q.le_one p (hSP hp)⟩

private theorem subPoset_le_iff {Q : ForcingPoset N} {S p q : ZFSet.{u}} {hS : S ∈ N}
    {hSP : S ⊆ Q.P} {h1 : Q.one ∈ S} :
    (subPoset Q S hS hSP h1).Le p q ↔ p ∈ S ∧ q ∈ S ∧ Q.Le p q := by
  change ZFSet.pair p q ∈ ZFSet.sep (· ∈ Q.le) (ZFSet.prod S S) ↔ _
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  rfl

/-- The conditions of a restricted poset. -/
private noncomputable def restrictedP (N : Set ZFSet.{u}) [TransitiveModel N]
    (A C S₀ S₁ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ F₀ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
    ∃ F₁ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C), p = ZFSet.pair F₀ F₁ ∧ F₀ ⊆ S₀ ∧ F₁ ⊆ S₁)
      (nsvPosetP N A C)

private theorem mem_restrictedP {A C S₀ S₁ F₀ F₁ : ZFSet.{u}} (hA : A ∈ N) (hC : C ∈ N) :
    ZFSet.pair F₀ F₁ ∈ restrictedP N A C S₀ S₁ ↔ IsRestrictedNSVIn N A C S₀ S₁ F₀ F₁ := by
  rw [restrictedP, ZFSet.mem_sep, IsRestrictedNSVIn]
  refine and_congr_right fun h ↦ ⟨?_, fun h' ↦ ?_⟩
  · rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · obtain ⟨G₀, h₀, G₁, h₁, he, -⟩ := (mem_nsvPoset_P hA hC).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨_, h₀, _, h₁, rfl, h'⟩

private theorem restrictedP_mem {A C S₀ S₁ : ZFSet.{u}} (hA : A ∈ N) (hC : C ∈ N) (h₀ : S₀ ∈ N)
    (h₁ : S₁ ∈ N) : restrictedP N A C S₀ S₁ ∈ N :=
  have hF := nsvFinSubsetsIn_mem (nsvTriplesIn_mem hC)
  sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
    ((PureDelta0.subset 1 4).and (PureDelta0.subset 0 5))))).toDefinable1 (M := N)
      [nsvFinSubsetsIn N (nsvTriplesIn N C), S₀, S₁] (by simp [hF, h₀, h₁])).of_iff
        fun _ _ ↦ Iff.rfl) (nsvPosetP_mem hA hC)

private theorem restrictedP_subset {A C S₀ S₁ : ZFSet.{u}} (hA : A ∈ N) (hC : C ∈ N) :
    restrictedP N A C S₀ S₁ ⊆ (nsvPoset N A C hA hC).P :=
  fun _ h ↦ (ZFSet.mem_sep.mp h).1

private theorem exists_of_mem_restrictedP {A C S₀ S₁ p : ZFSet.{u}} (hA : A ∈ N) (hC : C ∈ N)
    (hp : p ∈ restrictedP N A C S₀ S₁) : ∃ F₀ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
      ∃ F₁ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C), p = ZFSet.pair F₀ F₁ ∧
        IsRestrictedNSVIn N A C S₀ S₁ F₀ F₁ := by
  obtain ⟨-, F₀, h₀, F₁, h₁, rfl, -⟩ := ZFSet.mem_sep.mp hp
  exact ⟨F₀, h₀, F₁, h₁, rfl, (mem_restrictedP hA hC).mp hp⟩

/-- A restricted poset of a club `C` of `N` is a reduct of the poset of a smaller club in `V`. -/
private theorem isReduct_restricted (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V)
    {A C₀ C S₀ S₁ : ZFSet.{u}} (hA : A ∈ V) (hC₀ : C₀ ∈ V) (hAN : A ∈ N) (hC : C ∈ N)
    (hCC : C₀ ⊆ C) (h₀ : S₀ ∈ N) (h₁ : S₁ ∈ N) (ho) :
    IsReduct (nsvPoset V A C₀ hA hC₀) (subPoset (nsvPoset N A C hAN hC)
      (restrictedP N A C S₀ S₁) (restrictedP_mem hAN hC h₀ h₁) (restrictedP_subset hAN hC) ho) := by
  have hT := nsvTriplesIn_mem hC
  have hP : nsvPosetP N A C ⊆ nsvPosetP V A C₀ :=
    nsvPosetP_eq_of_aleph1_eq hVN h1 hC₀ ▸ nsvPosetP_anti hAN hC (hVN hC₀) hCC
  have hsub : restrictedP N A C S₀ S₁ ⊆ nsvPosetP V A C₀ := fun p hp ↦ hP (ZFSet.mem_sep.mp hp).1
  refine ⟨hsub, fun p q hpq ↦ ?_, fun r hr ↦ ?_⟩
  · obtain ⟨hp, hq, h⟩ := subPoset_le_iff.mp hpq
    obtain ⟨F₀, -, F₁, -, rfl, -⟩ := exists_of_mem_restrictedP hAN hC hp
    obtain ⟨H₀, -, H₁, -, rfl, -⟩ := exists_of_mem_restrictedP hAN hC hq
    exact (nsvPoset_le_iff hA hC₀ (hsub hp) (hsub hq)).mpr ((nsvPoset_le_iff hAN hC
      (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hq).1).mp h)
  · obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hd⟩ := (mem_nsvPoset_P hA hC₀).mp hr
    have hF {F S : ZFSet.{u}} (hF : F ∈ nsvFinSubsetsIn V (nsvTriplesIn V C₀)) (hS : S ∈ N) :
        ZFSet.sep (fun t ↦ t ∈ S ∧ t ∈ nsvTriplesIn N C) F ∈
          nsvFinSubsetsIn N (nsvTriplesIn N C) := by
      rw [nsvFinSubsetsIn_eq (nsvTriplesIn_mem hC₀),
        mem_finSubsetsIn_iff (nsvTriplesIn_mem hC₀)] at hF
      rw [nsvFinSubsetsIn_eq hT, mem_finSubsetsIn_iff hT]
      exact ⟨fun t ht ↦ (ZFSet.mem_sep.mp ht).2.2,
        hF.2.subset fun t ht ↦ (ZFSet.mem_sep.mp ht).1⟩
    have hr' := (mem_restrictedP (S₀ := S₀) (S₁ := S₁) hAN hC).mpr
      ⟨(mem_nsvPoset_P hAN hC).mpr ⟨_, hF hF₀ h₀, _, hF hF₁ h₁, rfl, fun t₀ ht₀ t₁ ht₁ ↦
        hd t₀ (ZFSet.mem_sep.mp ht₀).1 t₁ (ZFSet.mem_sep.mp ht₁).1⟩,
          fun t ht ↦ (ZFSet.mem_sep.mp ht).2.1, fun t ht ↦ (ZFSet.mem_sep.mp ht).2.1⟩
    refine ⟨_, hr', fun p hp hrp ↦ subPoset_le_iff.mpr ⟨hr', hp, ?_⟩⟩
    have hp : p ∈ restrictedP N A C S₀ S₁ := hp
    obtain ⟨H₀, hH₀, H₁, hH₁, rfl, -, hS₀, hS₁⟩ := exists_of_mem_restrictedP hAN hC hp
    obtain ⟨h2, h3⟩ := (nsvPoset_le_iff hA hC₀ hr (hsub hp)).mp hrp
    exact (nsvPoset_le_iff hAN hC (ZFSet.mem_sep.mp hr').1 (ZFSet.mem_sep.mp hp).1).mpr
      ⟨fun t ht ↦ ZFSet.mem_sep.mpr ⟨h2 ht, hS₀ ht, ((mem_nsvFinSubsetsIn hT).mp hH₀).2.1 ht⟩,
        fun t ht ↦ ZFSet.mem_sep.mpr ⟨h3 ht, hS₁ ht, ((mem_nsvFinSubsetsIn hT).mp hH₁).2.1 ht⟩⟩

/-- The poset of `A` and `C` has size at most `ℵ₁`. -/
private theorem hasInjectionIn_nsvPosetP {A C : ZFSet.{u}} (hA : A ∈ V) (hC : C ∈ V) :
    HasInjectionIn V (nsvPosetP V A C) (aleph1In V) := by
  have h1 := aleph1In_mem (M := V)
  have h1c := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hω1 : ZFSet.omega ⊆ aleph1In V := omega_subset_aleph1In
  have h11 := prod_mem h1 h1
  have hi := hasInjectionIn_of_subset h1 fun _ h ↦ h
  have hT := nsvTriplesIn_mem hC
  have hTi : HasInjectionIn V (nsvTriplesIn V C) (aleph1In V) :=
    hasInjectionIn_trans hT (prod_mem h11 hω) h1 (hasInjectionIn_of_subset hT ZFSet.sep_subset)
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 h11 hω
        (hasInjectionIn_prod_of_bounds h1 h1c hω1 h1 h1 hi hi) (hasInjectionIn_of_subset hω hω1))
  have hF := nsvFinSubsetsIn_mem hT
  have hFi : HasInjectionIn V (nsvFinSubsetsIn V (nsvTriplesIn V C)) (aleph1In V) := by
    rw [nsvFinSubsetsIn_eq hT]
    exact b3_hasInjectionIn_finSubsetsIn hT h1 h1c hω1 hTi
  exact hasInjectionIn_trans (nsvPosetP_mem hA hC) (prod_mem hF hF) h1
    (hasInjectionIn_of_subset (nsvPosetP_mem hA hC) ZFSet.sep_subset)
      (hasInjectionIn_prod_of_bounds h1 h1c hω1 hF hF hFi hFi)

/-- Martin's axiom for the restricted posets of a club which contains a club of `V`. -/
theorem CodedMartin.martinForRestrictedNSVIn (h : CodedMartin V N I s) {A C₀ C : ZFSet.{u}}
    (hA : A ∈ V) (hC₀ : C₀ ∈ V) (hC : C ∈ N) (hCC : C₀ ⊆ C)
    (hc : nsvIsSigmaCentredIn V (nsvPoset V A C₀ hA hC₀)) : MartinForRestrictedNSVIn N A C := by
  intro S₀ h₀ S₁ h₁ D hD hdense
  have hAN := h.subset hA
  have hFin := nsvFinSubsetsIn_mem (nsvTriplesIn_mem hC)
  have hFN {F : ZFSet.{u}} (hF : F ∈ nsvFinSubsetsIn N (nsvTriplesIn N C)) := trans hFin hF
  have ho : (nsvPoset N A C hAN hC).one ∈ restrictedP N A C S₀ S₁ :=
    (mem_restrictedP hAN hC).mpr ⟨(nsvPoset N A C hAN hC).one_mem_P, ZFSet.empty_subset _,
      ZFSet.empty_subset _⟩
  have hP {F₀ F₁ : ZFSet.{u}} := mem_restrictedP (S₀ := S₀) (S₁ := S₁) (F₀ := F₀) (F₁ := F₁) hAN hC
  have hle {F₀ F₁ H₀ H₁ : ZFSet.{u}} (hF : IsRestrictedNSVIn N A C S₀ S₁ F₀ F₁)
      (hH : IsRestrictedNSVIn N A C S₀ S₁ H₀ H₁) :
      (subPoset (nsvPoset N A C hAN hC) _ (restrictedP_mem hAN hC h₀ h₁)
        (restrictedP_subset hAN hC) ho).Le (ZFSet.pair F₀ F₁) (ZFSet.pair H₀ H₁) ↔
          H₀ ⊆ F₀ ∧ H₁ ⊆ F₁ := by
    rw [subPoset_le_iff, hP, hP, and_iff_right hF, and_iff_right hH,
      nsvPoset_le_iff hAN hC hF.1 hH.1]
  have hR : Definable2 N (fun ξ p ↦ ∃ F₀ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
      ∃ F₁ ∈ nsvFinSubsetsIn N (nsvTriplesIn N C), p = ZFSet.pair F₀ F₁ ∧
        ZFSet.pair (ZFSet.pair ξ F₀) F₁ ∈ D) :=
    ((PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 3).and
      (PureDelta0.tripleMem 2 1 0 5)))).toDefinable2 (M := N)
        [nsvFinSubsetsIn N (nsvTriplesIn N C), D] (by simp [hFin, hD])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨G, hG, hGP, hG1, hGu, hGd, hGm⟩ := h.exists_filter_reduct
    (isReduct_restricted h.subset h.aleph1 hA hC₀ hAN hC hCC h₀ h₁ ho)
    (hasInjectionIn_nsvPosetP hA hC₀) hc aleph1In_mem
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

/-- An increasing `ω₁`-tower of `V` whose posets are `σ`-centred satisfies Martin's axiom for `ℵ₁`
dense sets in `N`, for all restrictions of its posets. -/
theorem CodedMartin.existsMartinNSVTowerIn (h : CodedMartin V N I s)
    (hclub : ∀ C ∈ N, IsClubIn N C → ∃ C₀ ∈ V, IsClubIn V C₀ ∧ C₀ ⊆ C)
    (hV : ExistsSigmaCentredNSVTowerIn V) : ExistsMartinNSVTowerIn N := by
  obtain ⟨A, hA, hAt, hAs⟩ := hV
  refine ⟨A, h.subset hA, hAt.mono h.subset h.aleph1, fun C hC hCc ↦ ?_⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := hclub C hC hCc
  exact ⟨(hAs C₀ hC₀ hC₀c).mono h.subset h.aleph1 hA hC₀ (h.subset hA) hC hC₀C,
    h.martinForRestrictedNSVIn hA hC₀ hC hC₀C (hAs C₀ hC₀ hC₀c)⟩

end TopologyByExample.Forcing
