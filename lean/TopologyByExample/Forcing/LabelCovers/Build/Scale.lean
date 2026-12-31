/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Density

/-!
# Small sets of strings

Use strict dyadic bounds on all sufficiently high levels. Finite unions
of null sets are null. We shall work modulo this ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {T U S k : ZFSet.{u}} {m : ℕ}

/-- The error allowed at stage `k`. -/
def dyad (k : ℕ) : ℝ := (2⁻¹ : ℝ) ^ k

theorem dyad_pos (k : ℕ) : 0 < dyad k := by unfold dyad; positivity

theorem dyad_succ (k : ℕ) : dyad (k + 1) = dyad k / 2 := by
  rw [dyad, pow_succ, dyad, div_eq_mul_inv]

theorem dyad_mono {i j : ℕ} (h : i ≤ j) : dyad j ≤ dyad i :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

/-- All sufficiently high levels have density below the specified dyadic bound. -/
def Tiny (k T : ZFSet.{u}) : Prop :=
  ∃ m : ℕ, k = zfNat m ∧ ∃ N : ℕ, ∀ n ≥ N, rndDensity T n < dyad m

theorem tiny_iff : Tiny (zfNat m) T ↔ ∃ N : ℕ, ∀ n ≥ N, rndDensity T n < dyad m := by
  refine ⟨?_, fun h ↦ ⟨m, rfl, h⟩⟩
  rintro ⟨i, h, h'⟩
  exact zfNat_injective h ▸ h'

theorem Tiny.mono (ht : Tiny k T) (hu : U ⊆ T) : Tiny k U := by
  obtain ⟨m, rfl, N, hn⟩ := ht
  exact ⟨m, rfl, N, fun n h ↦ lt_of_le_of_lt (density_mono hu n) (hn n h)⟩

theorem Tiny.union (ht : Tiny (zfNat (m + 1)) T) (hu : Tiny (zfNat (m + 1)) U) :
    Tiny (zfNat m) (T ∪ U) := by
  obtain ⟨N, hN⟩ := tiny_iff.mp ht
  obtain ⟨L, hL⟩ := tiny_iff.mp hu
  refine tiny_iff.mpr ⟨max N L, fun n hn ↦ ?_⟩
  have h := add_lt_add (hN n (le_of_max_le_left hn)) (hL n (le_of_max_le_right hn))
  rw [dyad_succ, add_halves] at h
  exact lt_of_le_of_lt (density_subadd T U n) h

/-- The ideal of sets with densities tending to zero. -/
def Null (T : ZFSet.{u}) : Prop := ∀ k ∈ ZFSet.omega, Tiny k T

theorem Null.mono (ht : Null T) (hu : U ⊆ T) : Null U := fun k hk ↦ (ht k hk).mono hu

theorem Null.union (ht : Null T) (hu : Null U) : Null (T ∪ U) := by
  intro k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  exact (ht _ (zfNat_mem_omega (m + 1))).union (hu _ (zfNat_mem_omega (m + 1)))

theorem null_empty : Null (∅ : ZFSet.{u}) := by
  intro k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  exact tiny_iff.mpr ⟨0, fun n _ ↦ by rw [density_zero]; exact dyad_pos _⟩

theorem null_of_bounded (N : ℕ) (h : ∀ n ≥ N, ∀ v : Fin n → Bool, rndOfFinBool v ∉ T) :
    Null T := by
  intro k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  refine tiny_iff.mpr ⟨N, fun n hn ↦ ?_⟩
  have he : rndLevelSet T n = ∅ := by
    ext v
    simp only [mem_rndLevelSet, h n hn v, Finset.notMem_empty]
  simpa only [rndDensity, he, Finset.card_empty, Nat.cast_zero, zero_div] using dyad_pos m

theorem Tiny.gap (ht : Tiny (zfNat (m + 1)) (gap T S))
    (hu : Tiny (zfNat (m + 1)) (gap U S)) : Tiny (zfNat m) (gap T U) := by
  refine (ht.union hu).mono fun x hx ↦ ?_
  simp only [ZFSet.mem_union, mem_gap] at hx ⊢
  tauto

end TopologyByExample.Forcing.LabelCovers.Build
