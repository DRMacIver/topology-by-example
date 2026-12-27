/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PropertyDCohenGraphs
public import Mathlib.Order.Filter.Finite

/-!
# Selecting discrete subsequences with a uniform bound

Given a relation p on pairs of integers, choose a set of inputs for
each row. Every sequence eventually satisfying p at each fixed first
argument frequently visits one selected set within a common bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Filter

/-- From stage r on, every selected n must either satisfy p or still
lie within the cut at r. -/
def selected (p : ℕ → ℕ → Prop) (a : ℕ → ℕ) : Set ℕ :=
  {n | ∀ r < n, p r n ∨ n ≤ a r}

/-- Selection by the countable test principle. The row functions a
depend only on the original array, so the tested bounds t can themselves
depend on the choice of the selected sets. -/
theorem Principle.selection (h : Principle) (p : ℕ → ℕ → Prop) (b : ℕ → ℕ) :
    ∃ (I : Type) (a : I → ℕ → ℕ), ∀ t : I → ℕ → ℕ, ∃ g : ℕ → ℕ, b ≤ g ∧
      ∀ s : ℕ → ℕ, Tendsto s atTop atTop → (∀ r, ∀ᶠ j in atTop, p r (s j)) →
        ∃ i, ∃ᶠ j in atTop, s j ∈ selected p (a i) ∧ t i (s j) ≤ g (s j) := by
  obtain ⟨I, R, hr, hh⟩ := h
  choose a ha hgt using fun i r ↦ Set.infinite_iff_exists_gt.mp (hr i) r
  let D (i : I) := selected p (a i)
  refine ⟨I, a, fun t ↦ ?_⟩
  obtain ⟨L, hc, hg, ht⟩ := hh fun i ↦ graph (D i) (t i)
  obtain ⟨g, hb, hs⟩ := ht.bound hc b
  refine ⟨g, hb, fun s hlim hp ↦ hs s hlim ?_⟩
  intro B hB
  obtain ⟨k, hk⟩ := hg B hB
  have hp' : ∀ᶠ j in atTop, ∀ r ∈ Iio k, p r (s j) :=
    (eventually_all_finite (finite_Iio k)).mpr fun r _ ↦ hp r
  filter_upwards [hp'] with j hj
  obtain ⟨i, hi, hgap⟩ := hk (s j)
  refine ⟨i, hi, fun r _ ↦ ?_⟩
  rcases lt_or_ge r k with hlt | hge
  · exact Or.inl (hj r hlt)
  exact Or.inr (le_of_not_gt fun hn ↦
    hgap (a i r) hn (hge.trans (hgt i r).le) (ha i r))

end TopologyByExample.Forcing.PropertyDCohen
