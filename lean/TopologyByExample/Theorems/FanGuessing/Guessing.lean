/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Principle
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# The fan guessing principle

We state a guessing principle in which the task at a countable ordinal `δ` may depend on the earlier
guesses. A *guess* at `δ` consists of a function `S` from the natural numbers to the pairs of
natural numbers and of finite sets `V n` of finite sets of natural numbers. The first member of the
pair `S k` is called the size of the guess at `k`.

A *task* gives for each `δ` and each sequence of earlier guesses a sequence `e` of ordinals, by
means of which the restriction to `δ` of a binary sequence is read as a set of natural numbers, and
closed collections `C k r` of sets of natural numbers, for all natural numbers `k` and pairs `r`.

The principle says that for each task there is a sequence of guesses, of length `ω₁`, such that for
all binary sequences `f` and `x` of length `ω₁` there are stationarily many `δ` with the following
properties.

* If for each `k` some `C k r` contains the set read from `f`, then `C k (S k)` contains this set
  for infinitely many `k`.
* The part below `n` of the set read from `x` belongs to `V n`, for all `n`.
* The sets `V n` are small in comparison with the sizes of all guesses up to `δ`: for almost all
  `k`, if `n` is the size of the guess at `k` and `k ≤ n`, then `V n` has at most `log₂ (log₂ k)`
  members.

The first property is a form of the parametrised diamond principle for the uniformity of the ideal
of meagre sets, and the others are a form of the principle for bounded localisation; see
J. T. Moore, M. Hrušák and M. Džamonja, *Parametrized ◇ principles*, Trans. Amer. Math. Soc. 356
(2004), 2281–2306.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing

open OrdinalCombinatorics (OmegaOne)

/-- A guess consists of a sequence of pairs of natural numbers and a sequence of finite sets of
finite sets of natural numbers. -/
abbrev Guess : Type := (ℕ → ℕ × ℕ) × (ℕ → Finset (Finset ℕ))

/-- The set of natural numbers which is read from the restriction of `p` to `δ`. -/
@[expose] def reading (e : ℕ → OmegaOne) (δ : OmegaOne) (p : Point) : Set ℕ :=
  {i | e i < δ ∧ p (e i) = true}

/-- The part of a set of natural numbers below `n`. -/
@[expose] noncomputable def part (y : Set ℕ) (n : ℕ) : Finset ℕ :=
  open Classical in {i ∈ Finset.range n | i ∈ y}

/-- What has to be guessed at each countable ordinal, in terms of the earlier guesses. -/
structure Task where
  /-- The ordinals by means of which a binary sequence is read. -/
  enum : OmegaOne → (OmegaOne → Guess) → ℕ → OmegaOne
  /-- The initial parts which do not occur for the members of the closed collections. -/
  bad : OmegaOne → (OmegaOne → Guess) → ℕ → ℕ × ℕ → Set (ℕ × Finset ℕ)
  /-- Everything depends only on the earlier guesses. -/
  congr : ∀ δ T T', (∀ a < δ, T a = T' a) → enum δ T = enum δ T' ∧ bad δ T = bad δ T'

/-- The set `y` belongs to the closed collection with the given forbidden initial parts. -/
@[expose] def Admits (B : Set (ℕ × Finset ℕ)) (y : Set ℕ) : Prop := ∀ n, (n, part y n) ∉ B

/-- The finite sets are small in comparison with the given sizes. -/
@[expose] def Narrow (V : ℕ → Finset (Finset ℕ)) (N : ℕ → ℕ) : Prop :=
  ∀ᶠ k in atTop, k ≤ N k → 2 ^ 2 ^ #(V (N k)) ≤ k

/-- The guess is correct at `δ` for the points `f` and `x`. -/
structure Task.IsCorrect (Q : Task) (T : OmegaOne → Guess) (f x : Point) (δ : OmegaOne) :
    Prop where
  /-- Infinitely many of the closed collections are guessed. -/
  event : (∀ k, ∃ r, Admits (Q.bad δ T k r) (reading (Q.enum δ T) δ f)) →
    ∃ᶠ k in atTop, Admits (Q.bad δ T k ((T δ).1 k)) (reading (Q.enum δ T) δ f)
  /-- The initial parts are guessed. -/
  part_mem : ∀ n, part (reading (Q.enum δ T) δ x) n ∈ (T δ).2 n
  /-- There are only few guesses for the initial parts. -/
  narrow : ∀ d ≤ δ, Narrow (T δ).2 fun k ↦ ((T d).1 k).1

/-- **The fan guessing principle.** -/
@[expose] def FanGuessing : Prop :=
  ∀ Q : Task, ∃ T : OmegaOne → Guess, ∀ (f x : Point) (g : OmegaOne → OmegaOne),
    ∃ δ, (Iio δ).Nonempty ∧ (∀ ξ < δ, g ξ < δ) ∧ Q.IsCorrect T f x δ

theorem mem_part {y : Set ℕ} {n i : ℕ} : i ∈ part y n ↔ i < n ∧ i ∈ y := by
  classical
  simp [part]

theorem mem_reading {e : ℕ → OmegaOne} {δ : OmegaOne} {p : Point} {i : ℕ} :
    i ∈ reading e δ p ↔ e i < δ ∧ p (e i) = true := Iff.rfl

end TopologyByExample.Capturing
