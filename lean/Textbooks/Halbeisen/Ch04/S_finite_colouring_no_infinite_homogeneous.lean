/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.finite_colouring_no_infinite_homogeneous: finite colourings of fin(ω) without infinite homogeneous sets

Is there, for any colouring of the finite subsets of `ω` with two colours, an infinite `H ⊆ ω` on whose
finite subsets the colouring is constant? The book says no and gives a witness: colour a finite set by
the parity of its size. That colouring is the local construction `parityColouring` (`0`, blue, for even
size; `1`, red, for odd size), a total function `Finset ℕ → Fin 2`. The claim about it,
`parityColouring_not_constant_on_finSets`, is that for no infinite `H` is it constant on `finSets H`
(the book's `fin(H)`, which contains the empty set). The bare existence of such a colouring is then
derived as `exists_finite_colouring_no_infinite_homogeneous`. Already the empty set and a singleton
inside `H` get different colours, so the proof uses only that `H` is nonempty; the statement keeps the
infiniteness hypothesis because the book asks about infinite sets.

No claim of the item is deferred and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous (local construction). The book's witness:
a finite subset of `ω` is coloured `0` (blue) when it has an even number of elements and `1` (red) when
the number is odd. new. -/
def parityColouring (x : Finset ℕ) : Fin 2 :=
  if Even x.card then 0 else 1

/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous. For the parity colouring there is no
infinite `H ⊆ ω` on all of whose finite subsets it takes a single colour. -/
theorem parityColouring_not_constant_on_finSets :
    ∀ H : Set ℕ, H.Infinite → ¬ ∃ c : Fin 2, ∀ x ∈ finSets H, parityColouring x = c := by
  intro H hH ⟨c, hc⟩
  -- The empty set (even size) and a singleton from `H` (odd size) get different colours.
  obtain ⟨h, hh⟩ := hH.nonempty
  have h0 := hc ∅ (by simp [finSets])
  have h1 := hc {h} (by simp [finSets, hh])
  simp [parityColouring] at h0 h1
  rw [← h0] at h1
  exact absurd h1 (by decide)

/-- Halbeisen 4.S.finite_colouring_no_infinite_homogeneous. Some colouring of the finite subsets of `ω`
with two colours is constant on the finite subsets of no infinite `H ⊆ ω`; the parity colouring is one. -/
theorem exists_finite_colouring_no_infinite_homogeneous :
    ∃ π : Finset ℕ → Fin 2, ∀ H : Set ℕ, H.Infinite → ¬ ∃ c : Fin 2, ∀ x ∈ finSets H, π x = c :=
  ⟨parityColouring, parityColouring_not_constant_on_finSets⟩

end Halbeisen
