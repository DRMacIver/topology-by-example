/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Preorder.Finite
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Interval.Set.Basic
public import Mathlib.Order.Monotone.Basic

/-!
# Consecutive sequences or rich intervals in an infinite linear order

If infinitely many points are at finite distance in the order from
a fixed point, one obtains an infinite consecutive sequence in one
orientation. Otherwise every infinite closed interval splits into two
infinite closed intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.DendriteRays

variable {I : Type} [LinearOrder I] {x y : I}

/-- An increasing sequence with no intervening points. -/
def Consecutive (a : ℕ → I) : Prop :=
  StrictMono a ∧ ∀ n i, a n < i → i < a (n + 1) → False

/-- Enough sites to draw an increasing sequence of teeth together with
further teeth bounding it from above. -/
def Rich (x y : I) : Prop :=
  ∃ (a : ℕ → I) (c d e : I), StrictMono a ∧ c < d ∧ d < e ∧ e < y ∧
    ∀ n, x < a n ∧ a n < c

private def near (x : I) : Set I := {y | x ≤ y ∧ (Icc x y).Finite}

private theorem near_sequence (hx : (near x).Infinite) :
    ∃ a : ℕ → I, Consecutive a := by
  have step (y : near x) :
      ∃ z : near x, y < z ∧ ∀ i : I, y.val < i → i < z.val → False := by
    obtain ⟨b, hb, hn⟩ := hx.exists_notMem_finite y.property.2
    have hy : y.val < b := lt_of_not_ge fun h ↦ hn ⟨hb.1, h⟩
    have hfin : (Ioc y.val b).Finite := hb.2.subset
      fun _ hu ↦ ⟨y.property.1.trans hu.1.le, hu.2⟩
    obtain ⟨a, ha, hmin⟩ := hfin.exists_minimal ⟨b, hy, le_rfl⟩
    have hm : a ∈ near x :=
      ⟨y.property.1.trans ha.1.le, hb.2.subset (Icc_subset_Icc_right ha.2)⟩
    exact ⟨⟨a, hm⟩, ha.1, fun _ hi h ↦ h.not_ge
      (hmin ⟨hi, h.le.trans ha.2⟩ h.le)⟩
  choose f hf hg using step
  obtain ⟨y, hy⟩ := hx.nonempty
  let a (n : ℕ) := f^[n] ⟨y, hy⟩
  have hs (n) : a (n + 1) = f (a n) := iterate_succ_apply' _ _ _
  refine ⟨fun n ↦ (a n).val, strictMono_nat_of_lt_succ fun n ↦ ?_, fun n ↦ ?_⟩
  · rw [hs]
    exact hf _
  dsimp only
  rw [hs]
  exact hg _

private theorem near_left (x : I)
    (h : (near (OrderDual.toDual x)).Finite) :
    {y : I | y ≤ x ∧ (Icc y x).Finite}.Finite := by
  apply (h.image OrderDual.ofDual).subset
  rintro y ⟨hy, hfin⟩
  refine ⟨OrderDual.toDual y, ⟨hy, ?_⟩, rfl⟩
  apply (hfin.image OrderDual.toDual).subset
  rintro z ⟨ha, hb⟩
  exact ⟨OrderDual.ofDual z, ⟨hb, ha⟩, rfl⟩

