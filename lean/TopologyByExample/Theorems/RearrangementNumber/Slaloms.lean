/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import TopologyByExample.Theorems.RearrangementNumber.Relations
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.Finset.Card

/-!
# Bounded slaloms as a relation

This defines the actual finite-set-valued slaloms of the manuscript.
Their relation norm is not identified with `nonM` by definition.

## Provenance

Adapted from the Lean 4 companion of V. de O. Rodrigues, *Determining the Rearrangement Number*
(arXiv:2607.18726, preprint), repository
https://github.com/vo-rodrigues/rr-equals-nonmeager-paper,
commit `a8e74a91fe0b9f3534194910172349c9926e3b3b`,
file `lean/NonMRR/Slaloms.lean`, released under the
Apache License 2.0. Changes: ported from Lean 4.30 to this repository's pinned Lean and Mathlib
and to the module system; namespace `NonMRR` moved to
`TopologyByExample.RearrangementNumber`.

Ported by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section

open Filter Cardinal

namespace TopologyByExample.RearrangementNumber

/-- A slalom with the pointwise width bound `r`. -/
def Slalom (r : ℕ → ℕ) := {φ : ℕ → Finset ℕ // ∀ n, (φ n).card ≤ r n}

/-- The slalom relation: the response catches the challenge infinitely often. -/
def slalomRelation (r : ℕ → ℕ) (hr : ∀ n, 0 < r n) : Relation where
  Challenge := ℕ → ℕ
  Response := Slalom r
  relates e φ := ∃ᶠ n in atTop, e n ∈ φ.val n
  total e := by
    refine ⟨⟨fun n ↦ {e n}, ?_⟩, ?_⟩
    · intro n
      rw [Finset.card_singleton]
      exact hr n
    · exact Filter.Eventually.frequently
        (Filter.Eventually.of_forall (fun n ↦ Finset.mem_singleton_self (e n)))

/-- A slalom family is dominating exactly when it has no common eventual avoider. -/
theorem dominating_slalomRelation_iff (r : ℕ → ℕ) (hr : ∀ n, 0 < r n)
    (s : Set (Slalom r)) :
    (slalomRelation r hr).Dominating s ↔
      ¬ ∃ e : ℕ → ℕ, ∀ φ ∈ s, ∀ᶠ n in atTop, e n ∉ φ.val n := by
  simp only [Relation.Dominating, slalomRelation, Filter.Frequently]
  push Not
  rfl

end TopologyByExample.RearrangementNumber
