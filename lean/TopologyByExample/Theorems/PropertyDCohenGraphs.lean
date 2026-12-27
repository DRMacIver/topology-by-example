/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Principle
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Filter.AtTopBot.Finite
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Testing a sequence against a family of graphs

Encode each partial function as a set of integers. Countably many tests
give a single function bounding one value, whenever one exists, from
each test union at all sufficiently large inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Filter

variable {I : Type}

/-- The graph of a function on D as a set of integers. -/
def graph (D : Set ℕ) (t : ℕ → ℕ) : Set ℕ := (fun n ↦ Nat.pair n (t n)) '' D

/-- Simultaneous bounds on values from countably many unions of graphs. -/
theorem union_bounds (L : Set (Set I)) (hc : L.Countable)
    (D : I → Set ℕ) (t : I → ℕ → ℕ) (b : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, b ≤ g ∧ ∀ B ∈ L, ∀ᶠ n in atTop, (∃ i ∈ B, n ∈ D i) →
      ∃ i ∈ B, n ∈ D i ∧ t i n ≤ g n := by
  classical
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat L
  have h (B : L) (n : ℕ) : ∃ k : ℕ, (∃ i ∈ B.val, n ∈ D i) →
      ∃ i ∈ B.val, n ∈ D i ∧ t i n ≤ k := by
    by_cases hi : ∃ i ∈ B.val, n ∈ D i
    · obtain ⟨i, hi, hn⟩ := hi
      exact ⟨_, fun _ ↦ ⟨i, hi, hn, le_rfl⟩⟩
    exact ⟨0, fun h ↦ (hi h).elim⟩
  choose k hk using h
  choose g hg using fun n : ℕ ↦ (((finite_Iic n).preimage he.injOn).image
    (fun B ↦ k B n)).bddAbove
  refine ⟨fun n ↦ max (b n) (g n), fun n ↦ le_max_left _ _, ?_⟩
  intro B hB
  filter_upwards [eventually_ge_atTop (e ⟨B, hB⟩)] with n hn h
  obtain ⟨i, hi, hd, ht⟩ := hk ⟨B, hB⟩ n h
  have hu : k ⟨B, hB⟩ n ≤ g n :=
    hg n (mem_image_of_mem _ (show (⟨B, hB⟩ : L) ∈ e ⁻¹' Iic n from hn))
  exact ⟨i, hi, hd, ht.trans (hu.trans (le_max_right _ _))⟩

/-- A sequence of inputs tending to infinity in the domains of all
test unions must frequently meet some single graph below the bound. -/
theorem Tests.bound {D : I → Set ℕ} {t : I → ℕ → ℕ} {L : Set (Set I)}
    (h : Tests (fun i ↦ graph (D i) (t i)) L) (hc : L.Countable) (b : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, b ≤ g ∧ ∀ s : ℕ → ℕ, Tendsto s atTop atTop →
      (∀ B ∈ L, ∀ᶠ j in atTop, ∃ i ∈ B, s j ∈ D i) →
      ∃ i, ∃ᶠ j in atTop, s j ∈ D i ∧ t i (s j) ≤ g (s j) := by
  obtain ⟨g, hb, hg⟩ := union_bounds L hc D t b
  refine ⟨g, hb, ?_⟩
  intro s hs hd
  let Z : Set ℕ := {x | ∃ j m, m ≤ g (s j) ∧ Nat.pair (s j) m = x}
  have hz (B) (hB : B ∈ L) : ((⋃ i ∈ B, graph (D i) (t i)) ∩ Z).Infinite := by
    refine Set.infinite_iff_exists_gt.mpr fun n ↦ ?_
    obtain ⟨j, hlt, hh, hj⟩ := ((hs.eventually (eventually_gt_atTop n)).and
      ((hs.eventually (hg B hB)).and (hd B hB))).exists
    obtain ⟨i, hi, hD, htg⟩ := hh hj
    refine ⟨Nat.pair (s j) (t i (s j)), ⟨mem_iUnion₂.mpr ⟨i, hi, ?_⟩, j, _, htg, rfl⟩,
      hlt.trans_le (Nat.left_le_pair _ _)⟩
    exact ⟨s j, hD, rfl⟩
  obtain ⟨i, hi⟩ := h Z hz
  refine ⟨i, frequently_atTop.mpr fun n ↦ ?_⟩
  obtain ⟨m, hm⟩ := ((finite_Iio n).image (fun j ↦ Nat.pair (s j) (t i (s j)))).bddAbove
  obtain ⟨_, ⟨⟨k, hk, rfl⟩, j, l, hl, he⟩, hgt⟩ := Set.infinite_iff_exists_gt.mp hi m
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
  exact ⟨j, le_of_not_gt fun hj ↦ hgt.not_ge (hm (mem_image_of_mem _ hj)), hk, hl⟩

end TopologyByExample.Forcing.PropertyDCohen
