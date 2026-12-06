/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.S.dominance_k_facts: the relations `≤_k` and `≤*` on functions from ω to ω

The item records two elementary facts about the relation `f ≤_k g`, which holds when `f n ≤ g n` for
every `n ≥ k`, and the eventual non-strict domination `f ≤* g`. The first fact says that the case
`k = 0` is the pointwise inequality. The second says that `f ≤* g` holds exactly when `f ≤_k g` for some
`k`. Both are stated about the glossary notions `LeFrom` and `EventuallyLE`. The book uses `≤*` without
defining it; the glossary takes the standard reading, that `f n ≤ g n` holds for all but finitely many
`n`, and the second fact is therefore a genuine statement about that definition.

Not formalized: none (the item has no deferred parts).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 21.S.dominance_k_facts. The relation `f ≤_0 g` holds exactly when `f n ≤ g n` for every
natural number `n`. -/
theorem dominance_k_zero_iff_forall (f g : ℕ → ℕ) :
    LeFrom 0 f g ↔ ∀ n : ℕ, f n ≤ g n :=
  ⟨fun h n => h n (Nat.zero_le n), fun h n _ => h n⟩

/-- Halbeisen 21.S.dominance_k_facts. The relation `f ≤_0 g` holds exactly when `f ≤ g` in the pointwise
order on functions from `ℕ` to `ℕ`. -/
theorem dominance_k_zero_iff_pi_le (f g : ℕ → ℕ) :
    LeFrom 0 f g ↔ f ≤ g :=
  (dominance_k_zero_iff_forall f g).trans Pi.le_def.symm

/-- Halbeisen 21.S.dominance_k_facts. The eventual non-strict domination `f ≤* g` holds exactly when
`f ≤_k g` for some natural number `k`. -/
theorem dominance_k_eventuallyLE_iff_exists_leFrom (f g : ℕ → ℕ) :
    EventuallyLE f g ↔ ∃ k : ℕ, LeFrom k f g :=
  Iff.rfl

end Halbeisen
