/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch24

/-!
# Halbeisen 24.S.sigma_differ_at_one_place: parity sets of functions that differ at one place

This item observes that two functions from `ω` to `{0, 1}` which disagree at exactly one place `k₀` have
parity sets (the glossary's `sigmaSet`, the set of `n` for which the sum of the first `n + 1` values is odd)
whose intersection is finite and contained in `k₀`. The number `k₀` is read as the set `Set.Iio k₀` of
smaller naturals. The condition "differ at just one place" is rendered as: the two functions take different
values at `k₀` and agree at every other point. The two claims, finiteness and the stronger inclusion, are
stated as two theorems; the finiteness theorem is the weaker consequence of the inclusion.

No hypothesis is added, no degenerate case is excluded, and no reading of the book's words was needed.
Nothing in this item is deferred or left unformalized.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 24.S.sigma_differ_at_one_place. If two functions from `ω` to `{0, 1}` disagree at the single
place `k₀` and agree elsewhere, then the intersection of their parity sets lies inside `k₀`, the set of
naturals below `k₀`. -/
theorem sigmaSet_inter_subset_Iio_of_differ_at_one_place
    (f f' : ℕ → Fin 2) (k0 : ℕ) (hdiff : f k0 ≠ f' k0) (hagree : ∀ n, n ≠ k0 → f n = f' n) :
    sigmaSet f ∩ sigmaSet f' ⊆ Set.Iio k0 := by
  intro n hn
  by_contra hlt
  simp only [Set.mem_Iio, not_lt] at hlt
  have hmem : k0 ∈ Finset.range (n + 1) := Finset.mem_range.mpr (by omega)
  have herase : ∑ j ∈ (Finset.range (n + 1)).erase k0, ((f j : Fin 2) : ℕ)
      = ∑ j ∈ (Finset.range (n + 1)).erase k0, ((f' j : Fin 2) : ℕ) :=
    Finset.sum_congr rfl (fun j hj => by rw [hagree j (Finset.ne_of_mem_erase hj)])
  have hne : ((f k0 : Fin 2) : ℕ) ≠ ((f' k0 : Fin 2) : ℕ) := fun h => hdiff (Fin.ext h)
  have hb1 := (f k0).isLt
  have hb2 := (f' k0).isLt
  have h1 : (∑ j ∈ Finset.range (n + 1), ((f j : Fin 2) : ℕ)) % 2 = 1 := hn.1
  have h2 : (∑ j ∈ Finset.range (n + 1), ((f' j : Fin 2) : ℕ)) % 2 = 1 := hn.2
  rw [← Finset.add_sum_erase _ _ hmem, herase] at h1
  rw [← Finset.add_sum_erase _ _ hmem] at h2
  omega

/-- Halbeisen 24.S.sigma_differ_at_one_place. Under the same hypotheses, the intersection of the parity sets
of two functions that differ at exactly one place is a finite set. -/
theorem sigmaSet_inter_finite_of_differ_at_one_place
    (f f' : ℕ → Fin 2) (k0 : ℕ) (hdiff : f k0 ≠ f' k0) (hagree : ∀ n, n ≠ k0 → f n = f' n) :
    (sigmaSet f ∩ sigmaSet f').Finite :=
  (Set.finite_Iio k0).subset (sigmaSet_inter_subset_Iio_of_differ_at_one_place f f' k0 hdiff hagree)

end Halbeisen
