/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.LabelCovers.Algebra

/-!
# Counting subsets of each binary level

Codes are subsets of the countable set of finite binary strings. Densities
on each level give a finitely additive probability. The operations on codes
are the ordinary set operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {T U S : ZFSet.{u}}

theorem node_mem {n : ℕ} (v : Fin n → Bool) : rndOfFinBool.{u} v ∈ rndBinSeqs :=
  (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1

theorem density_mono (h : T ⊆ U) (n : ℕ) :
    rndDensity T n ≤ rndDensity U n := by
  have h' : rndLevelSet T n ⊆ rndLevelSet U n := fun _ hv ↦
    mem_rndLevelSet.mpr (h (mem_rndLevelSet.mp hv))
  exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (Finset.card_le_card h')) (by positivity)

theorem density_zero (n : ℕ) : rndDensity (∅ : ZFSet.{u}) n = 0 := by
  have h : rndLevelSet (∅ : ZFSet.{u}) n = ∅ := by
    ext
    simp only [mem_rndLevelSet, ZFSet.notMem_empty, Finset.notMem_empty]
  simp only [rndDensity, h, Finset.card_empty, Nat.cast_zero, zero_div]

theorem density_one (n : ℕ) : rndDensity rndBinSeqs.{u} n = 1 := by
  have h : rndLevelSet rndBinSeqs.{u} n = Finset.univ := by
    ext v
    exact iff_of_true (mem_rndLevelSet.mpr (node_mem v)) (Finset.mem_univ _)
  have he : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
  rw [rndDensity, h, Finset.card_univ, he, Nat.cast_pow, Nat.cast_ofNat, div_self (by positivity)]

theorem density_union (T U : ZFSet.{u}) (n : ℕ) :
    rndDensity (T ∪ U) n = rndDensity (T \ U) n + rndDensity U n := by
  have hu : rndLevelSet (T ∪ U) n = rndLevelSet T n ∪ rndLevelSet U n := by
    ext
    simp only [mem_rndLevelSet, Finset.mem_union, ZFSet.mem_union]
  have hd : rndLevelSet (T \ U) n = rndLevelSet T n \ rndLevelSet U n := by
    ext
    simp only [mem_rndLevelSet, Finset.mem_sdiff, ZFSet.mem_sdiff]
  have hc := Finset.card_sdiff_add_card_eq_card
    (Finset.subset_union_right (s₁ := rndLevelSet T n) (s₂ := rndLevelSet U n))
  simp only [Finset.union_sdiff_right] at hc
  simp only [rndDensity, hu, hd, ← add_div, ← Nat.cast_add, hc]

theorem density_subadd (T U : ZFSet.{u}) (n : ℕ) :
    rndDensity (T ∪ U) n ≤ rndDensity T n + rndDensity U n := by
  rw [density_union]
  exact add_le_add_left (density_mono (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) n) _

/-- Difference in either direction. -/
def gap (T U : ZFSet.{u}) := (T \ U) ∪ (U \ T)

theorem mem_gap {x : ZFSet.{u}} :
    x ∈ gap T U ↔ ¬ (x ∈ T ↔ x ∈ U) := by
  simp only [gap, ZFSet.mem_union, ZFSet.mem_sdiff]
  tauto

theorem density_gap (T U : ZFSet.{u}) (n : ℕ) :
    rndDensity T n ≤ rndDensity (gap T U) n + rndDensity U n := by
  refine le_trans (density_mono ?_ n) (density_subadd _ _ _)
  intro x hx
  by_cases hu : x ∈ U
  · exact ZFSet.mem_union.mpr (.inr hu)
  exact ZFSet.mem_union.mpr (.inl (mem_gap.mpr (fun h ↦ hu (h.mp hx))))

theorem gap_swap (T U : ZFSet.{u}) : gap T U = gap U T :=
  ZFSet.ext fun _ ↦ by rw [mem_gap, mem_gap, iff_comm (a := _ ∈ T)]

end TopologyByExample.Forcing.LabelCovers.Build
