/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Reals added late in an iteration

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. A family of at most `ℵ₁` reals in the last model
is contained in the models of all late enough stages. If iterands at arbitrarily late stages add a
real of some kind, then there is such a real over a model which contains the family.

So cofinally many Cohen reals give `cov(ℳ) > ℵ₁`, dominating reals give `𝔟 > ℵ₁`, unbounded reals
give `𝔡 > ℵ₁` and unsplit reals give `𝔰 > ℵ₁`. If the old reals become meagre cofinally often, then
`non(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- The poset adds an element of Cantor space which avoids all closed nowhere dense sets coded in
the ground model. -/
def AddsCohen (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ c ∈ cantorRealsIn (N.extend Q hH).carrier,
    ∀ T ∈ N.carrier, IsNowhereDenseTree T → ¬ InTreeBody c T

/-- The poset adds a function which dominates all functions of the ground model. -/
def AddsDominating (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ h ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ f ∈ omegaFunsIn N.carrier, EventuallyLe f h

/-- The poset adds a function which no function of the ground model dominates. -/
def AddsUnbounded (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ h ∈ omegaFunsIn (N.extend Q hH).carrier,
    ∀ f ∈ omegaFunsIn N.carrier, ¬ EventuallyLe h f

/-- The poset adds an infinite set of natural numbers which no set of the ground model splits. -/
def AddsUnsplit (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ A ∈ (N.extend Q hH).carrier, IsInfiniteSubOmega A ∧
    ∀ S ∈ N.carrier, ¬ (IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S))

/-- The poset makes Cantor space of the ground model meagre. -/
def MakesMeagre (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ ℱ ∈ (N.extend Q hH).carrier, IsCountableIn (N.extend Q hH).carrier ℱ ∧
    (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧ ∀ x ∈ cantorRealsIn N.carrier, ∃ T ∈ ℱ, InTreeBody x T

variable {M : CTM.{u}}

/-- Iterands with the property `Φ` occur at arbitrarily late stages. -/
def Cofinally (spec : CSIterSpec M (aleph2In M.carrier))
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ∀ (hβ : β ∈ aleph2In M.carrier) K
    (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) K),
      Φ (M.extend _ hK) ((csIterStageQ M spec hβ).eval hK)

/-- A property of all iterands holds at arbitrarily late stages. -/
theorem Supplies.cofinally {A : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) : Cofinally A Φ :=
  fun α hα ↦ ⟨α, hα, subset_rfl, fun hα K hK ↦ h.stage α hα K hK⟩

section Alternate

variable {A B : CSIterSpec M (aleph2In M.carrier)}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- What the first iterand supplies occurs cofinally in the alternating iteration. -/
theorem Supplies.cofinally_left (h : Supplies A Φ) : Cofinally (alternate A B) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).1
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem _ h hβ he hK⟩

/-- What the second iterand supplies occurs cofinally in the alternating iteration. -/
theorem Supplies.cofinally_right (h : Supplies B Φ) : Cofinally (alternate A B) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, he⟩ := (exists_even_odd hα).2
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_notMem _ h hβ he hK⟩

end Alternate

section CHStages

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hAll : CHStages spec)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem CHStages.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier)) (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
    (hs : ∀ X ∈ 𝒜, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ (∀ X ∈ 𝒜, X ∈ N.carrier) ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  obtain ⟨e, he, hei⟩ := hi
  replace he : e ∈ N := he
  replace h𝒜 : 𝒜 ∈ N := h𝒜
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have hp := prod_mem h1 ha
  let X := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ a, z = ZFSet.pair ξ n ∧
    ∃ x ∈ 𝒜, ZFSet.pair x ξ ∈ e ∧ n ∈ x) (ZFSet.prod (aleph1In M.carrier) a)
  have hX : X ∈ N := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2,
        ρ 0 = ZFSet.pair ξ n ∧ ∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ n ∈ x) :=
      .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
        (.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.mem 1 0)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := N) [aleph1In M.carrier, a, 𝒜, e]
      (by simp [hsub h1, hsub ha, h𝒜, he])).of_iff fun _ _ ↦ Iff.rfl) (hsub hp)
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset hAll.aleph2CC hG hp
    (hasInjectionIn_trans hp (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 ha h1 h1 (hasInjectionIn_refl h1) ha1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX ZFSet.sep_subset
  obtain ⟨β, hβ, hαβ, h⟩ := hΦ α hα
  obtain ⟨H, hH, hle⟩ := exists_step hG hβ
  refine ⟨_, _, h hβ _ (generic_upTo hG hβ), fun x hx ↦ ?_, H, hH, hle⟩
  have : TransitiveModel (M.extend _ (generic_upTo hG hβ)).carrier :=
    (M.extend _ (generic_upTo hG hβ)).model
  have hMK : M.carrier ⊆ (M.extend _ (generic_upTo hG hβ)).carrier :=
    subset_genericExtension _ (generic_upTo hG hβ).one_mem
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 x hx
  have hξ1 : ξ ∈ aleph1In M.carrier := e1 ▸ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have hxe : x = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) a := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      have hna := hs x hx hn
      exact ⟨hna, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hna⟩, ξ, hξ1, n, hna, rfl, x, hx,
        hξ, hn⟩⟩
    · rintro ⟨-, h⟩
      obtain ⟨-, _, -, _, -, h, y, hy, hyξ, hny⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hei.2 x hx y hy ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2 hξ hyξ ▸ hny
  rw [hxe]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 [ξ, X]
    (by simp [hMK (trans h1 hξ1), hαX β hβ hαβ])).of_iff fun _ _ ↦ Iff.rfl) (hMK ha)

omit hAll in
private theorem small_of_countable {a : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hc : IsCountableIn M.carrier a) : HasInjectionIn M.carrier a (aleph1In M.carrier) :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- The version of `CHStages.exists_catch` for families of functions on the natural numbers. -/
private theorem CHStages.catch_funs (hΦ : Cofinally spec Φ) {F : ZFSet.{u}}
    (hF : F ∈ (M.extend _ hG).carrier) (hs : F ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ F ⊆ omegaFunsIn N.carrier ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, h⟩ := hAll.exists_catch hG hΦ (prod_mem hw hw)
    (small_of_countable (prod_mem hw hw) hasInjectionIn_omega_prod_omega) hF
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  exact ⟨N, Q, hΦ, fun f hf ↦ mem_omegaFunsIn.mpr ⟨hN f hf, (mem_omegaFunsIn.mp (hs hf)).2⟩, h⟩

/-- **Cofinally many Cohen reals** give `cov(ℳ) > ℵ₁`. -/
theorem CHStages.not_meagreCovering (h : Cofinally spec AddsCohen) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨ℱ, hℱ, hi, hn, hc⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h rndBinSeqs_mem
    (small_of_countable rndBinSeqs_mem isCountableIn_rndBinSeqs) hℱ (fun T hT ↦ (hn T hT).1) hi
  obtain ⟨c, hcr, hav⟩ := hΦ H hH
  obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hcr
  obtain ⟨T, hT, h⟩ := hc c (mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩)
  exact hav T (hN T hT) (hn T hT) h

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem CHStages.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hu⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hd⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hu g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hn (hd f (hN hf))

/-- **Cofinally many unbounded reals** give `𝔡 > ℵ₁`. -/
theorem CHStages.not_dominating (h : Cofinally spec AddsUnbounded) :
    ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hd⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hG h hF hs hi
  obtain ⟨g, hg, hu⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hd g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hu f (hN hf) hn

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem CHStages.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨𝒮, h𝒮, hinf, hi, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) h𝒮 (fun S hS ↦ (hinf S hS).1) hi
  obtain ⟨A, hA, hAi, hn⟩ := hΦ H hH
  obtain ⟨S, hS, h⟩ := hsp A ((mem_powersetIn omega_mem).mpr ⟨hsub hA, hAi.1⟩) hAi
  exact hn S (hN S hS) h

/-- **If the old reals become meagre cofinally often**, then `non(ℳ) > ℵ₁`. -/
theorem CHStages.not_meagreUniformity (h : Cofinally spec MakesMeagre) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨X, hX, hi, hs, hn⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans hw (zfNat_mem_omega 2)
  have hsm : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) ZFSet.omega :=
    hasInjectionIn_trans (prod_mem hw h2) (prod_mem hw hw) hw
      (hasInjectionIn_of_subset (prod_mem hw h2) fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
      hasInjectionIn_omega_prod_omega
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hG h (prod_mem hw h2)
    (small_of_countable (prod_mem hw h2) hsm) hX
    (fun x hx ↦ (mem_cantorRealsIn.mp (hs hx)).2.1) hi
  obtain ⟨ℱ, hℱ, ⟨f, hf, hfi⟩, hnd, hcov⟩ := hΦ H hH
  obtain ⟨x, hx, hxT⟩ := hn ℱ (hsub hℱ) ⟨f, hsub hf, hfi⟩ hnd
  obtain ⟨T, hT, h⟩ := hcov x
    (mem_cantorRealsIn.mpr ⟨hN x hx, (mem_cantorRealsIn.mp (hs hx)).2⟩)
  exact hxT T hT h

end CHStages

section AllPic

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hCH : CHIn M.carrier) (hAll : AllPic spec)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hCH hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem AllPic.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier)) (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
    (hs : ∀ X ∈ 𝒜, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ (∀ X ∈ 𝒜, X ∈ N.carrier) ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier :=
  (hAll.chStages hCH).exists_catch hG hΦ ha ha1 h𝒜 hs hi

/-- **Cofinally many Cohen reals** give `cov(ℳ) > ℵ₁`. -/
theorem AllPic.not_meagreCovering (h : Cofinally spec AddsCohen) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_meagreCovering hG h

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem AllPic.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_bounding hG h

/-- **Cofinally many unbounded reals** give `𝔡 > ℵ₁`. -/
theorem AllPic.not_dominating (h : Cofinally spec AddsUnbounded) :
    ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_dominating hG h

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem AllPic.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_splitting hG h

/-- **If the old reals become meagre cofinally often**, then `non(ℳ) > ℵ₁`. -/
theorem AllPic.not_meagreUniformity (h : Cofinally spec MakesMeagre) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_meagreUniformity hG h

end AllPic

end TopologyByExample.Forcing.ProperIteration
