/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SquareBand

/-!
# Quotient coordinates from a compact parameter space

In particular the interpolation between the two broken
paths parametrizes the entire square. Both boundary paths
can be read back on either half of the parameter interval.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

theorem descend_compact {K L X : Type*} [TopologicalSpace K] [TopologicalSpace L]
    [TopologicalSpace X] [CompactSpace K] [T2Space L]
    {p : K → L} (hp : Continuous p) (hs : Surjective p)
    {u : K → X} (hu : Continuous u) (he : ∀ x y, p x = p y → u x = u y) :
    ∃ v : L → X, Continuous v ∧ ∀ x, v (p x) = u x := by
  have hq := Topology.IsQuotientMap.of_surjective_continuous hs hp
  choose s hs' using hs
  have h (x : K) : (u ∘ s) (p x) = u x := he _ _ (hs' _)
  refine ⟨u ∘ s, ?_, h⟩
  rw [hq.continuous_iff,
    show (u ∘ s) ∘ p = u from funext h]
  exact hu

namespace SquareBand

open HalfInterval

theorem onto (x y : I) : ∃ r t, band r t = (x, y) := by
  let t := mix (clip (1/2)) x y
  have ht : 2 * (t : ℝ) = x + (y : ℝ) := by
    unfold t
    rw [mix_val, val_clip (by norm_num) (by norm_num)]
    ring
  have h : late t ≤ y ∧ y ≤ early t := by
    rcases le_total (t : ℝ) (1/2) with h | h
    · rw [late_left h]
      exact ⟨y.property.1, show (y : ℝ) ≤ early t from by
        rw [early_left h]; linarith [x.property.1]⟩
    · rw [early_right h]
      exact ⟨show (late t : ℝ) ≤ y from by
        rw [late_right h]; linarith [x.property.2], y.property.2⟩
  obtain ⟨r, hr⟩ := between h.1 h.2
  change (band r t).2 = y at hr
  refine ⟨r, t, Prod.ext (Subtype.ext ?_) hr⟩
  have he := total r t
  rw [hr] at he
  linarith

/-- Parameter in the first half. -/
def first (s : I) : I := clip (s / (2 : ℝ))

/-- Parameter in the second half. -/
def second (s : I) : I := clip ((1 + (s : ℝ)) / 2)

theorem first_val (s : I) : (first s : ℝ) = s / (2 : ℝ) :=
  val_clip (by linarith [s.property.1]) (by linarith [s.property.2])

theorem second_val (s : I) : (second s : ℝ) = (1 + (s : ℝ)) / 2 :=
  val_clip (by linarith [s.property.1]) (by linarith [s.property.2])

theorem first_le (s : I) : (first s : ℝ) ≤ 1/2 := by
  rw [first_val]
  linarith [s.property.2]

theorem second_ge (s : I) : 1/2 ≤ (second s : ℝ) := by
  rw [second_val]
  linarith [s.property.1]

@[simp] theorem early_first (s : I) : early (first s) = s :=
  Subtype.ext (by rw [early_left (first_le _), first_val]; ring)

@[simp] theorem late_first (s : I) : late (first s) = 0 := late_left (first_le _)

@[simp] theorem early_second (s : I) : early (second s) = 1 := early_right (second_ge _)

@[simp] theorem late_second (s : I) : late (second s) = s :=
  Subtype.ext (by rw [late_right (second_ge _), second_val]; ring)

end SquareBand

end TopologyByExample.CellLike
