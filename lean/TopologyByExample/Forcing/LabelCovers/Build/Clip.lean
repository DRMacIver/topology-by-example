/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Codes

/-!
# Truncating exceptional levels

For a sequence whose term k is small at scale k+2, remove every level
violating that bound. This changes only finitely many levels in each term.
We can now estimate arbitrary tail unions on every level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k T : ZFSet.{u}}

/-- Two extra binary places for summation. -/
def fine (k : ZFSet.{u}) := insert (insert k k) (insert k k)

theorem fine_nat (i : ℕ) : fine (zfNat.{u} i) = zfNat (i + 2) := rfl

theorem fine_mem (hk : k ∈ ZFSet.omega) : fine k ∈ ZFSet.omega := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  exact zfNat_mem_omega (i + 2)

/-- Delete the levels violating the bound for the term. -/
def clip (k T : ZFSet.{u}) :=
  ZFSet.sep (fun s ↦ Light (fine k) T (dom s)) T

theorem clip_mem (hk : k ∈ V) (ht : T ∈ V) : clip k T ∈ V := by
  exact sep_mem_of_definable (by unfold fine; zfdef [def_light]) ht

theorem clipped (i n : ℕ) {v : Fin n → Bool} :
    rndOfFinBool v ∈ clip (zfNat i) T ↔
      rndOfFinBool v ∈ T ∧ rndDensity T n < dyad (i + 2) := by
  rw [clip, ZFSet.mem_sep, dom_eq_of_isFunc (rndOfFinBool_isFunc v), fine_nat, light_iff]

theorem clip_gap {i : ℕ} (h : Tiny (fine (zfNat i)) T) :
    Null (gap (clip (zfNat i) T) T) := by
  obtain ⟨N, hN⟩ := tiny_iff.mp (show Tiny (zfNat (i + 2)) T from h)
  refine null_of_bounded N fun n hn v hx ↦ mem_gap.mp hx ?_
  rw [clipped]
  exact ⟨And.left, fun ht ↦ ⟨ht, hN n hn⟩⟩

theorem Code.clip_code (ht : Code V T) (hk : k ∈ ZFSet.omega) (h : Tiny (fine k) T) :
    Code V (clip k T) := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  refine Code.of_approximations (clip_mem (zfNat_mem _) ht.mem)
    (fun _ hx ↦ ht.sub (ZFSet.mem_sep.mp hx).1) fun n ↦ ?_
  exact ⟨T, ht, clip_gap h _ (zfNat_mem_omega n)⟩

theorem clip_bound (i n : ℕ) (T : ZFSet.{u}) :
    rndDensity (clip (zfNat i) T) n < dyad (i + 2) := by
  by_cases h : rndDensity T n < dyad (i + 2)
  · exact lt_of_le_of_lt (density_mono ZFSet.sep_subset n) h
  have he : rndLevelSet (clip (zfNat i) T) n = ∅ := by
    ext
    simp only [mem_rndLevelSet, clipped, h, and_false, Finset.notMem_empty]
  rw [rndDensity, he, Finset.card_empty, Nat.cast_zero, zero_div]
  exact dyad_pos _

theorem clip_short {i n : ℕ} (hin : n ≤ i) (v : Fin n → Bool) :
    rndOfFinBool v ∉ clip (zfNat i) T := by
  intro h
  have hs := clip_bound i n T
  have hc : (1 : ℝ) ≤ (rndLevelSet (clip (zfNat i) T) n).card :=
    by exact_mod_cast Finset.card_pos.mpr ⟨v, mem_rndLevelSet.mpr h⟩
  refine hs.not_ge (le_trans (dyad_mono (hin.trans (Nat.le_add_right i 2))) ?_)
  rw [dyad, inv_pow, ← one_div]
  exact div_le_div_of_nonneg_right hc (by positivity)

end TopologyByExample.Forcing.LabelCovers.Build
