/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.4: squares of cardinals below a double power

For every cardinal `m`, the product `m * m`, which is the book's `m²`, is at most `2 ^ (2 ^ m)`. The statement is
a plain inequality in Mathlib's `Cardinal.{u}`, universe-polymorphic as the chapter glossary requires for arbitrary
cardinals. Nothing is dropped and no hypothesis is added: the book's claim holds for every cardinal, including `0`.

The argument is an injection of `A × A` into `𝒫(𝒫(A))` for a set `A` of cardinality `m`, sending a pair `(a, b)`
to the two-element family `{{a}, {a, b}}`. Injectivity is checked by comparing memberships, and the cardinality
computations use Mathlib's product and power-set formulas.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The map sending a pair `(a, b)` to the two-element family `{{a}, {a, b}}` is injective. -/
private theorem pairSet_injective {A : Type u} :
    Function.Injective (fun p : A × A => ({({p.1} : Set A), {p.1, p.2}} : Set (Set A))) := by
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  dsimp only at h
  rw [Set.pair_eq_pair_iff] at h
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [Set.singleton_eq_singleton_iff] at h1
    subst h1
    rw [Set.pair_eq_pair_iff] at h2
    rcases h2 with ⟨_, h3⟩ | ⟨h3, h4⟩
    · subst h3
      rfl
    · subst h3
      subst h4
      rfl
  · have hc : c ∈ ({a} : Set A) := by
      rw [h1]
      exact Set.mem_insert _ _
    have hd : d ∈ ({a} : Set A) := by
      rw [h1]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    have hb : b ∈ ({c} : Set A) := by
      rw [← h2]
      exact Set.mem_insert_of_mem _ (Set.mem_singleton _)
    rw [Set.mem_singleton_iff] at hc hd hb
    subst hc
    subst hd
    subst hb
    rfl

/-- For a type `A`, the cardinal `#A * #A` is at most `2 ^ (2 ^ #A)`. -/
private theorem card_mul_self_le {A : Type u} :
    Cardinal.mk A * Cardinal.mk A ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.mk A) := by
  have h1 : Cardinal.mk (A × A) = Cardinal.mk A * Cardinal.mk A := by
    rw [Cardinal.mk_prod, Cardinal.lift_id]
  have h2 : Cardinal.mk (Set (Set A)) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.mk A) := by
    rw [Cardinal.mk_set, Cardinal.mk_set]
  rw [← h1, ← h2]
  exact Cardinal.mk_le_of_injective pairSet_injective

/-- Halbeisen 5.4. For every cardinal `m`, `m · m ≤ 2 ^ (2 ^ m)`. -/
theorem mul_self_le_two_pow_two_pow (m : Cardinal.{u}) :
    m * m ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  have h := card_mul_self_le (A := m.out)
  rwa [Cardinal.mk_out] at h

end Halbeisen
