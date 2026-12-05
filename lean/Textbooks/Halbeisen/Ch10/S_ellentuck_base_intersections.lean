/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ellentuck_base_intersections: the basic family is a base closed under intersections

This item records three facts about the basic family `ℬ` of the Ellentuck topology (the glossary's
`basicFamily`, built from the basic open sets `basicOpen s x` for admissible pairs `IsBasicPair s x`). The
whole space `[ω]^ω` is the basic open set `[∅, ω]^ω`, and so lies in `ℬ`. The intersection of two basic
open sets is empty or is the basic open set of the pair `(s ∪ t, x ∩ y)`, which is again admissible. Hence a
nonempty finite intersection of members of `ℬ` is a member of `ℬ`. The book leaves the last fact as an
exercise, and it is stated here for a finite family indexed by `Fin (n + 1)`, so that the family is nonempty.

The book's standing side conditions are restored where the notation `[s, x]^ω` is used: both basic pairs
in the intersection claim are admissible, and the exhibited pair `(s ∪ t, x ∩ y)` is asserted to be
admissible, as the book's notation requires.

The book's qualifier "non-empty" is read as the hypothesis `(⋂ i, B i).Nonempty` on the intersection, and
the indexing by `Fin (n + 1)` makes the family itself nonempty; both are needed, since neither the empty set
nor the set of all subsets of `ω` lies in `ℬ`. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 10.S.ellentuck_base_intersections. The whole space `[ω]^ω` is the basic open set `[∅, ω]^ω`. -/
theorem infSubsets_univ_eq_basicOpen_empty :
    infSubsets (univ : Set ℕ) = basicOpen ∅ univ := by
  sorry

/-- Halbeisen 10.S.ellentuck_base_intersections. The whole space `[ω]^ω`, written as the basic open set
`[∅, ω]^ω`, is a member of the basic family `ℬ`. -/
theorem basicOpen_empty_univ_mem_basicFamily :
    basicOpen ∅ univ ∈ basicFamily := by
  sorry

/-- Halbeisen 10.S.ellentuck_base_intersections. For two admissible basic pairs `(s, x)` and `(t, y)`, the
intersection of the basic open sets `[s, x]^ω` and `[t, y]^ω` is either empty or equal to the basic open set
`[s ∪ t, x ∩ y]^ω`, and the pair `(s ∪ t, x ∩ y)` is admissible in that case. Restored side conditions:
`IsBasicPair` for both given pairs and for the exhibited pair. -/
theorem basicOpen_inter_eq_empty_or_basicOpen_union {s t : Finset ℕ} {x y : Set ℕ}
    (hsx : IsBasicPair s x) (hty : IsBasicPair t y) :
    basicOpen s x ∩ basicOpen t y = ∅ ∨
      (IsBasicPair (s ∪ t) (x ∩ y) ∧ basicOpen s x ∩ basicOpen t y = basicOpen (s ∪ t) (x ∩ y)) := by
  sorry

/-- Halbeisen 10.S.ellentuck_base_intersections. A nonempty finite intersection of members of the basic
family `ℬ` is again a member of `ℬ`. The family is indexed by `Fin (n + 1)`, so it is nonempty, and the
intersection is assumed nonempty, the book's "non-empty" (the empty set is never in `ℬ`). -/
theorem basicFamily_finite_inter_mem (n : ℕ) (B : Fin (n + 1) → Set (Set ℕ))
    (hB : ∀ i, B i ∈ basicFamily) (hne : (⋂ i, B i).Nonempty) :
    ⋂ i, B i ∈ basicFamily := by
  sorry

end Halbeisen
