/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Model.Naturals
import Mathlib.Data.Set.Card

/-!
# Countable sets and cardinals in a model

Countable sets, finite sets and cardinals as seen by a transitive model. For every set of the model
there is an ordinal of the model which does not inject into it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set `a` is countable inside `M` if there is an injection `a ↪ ω` in `M`. -/
def IsCountableIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a ZFSet.omega

/-- A set `a` is finite inside `M` if there is a bijection `n ↔ a` in `M` for some `n ∈ ω`. -/
def IsFiniteIn (M : Set ZFSet.{u}) (a : ZFSet.{u}) : Prop :=
  ∃ n : ℕ, HasBijectionIn M (zfNat.{u} n) a

/-- An ordinal `κ` is a cardinal inside `M` if `κ` does not inject into any smaller ordinal `α ∈ κ`
inside `M`. -/
def IsCardinalIn (M : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal κ ∧ ∀ α ∈ κ, ¬ HasInjectionIn M κ α

theorem isCountableIn_empty : IsCountableIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)

theorem isCountableIn_omega : IsCountableIn M ZFSet.omega :=
  hasInjectionIn_refl TransitiveModel.omega_mem

theorem isCountableIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem (hasInjectionIn_of_subset ha hsub) hcb

theorem isCountableIn_of_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hinj : HasInjectionIn M a b) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  hasInjectionIn_trans ha hb TransitiveModel.omega_mem hinj hcb

theorem isCountableIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : IsCountableIn M b) : IsCountableIn M a :=
  isCountableIn_of_hasInjectionIn ha hb (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem isCountableIn_of_isFiniteIn {a : ZFSet.{u}} (ha : a ∈ M) (hfin : IsFiniteIn M a) :
    IsCountableIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  have hnM : zfNat.{u} n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hba := hasBijectionIn_symm hnM ha hbij
  exact hasInjectionIn_trans ha hnM TransitiveModel.omega_mem ⟨hba.choose, hba.choose_spec.1,
    hba.choose_spec.2.1⟩ (hasInjectionIn_of_subset hnM
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)))

theorem isCountableIn_iff_empty_or_surj {a : ZFSet.{u}} (ha : a ∈ M) :
    IsCountableIn M a ↔ a = ∅ ∨ HasSurjectionIn M ZFSet.omega a := by
  constructor
  · intro hc
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hx⟩
    · exact Or.inl rfl
    · exact Or.inr (hasSurjectionIn_of_hasInjectionIn ha TransitiveModel.omega_mem hx hc)
  · rintro (rfl | hsurj)
    · exact isCountableIn_empty
    · exact hasInjectionIn_of_hasSurjectionIn ha TransitiveModel.omega_mem hsurj

/-- A definable total relation into a countable set which relates none of its members to two members
of `P` shows that `P` is countable. -/
theorem SouslinPair.countable_of_relation {P Q : ZFSet.{u}} (hP : P ∈ M) (hQ : Q ∈ M)
    (hc : IsCountableIn M Q) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (ht : ∀ p ∈ P, ∃ q ∈ Q, R p q) (hi : ∀ p ∈ P, ∀ p' ∈ P, ∀ q ∈ Q, R p q → R p' q → p = p') :
    IsCountableIn M P :=
  isCountableIn_of_hasInjectionIn hP hQ (hasInjectionIn_of_selector hP hQ hR ht hi) hc

theorem not_isCountableIn_powersetIn_omega :
    ¬ IsCountableIn M (TransitiveModel.powersetIn M ZFSet.omega) := by
  intro hc
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hne : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  exact not_hasSurjectionIn_powersetIn TransitiveModel.omega_mem
    (hasSurjectionIn_of_hasInjectionIn hPM TransitiveModel.omega_mem hne hc)

omit [TransitiveModel M] in
/-- Natural numbers are cardinals of the model. -/
theorem isCardinalIn_zfNat (n : ℕ) : IsCardinalIn M (zfNat n) := by
  have hc (k : ℕ) : {x | x ∈ zfNat.{u} k}.ncard = k := by
    have h : {x | x ∈ zfNat.{u} k} = zfNat '' (Finset.range k : Set ℕ) := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hx, rfl⟩
      · rintro ⟨i, hi, rfl⟩
        exact zfNat_mem_iff.mpr (by simpa using hi)
    rw [h, Set.ncard_image_of_injective _ zfNat_injective, Set.ncard_coe_finset, Finset.card_range]
  refine ⟨isOrdinal_omega.mem (zfNat_mem_omega n), fun α hα ⟨f, _, hf⟩ ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hα)
  have h : {x | x ∈ zfNat.{u} n}.ncard ≤ {x | x ∈ zfNat.{u} k}.ncard :=
    Set.ncard_le_ncard_of_injOn (apply f) (fun x hx ↦ apply_mem_codomain hf.1 hx)
      (fun x hx y hy h ↦ hf.apply_inj hx hy h) (finite_zfNat k)
  rw [hc, hc] at h
  exact absurd (zfNat_mem_iff.mp hα) (by omega)

omit [TransitiveModel M] in
/-- `ω` is a cardinal of the model. -/
theorem isCardinalIn_omega : IsCardinalIn M ZFSet.omega :=
  ⟨isOrdinal_omega, fun _ hα ⟨f, _, hf⟩ ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hα
    exact Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ apply f (zfNat k))
      (fun k l h ↦ zfNat_injective (hf.apply_inj (zfNat_mem_omega k) (zfNat_mem_omega l) h))
      (fun k ↦ apply_mem_codomain hf.1 (zfNat_mem_omega k)) (finite_zfNat n)⟩

/-- Existence of an ordinal `γ ∈ M` that does not inject into `a ∈ M` inside `M`. -/
theorem exists_ordinal_not_hasInjectionIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ γ ∈ M, ZFSet.IsOrdinal γ ∧ ¬ HasInjectionIn M γ a := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) ha
  obtain ⟨γ, hγM, hγOrd, g, hgM, hgFunc, hgSurj⟩ := TransitiveModel.choice hPM
  rcases ZFSet.eq_empty_or_nonempty γ with h0 | ⟨ξ₀, hξ₀⟩
  · exfalso
    have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M a :=
      (TransitiveModel.mem_powersetIn ha).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    obtain ⟨ξ, hξ, _⟩ := hgSurj ∅ hEmptyP
    exact ZFSet.notMem_empty _ (h0 ▸ hξ)
  · refine ⟨γ, hγM, hγOrd, fun hinj => ?_⟩
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_trans ha hγM hPM
        (hasSurjectionIn_of_hasInjectionIn hγM ha hξ₀ hinj) ⟨g, hgM, hgFunc, hgSurj⟩)

end TopologyByExample.Forcing
