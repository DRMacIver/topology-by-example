/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.IndependentSplitting.Centring
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# A first-order criterion for adding an unsplit real

Each condition positively specifies some numbers. Arbitrarily large numbers can be specified.
For each ground set there are densely many conditions below which, above a fixed bound,
only one side can be specified. Thus the generic union is unsplit by the ground model.
This criterion is uniform in the stage of a finite-support iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ShortMathias

open TransitiveModel CanjarIteration IndependentSplitting

/-- An infinite subset of the naturals homogeneous modulo finite sets for all old sets. -/
def Unsplit (N : Set ZFSet.{u}) (Y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega Y ∧ ∀ X ∈ N, X ⊆ ZFSet.omega →
    AlmostSubset Y X ∨ AlmostSubset Y (ZFSet.omega \ X)

/-- The poset is centred by a countable family of directed sets. -/
def Centred (N : Set ZFSet.{u}) (O w R : ZFSet.{u}) : Prop :=
  ∃ I ∈ N, HasInjectionIn N I w ∧ ∃ c ∈ N,
    (∀ ξ ∈ O, ∃ i ∈ I, ZFSet.pair i ξ ∈ c) ∧
    (∀ i ∈ I, ∃ ξ ∈ O, ZFSet.pair i ξ ∈ c) ∧
    ∀ i ∈ I, ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair i ξ ∈ c → ZFSet.pair i η ∈ c →
      ∃ ζ ∈ O, ZFSet.pair i ζ ∈ c ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R

/-- Uniform requirements on an iterand adding an unsplit real. -/
structure Stage (N : Set ZFSet.{u}) (O w R : ZFSet.{u}) : Prop where
  /-- Reflexivity. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- Zero is a largest condition. -/
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R
  /-- Transitivity. -/
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  /-- A countable centring. -/
  centred : Centred N O w R
  /-- The relation of positive decisions. -/
  decisions : ∃ e ∈ N, (∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair η ξ ∈ R → ∀ a ∈ w,
      ZFSet.pair ξ a ∈ e → ZFSet.pair η a ∈ e) ∧
    (∀ ξ ∈ O, ∀ n ∈ w, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ a ∈ w, n ∈ a ∧ ZFSet.pair η a ∈ e) ∧
    ∀ A ∈ N, A ⊆ w → ∀ ξ ∈ O, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ k ∈ w,
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ w, k ∈ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ w, k ∈ a → ZFSet.pair ζ a ∈ e → a ∉ A)

/-- The first-order property used for the Mathias stages. -/
def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ Stage T (ρ 1) w (ρ 0)

/-- The forcing requirements are given by a formula uniformly in all transitive models. -/
theorem pure_raw : PureFormula Raw.{u} := by
  have hp : PureFormula.{u} (fun _ ρ ↦
      (∀ ξ ∈ ρ 2, ZFSet.pair ξ ξ ∈ ρ 1) ∧
      (∀ ξ ∈ ρ 2, ∀ z ∈ ρ 0, z = ∅ → ZFSet.pair ξ z ∈ ρ 1) ∧
      (∀ ξ ∈ ρ 2, ∀ η ∈ ρ 2, ∀ ζ ∈ ρ 2, ZFSet.pair ξ η ∈ ρ 1 →
        ZFSet.pair η ζ ∈ ρ 1 → ZFSet.pair ξ ζ ∈ ρ 1)) := by pure_terms
  have hc : PureFormula.{u} (fun T ρ ↦ Centred T (ρ 2) (ρ 0) (ρ 1)) := by
    unfold Centred
    refine pure_ex (PureFormula.and (PureFormula.hasInjectionIn 0 1) ?_)
    pure_terms
  have hd : PureFormula.{u} (fun T ρ ↦ ∃ e ∈ T, (∀ ξ ∈ ρ 2, ∀ η ∈ ρ 2,
      ZFSet.pair η ξ ∈ ρ 1 → ∀ a ∈ ρ 0, ZFSet.pair ξ a ∈ e → ZFSet.pair η a ∈ e) ∧
    (∀ ξ ∈ ρ 2, ∀ n ∈ ρ 0, ∃ η ∈ ρ 2, ZFSet.pair η ξ ∈ ρ 1 ∧
      ∃ a ∈ ρ 0, n ∈ a ∧ ZFSet.pair η a ∈ e) ∧
    ∀ A ∈ T, A ⊆ ρ 0 → ∀ ξ ∈ ρ 2, ∃ η ∈ ρ 2, ZFSet.pair η ξ ∈ ρ 1 ∧ ∃ k ∈ ρ 0,
      (∀ ζ ∈ ρ 2, ZFSet.pair ζ η ∈ ρ 1 → ∀ a ∈ ρ 0, k ∈ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
      (∀ ζ ∈ ρ 2, ZFSet.pair ζ η ∈ ρ 1 → ∀ a ∈ ρ 0, k ∈ a → ZFSet.pair ζ a ∈ e → a ∉ A)) := by
    pure_terms
  refine (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (hp.and (hc.and hd)))).of_iff fun T _ ρ _ ↦ ?_
  constructor
  · rintro ⟨_, hw, rfl, ⟨hr, ht, ho⟩, hc, hd⟩
    exact ⟨_, hw, rfl, hr, fun ξ hξ ↦ ht ξ hξ _ ZFSet.omega_zero rfl, ho, hc, hd⟩
  · rintro ⟨_, hw, rfl, h⟩
    exact ⟨_, hw, rfl, ⟨h.refl, fun ξ hξ _ _ h0 ↦ h0.symm ▸ h.top ξ hξ, h.trans⟩,
      h.centred, h.decisions⟩

