/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Continuum
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Stages

/-!
# Late dominating and unsplit reals with common labels

Adapt the small family and cardinal estimates from `ProperModels.Reals`,
written by Claude under the direction of David R. MacIver, to the
isomorphism condition with fixed common labels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {L : ZFSet.{u}}
variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hCH : CHIn M.carrier) (hAll : AllPicOn spec L)
  (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hCH hAll

/-- **Catching small families.** Let `𝒜` be a family of at most `ℵ₁` subsets of a small set of
the ground model. If iterands with the property `Φ` occur cofinally, then one of them is used over
a model which contains all members of `𝒜`. -/
theorem AllPicOn.exists_catch (hΦ : Cofinally spec Φ) {a 𝒜 : ZFSet.{u}} (ha : a ∈ M.carrier)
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
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hCH hG 1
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
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG hp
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

omit hCH hAll in
private theorem small_countable_on {a : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hc : IsCountableIn M.carrier a) : HasInjectionIn M.carrier a (aleph1In M.carrier) :=
  hasInjectionIn_trans ha omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))

/-- The version of `AllPicOn.exists_catch` for families of functions on the natural numbers. -/
private theorem AllPicOn.catch_funs (hΦ : Cofinally spec Φ) {F : ZFSet.{u}}
    (hF : F ∈ (M.extend _ hG).carrier) (hs : F ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (N : CTM.{u}) (Q : ForcingPoset N.carrier), Φ N Q ∧ F ⊆ omegaFunsIn N.carrier ∧
      ∃ H, ∃ hH : IsGeneric Q H, (N.extend Q hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, h⟩ := hAll.exists_catch hCH hG hΦ (prod_mem hw hw)
    (small_countable_on (prod_mem hw hw) hasInjectionIn_omega_prod_omega) hF
    (fun f hf ↦ (mem_omegaFunsIn.mp (hs hf)).2.1) hi
  exact ⟨N, Q, hΦ, fun f hf ↦ mem_omegaFunsIn.mpr ⟨hN f hf, (mem_omegaFunsIn.mp (hs hf)).2⟩, h⟩

/-- **Cofinally many dominating reals** give `𝔟 > ℵ₁`. -/
theorem AllPicOn.not_bounding (h : Cofinally spec AddsDominating) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hs, hu⟩
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.catch_funs hCH hG h hF hs hi
  obtain ⟨g, hg, hd⟩ := hΦ H hH
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hn⟩ := hu g (mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩)
  exact hn (hd f (hN hf))

/-- **Cofinally many unsplit reals** give `𝔰 > ℵ₁`. -/
theorem AllPicOn.not_splitting (h : Cofinally spec AddsUnsplit) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨𝒮, h𝒮, hinf, hi, hsp⟩
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨N, Q, hΦ, hN, H, hH, hsub⟩ := hAll.exists_catch hCH hG h hw
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)) h𝒮 (fun S hS ↦ (hinf S hS).1) hi
  obtain ⟨A, hA, hAi, hn⟩ := hΦ H hH
  obtain ⟨S, hS, h⟩ := hsp A ((mem_powersetIn omega_mem).mpr ⟨hsub hA, hAi.1⟩) hAi
  exact hn S (hN S hS) h

end TopologyByExample.Forcing.ProperIteration
