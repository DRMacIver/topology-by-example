/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MillerProductPrinciples
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Data.Nat.Nth
import Mathlib.Order.Interval.Set.Infinite

/-!
# Finite-to-one images of families that miss intervals

Suppose that a family of sets of natural numbers contains, for every partition into intervals, a
set that misses infinitely many of them. If there is a reaping family of size at most `ℵ₁` and the
grouping principle for `ℵ₁` families holds, then some finite-to-one map takes the family to a
reaping family. This is a form of the trichotomy for semifilters of C. Laflamme and A. Blass, which
is usually derived from the inequality `𝔲 < 𝔤`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MillerSplitting

open SelectionPrinciples

/-- The sets whose intervals that contain late points of some member of `𝒜` meet `β`. -/
def Coarse (𝒜 : Set (Set ℕ)) (β : Set ℕ) : Set (Set ℕ) :=
  {a | ∃ s ∈ 𝒜, ∃ N, ∀ n ∈ s, N ≤ n → ∀ p ∈ a, ∀ q ∈ a, p < n → n ≤ q → (β ∩ Ioc p q).Nonempty}

theorem coarse_intervals {𝒜 : Set (Set ℕ)}
    (h𝒜 : ∀ i : ℕ → ℕ, StrictMono i → ∃ s ∈ 𝒜, ∃ᶠ k in atTop, Disjoint s (Ico (i k) (i (k + 1))))
    {β : Set ℕ} (hβ : β.Infinite) (f : ℕ → ℕ) :
    ∃ a ∈ Coarse 𝒜 β, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
  choose next hnext hlt using fun n ↦ hβ.exists_gt (max n (f n))
  let i (k : ℕ) : ℕ := next^[k] 0
  have hi (k) : i (k + 1) = next (i k) := Function.iterate_succ_apply' _ _ _
  have hmono : StrictMono i := strictMono_nat_of_lt_succ fun k ↦
    hi k ▸ (le_max_left _ _).trans_lt (hlt _)
  have hf (k) : f (i k) < i (k + 1) := hi k ▸ (le_max_right _ _).trans_lt (hlt _)
  obtain ⟨s, hs, hsk⟩ := h𝒜 i hmono
  refine ⟨⋃ k ∈ {k | Disjoint s (Ico (i k) (i (k + 1)))}, Icc (i k) (f (i k)),
    ⟨s, hs, 0, fun n hn _ p hp q hq hpn hnq ↦ ?_⟩, fun k ↦ ?_⟩
  · simp only [mem_iUnion₂] at hp hq
    obtain ⟨k, hk, hpk⟩ := hp
    obtain ⟨l, hl, hql⟩ := hq
    rcases lt_trichotomy k l with hkl | rfl | hkl
    · refine ⟨i (k + 1), hi k ▸ hnext _, hpk.2.trans_lt (hf k), ?_⟩
      exact (hmono.monotone hkl).trans hql.1
    · exact absurd ⟨(hpk.1.trans_lt hpn).le, (hnq.trans hql.2).trans_lt (hf k)⟩
        (disjoint_left.mp hk hn)
    · have h1 : i (l + 1) ≤ i k := hmono.monotone hkl
      have h2 := hf l
      have h3 := hql.2
      have h4 := hpk.1
      lia
  · obtain ⟨l, hkl, hl⟩ := frequently_atTop.mp hsk k
    exact ⟨i l, hkl.trans (hmono.le_apply), subset_iUnion₂_of_subset l hl subset_rfl⟩

