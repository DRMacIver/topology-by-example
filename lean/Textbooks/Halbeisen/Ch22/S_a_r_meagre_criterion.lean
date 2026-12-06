/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.a_r_meagre_criterion: when an F_σ set given by a representation, and when a set A_r, is meagre

The item makes two claims about the Baire space `ℕ → ℕ`. First, for an F_σ set `A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`
given by a representation `s`, the set `A` is meagre if and only if, for each `m`, the union `⋃_n O_{s(n,m)}` is
open and dense. Second, for a real `r` the set `A_r` is meagre if and only if every finite sequence `s` is
compatible (one an initial segment of the other) with some `η_r(n,m)`, for each `m`. The second claim is the
first applied to the representation `η_r`. Both are stated as separate theorems. The notions used are the
glossary's `fSigmaSet`, `IsBaireMeagre`, `IsBaireOpen`, `baireBasicOpen`, `IsDenseSet`, `etaCode` and `aSet`.
The codes `h₁` and `h₂` are the fixed bijections of the coding, taken as arguments as the glossary requires.
The book's `s ⊆ t` for finite sequences is the initial-segment relation `s <+: t`.

No hypothesis is added and no glossary notion used here drops a condition the item relies on. The item's
proof is omitted in the book as obvious, and the statements do not rely on any Cited or Related Result.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.a_r_meagre_criterion. Given a representation `s` of an F_σ set, that set is meagre precisely
when, for every `m`, the union over `n` of the basic open sets `O_{s(n,m)}` is an open dense subset of the Baire
space. -/
theorem fSigmaSet_isBaireMeagre_iff (s : ℕ → ℕ → List ℕ) :
    IsBaireMeagre (fSigmaSet s) ↔
      ∀ m : ℕ, IsBaireOpen (⋃ n : ℕ, baireBasicOpen (s n m)) ∧
        IsDenseSet (⋃ n : ℕ, baireBasicOpen (s n m)) := by
  sorry

/-- Halbeisen 22.S.a_r_meagre_criterion. For a real `r`, the set `A_r` is meagre if and only if, for every
finite sequence `s` and every `m`, some `n` makes `s` and `η_r(n,m)` compatible: one is an initial segment of
the other. -/
theorem aSet_isBaireMeagre_iff (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsBaireMeagre (aSet h₁ h₂ r) ↔
      ∀ s : List ℕ, ∀ m : ℕ, ∃ n : ℕ,
        (s <+: etaCode h₁ h₂ r (n, m) ∨ etaCode h₁ h₂ r (n, m) <+: s) := by
  sorry

end Halbeisen
