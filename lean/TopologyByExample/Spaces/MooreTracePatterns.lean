/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite

/-!
# Finite patterns and their integer representatives

A family of sets of integers represents a family of subsets of a space
if every finite pattern occurring on the space is repeated arbitrarily
late on the integers and only those patterns persist.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Filter

variable {X I : Type} (B : I → Set X) (A : I → Set ℕ)

/-- The integer n and the point x agree on the coordinates in T. -/
def Match (T : Set I) (n : ℕ) (x : X) : Prop :=
  ∀ i ∈ T, n ∈ A i ↔ x ∈ B i

/-- The two representation conditions on a set of indices. -/
structure Represents (S : Set I) : Prop where
  /-- Every sufficiently late integer models a point on a given finite test. -/
  models : ∀ T ⊆ S, T.Finite → ∀ᶠ n in atTop, ∃ x, Match B A T n x
  /-- Every point's pattern on a finite test occurs arbitrarily late. -/
  repeats : ∀ T ⊆ S, T.Finite → ∀ (x : X) (m : ℕ), ∃ n ≥ m, Match B A T n x

variable {B A} {S T : Set I}

theorem Match.mono {n : ℕ} {x : X} (h : Match B A S n x) (ht : T ⊆ S) :
    Match B A T n x := fun i hi ↦ h i (ht hi)

theorem Represents.mono (h : Represents B A S) (ht : T ⊆ S) : Represents B A T :=
  ⟨fun _ hs ↦ h.models _ (hs.trans ht), fun _ hs ↦ h.repeats _ (hs.trans ht)⟩

theorem Represents.congr {C : I → Set ℕ} (h : Represents B A S) (he : EqOn A C S) :
    Represents B C S := by
  constructor
  · intro T hs ht
    filter_upwards [h.models T hs ht] with n hn
    obtain ⟨x, hx⟩ := hn
    refine ⟨x, fun i hi ↦ ?_⟩
    rw [← he (hs hi)]
    exact hx i hi
  intro T hs ht x m
  obtain ⟨n, hn, hx⟩ := h.repeats T hs ht x m
  refine ⟨n, hn, fun i hi ↦ ?_⟩
  rw [← he (hs hi)]
  exact hx i hi

theorem Represents.empty [Nonempty X] : Represents B A ∅ := by
  constructor
  · intro T hs _
    exact Eventually.of_forall fun _ ↦ ⟨Classical.arbitrary X, fun _ hi ↦ (hs hi).elim⟩
  exact fun _ hs _ _ m ↦ ⟨m, le_rfl, fun _ hi ↦ (hs hi).elim⟩

end TopologyByExample.MooreTraces