/-- A family of sets that miss infinitely many intervals of every interval partition is mapped onto
a reaping family by some finite-to-one map, under two of the principles that hold in the Miller
model. -/
theorem exists_reaping_map (hR : MillerReaping) (hG : MillerGrouping) {𝒜 : Set (Set ℕ)}
    (h𝒜 : ∀ i : ℕ → ℕ, StrictMono i →
      ∃ s ∈ 𝒜, ∃ᶠ k in atTop, Disjoint s (Ico (i k) (i (k + 1)))) :
    ∃ H : ℕ → ℕ, (∀ m, (H ⁻¹' {m}).Finite) ∧
      ∀ A : Set ℕ, ∃ s ∈ 𝒜, (H '' s \ A).Finite ∨ (H '' s ∩ A).Finite := by
  classical
  obtain ⟨B, hB, hBi, hBr⟩ := hR
  obtain ⟨b, hb, hbB⟩ := hG (Coarse 𝒜 '' B) (mk_image_le.trans hB) (by
    rintro _ ⟨β, hβ, rfl⟩ f
    exact coarse_intervals h𝒜 (hBi β hβ) f)
  have hle (n m : ℕ) : Nat.count (· ∈ b) n ≤ m ↔ n ≤ Nat.nth (· ∈ b) m :=
    Nat.count_le_iff_le_nth hb
  have hmem (m : ℕ) : Nat.nth (· ∈ b) m ∈ b := Nat.nth_mem_of_infinite hb m
  refine ⟨Nat.count (· ∈ b), fun m ↦ (finite_Iic (Nat.nth (· ∈ b) m)).subset
    fun n hn ↦ (hle n m).mp (le_of_eq hn), fun A ↦ ?_⟩
  obtain ⟨β, hβ, hβA⟩ := hBr (Nat.count (· ∈ b) ⁻¹' A)
  obtain ⟨a, ⟨s, hs, N, hN⟩, k, hk⟩ := hbB _ (mem_image_of_mem _ hβ)
  obtain ⟨p₀, hp₀, hkp⟩ := hb.exists_gt k
  have key (n) (hn : n ∈ s) (h1 : N ≤ n) (h2 : p₀ < n) :
      ∃ m ∈ β, Nat.count (· ∈ b) m = Nat.count (· ∈ b) n := by
    have hpb : Nat.findGreatest (· ∈ b) (n - 1) ∈ b :=
      Nat.findGreatest_spec (P := (· ∈ b)) (Nat.le_sub_one_of_lt h2) hp₀
    have hpp : p₀ ≤ Nat.findGreatest (· ∈ b) (n - 1) :=
      Nat.le_findGreatest (Nat.le_sub_one_of_lt h2) hp₀
    have hpn : Nat.findGreatest (· ∈ b) (n - 1) < n := by
      have := Nat.findGreatest_le (P := (· ∈ b)) (n - 1)
      lia
    have hnq : n ≤ Nat.nth (· ∈ b) (Nat.count (· ∈ b) n) := (hle _ _).mp le_rfl
    obtain ⟨m, hm, hpm, hmq⟩ := hN n hn h1 _ (hk _ hpb (hkp.le.trans hpp)) _
      (hk _ (hmem _) ((hkp.le.trans h2.le).trans hnq)) hpn hnq
    refine ⟨m, hm, le_antisymm ((hle _ _).mpr hmq) ((hle _ _).mpr ?_)⟩
    by_contra! hlt
    have h3 := Nat.le_findGreatest (P := (· ∈ b)) (Nat.le_sub_one_of_lt hlt) (hmem _)
    have h4 : m ≤ Nat.nth (· ∈ b) (Nat.count (· ∈ b) m) := (hle _ _).mp le_rfl
    lia
  have hfin : (Nat.count (· ∈ b) '' s \ Nat.count (· ∈ b) '' β).Finite := by
    refine ((finite_Iio (N + p₀ + 1)).image (Nat.count (· ∈ b))).subset ?_
    rintro _ ⟨⟨n, hn, rfl⟩, hnot⟩
    refine mem_image_of_mem _ (mem_Iio.mpr ?_)
    by_contra! hge
    obtain ⟨m, hm, hmn⟩ := key n hn (by lia) (by lia)
    exact hnot ⟨m, hm, hmn⟩
  refine ⟨s, hs, hβA.imp (fun h ↦ hfin.subset ?_) fun h ↦ hfin.subset ?_⟩
  · rintro x ⟨hx, hxA⟩
    refine ⟨hx, ?_⟩
    rintro ⟨m, hm, rfl⟩
    exact hxA (h hm)
  · rintro x ⟨hx, hxA⟩
    refine ⟨hx, ?_⟩
    rintro ⟨m, hm, rfl⟩
    exact disjoint_left.mp h hm hxA

end TopologyByExample.OpenProblems.Resolved.MillerSplitting
