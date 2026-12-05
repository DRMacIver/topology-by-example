/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen 28.2: a stronger condition with blocks of levels for Shelah's product tree forcing

Let `f₀` be a strictly increasing function, `k` a sequence of levels with `k m + 2 ≤ k (m + 1)`, and `T` a
condition of Shelah's product tree forcing for a P-family `V`. The item says that some stronger condition `T'`
and a sequence of finite sets of naturals `s m` exist, such that the union of the `s m` lies in `V`; the sets
`s m` are increasing blocks lying above the values of `f₀` and inside the levels `fbt (k m)` of `T'`; and, at
each level `n` of a block, every meta-level set of `T'` is full up to `k m` and carries a fixed pattern of bits
between the levels `k m` and `k (m + 1)`. The Lean statement is one existential with a conjunction for the
claims, using the glossary notions `ShelahTreeForcing`, `metaLevel`, `fbt`, `binRestrict`, `fullBinaryTree` and
the order `≥` of the forcing.

Readings and restored conditions (DECISIONS S7 and S3):

* The book takes `V` to be a P-family throughout the section. Its hypothesis `IsPFamily V` is restored
  explicitly, since the forcing `𝕋^⊗_V` is only meant for P-families.
* The book's `min(s m)` and `max(s m) < min(s (m + 1))` presuppose nonempty sets, so each `s m` is required to be
  nonempty as a conjunct of the claim. The bounds are stated elementwise (every element of `s m` is at least
  `f₀ m`, and every element of `s m` is below every element of `s (m + 1)`), which is the same statement for
  nonempty sets.
* The book asserts `t(k_m) = 1` outright for every `t` in a meta-level set at `n`, which presupposes that the
  coordinate `k_m` exists, that is `k_m < n`. That bound is stated as part of the claim; it also gives the bound
  `k_m ≤ n` under which the book writes `Θ|_{k_m}`.
* In the clause `t(j) = 0` for `k_m < j < k_{m+1}`, `j` ranges over the coordinates of `t` (`j < n`). The book's
  proof gives `k (m + 1) ≤ n`, so this covers every such `j` there; the statement does not assert that bound, which
  the book does not state.

Nothing in the item is deferred. The proof is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 28.2. Given a strictly increasing `f₀`, levels `k` with gaps of at least two, and a condition `T`
of Shelah's product tree forcing for a P-family `V`, there are a condition `T' ≥ T` and finite sets `s m` of
naturals whose union lies in `V`, with the blocks increasing above `f₀`, the blocks lying in `fbt (k m)` of `T'`,
and the meta-level sets of `T'` at each element of a block being full up to `k m` with the stated bit pattern. -/
theorem exists_shelah_condition_and_levels (V : Set (Set ℕ)) (hV : IsPFamily V)
    (f₀ : ℕ → ℕ) (hf₀ : StrictMono f₀) (k : ℕ → ℕ) (hk : ∀ m, k m + 2 ≤ k (m + 1))
    (T : ShelahTreeForcing V) :
    ∃ (T' : ShelahTreeForcing V) (s : ℕ → Finset ℕ),
      T' ≥ T ∧
      (⋃ m, (s m : Set ℕ)) ∈ V ∧
      (∀ m, (s m).Nonempty ∧ (∀ x ∈ s m, f₀ m ≤ x) ∧ (∀ a ∈ s m, ∀ b ∈ s (m + 1), a < b) ∧
        ∀ n ∈ s m, n ∈ fbt (k m) T'.1) ∧
      (∀ m, ∀ n ∈ s m, ∀ p ∈ metaLevel T'.1 n,
        ∃ h : k m < p.1, binRestrict (k m) p.2 = fullBinaryTree (k m) ∧
        ∀ t ∈ p.2, t ⟨k m, h⟩ = 1 ∧
          ∀ j (hj : j < p.1), k m < j → j < k (m + 1) → t ⟨j, hj⟩ = 0) := by
  sorry

end Halbeisen
