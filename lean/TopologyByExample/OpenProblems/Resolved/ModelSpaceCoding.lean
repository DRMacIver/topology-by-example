/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceSets

/-!
# Coding of a well-ordered type by an ordinal

A well-ordered type is coded by an ordinal. Statements about the elements of the ordinal become
statements about the elements of the type.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing

/-- The map `c` identifies the well-ordered type `K` with the ordinal `κ`. -/
structure IsCode {K : Type*} [LinearOrder K] (c : K → ZFSet.{0}) (κ : ZFSet.{0}) : Prop where
  /-- The set `κ` is an ordinal. -/
  ord : κ.IsOrdinal
  /-- Different points have different codes. -/
  inj : Function.Injective c
  /-- The codes are the elements of `κ`. -/
  mem : ∀ z, z ∈ κ ↔ ∃ x, c x = z
  /-- The elements of a code are the codes of the smaller points. -/
  below : ∀ y z, z ∈ c y ↔ ∃ x < y, c x = z

theorem exists_code (K : Type) [LinearOrder K] [WellFoundedLT K] :
    ∃ (c : K → ZFSet.{0}), IsCode c (Ordinal.type (α := K) (· < ·)).toZFSet := by
  refine ⟨fun x ↦ (Ordinal.typein (α := K) (· < ·) x).toZFSet, ZFSet.isOrdinal_toZFSet _,
    fun x y h ↦ Ordinal.typein_injective _ (Ordinal.toZFSet_injective h), fun z ↦ ?_,
    fun y z ↦ ?_⟩
  · rw [Ordinal.mem_toZFSet_iff]
    constructor
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨x, rfl⟩ := Ordinal.typein_surj _ ha
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, Ordinal.typein_lt_type _ x, rfl⟩
  · rw [Ordinal.mem_toZFSet_iff]
    constructor
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨x, rfl⟩ := Ordinal.typein_surj _ (ha.trans (Ordinal.typein_lt_type _ y))
      exact ⟨x, (Ordinal.typein_lt_typein _).mp ha, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, (Ordinal.typein_lt_typein _).mpr hx, rfl⟩

/-- Every ordinal is the code of a well-ordered type. -/
theorem exists_type {κ : ZFSet.{0}} (hκ : κ.IsOrdinal) : ∃ (K : Type) (_ : LinearOrder K)
    (_ : WellFoundedLT K) (c : K → ZFSet.{0}), IsCode c κ := by
  obtain ⟨o, rfl⟩ := ZFSet.isOrdinal_iff_mem_range_toZFSet.mp hκ
  obtain ⟨c, hc⟩ := exists_code o.ToType
  rw [Ordinal.type_toType] at hc
  exact ⟨_, _, inferInstance, c, hc⟩

/-- The members of a small family form a set. -/
theorem exists_range {I : Type} (f : I → ZFSet.{0}) : ∃ S : ZFSet.{0}, ∀ z, z ∈ S ↔ ∃ i, f i = z :=
  ⟨ZFSet.range f, fun z ↦ by simp⟩

theorem forall_mem_omega {Q : ZFSet.{0} → Prop} :
    (∀ x ∈ ZFSet.omega.{0}, Q x) ↔ ∀ m : ℕ, Q (zfNat m) :=
  ⟨fun h m ↦ h _ (zfNat_mem_omega m), fun h x hx ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact h m⟩

theorem exists_mem_omega {Q : ZFSet.{0} → Prop} :
    (∃ x ∈ ZFSet.omega.{0}, Q x) ↔ ∃ m : ℕ, Q (zfNat m) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨m, h⟩, fun ⟨m, h⟩ ↦ ⟨_, zfNat_mem_omega m, h⟩⟩

theorem forall_mem_zfNat {k : ℕ} {Q : ZFSet.{0} → Prop} :
    (∀ x ∈ zfNat.{0} k, Q x) ↔ ∀ m < k, Q (zfNat m) := by
  refine ⟨fun h m hm ↦ h _ (zfNat_mem_iff.mpr hm), fun h x hx ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.mem_trans hx (zfNat_mem_omega k))
  exact h m (zfNat_mem_iff.mp hx)

theorem exists_mem_zfNat {k : ℕ} {Q : ZFSet.{0} → Prop} :
    (∃ x ∈ zfNat.{0} k, Q x) ↔ ∃ m < k, Q (zfNat m) := by
  refine ⟨fun ⟨x, hx, h⟩ ↦ ?_, fun ⟨m, hm, h⟩ ↦ ⟨_, zfNat_mem_iff.mpr hm, h⟩⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.mem_trans hx (zfNat_mem_omega k))
  exact ⟨m, zfNat_mem_iff.mp hx, h⟩

namespace IsCode

variable {K : Type*} [LinearOrder K] {c : K → ZFSet.{0}} {κ : ZFSet.{0}} (hc : IsCode c κ)

include hc

theorem all {Q : ZFSet.{0} → Prop} : (∀ z ∈ κ, Q z) ↔ ∀ x, Q (c x) := by
  simp only [hc.mem, forall_exists_index, forall_apply_eq_imp_iff]

theorem ex {Q : ZFSet.{0} → Prop} : (∃ z ∈ κ, Q z) ↔ ∃ x, Q (c x) := by
  simp only [hc.mem, exists_exists_eq_and]

theorem allBelow {Q : ZFSet.{0} → Prop} {y : K} : (∀ z ∈ c y, Q z) ↔ ∀ x < y, Q (c x) := by
  simp only [hc.below, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]

theorem exBelow {Q : ZFSet.{0} → Prop} {y : K} : (∃ z ∈ c y, Q z) ↔ ∃ x < y, Q (c x) := by
  simp only [hc.below]
  exact ⟨fun ⟨_, ⟨x, hx, h⟩, hQ⟩ ↦ ⟨x, hx, h ▸ hQ⟩, fun ⟨x, hx, hQ⟩ ↦ ⟨_, ⟨x, hx, rfl⟩, hQ⟩⟩

theorem lt {x y : K} : c x ∈ c y ↔ x < y := by
  rw [hc.below]
  exact ⟨fun ⟨z, hz, h⟩ ↦ hc.inj h ▸ hz, fun h ↦ ⟨x, h, rfl⟩⟩

end IsCode

end TopologyByExample.OpenProblems.Resolved.GenericSpace
