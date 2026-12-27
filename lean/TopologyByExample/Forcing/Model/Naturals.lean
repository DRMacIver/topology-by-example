/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Model.Ordinals

/-!
# The finite ordinals

The von Neumann numeral `zfNat n` is the ordinal `n`. Membership and inclusion of numerals are the
order of the natural numbers, and `ω` is a limit ordinal.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- `(Order.succ a).toZFSet = insert a.toZFSet a.toZFSet`. -/
theorem toZFSet_succ (a : Ordinal.{u}) :
    (Order.succ a).toZFSet = insert a.toZFSet a.toZFSet := by
  ext z
  rw [ZFSet.mem_insert_iff, Ordinal.mem_toZFSet_iff, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (Order.lt_succ_iff.mp hc).eq_or_lt with rfl | hlt
    · exact Or.inl rfl
    · exact Or.inr ⟨c, hlt, rfl⟩
  · rintro (rfl | ⟨c, hlt, rfl⟩)
    · exact ⟨a, Order.lt_succ a, rfl⟩
    · exact ⟨c, Order.lt_succ_iff.mpr (le_of_lt hlt), rfl⟩

theorem zfNat_eq_toZFSet (n : ℕ) : zfNat.{u} n = (n : Ordinal.{u}).toZFSet := by
  induction n with
  | zero =>
    simp [zfNat]
  | succ n ih =>
    rw [zfNat, ih, Nat.cast_succ, ← Order.succ_eq_add_one, toZFSet_succ]

theorem rank_zfNat (n : ℕ) : (zfNat.{u} n).rank = (n : Ordinal.{u}) := by
  rw [zfNat_eq_toZFSet, Ordinal.rank_toZFSet]

theorem zfNat_mem_omega (n : ℕ) : zfNat.{u} n ∈ ZFSet.omega :=
  mem_omega_iff.mpr ⟨n, rfl⟩

theorem zfNat_mem_iff {m n : ℕ} : zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

theorem zfNat_subset_iff {m n : ℕ} : zfNat.{u} m ⊆ zfNat.{u} n ↔ m ≤ n := by
  constructor
  · intro hsub
    by_contra h
    have hlt : n < m := by omega
    exact ZFSet.mem_irrefl _ (hsub (zfNat_mem_iff.mpr hlt))
  · intro hle z hz
    rw [zfNat_eq_toZFSet, Ordinal.mem_toZFSet_iff] at hz ⊢
    obtain ⟨c, hc, rfl⟩ := hz
    exact ⟨c, lt_of_lt_of_le hc (Nat.cast_le.mpr hle), rfl⟩

theorem zfNat_injective : Function.Injective (zfNat.{u}) := by
  intro m n h
  have := congrArg ZFSet.rank h
  rw [rank_zfNat, rank_zfNat] at this
  exact Nat.cast_injective this

/-- `ZFSet.omega` is a limit ordinal. -/
theorem isLimitOrdinal_omega : IsLimitOrdinal ZFSet.omega.{u} :=
  ⟨isOrdinal_omega, fun h => ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero),
    fun _ h => ZFSet.omega_succ h⟩

/-- The von Neumann ordinal of `ω` is the set `ω`. -/
theorem omega0_toZFSet_eq_omega : (Ordinal.omega0.{u}).toZFSet = ZFSet.omega.{u} := by
  ext x
  simp only [Ordinal.mem_toZFSet_iff, Ordinal.lt_omega0, mem_omega_iff, zfNat_eq_toZFSet]
  exact ⟨fun ⟨_, ⟨n, h⟩, hx⟩ => ⟨n, h ▸ hx.symm⟩, fun ⟨n, hx⟩ => ⟨_, ⟨n, rfl⟩, hx.symm⟩⟩

end TopologyByExample.Forcing
