/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 6: symmetric monochromatic sets in the lattice `ℤ^n`

The lattice `ℤ^n` is rendered as `Fin n → ℤ`, and a colouring with `n` colours as a total function
`(Fin n → ℤ) → Fin n`. A set is symmetric about a central reflection when it is invariant under some
map `x ↦ c - x` with `c ∈ ℤ^n`; such a map is exactly a reflection of `ℤ^n` into itself, with centre
`c / 2`. The related result records that every `n`-colouring of `ℤ^n` has an infinite monochromatic
symmetric set (the question of Banakh and Protasov, answered positively for all `n`), and that some
4-colouring of `ℤ^3` has none. Both claims are stated without proof. The item's further results,
which it attributes to Banakh, Verbitski and Vorobets, are not stated.

No degenerate-case hypothesis is needed: for `n = 0` there is no colouring `(Fin 0 → ℤ) → Fin 0`, so the
positive claim holds vacuously there.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 6 (local notion). A set `H ⊆ ℤ^n` is symmetric about a central reflection
when some `c ∈ ℤ^n` makes `x ↦ c - x` map `H` onto itself. -/
def IsCentrallySymmetric {n : ℕ} (H : Set (Fin n → ℤ)) : Prop :=
  ∃ c : Fin n → ℤ, ∀ x : Fin n → ℤ, x ∈ H ↔ c - x ∈ H

-- LOCAL DEF
/-- Halbeisen, Related Result 6 (local notion). A set `H ⊆ ℤ^n` is monochromatic for a colouring `π` when
`π` is constant on `H`. -/
def IsMonochromaticSubset {n : ℕ} {κ : Type*} (π : (Fin n → ℤ) → κ) (H : Set (Fin n → ℤ)) : Prop :=
  ∃ col : κ, ∀ x ∈ H, π x = col

/-- Halbeisen, Related Result 6. For every `n`, every `n`-colouring of `ℤ^n` has an infinite monochromatic
subset of `ℤ^n` that is symmetric about a central reflection. -/
def RelatedResult.symmetric_monochromatic_positive : Prop :=
  ∀ (n : ℕ) (π : (Fin n → ℤ) → Fin n), ∃ H : Set (Fin n → ℤ),
    H.Infinite ∧ IsCentrallySymmetric H ∧ IsMonochromaticSubset π H

/-- Halbeisen, Related Result 6. There is a 4-colouring of `ℤ^3` with no infinite, symmetric, monochromatic
subset of `ℤ^3`. -/
def RelatedResult.symmetric_monochromatic_counterexample_dim3 : Prop :=
  ∃ π : (Fin 3 → ℤ) → Fin 4, ∀ H : Set (Fin 3 → ℤ),
    H.Infinite → IsCentrallySymmetric H → ¬ IsMonochromaticSubset π H

end Halbeisen
