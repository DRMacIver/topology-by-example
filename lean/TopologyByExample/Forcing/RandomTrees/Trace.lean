/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.Traces
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Families at closed stages of an iteration

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition. Let `T` be a set in the last model whose members are subsets of a countable
set of the ground model. There are stages of uncountable cofinality whose models contain the part of
`T` in the model and are closed under given definable relations with values in `T`: if a set in the
model of the stage is related to some member of `T`, then it is related to one in this model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Closed stages for a family.** Let `T` be a set in the last model of subsets of a countable
ground-model set `Z`, and let `R₁` and `R₂` be definable in the last model. There is a stage `α` of
uncountable cofinality such that the members of `T` in the model of the stage `α` form a set in this
model, and such that each subset of `ω × Z` in this model which is related to a member of `T` is
related to one in this model. -/
theorem exists_closed_family (hAll : AllPic S) (hCH : CHIn M.carrier) (hG : IsGeneric (full S) G)
    {Z T : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hZc : IsCountableIn M.carrier Z)
    (hT : T ∈ (finalModel hG).carrier) (hTs : ∀ t ∈ T, t ⊆ Z)
    {R₁ R₂ : ZFSet.{u} → ZFSet.{u} → Prop} (hR₁ : Definable2 (finalModel hG).carrier R₁)
    (hR₂ : Definable2 (finalModel hG).carrier R₂) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∃ T' ∈ (stage hG hα).carrier, (∀ t, t ∈ T' ↔ t ∈ T ∧ t ∈ (stage hG hα).carrier) ∧
        ∀ x ∈ (stage hG hα).carrier, x ⊆ ZFSet.prod ZFSet.omega Z →
          ((∃ t ∈ T, R₁ x t) → ∃ t ∈ T', R₁ x t) ∧ ((∃ t ∈ T, R₂ x t) → ∃ t ∈ T', R₂ x t) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := prod_mem hw hZ
  have hPc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega Z) :=
    isCountableIn_prod hw hZ (hasInjectionIn_refl hw) hZc
  have hZN := ground_subset hG hZ
  obtain ⟨W, hWd, hWm, hWe, hWs⟩ := exists_trace hG hAll hCH hZ hZc hT
  let κ := aleph2In M.carrier
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have h0κ : ∃ β, β ∈ κ := ⟨_, aleph1In_mem_aleph2In⟩
  -- The three tests.
  let Q₀ (x β : ZFSet.{u}) : Prop := ∀ t ∈ T, (∀ p ∈ Z, p ∈ t ↔ ZFSet.pair ∅ p ∈ x) → W t β
  let Q (R : ZFSet.{u} → ZFSet.{u} → Prop) (x β : ZFSet.{u}) : Prop :=
    (∃ t ∈ T, R x t) → ∃ t ∈ T, W t β ∧ R x t
  have hQ₀ : Definable2 (finalModel hG).carrier Q₀ := by
    have h0 := empty_mem (finalModel hG).carrier
    zfdef [hWd]
  have hQd {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 (finalModel hG).carrier R) :
      Definable2 (finalModel hG).carrier (Q R) := by
    zfdef [hWd, hR]
  have hm₀ (x β γ : ZFSet.{u}) (hs : β ⊆ γ) (h : Q₀ x β) : Q₀ x γ :=
    fun t ht hx ↦ hWm t β γ hs (h t ht hx)
  have hm (R : ZFSet.{u} → ZFSet.{u} → Prop) (x β γ : ZFSet.{u}) (hs : β ⊆ γ) (h : Q R x β) :
      Q R x γ := fun h' ↦
    let ⟨t, ht, hw, hr⟩ := h h'
    ⟨t, ht, hWm t β γ hs hw, hr⟩
  have he₀ (x : ZFSet.{u}) : ∃ β ∈ κ, Q₀ x β := by
    by_cases h : ∃ t ∈ T, ∀ p ∈ Z, p ∈ t ↔ ZFSet.pair ∅ p ∈ x
    · obtain ⟨t, ht, hx⟩ := h
      obtain ⟨β, hβ, hw⟩ := hWe t ht (hTs t ht)
      refine ⟨β, hβ, fun t' ht' hx' ↦ ?_⟩
      obtain rfl : t = t' := ZFSet.ext fun p ↦
        ⟨fun hp ↦ (hx' p (hTs t ht hp)).mpr ((hx p (hTs t ht hp)).mp hp),
          fun hp ↦ (hx p (hTs t' ht' hp)).mpr ((hx' p (hTs t' ht' hp)).mp hp)⟩
      exact hw
    · obtain ⟨β, hβ⟩ := h0κ
      exact ⟨β, hβ, fun t ht hx ↦ (h ⟨t, ht, hx⟩).elim⟩
  have he (R : ZFSet.{u} → ZFSet.{u} → Prop) (x : ZFSet.{u}) : ∃ β ∈ κ, Q R x β := by
    by_cases h : ∃ t ∈ T, R x t
    · obtain ⟨t, ht, hr⟩ := h
      obtain ⟨β, hβ, hw⟩ := hWe t ht (hTs t ht)
      exact ⟨β, hβ, fun _ ↦ ⟨t, ht, hw, hr⟩⟩
    · obtain ⟨β, hβ⟩ := h0κ
      exact ⟨β, hβ, fun h' ↦ (h h').elim⟩
  have hand {A B : ZFSet.{u} → Prop} (hA : ∀ β γ : ZFSet.{u}, β ⊆ γ → A β → A γ)
      (hB : ∀ β γ : ZFSet.{u}, β ⊆ γ → B β → B γ) (h : ∃ β ∈ κ, A β) (h' : ∃ β ∈ κ, B β) :
      ∃ β ∈ κ, A β ∧ B β := by
    obtain ⟨β, hβ, h⟩ := h
    obtain ⟨γ, hγ, h'⟩ := h'
    rcases (hκo.mem hβ).mem_trichotomous (hκo.mem hγ) with hl | rfl | hl
    · exact ⟨γ, hγ, hA β γ ((hκo.mem hγ).isTransitive _ hl) h, h'⟩
    · exact ⟨β, hβ, h, h'⟩
    · exact ⟨β, hβ, h, hB γ β ((hκo.mem hβ).isTransitive _ hl) h'⟩
  obtain ⟨α, hα, hcb, ht⟩ := reflect hG hAll hCH hP hPc
    (T := fun x β ↦ Q₀ x β ∧ Q R₁ x β ∧ Q R₂ x β) (hQ₀.and ((hQd hR₁).and (hQd hR₂)))
    (fun x _ ↦ hand (hm₀ x) (fun β γ hs h ↦ ⟨hm R₁ x β γ hs h.1, hm R₂ x β γ hs h.2⟩) (he₀ x)
      (hand (hm R₁ x) (hm R₂ x) (he R₁ x) (he R₂ x)))
    fun x _ β γ hs ⟨h1, h2, h3⟩ ↦ ⟨hm₀ x β γ hs h1, hm R₁ x β γ hs h2, hm R₂ x β γ hs h3⟩
  obtain ⟨hd, hs⟩ := hWs α hα
  have hZK := ground_stage hG hα hZ
  have hPK := ground_stage hG hα hP
  have hmT (t : ZFSet.{u}) : t ∈ ZFSet.sep (W · α) (powersetIn (stage hG hα).carrier Z) ↔
      t ∈ T ∧ t ∈ (stage hG hα).carrier := by
    rw [ZFSet.mem_sep, mem_powersetIn hZK]
    refine ⟨fun h ↦ hs t h.1.2 h.2, fun h ↦ ⟨⟨h.2, hTs t h.1⟩, ?_⟩⟩
    refine (ht (ZFSet.prod {∅} t) ((mem_powersetIn hPK).mpr
      ⟨prod_mem (singleton_mem (empty_mem _)) h.2, fun z hz ↦ ?_⟩)).1 t h.1 fun p _ ↦ ?_
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp ha ▸ ZFSet.omega_zero, hTs t h.1 hb⟩
    · rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
      exact (and_iff_right rfl).symm
  have hmW {t : ZFSet.{u}} (h : t ∈ T) (hw : W t α) :
      t ∈ ZFSet.sep (W · α) (powersetIn (stage hG hα).carrier Z) :=
    (hmT t).mpr (hs t (hTs t h) hw)
  refine ⟨α, hα, hcb, _, sep_mem_of_definable hd (powersetIn_mem hZK), hmT, fun x hx hxs ↦ ?_⟩
  obtain ⟨-, h1, h2⟩ := ht x ((mem_powersetIn hPK).mpr ⟨hx, hxs⟩)
  exact ⟨fun h ↦ let ⟨t, ht, hw, hr⟩ := h1 h; ⟨t, hmW ht hw, hr⟩,
    fun h ↦ let ⟨t, ht, hw, hr⟩ := h2 h; ⟨t, hmW ht hw, hr⟩⟩

end TopologyByExample.Forcing.StageReflect