variable {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V] {O R : ZFSet.{u}}

/-- A countable centring of the coded order is a countable centring of its forcing poset. -/
theorem Stage.sigmaCentred (h : Stage N O ZFSet.omega R) {P : ForcingPoset N}
    (ho : P.P = O) (hr : P.le = R) : IsSigmaCentredIn N P := by
  obtain ⟨I, hI, hi, c, hc, ht, hn, hd⟩ := h.centred
  exact IsCentring.isSigmaCentredIn (I := I) (W := c) ⟨hI, hc, hi, ht, hn, hd⟩ ho hr

/-- A directed set meeting each dense set of the model provides an unsplit real. -/
theorem Stage.exists_unsplit (h : Stage N O ZFSet.omega R) (hO : O ∈ N) (hR : R ∈ N)
    (hsub : N ⊆ V) {H : ZFSet.{u}} (hH : H ∈ V) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    ∃ Y ∈ V, Unsplit N Y := by
  obtain ⟨e, he, hm, hlarge, hdec⟩ := h.decisions
  have heV := hsub he
  have hw := omega_mem (M := N)
  let Y := ZFSet.sep (fun a ↦ ∃ ξ ∈ H, ZFSet.pair ξ a ∈ e) ZFSet.omega
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef) omega_mem
  refine ⟨Y, hY, ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun A hA hAw ↦ ?_⟩
  · let D := ZFSet.sep (fun η ↦ ∃ a ∈ ZFSet.omega, n ∈ a ∧ ZFSet.pair η a ∈ e) O
    have hnN := TransitiveModel.trans hw hn
    have hD : D ∈ N := sep_mem_of_definable (by zfdef) hO
    obtain ⟨η, hη, hηD⟩ := hgen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hlarge ξ hξ n hn
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨_, a, ha, hna, he⟩ := ZFSet.mem_sep.mp hηD
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, η, hη, he⟩, hna⟩
  · let D := ZFSet.sep (fun η ↦ ∃ k ∈ ZFSet.omega,
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega, k ∈ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega, k ∈ a → ZFSet.pair ζ a ∈ e → a ∉ A)) O
    have hD : D ∈ N := sep_mem_of_definable (by zfdef) hO
    obtain ⟨η, hη, hηD⟩ := hgen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hdec A hA hAw ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    have help {a : ZFSet.{u}} (ha : a ∈ Y) : ∃ ζ ∈ O,
        ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ a ∈ e := by
      obtain ⟨ha, ξ, hξ, hξa⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨ζ, hζ, hζξ, hζη⟩ := hdir ξ hξ η hη
      exact ⟨ζ, hHO hζ, hζη, hm ξ (hHO hξ) ζ (hHO hζ) hζξ a ha hξa⟩
    obtain ⟨_, k, hk, h | h⟩ := ZFSet.mem_sep.mp hηD
    · refine .inl ⟨k, hk, fun a ha hka ↦ ?_⟩
      obtain ⟨ζ, hζ, hζη, he⟩ := help ha
      exact h ζ hζ hζη a (ZFSet.mem_sep.mp ha).1 hka he
    · refine .inr ⟨k, hk, fun a ha hka ↦ ?_⟩
      obtain ⟨ζ, hζ, hζη, he⟩ := help ha
      have hw := (ZFSet.mem_sep.mp ha).1
      exact ZFSet.mem_sdiff.mpr ⟨hw, h ζ hζ hζη a hw hka he⟩

end TopologyByExample.Forcing.ShortMathias
