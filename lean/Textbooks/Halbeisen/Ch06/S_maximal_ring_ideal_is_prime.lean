/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.maximal_ring_ideal_is_prime: maximal ring ideals are prime

The item notes that, in a commutative ring with an identity, every maximal ideal is prime, and leaves the
verification to the reader. The ring is a Mathlib `CommRing`, which carries the identity; the two ring-ideal
notions are the glossary's `IsMaximalRingIdeal` and `IsPrimeRingIdeal`, each of which includes the book's
requirement that the ideal differ from the whole ring. The proof passes through the glossary's bridge lemmas to
Mathlib's maximal and prime ideals, where the implication is Mathlib's `Ideal.IsMaximal.isPrime`. The item has
no deferred parts and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.maximal_ring_ideal_is_prime. In a commutative ring with identity, every maximal ring
ideal is a prime ring ideal. -/
theorem maximal_ring_ideal_is_prime {R : Type u} [CommRing R] {I : Set R}
    (hI : IsMaximalRingIdeal I) : IsPrimeRingIdeal I := by
  obtain ⟨J, hJ, rfl⟩ := (isMaximalRingIdeal_iff _).1 hI
  exact (isPrimeRingIdeal_iff _).2 ⟨J, hJ.isPrime, rfl⟩

end Halbeisen
