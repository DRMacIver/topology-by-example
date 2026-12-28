/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Data.Nat.Pairing

/-!
# A bounding scale meeting every diagonal

Assume the bounding number equals the continuum and use a pairing function
to view the naturals as a square array. Assign a diagonal to each stage
of a scale. By passing to a sparse infinite subset of the assigned diagonal
we can meet an arbitrary lower bound at each stage of the recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.CardinalCharacteristics.DiagonalScale

private def graph (m r : ℕ → ℕ) (n : ℕ) : ℕ := Nat.pair (r n) (m (r n))

private theorem sparse (m g : ℕ → ℕ) :
    ∃ r : ℕ → ℕ, StrictMono r ∧ StrictMono (graph m r) ∧ ∀ n, g n ≤ graph m r n := by
  let r : ℕ → ℕ := Nat.rec (g 0) fun n k ↦ Nat.pair k (m k) + 1 + g (n + 1)
  have hr (n) : graph m r n < r (n + 1) :=
    (Nat.lt_succ_self _).trans_le (Nat.le_add_right _ _)
  have hg (n) : r n ≤ graph m r n := Nat.left_le_pair _ _
  refine ⟨r, strictMono_nat_of_lt_succ (fun n ↦ (hg n).trans_lt (hr n)),
    strictMono_nat_of_lt_succ (fun n ↦ (hr n).trans_le (hg (n + 1))), fun n ↦ ?_⟩
  apply le_trans _ (hg n)
  cases n with
  | zero => exact le_rfl
  | succ n => exact Nat.le_add_left _ _

private theorem step (a : BoundingIndex) (old : Iio a → ℕ → ℕ) (m t : ℕ → ℕ) :
    ∃ r : ℕ → ℕ, StrictMono r ∧ StrictMono (graph m r) ∧ (∀ n, t n ≤ graph m r n) ∧
      ∀ b, ∀ᶠ n in atTop, old b n < graph m r n := by
  obtain ⟨g, -, hgt, hb⟩ := BoundingScale.exists_next a old t
  obtain ⟨r, hr, hi, hg⟩ := sparse m g
  exact ⟨r, hr, hi, fun n ↦ (hgt n).trans (hg n),
    fun b ↦ (hb b).mono fun n hn ↦ hn.trans_le (hg n)⟩

private def rows (m t : BoundingIndex → ℕ → ℕ) : BoundingIndex → ℕ → ℕ :=
  wellFounded_lt.fix (fun a old ↦
    (step a (fun b ↦ graph (m b.val) (old b.val b.property)) (m a) (t a)).choose)

private theorem rows_eq (m t : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    rows m t a = (step a (fun b ↦ graph (m b.val) (rows m t b.val)) (m a) (t a)).choose := by
  rw [rows, WellFounded.fix_eq]

/-- When the bounding number equals the continuum, there is an increasing
unbounded scale consisting of infinite subsets of graphs of functions, with
every function represented. -/
public theorem exists_scale (hb : boundingNumber = 𝔠) :
    ∃ f m r : BoundingIndex → ℕ → ℕ, Function.Injective f ∧ (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) ∧
      Function.Surjective m ∧ (∀ a, StrictMono (r a)) ∧
      ∀ a n, f a n = Nat.pair (r a n) (m a (r a n)) := by
  have hc : #BoundingIndex = #(ℕ → ℕ) := by
    simp only [cardinal_boundingIndex, hb, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  obtain ⟨m⟩ := Cardinal.eq.mp hc
  obtain ⟨t, ht⟩ := exists_indexed_unbounded
  let r := rows m t
  let f (a) := graph (m a) (r a)
  have spec (a) : StrictMono (r a) ∧ StrictMono (f a) ∧ (∀ n, t a n ≤ f a n) ∧
      ∀ b : Iio a, ∀ᶠ n in atTop, f b.val n < f a n := by
    unfold f r
    rw [rows_eq m t a]
    exact (step a (fun b ↦ graph (m b.val) (rows m t b.val)) (m a) (t a)).choose_spec
  have hi (a b) (h : a < b) : ∀ᶠ n in atTop, f a n < f b n :=
    (spec b).2.2.2 ⟨a, h⟩
  have hne (a b) (h : a < b) : f a ≠ f b := by
    obtain ⟨n, hn⟩ := (hi a b h).exists
    exact fun e ↦ hn.ne (congrFun e n)
  refine ⟨f, m, r, ?_, fun a ↦ (spec a).2.1, hi, ?_, m.surjective,
    fun a ↦ (spec a).1, fun _ _ ↦ rfl⟩
  · intro a b he
    rcases lt_trichotomy a b with hab | hab | hab
    · exact (hne a b hab he).elim
    · exact hab
    · exact (hne b a hab he.symm).elim
  rintro ⟨g, hg⟩
  apply ht
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact (hg _ (mem_range_self a)).mono fun n hn ↦ ((spec a).2.2.1 n).trans hn

end TopologyByExample.CardinalCharacteristics.DiagonalScale
