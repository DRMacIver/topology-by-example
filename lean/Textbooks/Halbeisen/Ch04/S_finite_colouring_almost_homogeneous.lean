/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 4.S.finite_colouring_almost_homogeneous: one infinite set almost homogeneous for all sizes

The claim is that for every positive number `r` and every colouring of the finite subsets of `ω` with `r`
colours, there is one infinite set which is almost homogeneous for the restriction of the colouring to
`[ω]^n` for every `n` at once. The restriction `π_n` is not a separate object here: the colouring is the total
function `π : Finset ℕ → Fin r`, and `IsAlmostHomogeneous π n H` only looks at its values on `[ω]^n`. The book
answers the question affirmatively by Proposition 4.7, which is a later item of this chapter; the statement is
formalized directly and is not deduced from `Halbeisen.Ch04.I4_7`, so the proof stage may use that item.

Degenerate-case hypotheses: none were added.

Not formalized: nothing. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 4.S.finite_colouring_almost_homogeneous. For every positive number `r` and every colouring
of the finite subsets of `ω` with `r` colours, there is an infinite set `H ⊆ ω` which is almost homogeneous
for each of the restrictions of the colouring to `[ω]^n`, `n ∈ ω`, simultaneously. -/
theorem exists_infinite_almost_homogeneous_all_sizes (r : ℕ) (hr : 0 < r) (π : Finset ℕ → Fin r) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ n : ℕ, IsAlmostHomogeneous π n H := by
  -- For each arity `k` and each set `S`, pass to an infinite subset of `S` that is homogeneous for `k`-sets.
  have step : ∀ (k : ℕ) (S : Set ℕ), ∃ T : Set ℕ, T ⊆ S ∧
      (S.Infinite → T.Infinite ∧ IsHomogeneous π k T) := by
    intro k S
    by_cases hS : S.Infinite
    · obtain ⟨H, hH, hHom⟩ := exists_infSubset_homogeneous k r hr S
        ((mem_infSubsets_nat univ S).2 ⟨subset_univ S, hS⟩) π
      obtain ⟨hHS, hHinf⟩ := (mem_infSubsets_nat S H).1 hH
      exact ⟨H, hHS, fun _ => ⟨hHinf, hHom⟩⟩
    · exact ⟨S, subset_rfl, fun h => absurd h hS⟩
  choose g hgsub hginf using step
  -- The decreasing sequence `D 0 ⊇ D 1 ⊇ ⋯`, where `D (k + 1)` is homogeneous for `k`-sets.
  obtain ⟨D, hD0, hDs⟩ : ∃ D : ℕ → Set ℕ, D 0 = univ ∧ ∀ k, D (k + 1) = g k (D k) :=
    ⟨fun k => Nat.rec (motive := fun _ => Set ℕ) univ (fun j S => g j S) k, rfl, fun k => rfl⟩
  have hDinf : ∀ k, (D k).Infinite := by
    intro k
    induction k with
    | zero => rw [hD0]; exact Set.infinite_univ
    | succ k ih => rw [hDs]; exact (hginf k (D k) ih).1
  have hDsub : ∀ k, D (k + 1) ⊆ D k := by
    intro k
    rw [hDs]
    exact hgsub k (D k)
  have hDhom : ∀ k, IsHomogeneous π k (D (k + 1)) := by
    intro k
    rw [hDs]
    exact (hginf k (D k) (hDinf k)).2
  have hanti : Antitone D := antitone_nat_of_succ_le fun k => hDsub k
  -- A diagonal sequence `h k ∈ D k`, strictly increasing.
  have hnext : ∀ (k : ℕ) (a : ℕ), ∃ b ∈ D (k + 1), a < b :=
    fun k a => (hDinf (k + 1)).exists_gt a
  choose b hbD hba using hnext
  obtain ⟨h, hh0, hhs⟩ : ∃ h : ℕ → ℕ, h 0 = 0 ∧ ∀ k, h (k + 1) = b k (h k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun j x => b j x) k, rfl, fun k => rfl⟩
  have hhD : ∀ k, h k ∈ D k := by
    intro k
    induction k with
    | zero => rw [hh0, hD0]; exact Set.mem_univ _
    | succ k _ => rw [hhs]; exact hbD k (h k)
  have hlt : ∀ k, h k < h (k + 1) := fun k => by
    rw [hhs]
    exact hba k (h k)
  have hmono : StrictMono h := strictMono_nat_of_lt_succ hlt
  have hHinf : (Set.range h).Infinite := Set.infinite_range_of_injective hmono.injective
  refine ⟨Set.range h, hHinf, fun n => ⟨hHinf, h '' Set.Iic n, (Set.finite_Iic n).image h, ?_⟩⟩
  -- Off the first `n + 1` diagonal points, `range h` lies in `D (n + 1)`, which is homogeneous for `n`-sets.
  obtain ⟨c, hc⟩ := hDhom n
  refine ⟨c, fun x hx => hc x ?_⟩
  refine ⟨fun y hy => ?_, hx.2⟩
  have hy' := hx.1 hy
  obtain ⟨k, rfl⟩ := hy'.1
  by_cases hk : k ≤ n
  · exact absurd ⟨k, hk, rfl⟩ hy'.2
  · exact hanti (by omega : n + 1 ≤ k) (hhD k)

end Halbeisen