private theorem rise (h : (Icc x y).Infinite) (split : ∀ a b : I, (Icc a b).Infinite →
    ∃ c, (Icc a c).Infinite ∧ (Icc c b).Infinite) :
    ∃ f : ℕ → I, StrictMono f ∧ f 0 = x ∧ (∀ n, (Icc (f n) y).Infinite) ∧
      ∀ n, (Icc (f n) (f (n + 1))).Infinite := by
  have step (p : {z : I // (Icc z y).Infinite}) :
      ∃ q : {z : I // (Icc z y).Infinite}, (Icc p.val q.val).Infinite := by
    obtain ⟨q, hq, hq'⟩ := split _ _ p.property
    exact ⟨⟨q, hq'⟩, hq⟩
  choose g hg using step
  let a (n : ℕ) := g^[n] ⟨x, h⟩
  have hh (n) : (Icc (a n).val (a (n + 1)).val).Infinite := by
    have hs : a (n + 1) = g (a n) := iterate_succ_apply' _ _ _
    rw [hs]
    exact hg _
  refine ⟨fun n ↦ (a n).val, strictMono_nat_of_lt_succ fun n ↦ ?_,
    rfl, fun n ↦ (a n).property, hh⟩
  exact lt_of_not_ge fun he ↦ hh n ((finite_singleton _).subset
    fun _ hu ↦ mem_singleton_iff.mpr (le_antisymm (hu.2.trans he) hu.1))

/-- An infinite linear order admits an infinite consecutive sequence
in one orientation, or an increasing sequence separated by rich intervals. -/
theorem dichotomy (I : Type) [LinearOrder I] [Infinite I] :
    (∃ a : ℕ → I, Consecutive a) ∨ (∃ a : ℕ → Iᵒᵈ, Consecutive a) ∨
    ∃ a : ℕ → I, StrictMono a ∧ ∀ n, Rich (a n) (a (n + 1)) := by
  by_cases hr : ∃ x : I, (near x).Infinite
  · obtain ⟨_, h⟩ := hr
    exact .inl (near_sequence h)
  by_cases hl : ∃ x : Iᵒᵈ, (near x).Infinite
  · obtain ⟨_, h⟩ := hl
    exact .inr (.inl (near_sequence h))
  have hs (x y : I) := (show (near x).Finite from not_not.mp (not_exists.mp hr x)).union
    (near_left y (not_not.mp (not_exists.mp hl _)))
  have hlt (a b : I) (h : (Icc a b).Infinite) : a < b :=
    lt_of_not_ge fun he ↦ h ((finite_singleton _).subset
      fun _ hu ↦ mem_singleton_iff.mpr (le_antisymm (hu.2.trans he) hu.1))
  have split (x y : I) (h : (Icc x y).Infinite) :
      ∃ z, (Icc x z).Infinite ∧ (Icc z y).Infinite := by
    obtain ⟨z, hz, hn⟩ := h.exists_notMem_finite (hs x y)
    exact ⟨z, fun h ↦ hn (.inl ⟨hz.1, h⟩), fun h ↦ hn (.inr ⟨hz.2, h⟩)⟩
  have hxy : ∃ x y : I, (Icc x y).Infinite := by
    obtain ⟨x⟩ := Infinite.nonempty I
    obtain ⟨y, -, hn⟩ := (infinite_univ (α := I)).exists_notMem_finite (hs x x)
    rcases le_total x y with h | h
    · exact ⟨x, y, fun he ↦ hn (.inl ⟨h, he⟩)⟩
    exact ⟨y, x, fun he ↦ hn (.inr ⟨h, he⟩)⟩
  obtain ⟨x, y, h⟩ := hxy
  obtain ⟨a, ha, -, -, hm⟩ := rise h split
  refine .inr (.inr ⟨a, ha, fun n ↦ ?_⟩)
  obtain ⟨e, he, he'⟩ := split _ _ (hm n)
  obtain ⟨d, hd, hd'⟩ := split _ _ he
  obtain ⟨c, hc, hc'⟩ := split _ _ hd
  obtain ⟨b, hb, h₀, hu, -⟩ := rise hc split
  refine ⟨fun n ↦ b (n + 1), c, d, e, fun _ _ hu ↦ hb (Nat.succ_lt_succ hu),
    hlt _ _ hc', hlt _ _ hd', hlt _ _ he', fun i ↦ ⟨?_, hlt _ _ (hu _)⟩⟩
  rw [← h₀]
  exact hb (Nat.zero_lt_succ _)

end TopologyByExample.DendriteRays
