/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer012
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Internal.Selector

/-!
# Lists which return to each member

A set of size at most an infinite cardinal `κ` has an enumeration of length `κ` in which each member
occurs at arbitrarily late places (`exists_cofinal_listing_of_isCardinalIn`). This is used most
often for `κ = ω₂` (`exists_cofinal_listing`). Two such sets can be listed together so that
each pair of members occurs at arbitrarily late places (`exists_tagged_listing`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X x₀ T t₀ : ZFSet.{u}}

private theorem pair_pair_mem (a b c s : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s :=
  (PureDelta0.bex_pair_mem s ((PureDelta0.eq 1 (a + 2)).and
    (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ ↦
      ⟨fun ⟨u, v, h, hu, hv⟩ ↦ (show u = ρ a from hu) ▸ (show v = _ from hv) ▸ h,
        fun h ↦ ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩

/-- A set of size at most an infinite cardinal `κ` has an enumeration of length `κ` in which each
member occurs cofinally often. -/
theorem exists_cofinal_listing_of_isCardinalIn {κ : ZFSet.{u}} (h2 : κ ∈ M)
    (hc : IsCardinalIn M κ) (hκ : ZFSet.omega ⊆ κ) (hX : X ∈ M) (h₀ : x₀ ∈ X)
    (hi : HasInjectionIn M X κ) : ∃ b ∈ M, ZFSet.IsFunc κ X b ∧
      ∀ x ∈ X, ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply b β = x := by
  have ho := hc.1
  have h02 : (∅ : ZFSet.{u}) ∈ κ := hκ ZFSet.omega_zero
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hX h2) h2
    (ZFSet.pair_mem_prod.mpr ⟨h₀, h02⟩) (hasInjectionIn_trans (prod_mem hX h2) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hX h2 h2 h2 hi (hasInjectionIn_refl h2))
      (hasInjectionIn_card_prod_self h2 hc hκ))
  have hsu := isFunction_of_isFunc hsf
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable h2 hX
    (P := fun β x ↦ ∃ δ ∈ κ, ZFSet.pair β (ZFSet.pair x δ) ∈ s)
    (((PureDelta0.bex 2 (pair_pair_mem 1 2 0 4)).toDefinable2 [κ, s]
      (by simp [h2, hs])).of_iff fun _ _ ↦ Iff.rfl) fun β hβ ↦ by
        obtain ⟨x, hx, δ, hδ, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hsf hβ)
        exact ⟨x, hx, δ, hδ, h ▸ pair_apply_mem hsu ((dom_eq_of_isFunc hsf).symm ▸ hβ)⟩
  refine ⟨b, hb, hbf, fun x hx α hα ↦ ?_⟩
  by_contra! hno
  have hα' : insert α α ∈ κ := (isLimitOrdinal_of_isCardinalIn h2 hc hκ).2.2 α hα
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable h2 (trans h2 hα')
    (P := fun δ β ↦ ZFSet.pair β (ZFSet.pair x δ) ∈ s)
    (((pair_pair_mem 1 2 0 3).toDefinable2 [x, s] (by simp [trans hX hx, hs])).of_iff
      fun _ _ ↦ Iff.rfl) fun δ hδ ↦ by
        obtain ⟨β, hβ, h⟩ := hss _ (ZFSet.pair_mem_prod.mpr ⟨hx, hδ⟩)
        refine ⟨β, ?_, h⟩
        rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h' | h' | h'
        · obtain ⟨δ', -, h''⟩ := hbs β hβ
          exact (hno β hβ h' (ZFSet.pair_inj.mp (hsu.2 _ _ _ h'' h)).1).elim
        · exact ZFSet.mem_insert_iff.mpr (.inl h'.symm)
        · exact ZFSet.mem_insert_of_mem _ h'
  refine hc.2 _ hα' ⟨F, hF, isInjection_of_apply_inj hFf
    fun δ hδ δ' hδ' h ↦ ?_⟩
  have h1 := hFs δ hδ
  rw [h] at h1
  exact (ZFSet.pair_inj.mp (hsu.2 _ _ _ h1 (hFs δ' hδ'))).2

/-- A set of size at most `ℵ₂` has an enumeration of length `ω₂` in which each member occurs
cofinally often. -/
theorem exists_cofinal_listing (hX : X ∈ M) (h₀ : x₀ ∈ X)
    (hi : HasInjectionIn M X (aleph2In M)) :
    ∃ b ∈ M, ZFSet.IsFunc (aleph2In M) X b ∧
      ∀ x ∈ X, ∀ α ∈ aleph2In M, ∃ β ∈ aleph2In M, α ∈ β ∧ apply b β = x :=
  exists_cofinal_listing_of_isCardinalIn aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) hX h₀ hi

/-- Two sets of size at most `ℵ₂` have enumerations of length `ω₂` in which each pair of members
occurs at arbitrarily late places. -/
theorem exists_tagged_listing (hX : X ∈ M) (h₀ : x₀ ∈ X) (hi : HasInjectionIn M X (aleph2In M))
    (hT : T ∈ M) (ht₀ : t₀ ∈ T) (hTi : HasInjectionIn M T (aleph2In M)) :
    ∃ raw ∈ M, ∃ tag ∈ M, ZFSet.IsFunc (aleph2In M) X raw ∧ ZFSet.IsFunc (aleph2In M) T tag ∧
      ∀ x ∈ X, ∀ t ∈ T, ∀ α ∈ aleph2In M, ∃ β ∈ aleph2In M, α ∈ β ∧ apply raw β = x ∧
        apply tag β = t := by
  have h2 := aleph2In_mem (M := M)
  obtain ⟨b, hb, hbf, hbs⟩ := exists_cofinal_listing (prod_mem hX hT)
    (ZFSet.pair_mem_prod.mpr ⟨h₀, ht₀⟩)
    (hasInjectionIn_trans (prod_mem hX hT) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hX hT h2 h2 hi hTi)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
  have hex {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) : ∃ x ∈ X, ∃ t ∈ T,
      ZFSet.pair β (ZFSet.pair x t) ∈ b := by
    obtain ⟨x, hx, t, ht, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hbf hβ)
    exact ⟨x, hx, t, ht, h ▸ pair_apply_mem (isFunction_of_isFunc hbf)
      ((dom_eq_of_isFunc hbf).symm ▸ hβ)⟩
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_selector_of_definable h2 hX
    (P := fun β x ↦ ∃ t ∈ T, ZFSet.pair β (ZFSet.pair x t) ∈ b)
    (((PureDelta0.bex 2 (pair_pair_mem 1 2 0 4)).toDefinable2 [T, b] (by simp [hT, hb])).of_iff
      fun _ _ ↦ Iff.rfl) fun β hβ ↦ hex hβ
  obtain ⟨tag, ht, htf, hts⟩ := exists_selector_of_definable h2 hT
    (P := fun β t ↦ ∃ x ∈ X, ZFSet.pair β (ZFSet.pair x t) ∈ b)
    (((PureDelta0.bex 2 (pair_pair_mem 1 0 2 4)).toDefinable2 [X, b] (by simp [hX, hb])).of_iff
      fun _ _ ↦ Iff.rfl) fun β hβ ↦
        let ⟨x, hx, t, ht, h⟩ := hex hβ
        ⟨t, ht, x, hx, h⟩
  refine ⟨raw, hr, tag, ht, hrf, htf, fun x hx t ht α hα ↦ ?_⟩
  obtain ⟨β, hβ, hαβ, he⟩ := hbs _ (ZFSet.pair_mem_prod.mpr ⟨hx, ht⟩) α hα
  obtain ⟨t', -, h1⟩ := hrs β hβ
  obtain ⟨x', -, h2⟩ := hts β hβ
  have hbu := isFunction_of_isFunc hbf
  exact ⟨β, hβ, hαβ, (ZFSet.pair_inj.mp ((apply_eq_of_mem hbu h1).symm.trans he)).1,
    (ZFSet.pair_inj.mp ((apply_eq_of_mem hbu h2).symm.trans he)).2⟩

end TopologyByExample.Forcing
