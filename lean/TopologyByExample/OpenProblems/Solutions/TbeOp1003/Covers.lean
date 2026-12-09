/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.List.GetD
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Null sets by open boxes, and sets with small finite covers

Tools for TBE-OP-1003 (is the product of two null-additive sets of reals null-additive in the
plane?). This file sets up the vocabulary.

* `IsNull1` and `IsNull2` are the notions of Lebesgue null set used in the catalogue statement
  `TopologyByExample.OpenProblems.SelectionAndReals.NullAdditiveProductClosed`, copied verbatim
  from its local definitions: covers by sequences of open intervals (respectively open
  rectangles with ordered corners) all of whose partial sums of lengths (respectively areas)
  are below a prescribed `ε`.
* `HasSmallCovers h X` says that for every sequence of radii `ε n > 0` there are finite sets
  `F n` with at most `h n` points such that every point of `X` is eventually within `ε n` of
  `F n`. `HasSmallCovers2` is the planar analogue, measured coordinatewise (the sup metric).

These covering properties are modelled on a combinatorial form of null-additivity in
O. Zindulka, *Null-additive sets and packing measures* (preprint, arXiv:2610.05283): by its
Theorems 3.6 (iii) and 5.1, a set of reals is null-additive exactly when it has such small covers
with bound `h n = n`. Here only the elementary closure properties are proved: monotonicity and
the product rule `HasSmallCovers.prod`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1003

/-- A set of reals is null in the sense of the catalogue statement of TBE-OP-1003: for every
`ε > 0` it is covered by open intervals `(a n, b n)`, `a n ≤ b n`, all of whose partial sums of
lengths are `< ε`. -/
def IsNull1 (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- A planar set is null in the sense of the catalogue statement of TBE-OP-1003: for every
`ε > 0` it is covered by open rectangles with ordered corners all of whose partial sums of areas
are `< ε`. -/
def IsNull2 (N : Set (ℝ × ℝ)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b c d : ℕ → ℝ, (∀ n, a n ≤ b n ∧ c n ≤ d n) ∧
    N ⊆ ⋃ n, Ioo (a n) (b n) ×ˢ Ioo (c n) (d n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => (b n - a n) * (d n - c n)) < ε

/-- `HasSmallCovers h X`: for every sequence of positive radii `ε` there are finite sets `F n` of
at most `h n` reals such that every point of `X` is, for all large `n`, within `ε n` of a point
of `F n`. -/
def HasSmallCovers (h : ℕ → ℕ) (X : Set ℝ) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) → ∃ F : ℕ → Finset ℝ, (∀ n, (F n).card ≤ h n) ∧
    ∀ x ∈ X, ∀ᶠ n in atTop, ∃ y ∈ F n, |x - y| < ε n

/-- The planar analogue of `HasSmallCovers`, with distances measured coordinatewise: every point
of `Z` is, for all large `n`, within `ε n` in both coordinates of a point of `F n`. -/
def HasSmallCovers2 (h : ℕ → ℕ) (Z : Set (ℝ × ℝ)) : Prop :=
  ∀ ε : ℕ → ℝ, (∀ n, 0 < ε n) → ∃ F : ℕ → Finset (ℝ × ℝ), (∀ n, (F n).card ≤ h n) ∧
    ∀ z ∈ Z, ∀ᶠ n in atTop, ∃ y ∈ F n, |z.1 - y.1| < ε n ∧ |z.2 - y.2| < ε n

namespace HasSmallCovers

/-- Small covers pass to subsets and to larger bounds. -/
theorem mono {h h' : ℕ → ℕ} {X X' : Set ℝ} (H : HasSmallCovers h X) (hh : ∀ n, h n ≤ h' n)
    (hX : X' ⊆ X) : HasSmallCovers h' X' := by
  intro ε hε
  obtain ⟨F, hF, hcov⟩ := H ε hε
  exact ⟨F, fun n => (hF n).trans (hh n), fun x hx => hcov x (hX hx)⟩

/-- The product rule: if `X` has small covers with bound `h` and `Y` with bound `h'`, then
`X ×ˢ Y` has planar small covers with bound `h n * h' n` (use the products `F n ×ˢ F' n`). -/
theorem prod {h h' : ℕ → ℕ} {X Y : Set ℝ} (hX : HasSmallCovers h X)
    (hY : HasSmallCovers h' Y) : HasSmallCovers2 (fun n => h n * h' n) (X ×ˢ Y) := by
  intro ε hε
  obtain ⟨F, hF, hcovF⟩ := hX ε hε
  obtain ⟨G, hG, hcovG⟩ := hY ε hε
  refine ⟨fun n => F n ×ˢ G n, fun n => ?_, fun z hz => ?_⟩
  · rw [Finset.card_product]
    exact Nat.mul_le_mul (hF n) (hG n)
  · filter_upwards [hcovF z.1 hz.1, hcovG z.2 hz.2] with n ⟨y₁, hy₁, h₁⟩ ⟨y₂, hy₂, h₂⟩
    exact ⟨(y₁, y₂), Finset.mem_product.2 ⟨hy₁, hy₂⟩, h₁, h₂⟩

end HasSmallCovers

namespace HasSmallCovers2

/-- Planar small covers pass to subsets and to larger bounds. -/
theorem mono {h h' : ℕ → ℕ} {Z Z' : Set (ℝ × ℝ)} (H : HasSmallCovers2 h Z)
    (hh : ∀ n, h n ≤ h' n) (hZ : Z' ⊆ Z) : HasSmallCovers2 h' Z' := by
  intro ε hε
  obtain ⟨F, hF, hcov⟩ := H ε hε
  exact ⟨F, fun n => (hF n).trans (hh n), fun z hz => hcov z (hZ hz)⟩

/-- Planar small covers in indexed form: the points of `F n` are listed as `y n 0, …,
y n (h n - 1)`. -/
theorem exists_seq {h : ℕ → ℕ} {Z : Set (ℝ × ℝ)} (H : HasSmallCovers2 h Z) (ε : ℕ → ℝ)
    (hε : ∀ n, 0 < ε n) : ∃ y : ℕ → ℕ → ℝ × ℝ, ∀ z ∈ Z, ∀ᶠ n in atTop,
      ∃ i < h n, |z.1 - (y n i).1| < ε n ∧ |z.2 - (y n i).2| < ε n := by
  obtain ⟨F, hF, hcov⟩ := H ε hε
  refine ⟨fun n i => (F n).toList.getD i 0, fun z hz => ?_⟩
  filter_upwards [hcov z hz] with n ⟨w, hw, h₁, h₂⟩
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 (Finset.mem_toList.2 hw)
  refine ⟨i, lt_of_lt_of_le (by simpa using hi) (hF n), ?_⟩
  rw [List.getD_eq_getElem _ _ hi]
  exact ⟨h₁, h₂⟩

end HasSmallCovers2

end TopologyByExample.OpenProblems.Solutions.TbeOp1003
