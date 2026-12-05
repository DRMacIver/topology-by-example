/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.boolean_order_facts: the Boolean order

The item asks the reader to check that the order `u ≤ v` of a Boolean algebra, defined by `u - v = 0`, is a
partial ordering, and that it can be read off from the Boolean sum and product: `u ≤ v` holds exactly when
`u + v = v`, and exactly when `u · v = u`. In the Lean rendering the book's order is the glossary relation
`booleanLe` (the Boolean difference `u \ v` is the bottom element), the book's sum and product are Mathlib's `⊔`
and `⊓`, and the statements are about an arbitrary `BooleanAlgebra B`. Each equivalence is its own theorem.

The book's remark that `[φ] ≤ [ψ]` is equivalent to `⊢ φ → ψ` in the Lindenbaum algebra is a deferred meta claim
(class DEFERRED_META): it relates the order to the provability relation of a formal proof system, so it is not
formalized here. No degenerate-case hypothesis is needed, and no notion of the item is dropped. The book leaves
these verifications to the reader, so no proof is given in the book and the statements carry no hypothesis. Each
proof transfers the glossary bridge `booleanLe_iff_le` to Mathlib's order on the Boolean algebra and then applies
Mathlib's lattice lemmas `sup_eq_right` and `inf_eq_left`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_order_facts. The Boolean order on a Boolean algebra is a partial ordering. -/
theorem booleanLe_isPartialOrder (B : Type u) [BooleanAlgebra B] : IsPartialOrder B booleanLe := by
  have h : (booleanLe : B → B → Prop) = (· ≤ ·) :=
    funext fun u => funext fun v => propext (booleanLe_iff_le u v)
  rw [h]
  infer_instance

/-- Halbeisen 6.S.boolean_order_facts. In a Boolean algebra, `u ≤ v` holds exactly when the Boolean sum
`u + v` equals `v`. -/
theorem booleanLe_iff_sup_eq_right {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u v ↔ u ⊔ v = v := by
  rw [booleanLe_iff_le]
  exact sup_eq_right.symm

/-- Halbeisen 6.S.boolean_order_facts. In a Boolean algebra, `u ≤ v` holds exactly when the Boolean product
`u · v` equals `u`. -/
theorem booleanLe_iff_inf_eq_left {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u v ↔ u ⊓ v = u := by
  rw [booleanLe_iff_le]
  exact inf_eq_left.symm

end Halbeisen
