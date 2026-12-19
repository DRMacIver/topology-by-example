/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeRows

/-!
# Commitments made by a selection

The exceptional sets chosen at a stage each fit inside finitely many earlier
generators, and arbitrarily late choices miss any prescribed finite family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

variable {a : I} (A : Iio a → Row)

/-- The available points escape every finite union of earlier generators. -/
def Wide (B : Set I) : Prop :=
  ∀ F : Finset (Iio a), ∃ x : Iio a, x.val ∈ B ∧ ∀ i ∈ F, x.val ∉ (A i).G i

/-- The earlier rows are bounded and permit shrinking outside a generator. -/
structure Prepared : Prop where
  /-- Each earlier row is bounded by its own stage. -/
  below : ∀ i : Iio a, (A i).G i ⊆ Iic i.val
  /-- Avoid an earlier generator. -/
  avoid : ∀ x i : Iio a, x.val ∉ (A i).G i → ∃ n, Disjoint ((A x).N x n) ((A i).G i)

/-- Each exceptional set is covered by finitely many earlier generators. -/
def Confined (S : ℕ → Set I) : Prop :=
  ∀ m, ∃ F : Finset (Iio a), S m ⊆ ⋃ i ∈ F, (A i).G i

/-- Arbitrarily late choices avoid any fixed finite family of generators. -/
def Safe (S : ℕ → Set I) : Prop :=
  ∀ (F : Finset (Iio a)) (n : ℕ), ∃ m ≥ n, ∀ i ∈ F, Disjoint (S m) ((A i).G i)

/-- Every valid earlier selection remains valid on adjoining the set C. -/
def Keeps (C : Set I) : Prop :=
  ∀ i : Iio a, Confined A (A i).S → Safe A (A i).S →
    ∀ (F : Finset (Iio a)) (n : ℕ), ∃ m ≥ n,
      (∀ j ∈ F, Disjoint ((A i).S m) ((A j).G j)) ∧ Disjoint ((A i).S m) C

/-- Local requirements for each stage. -/
structure Step (g : Guess) (r : Row) extends Shape a A r where
  /-- Preserve earlier selections. -/
  keep : Keeps A (r.G a)
  /-- Select an escaping sequence. -/
  escape : ∀ B, g = .escape B → Wide A B → r.E ⊆ B ∧ r.E.Infinite
  /-- Make a set accumulate at this point. -/
  hit : ∀ B, g = .hit B → Wide A B → ∀ n, (r.N a n ∩ B).Nonempty
  /-- Make many sets accumulate together with a prescribed omission. -/
  height : ∀ h B, g = .height h B → (∀ n, Wide A (B n)) → r.d = h ∧
    ∀ n k, (r.N a k ∩ B n).Nonempty
  /-- Record a selection for this covering request. -/
  pick : ∀ U, g = .covers U →
    (∀ (m : ℕ) (F : Finset (Iio a)), ∃ C ∈ U m,
      (∃ P : Finset (Iio a), C ⊆ ⋃ i ∈ P, (A i).G i) ∧
      ∀ i ∈ F, Disjoint C ((A i).G i)) →
    (∀ m, r.S m ∈ U m) ∧ Confined A r.S ∧ Safe A r.S ∧ ∀ m, Disjoint (r.S m) (r.G a)

end TopologyByExample.Escaping
