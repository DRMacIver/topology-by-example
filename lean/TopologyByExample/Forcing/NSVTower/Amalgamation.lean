/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Two compatible conditions

Let `B` be an increasing `ω₁`-tower in `M`, and let `p` be a Cohen condition. Consider a family in
`M`, with an uncountable index set, of finite partial functions such that `p` forces the Cohen real
to avoid the bad set of each of them. Then some extension of `p` forces the Cohen real to avoid the
numbers at which two members with different indices clash.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Extend a Cohen condition `pStar ∈ Add(ω, 1)` by setting `p'((0, n)) = 0` for all `n ∈ NStar`
with `(0, n) ∉ dom pStar`. -/
private theorem cohenCond_extend_zeros {pStar NStar : ZFSet.{u}}
    (hp : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hNW : NStar ∈ ZFSet.omega) :
    ∃ p' ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
      pStar ⊆ p' ∧
      ∀ n ∈ NStar, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hDomM : ZFSet.prod (zfNat.{u} 1) ZFSet.omega ∈ M :=
    TransitiveModel.prod_mem h1M TransitiveModel.omega_mem
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hNW
  suffices h : ∃ p' ∈ (cohenPoset M (zfNat 1) h1M).P, pStar ⊆ p' ∧
      (∀ n ∈ zfNat.{u} d, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p') ∧
      (∀ x ∈ dom p', x ∈ dom pStar ∨ ∃ j ∈ zfNat.{u} d, x = ZFSet.pair ∅ j) by
    obtain ⟨p', hp', hS, hZ, _⟩ := h; exact ⟨p', hp', hS, hZ⟩
  induction d with
  | zero =>
    exact ⟨pStar, hp, fun _ h => h, fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => Or.inl h⟩
  | succ d ih =>
    obtain ⟨p', hp', hSub, hZeros, hDomInv⟩ := ih (zfNat_mem_omega d)
    obtain ⟨hp'M, hp'S, hp'Fn, hp'Fin⟩ := (mem_finPartialFunsIn hDomM h2M).mp hp'
    by_cases hd : ZFSet.pair ∅ (zfNat d) ∈ dom p'
    · refine ⟨p', hp', hSub, fun n hn hnd => ?_, fun x hx => (hDomInv x hx).elim Or.inl
        (fun ⟨j, hj, hEq⟩ => Or.inr ⟨j, ZFSet.mem_insert_of_mem _ hj, hEq⟩)⟩
      rcases ZFSet.mem_insert_iff.mp hn with rfl | hOld
      · rcases hDomInv _ hd with hInP | ⟨j, hj, hEq⟩
        · exact (hnd hInP).elim
        · have hjEq := (ZFSet.pair_inj.mp hEq).2
          exact (ZFSet.mem_irrefl (zfNat d) (hjEq ▸ hj)).elim
      · exact hZeros n hOld hnd
    · let i := ZFSet.pair (∅ : ZFSet.{u}) (zfNat d)
      change i ∉ dom p' at hd
      let p'' := insert (ZFSet.pair i ∅) p'
      have hiM : i ∈ M := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega d))
      have h01 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert _ _
      have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
      have hp''M : p'' ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hiM (TransitiveModel.empty_mem M)) hp'M
      have hDomP'' : dom p'' = insert i (dom p') := ZFSet.ext fun x => by
        simp only [p'', mem_dom, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨v, hEq | h'⟩
          · exact Or.inl (ZFSet.pair_inj.mp hEq).1
          · exact Or.inr ⟨v, h'⟩
        · rintro (rfl | ⟨v, h'⟩)
          · exact ⟨∅, Or.inl rfl⟩
          · exact ⟨v, Or.inr h'⟩
      have hp''Fn : IsFunction p'' := ⟨fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
          (fun e => ⟨i, ∅, e⟩) (hp'Fn.1 pr), fun x v₁ v₂ h1 h2 => by
        rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
          rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
        · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · exact (hd ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨v₂, h2'⟩)).elim
        · exact (hd ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨v₁, h1'⟩)).elim
        · exact hp'Fn.2 x v₁ v₂ h1' h2'⟩
      have hp''P : p'' ∈ (cohenPoset M (zfNat 1) h1M).P :=
        (mem_finPartialFunsIn hDomM h2M).mpr ⟨hp''M, fun pr hpr =>
          (ZFSet.mem_insert_iff.mp hpr).elim
            (fun e => e ▸ ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨h01, zfNat_mem_omega d⟩, h02⟩) (fun h => hp'S h),
          hp''Fn, hDomP'' ▸ isFiniteIn_insert hiM (dom_mem hp'M) hp'Fin⟩
      refine ⟨p'', hp''P, fun x hx => ZFSet.mem_insert_of_mem _ (hSub hx), fun n hn hnd => ?_,
        fun x hx => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hn with rfl | hOld
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (hZeros n hOld hnd)
      · rw [hDomP'', ZFSet.mem_insert_iff] at hx
        rcases hx with rfl | hxOld
        · exact Or.inr ⟨zfNat d, ZFSet.mem_insert _ _, rfl⟩
        · exact (hDomInv x hxOld).elim Or.inl
            (fun ⟨j, hj, hEq⟩ => Or.inr ⟨j, ZFSet.mem_insert_of_mem _ hj, hEq⟩)

/-- Let `R` be the intersection of the domains of `q₁` and `q₂`, and let `μ` belong to every club
which occurs in `R`. Suppose that at each coordinate in `R` the two functions have the same triples
with ordinals in `Δ` and the same trace on `mStar`, that their other ordinals there lie above `μ`,
and that those of `q₁` lie below `ν` and those of `q₂` above `ν`. Suppose also that the domain of
`pStar` lies below `mStar` and that `pStar` takes the value `0` on the bad set of `q₁`. If `p'`
extends `pStar` by zeros on a large enough `NStar`, then `p'` takes the value `0` at every
`n ∈ nsvCrossBad B q₁ q₂`. -/
private theorem nsv_lemma22_verify_cross {B q₁ q₂ R CStar Δ μ ν mStar NStar pStar p' : ZFSet.{u}}
    (hRSub : R ⊆ nsvProdIdx M) (hCStarSub : ∀ C k, ZFSet.pair C k ∈ R → CStar ⊆ C)
    (hμCStar : μ ∈ CStar) (hΔLtμ : ∀ η ∈ Δ, η ∈ μ)
    (h1Ord : ZFSet.IsOrdinal (aleph1In M))
    (hq₁R : q₁ ∈ nsvProdRaw M) (hq₂R : q₂ ∈ nsvProdRaw M)
    (hDomInter : dom q₁ ∩ dom q₂ = R)
    (hAboveμ₁ : ∀ η ∈ nsvOrdSupport M R q₁, η ∉ Δ → μ ∈ η)
    (hAboveμ₂ : ∀ η ∈ nsvOrdSupport M R q₂, η ∉ Δ → μ ∈ η)
    (hLtν₁ : ∀ η ∈ nsvOrdSupport M R q₁, η ∈ ν)
    (hAboveν₂ : ∀ η ∈ nsvOrdSupport M R q₂, η ∉ Δ → ν ∈ η)
    (hStab : ∀ i ∈ R, ∀ F₀ F₁ G₀ G₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ → ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
        F₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
          G₀ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
        F₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega =
          G₁ ∩ ZFSet.prod (ZFSet.prod Δ Δ) ZFSet.omega ∧
        ZFSet.sep (fun n => ∃ t ∈ F₀, NSVBasicHit B t n) mStar =
          ZFSet.sep (fun n => ∃ t ∈ G₀, NSVBasicHit B t n) mStar ∧
        ZFSet.sep (fun n => ∃ t ∈ F₁, NSVBasicHit B t n) mStar =
          ZFSet.sep (fun n => ∃ t ∈ G₁, NSVBasicHit B t n) mStar)
    (hmStarBound : ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ dom pStar → n ∈ mStar)
    (hNStarBound : ∀ α ∈ nsvOrdSupport M R q₁ ∪ nsvOrdSupport M R q₂,
      ∀ ξ ∈ nsvOrdSupport M R q₁ ∪ nsvOrdSupport M R q₂, α ∈ ξ →
      ∀ n ∈ ZFSet.omega, n ∈ apply B α → n ∉ apply B ξ → n ∈ NStar)
    (hBadZero₁ : ∀ n ∈ nsvBadSet B q₁, ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar)
    (hp'Sub : pStar ⊆ p')
    (hp'Zeros : ∀ n ∈ NStar, ZFSet.pair ∅ n ∉ dom pStar → ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p') :
    ∀ n ∈ nsvCrossBad B q₁ q₂, ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  intro n hnCross
  obtain ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2, hDisj⟩ := ZFSet.mem_sep.mp hnCross
  have hiR : i ∈ R := hDomInter ▸ ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨_, hp1⟩, mem_dom.mpr ⟨_, hp2⟩⟩
  obtain ⟨Ci, _, ki, _, hiEq⟩ := ZFSet.mem_prod.mp (hRSub hiR)
  have hCiSub : CStar ⊆ Ci := hCStarSub Ci ki (hiEq ▸ hiR)
  obtain ⟨hF0T, hF1T⟩ := (mem_nsvProdRaw.mp hq₁R).2 i (mem_dom.mpr ⟨_, hp1⟩) Ci ki hiEq F₀ F₁ hp1
  obtain ⟨hG0T, hG1T⟩ := (mem_nsvProdRaw.mp hq₂R).2 i (mem_dom.mpr ⟨_, hp2⟩) Ci ki hiEq G₀ G₁ hp2
  obtain ⟨hLow0, hLow1, hTr0, hTr1⟩ := hStab i hiR F₀ F₁ G₀ G₁ hp1 hp2
  have hIfInNStar : n ∈ NStar →
      ((∃ t ∈ F₀, NSVBasicHit B t n) ∧ (∃ t ∈ G₁, NSVBasicHit B t n) ∨
       (∃ t ∈ G₀, NSVBasicHit B t n) ∧ (∃ t ∈ F₁, NSVBasicHit B t n)) →
      ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := fun hnN hCase => by
    by_cases hDom : ZFSet.pair ∅ n ∈ dom pStar
    · have hnm : n ∈ mStar := hmStarBound n hnW hDom
      rcases hCase with ⟨⟨t₀, ht₀, hHit0⟩, h1G⟩ | ⟨h0G, ⟨t₁, ht₁, hHit1⟩⟩
      · have hInT1 : n ∈ ZFSet.sep (fun m => ∃ t ∈ F₁, NSVBasicHit B t m) mStar :=
          hTr1 ▸ ZFSet.mem_sep.mpr ⟨hnm, h1G⟩
        obtain ⟨t₁, ht₁, hHit1⟩ := (ZFSet.mem_sep.mp hInT1).2
        exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr
          ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
      · have hInT0 : n ∈ ZFSet.sep (fun m => ∃ t ∈ F₀, NSVBasicHit B t m) mStar :=
          hTr0 ▸ ZFSet.mem_sep.mpr ⟨hnm, h0G⟩
        obtain ⟨t₀, ht₀, hHit0⟩ := (ZFSet.mem_sep.mp hInT0).2
        exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr
          ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
    · exact hp'Zeros n hnN hDom
  have hUnpack : ∀ t ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k → t ∈ nsvTriplesIn M Ci →
      ξ ∈ aleph1In M ∧ α ∈ aleph1In M ∧ k ∈ ZFSet.omega ∧ ξ ∈ α ∧
      ∀ β ∈ Ci, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)) := fun t ξ α k htEq htCi => by
    obtain ⟨ξ', hξ', α', hα', k', hk', htEq', hlt, hNo⟩ := mem_nsvTriplesIn.mp htCi
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact ⟨hξ', hα', hk', hlt, hNo⟩
  have hDich : ∀ q H₀ H₁, (∀ η ∈ nsvOrdSupport M R q, η ∉ Δ → μ ∈ η) →
      ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ q → ∀ t ∈ H₀ ∪ H₁, ∀ ξ α k,
      t = ZFSet.pair (ZFSet.pair ξ α) k → t ∈ nsvTriplesIn M Ci →
      (ξ ∈ Δ ∧ α ∈ Δ) ∨ (ξ ∉ Δ ∧ α ∉ Δ ∧ μ ∈ ξ ∧ μ ∈ α) :=
    fun q H₀ H₁ hAb hp t htU ξ α k htEq htCi => by
      obtain ⟨hξ1, hα1, _, hξα, hNoCi⟩ := hUnpack t ξ α k htEq htCi
      have hξE : ξ ∈ nsvOrdSupport M R q :=
        ZFSet.mem_sep.mpr ⟨hξ1, i, hiR, H₀, H₁, hp, t, htU, ξ, α, k, htEq, Or.inl rfl⟩
      have hαE : α ∈ nsvOrdSupport M R q :=
        ZFSet.mem_sep.mpr ⟨hα1, i, hiR, H₀, H₁, hp, t, htU, ξ, α, k, htEq, Or.inr rfl⟩
      by_cases hξΔ : ξ ∈ Δ <;> by_cases hαΔ : α ∈ Δ
      · exact Or.inl ⟨hξΔ, hαΔ⟩
      · exact (hNoCi μ (hCiSub hμCStar) ⟨hΔLtμ ξ hξΔ, Or.inl (hAb α hαE hαΔ)⟩).elim
      · have h1 : α ∈ ξ := (h1Ord.mem hξ1).isTransitive _ (hAb ξ hξE hξΔ) (hΔLtμ α hαΔ)
        exact (ZFSet.mem_asymm hξα h1).elim
      · exact Or.inr ⟨hξΔ, hαΔ, hAb ξ hξE hξΔ, hAb α hαE hαΔ⟩
  -- Unified case-split on a pair `(t₁, t₂)` where `t₁` comes from `q₁` and `t₂` comes from `q₂`.
  have hOrderCross : ∀ t₁ ∈ F₀ ∪ F₁, ∀ t₂ ∈ G₀ ∪ G₁,
      ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ → t₁ ∈ nsvTriplesIn M Ci →
      ∀ ξ₂ α₂ k₂, t₂ = ZFSet.pair (ZFSet.pair ξ₂ α₂) k₂ → t₂ ∈ nsvTriplesIn M Ci →
      n ∈ nsvBasicSet B ξ₁ α₁ k₁ → n ∈ nsvBasicSet B ξ₂ α₂ k₂ →
      (ξ₁ ∈ Δ ∧ α₁ ∈ Δ ∧ ξ₂ ∈ Δ ∧ α₂ ∈ Δ) ∨ n ∈ NStar := by
    intro t₁ ht₁ t₂ ht₂ ξ₁ α₁ k₁ ht1Eq ht1Ci ξ₂ α₂ k₂ ht2Eq ht2Ci hm1 hm2
    obtain ⟨hξ₁1, hα₁1, _, _, _⟩ := hUnpack t₁ ξ₁ α₁ k₁ ht1Eq ht1Ci
    obtain ⟨hξ₂1, hα₂1, _, _, _⟩ := hUnpack t₂ ξ₂ α₂ k₂ ht2Eq ht2Ci
    have hξ₁E1 : ξ₁ ∈ nsvOrdSupport M R q₁ :=
      ZFSet.mem_sep.mpr ⟨hξ₁1, i, hiR, F₀, F₁, hp1, t₁, ht₁, ξ₁, α₁, k₁, ht1Eq, Or.inl rfl⟩
    have hα₁E1 : α₁ ∈ nsvOrdSupport M R q₁ :=
      ZFSet.mem_sep.mpr ⟨hα₁1, i, hiR, F₀, F₁, hp1, t₁, ht₁, ξ₁, α₁, k₁, ht1Eq, Or.inr rfl⟩
    have hξ₂E2 : ξ₂ ∈ nsvOrdSupport M R q₂ :=
      ZFSet.mem_sep.mpr ⟨hξ₂1, i, hiR, G₀, G₁, hp2, t₂, ht₂, ξ₂, α₂, k₂, ht2Eq, Or.inl rfl⟩
    have hα₂E2 : α₂ ∈ nsvOrdSupport M R q₂ :=
      ZFSet.mem_sep.mpr ⟨hα₂1, i, hiR, G₀, G₁, hp2, t₂, ht₂, ξ₂, α₂, k₂, ht2Eq, Or.inr rfl⟩
    have hD1 := hDich q₁ F₀ F₁ hAboveμ₁ hp1 t₁ ht₁ ξ₁ α₁ k₁ ht1Eq ht1Ci
    have hD2 := hDich q₂ G₀ G₁ hAboveμ₂ hp2 t₂ ht₂ ξ₂ α₂ k₂ ht2Eq ht2Ci
    rcases hD1 with ⟨hξ₁Δ, hα₁Δ⟩ | ⟨_, _, hμξ₁, _⟩ <;>
      rcases hD2 with ⟨hξ₂Δ, hα₂Δ⟩ | ⟨hξ₂N, _, _, _⟩
    · exact Or.inl ⟨hξ₁Δ, hα₁Δ, hξ₂Δ, hα₂Δ⟩
    · have hLt : α₁ ∈ ξ₂ :=
        (h1Ord.mem hξ₂1).isTransitive _ (hAboveν₂ ξ₂ hξ₂E2 hξ₂N) (hLtν₁ α₁ hα₁E1)
      exact Or.inr (hNStarBound α₁ (ZFSet.mem_union.mpr (Or.inl hα₁E1)) ξ₂
        (ZFSet.mem_union.mpr (Or.inr hξ₂E2)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm1).1 (nsvBasicSet_mem_iff.mp hm2).2.1)
    · have hLt : α₂ ∈ ξ₁ := (h1Ord.mem hξ₁1).isTransitive _ hμξ₁ (hΔLtμ α₂ hα₂Δ)
      exact Or.inr (hNStarBound α₂ (ZFSet.mem_union.mpr (Or.inr hα₂E2)) ξ₁
        (ZFSet.mem_union.mpr (Or.inl hξ₁E1)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm2).1 (nsvBasicSet_mem_iff.mp hm1).2.1)
    · have hLt : α₁ ∈ ξ₂ :=
        (h1Ord.mem hξ₂1).isTransitive _ (hAboveν₂ ξ₂ hξ₂E2 hξ₂N) (hLtν₁ α₁ hα₁E1)
      exact Or.inr (hNStarBound α₁ (ZFSet.mem_union.mpr (Or.inl hα₁E1)) ξ₂
        (ZFSet.mem_union.mpr (Or.inr hξ₂E2)) hLt n hnW
        (nsvBasicSet_mem_iff.mp hm1).1 (nsvBasicSet_mem_iff.mp hm2).2.1)
  rcases hDisj with ⟨t₀, ht₀F, t₁, ht₁G, ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩ |
      ⟨t₀, ht₀G, t₁, ht₁F, ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩
  · rcases hOrderCross t₀ (ZFSet.mem_union.mpr (Or.inl ht₀F)) t₁ (ZFSet.mem_union.mpr (Or.inr ht₁G))
        ξ₀ α₀ k₀ ht0Eq (hF0T ht₀F) ξ₁ α₁ k₁ ht1Eq (hG1T ht₁G) hm0 hm1 with
        ⟨_, _, hξ₁Δ, hα₁Δ⟩ | hnN
    · have hk₁W := (hUnpack t₁ ξ₁ α₁ k₁ ht1Eq (hG1T ht₁G)).2.2.1
      have ht₁F : t₁ ∈ F₁ := (ZFSet.mem_inter.mp (hLow1.symm ▸ ZFSet.mem_inter.mpr
        ⟨ht₁G, ht1Eq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁Δ, hα₁Δ⟩, hk₁W⟩⟩)).1
      exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀F, t₁, ht₁F,
        ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩))
    · exact hIfInNStar hnN (Or.inl ⟨⟨t₀, ht₀F, ξ₀, α₀, k₀, ht0Eq, hm0⟩,
        ⟨t₁, ht₁G, ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩)
  · rcases hOrderCross t₁ (ZFSet.mem_union.mpr (Or.inr ht₁F)) t₀ (ZFSet.mem_union.mpr (Or.inl ht₀G))
        ξ₁ α₁ k₁ ht1Eq (hF1T ht₁F) ξ₀ α₀ k₀ ht0Eq (hG0T ht₀G) hm1 hm0 with
        ⟨_, _, hξ₀Δ, hα₀Δ⟩ | hnN
    · have hk₀W := (hUnpack t₀ ξ₀ α₀ k₀ ht0Eq (hG0T ht₀G)).2.2.1
      have ht₀F : t₀ ∈ F₀ := (ZFSet.mem_inter.mp (hLow0.symm ▸ ZFSet.mem_inter.mpr
        ⟨ht₀G, ht0Eq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₀Δ, hα₀Δ⟩, hk₀W⟩⟩)).1
      exact hp'Sub (hBadZero₁ n (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht₀F, t₁, ht₁F,
        ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩, ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩))
    · exact hIfInNStar hnN (Or.inr ⟨⟨t₀, ht₀G, ξ₀, α₀, k₀, ht0Eq, hm0⟩,
        ⟨t₁, ht₁F, ξ₁, α₁, k₁, ht1Eq, hm1⟩⟩)

/-- Let `B` be an increasing `ω₁`-tower in `M`, let `W ⊆ ω₁^M` be uncountable in `M`, and let
`qMap : W → nsvProdRaw M` be in `M`. Suppose that `pStar ∈ Add(ω, 1)` takes the value `0` at every
`n ∈ nsvBadSet B (qMap γ)`, for all `γ ∈ W`. Then there are distinct `γ₁, γ₂ ∈ W` and an extension
`p'` of `pStar` which takes the value `0` at every `n ∈ nsvCrossBad B (qMap γ₁) (qMap γ₂)`. -/
theorem nsv_lemma22_ground_combinatorics {B W pStar qMap : ZFSet.{u}}
    (hBM : B ∈ M) (hB : IsIncOmega1TowerIn M B)
    (hWM : W ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hpStar : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hqM : qMap ∈ M) (hqFunc : ZFSet.IsFunc W (nsvProdRaw M) qMap)
    (hBadZero : ∀ γ ∈ W, ∀ n ∈ nsvBadSet B (apply qMap γ), ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar) :
    ∃ γ₁ ∈ W, ∃ γ₂ ∈ W, γ₁ ≠ γ₂ ∧
      ∃ p' ∈ (cohenPoset M (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
        pStar ⊆ p' ∧
        ∀ n ∈ nsvCrossBad B (apply qMap γ₁) (apply qMap γ₂),
          ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p' := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  -- Helper to restrict a function `f : A → C` in `M` to a subset `U ⊆ A` in `M`.
  have hRestr : ∀ {A C f U : ZFSet.{u}}, C ∈ M → f ∈ M → U ∈ M → U ⊆ A → ZFSet.IsFunc A C f →
      ∃ g ∈ M, ZFSet.IsFunc U C g ∧ ∀ γ ∈ U, apply g γ = apply f γ := by
    intro A C f U hCM hfM hUM hUS hfF
    let g := ZFSet.sep (fun pr => ∃ γ ∈ U, ∃ y ∈ C, pr = ZFSet.pair γ y) f
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ γ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair γ y) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
      have hD1 := hRaw.toDefinable1 (M := M) [U, C] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hfM
    have hgF : ZFSet.IsFunc U C g := by
      refine ⟨fun p hp => by
        obtain ⟨_, γ, hγ, y, hy, rfl⟩ := ZFSet.mem_sep.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩, fun γ hγ => ?_⟩
      obtain ⟨y, hγy, hU⟩ := hfF.2 γ (hUS hγ)
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hγy, γ, hγ, y, (ZFSet.pair_mem_prod.mp (hfF.1 hγy)).2, rfl⟩,
        fun y' hy' => hU y' (ZFSet.mem_sep.mp hy').1⟩
    refine ⟨g, hgM, hgF, fun γ hγ => (apply_eq_of_mem (isFunction_of_isFunc hfF)
      (ZFSet.mem_sep.mp (pair_apply_mem (isFunction_of_isFunc hgF)
        ((dom_eq_of_isFunc hgF).symm ▸ hγ))).1).symm⟩
  -- Step 1: Δ-system on `dom (qMap γ)`.
  obtain ⟨domMap, hDomMapM, hDomMapF, hDomEq⟩ := exists_dom_map hWM hqM hqFunc
  obtain ⟨W₁, hW₁M, hW₁Sub, hW₁Unc, R, hRM, hRFin, hRSub, hRDelta⟩ :=
    exists_uncountable_delta_subset hWM nsvProdIdx_mem hDomMapM hWUnc hDomMapF
  by_cases hRne : ∃ i, i ∈ R
  · obtain ⟨CStar, _, hCStarClub, hCStarSub⟩ := isClubIn_finInter hRSub hRFin hRne
    obtain ⟨q1, hq1M, hq1Func, hq1Eq⟩ := hRestr nsvProdRaw_mem hqM hW₁M hW₁Sub hqFunc
    have hRDom1 : ∀ γ ∈ W₁, R ⊆ dom (apply qMap γ) := fun γ hγ => by
      obtain ⟨γ', hγ', hne⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := γ)
      have hInter := hRDelta γ hγ γ' hγ' hne.symm
      rw [hDomEq γ (hW₁Sub hγ)] at hInter
      exact fun i hi => (ZFSet.mem_inter.mp (hInter ▸ hi)).1
    -- Step 2: Δ-system on ordinal supports `E(γ)` over `R`.
    obtain ⟨eMap, heMapM, heMapF, heEq⟩ := exists_ordSupport_map hW₁M hRM hq1M hRFin hq1Func
    obtain ⟨W₂, hW₂M, hW₂Sub, hW₂Unc, Δ, hΔM, hΔFin, hΔSub, hΔDelta⟩ :=
      exists_uncountable_delta_subset hW₁M h1M heMapM hW₁Unc heMapF
    obtain ⟨βΔ, hβΔ1, hβΔBound⟩ := exists_bound_of_isCountableIn_aleph1 hΔM hΔSub
      (isCountableIn_of_isFiniteIn hΔM hΔFin)
    obtain ⟨μ, hμCStar, hβΔμ⟩ := hCStarClub.2.1 βΔ hβΔ1
    have hμ1 : μ ∈ aleph1In M := hCStarClub.1 hμCStar
    have hΔLtμ : ∀ η ∈ Δ, η ∈ μ := fun η hη => (h1Ord.mem hμ1).isTransitive _ hβΔμ (hβΔBound η hη)
    -- Step 3: Thin `W₂` to `W₃` with petals above `μ`.
    obtain ⟨e2, he2M, he2Func, he2R⟩ := hRestr (finSubsetsIn_mem h1M) heMapM hW₂M hW₂Sub heMapF
    have he2Eq : ∀ γ ∈ W₂, apply e2 γ = nsvOrdSupport M R (apply qMap γ) := fun γ hγ => by
      rw [he2R γ hγ, heEq γ (hW₂Sub hγ), hq1Eq γ (hW₂Sub hγ)]
    have hΔDelta2 : ∀ γ₁ ∈ W₂, ∀ γ₂ ∈ W₂, γ₁ ≠ γ₂ → apply e2 γ₁ ∩ apply e2 γ₂ = Δ :=
      fun γ₁ h1 γ₂ h2 hne => by
        rw [he2R γ₁ h1, he2R γ₂ h2]; exact hΔDelta γ₁ h1 γ₂ h2 hne
    obtain ⟨hW₃M, hW₃Unc⟩ :=
      exists_uncountable_above_petal hW₂M he2M hΔM hμ1 hW₂Unc he2Func hΔDelta2
    let W₃ := ZFSet.sep (fun γ => ∀ η ∈ apply e2 γ, η ∉ Δ → μ ∈ η) W₂
    -- Step 4: Bound `dom pStar` by `mStar`, stabilize LOW parts and traces on `R`.
    obtain ⟨mStar, hmStarW, hmStarBound⟩ := exists_omega_bound_of_cohenCond hpStar
    obtain ⟨q3, hq3M, hq3Func, hq3Eq⟩ := hRestr nsvProdRaw_mem hqM hW₃M
      (fun _ h => hW₁Sub (hW₂Sub (ZFSet.mem_sep.mp h).1)) hqFunc
    obtain ⟨W₄, hW₄M, hW₄Sub, hW₄Unc, hStab⟩ := stabilize_on_root hW₃M hRM hq3M hBM hΔM hmStarW
      hW₃Unc hRFin hΔFin hq3Func
      (fun γ hγ => hq3Eq γ hγ ▸ hRDom1 γ (hW₂Sub (ZFSet.mem_sep.mp hγ).1))
    -- Step 5: Pick `γ₁ ∈ W₄`, `ν ∈ C*` above `E(γ₁)`, and `γ₂ ∈ W₄ \ {γ₁}` with petals above `ν`.
    obtain ⟨γ₁, hγ₁W₄, _⟩ := exists_mem_ne_of_uncountable hW₄M hW₄Unc (γ₁ := ∅)
    have hγ₁W₃ : γ₁ ∈ W₃ := hW₄Sub hγ₁W₄
    have hγ₁W₂ : γ₁ ∈ W₂ := (ZFSet.mem_sep.mp hγ₁W₃).1
    have hE₁Fin := (mem_finSubsetsIn h1M).mp (apply_mem_codomain he2Func hγ₁W₂)
    obtain ⟨β₁, hβ₁1, hβ₁Bound⟩ := exists_bound_of_isCountableIn_aleph1 hE₁Fin.1 hE₁Fin.2.1
      (isCountableIn_of_isFiniteIn hE₁Fin.1 hE₁Fin.2.2)
    obtain ⟨ν, hνCStar, hβ₁ν⟩ := hCStarClub.2.1 (β₁ ∪ μ) (by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hβ₁1) (h1Ord.mem hμ1) with hlt | rfl | hgt
      · have hEq : β₁ ∪ μ = μ := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
          (fun h => (h1Ord.mem hμ1).isTransitive _ hlt h) id,
          fun hx => ZFSet.mem_union.mpr (Or.inr hx)⟩
        rw [hEq]; exact hμ1
      · have hEq : β₁ ∪ β₁ = β₁ := ZFSet.ext fun x => by simp only [ZFSet.mem_union, or_self]
        rw [hEq]; exact hβ₁1
      · have hEq : β₁ ∪ μ = β₁ := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
          id (fun h => (h1Ord.mem hβ₁1).isTransitive _ hgt h),
          fun hx => ZFSet.mem_union.mpr (Or.inl hx)⟩
        rw [hEq]; exact hβ₁1)
    have hν1 : ν ∈ aleph1In M := hCStarClub.1 hνCStar
    obtain ⟨e4, he4M, he4Func, he4R⟩ := hRestr (finSubsetsIn_mem h1M) he2M hW₄M
      (fun _ h => (ZFSet.mem_sep.mp (hW₄Sub h)).1) he2Func
    have hΔDelta4 : ∀ a ∈ W₄, ∀ b ∈ W₄, a ≠ b → apply e4 a ∩ apply e4 b = Δ :=
      fun a ha b hb hne => by
        rw [he4R a ha, he4R b hb]
        exact hΔDelta2 a (ZFSet.mem_sep.mp (hW₄Sub ha)).1 b (ZFSet.mem_sep.mp (hW₄Sub hb)).1 hne
    obtain ⟨hW₅M, hW₅Unc⟩ :=
      exists_uncountable_above_petal hW₄M he4M hΔM hν1 hW₄Unc he4Func hΔDelta4
    obtain ⟨γ₂, hγ₂W₅, hγ₂ne⟩ := exists_mem_ne_of_uncountable hW₅M hW₅Unc (γ₁ := γ₁)
    obtain ⟨hγ₂W₄, hγ₂Aboveν⟩ := ZFSet.mem_sep.mp hγ₂W₅
    have hγ₂W₃ : γ₂ ∈ W₃ := hW₄Sub hγ₂W₄
    have hγ₂W₂ : γ₂ ∈ W₂ := (ZFSet.mem_sep.mp hγ₂W₃).1
    have hγ₁W : γ₁ ∈ W := hW₁Sub (hW₂Sub hγ₁W₂)
    have hγ₂W : γ₂ ∈ W := hW₁Sub (hW₂Sub hγ₂W₂)
    -- Step 6: Bound all cross-pairs on `E(γ₁) ∪ E(γ₂)` and extend `pStar`.
    have hE₂Fin := (mem_finSubsetsIn h1M).mp (apply_mem_codomain he2Func hγ₂W₂)
    have hE12Sub : nsvOrdSupport M R (apply qMap γ₁) ∪ nsvOrdSupport M R (apply qMap γ₂) ⊆
        aleph1In M := fun x hx => (ZFSet.mem_union.mp hx).elim
      (fun h => hE₁Fin.2.1 (he2Eq γ₁ hγ₁W₂ ▸ h)) (fun h => hE₂Fin.2.1 (he2Eq γ₂ hγ₂W₂ ▸ h))
    have hE12Fin : IsFiniteIn M
        (nsvOrdSupport M R (apply qMap γ₁) ∪ nsvOrdSupport M R (apply qMap γ₂)) := by
      rw [← he2Eq γ₁ hγ₁W₂, ← he2Eq γ₂ hγ₂W₂]
      exact isFiniteIn_union hE₁Fin.1 hE₂Fin.1 hE₁Fin.2.2 hE₂Fin.2.2
    obtain ⟨NStar, hNStarW, hNStarBound⟩ := exists_omega_bound_of_fin_ord_pairs hB hE12Sub hE12Fin
    obtain ⟨p', hp'P, hp'Sub, hp'Zeros⟩ := cohenCond_extend_zeros hpStar hNStarW
    refine ⟨γ₁, hγ₁W, γ₂, hγ₂W, hγ₂ne.symm, p', hp'P, hp'Sub,
      nsv_lemma22_verify_cross hRSub hCStarSub hμCStar hΔLtμ h1Ord
        (apply_mem_codomain hqFunc hγ₁W) (apply_mem_codomain hqFunc hγ₂W)
        (by rw [← hDomEq γ₁ hγ₁W, ← hDomEq γ₂ hγ₂W]
            exact hRDelta γ₁ (hW₂Sub hγ₁W₂) γ₂ (hW₂Sub hγ₂W₂) hγ₂ne.symm)
        (fun η hη => (ZFSet.mem_sep.mp hγ₁W₃).2 η (he2Eq γ₁ hγ₁W₂ ▸ hη))
        (fun η hη => (ZFSet.mem_sep.mp hγ₂W₃).2 η (he2Eq γ₂ hγ₂W₂ ▸ hη))
        (fun η hη => (h1Ord.mem hν1).isTransitive _ hβ₁ν
          (ZFSet.mem_union.mpr (Or.inl (hβ₁Bound η (he2Eq γ₁ hγ₁W₂ ▸ hη)))))
        (fun η hη => hγ₂Aboveν η ((he4R γ₂ hγ₂W₄).trans (he2Eq γ₂ hγ₂W₂) ▸ hη))
        (fun i hiR F₀ F₁ G₀ G₁ hp1 hp2 => hStab γ₁ hγ₁W₄ γ₂ hγ₂W₄ i hiR F₀ F₁ G₀ G₁
          (hq3Eq γ₁ hγ₁W₃ ▸ hp1) (hq3Eq γ₂ hγ₂W₃ ▸ hp2))
        hmStarBound hNStarBound (hBadZero γ₁ hγ₁W) hp'Sub hp'Zeros⟩
  · obtain ⟨γ₁, hγ₁W₁, _⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := ∅)
    obtain ⟨γ₂, hγ₂W₁, hγ₂ne⟩ := exists_mem_ne_of_uncountable hW₁M hW₁Unc (γ₁ := γ₁)
    refine ⟨γ₁, hW₁Sub hγ₁W₁, γ₂, hW₁Sub hγ₂W₁, hγ₂ne.symm, pStar, hpStar,
      fun _ h => h, fun n hn => ?_⟩
    obtain ⟨_, i, _, _, _, _, hp1, hp2, _⟩ := ZFSet.mem_sep.mp hn
    have hiR : i ∈ R := by
      have hInter := hRDelta γ₁ hγ₁W₁ γ₂ hγ₂W₁ hγ₂ne.symm
      rw [hDomEq γ₁ (hW₁Sub hγ₁W₁), hDomEq γ₂ (hW₁Sub hγ₂W₁)] at hInter
      exact hInter ▸ ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨_, hp1⟩, mem_dom.mpr ⟨_, hp2⟩⟩
    exact (hRne ⟨i, hiR⟩).elim

end

end TopologyByExample.Forcing
