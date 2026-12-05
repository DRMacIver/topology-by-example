/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cardinality_equivalence: equality of cardinalities is an equivalence relation

The item remarks that, since a composite of bijections is a bijection, the relation of having the same
cardinality is an equivalence relation. The book defines this relation as the existence of a bijection,
so the statements here use `Nonempty (↥A ≃ ↥B)` directly (the glossary bridge `cardinality_equal_iff`
identifies it with `Cardinal.mk A = Cardinal.mk B`; stated through `Cardinal.mk` the claim would be
the reflexivity, symmetry and transitivity of equality and would lose the content of the remark).
The relation is stated on the subsets of a fixed type and on all types in the universe `u`, so that it
covers sets living in different types. The item is a single claim, with no deferred parts and no added
hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cardinality_equivalence. Being joined by a bijection (having the same cardinality) is
an equivalence relation on the subsets of a type. -/
theorem cardinality_equal_equivalence_sets {α : Type u} :
    Equivalence (fun A B : Set α => Nonempty (A ≃ B)) where
  refl A := ⟨Equiv.refl A⟩
  symm := fun ⟨e⟩ => ⟨e.symm⟩
  trans := fun ⟨e⟩ ⟨f⟩ => ⟨e.trans f⟩

/-- Halbeisen 3.S.cardinality_equivalence. Being joined by a bijection (having the same cardinality) is
an equivalence relation on types, so in particular on sets lying in different types. -/
theorem cardinality_equal_equivalence_types :
    Equivalence (fun α β : Type u => Nonempty (α ≃ β)) where
  refl α := ⟨Equiv.refl α⟩
  symm := fun ⟨e⟩ => ⟨e.symm⟩
  trans := fun ⟨e⟩ ⟨f⟩ => ⟨e.trans f⟩

end Halbeisen
