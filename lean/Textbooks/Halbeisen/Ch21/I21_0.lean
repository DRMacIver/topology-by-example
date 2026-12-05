/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.0: a dominating real yields a splitting real

The item says that if a forcing extension contains a real dominating the ground-model reals, then it contains a
real splitting every infinite ground-model set. The book's proof follows its Theorem 9.3: from a real `f` it
builds the set `σ_f` of naturals, the union of the blocks `[f^(2n) 0, f^(2n+1) 0)`, and it shows that `σ_f`
splits every infinite set whose increasing enumeration is dominated by `f`.

The Lean statements are about the combinatorial core, relativised to a family `M` of functions `ℕ → ℕ`. A
member of `M` plays the role of the increasing enumeration of a ground-model infinite set, and the domination
hypothesis is required only on `M`. The Lean statement also records the book's normalisation step, that a
dominating function may be replaced by a strictly increasing one with positive value at `0`. The set `σ_f` is a
local construction (`dominatingBlockSet`), since the item names it only in its proof.

Not formalized: the meta-level statement about the ground model `V` and the generic extension `V[G]`, namely
that the generic extension contains such a real and that `σ_f` then lies in `V[G]`. These claims are
deferred-meta (they concern forcing extensions, not combinatorics), and the relativised statement below is the
in-scope content they reduce to.

Two readings are recorded. The book's splitting real splits each infinite ground-model set `y`; the Lean
statement takes `x` infinite with increasing enumeration in `M`, which is the same set of conditions read
through the enumeration. The book's `x ∈ [ω]^ω` clause is kept as the hypothesis `x.Infinite` (it is redundant,
since the range of a strictly increasing map is infinite).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 21.0 (the set `σ_f` of the proof, a local construction). For `f : ω → ω`, `σ_f` is the union
over `n` of the blocks `[f^(2n)(0), f^(2n+1)(0))`, where `f^k(0)` is the `k`-th iterate of `f` applied to `0`
(Mathlib's `f^[k] 0`, with `f^[0] 0 = 0`). -/
-- LOCAL DEF
def dominatingBlockSet (f : ℕ → ℕ) : Set ℕ :=
  ⋃ n : ℕ, Set.Ico (f^[2 * n] 0) (f^[2 * n + 1] 0)

/-- Halbeisen 21.0 (normalisation, the book's "without loss of generality"). If `f` dominates every member of
`M`, then some strictly increasing `f'` with `f' 0 > 0` dominates every member of `M`. -/
theorem exists_strictMono_dominating_on (M : Set (ℕ → ℕ)) (f : ℕ → ℕ)
    (hdom : ∀ g ∈ M, EventuallyLT g f) :
    ∃ f' : ℕ → ℕ, StrictMono f' ∧ 0 < f' 0 ∧ ∀ g ∈ M, EventuallyLT g f' := by
  sorry

/-- Halbeisen 21.0 (the core of the proof, relativised to `M`). Let `f` be strictly increasing with `f 0 > 0`,
and let `M` be a family of functions each eventually below `f`. Each infinite `x ⊆ ω` whose increasing
enumeration `g` belongs to `M` is cut by `σ_f` into two infinite pieces, `x ∩ σ_f` and `x \ σ_f`. -/
theorem dominating_block_set_splits (M : Set (ℕ → ℕ)) (f : ℕ → ℕ) (hf : StrictMono f) (hf0 : 0 < f 0)
    (hdom : ∀ g ∈ M, EventuallyLT g f) :
    ∀ x : Set ℕ, x.Infinite → ∀ g ∈ M, StrictMono g → Set.range g = x →
      Splits (dominatingBlockSet f) x := by
  sorry

end Halbeisen
