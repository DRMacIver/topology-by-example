/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.5: the antisymmetric quotient of a forcing notion

The item passes from a forcing notion `P` to the quotient `P̃` by the equivalence relation
"`p ≤ q` and `q ≤ p`", ordered by the order induced from `P`. The Lean quotient is Mathlib's
`Antisymmetrization P (· ≤ ·)`, whose elements are `toAntisymmetrization (· ≤ ·) p`, and whose
partial order satisfies `toAntisymmetrization (· ≤ ·) p ≤ toAntisymmetrization (· ≤ ·) q` exactly when
`p ≤ q`, so the book's `≼` is Mathlib's order on the quotient. The three claims formalised are:
the quotient order is anti-symmetric; the quotient is a forcing notion when `P` is one; and the map
`p ↦ [p]` is a dense embedding from `P` to `P̃`, in the sense of the glossary's `IsDenseEmbedding`.
The standing hypothesis that `P` is a forcing notion is `IsForcingNotion P`, since the book opens the
item with "let `P` be a forcing notion"; it is not needed for anti-symmetry, but it is kept because the
item is stated for forcing notions. The book's further claim that `P̃` is equivalent to `P` is not
formalised: equivalence of forcing notions is defined through generic extensions of a ground model,
so it is a deferred meta-mathematical claim (class `DEFERRED_META`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 15.5. In the quotient of a forcing notion `P` by the relation "`p ≤ q` and `q ≤ p`",
the induced order is anti-symmetric: if `[p] ≼ [q]` and `[q] ≼ [p]` then `[p] = [q]`. The hypothesis
that `P` is a forcing notion is the standing one of the item. -/
theorem antisymmetrization_le_antisymm {P : Type u} [Preorder P] (_hP : IsForcingNotion P)
    (p q : P)
    (hpq : toAntisymmetrization (· ≤ ·) p ≤ toAntisymmetrization (· ≤ ·) q)
    (hqp : toAntisymmetrization (· ≤ ·) q ≤ toAntisymmetrization (· ≤ ·) p) :
    toAntisymmetrization (· ≤ ·) p = toAntisymmetrization (· ≤ ·) q :=
  le_antisymm hpq hqp

/-- Halbeisen 15.5. If `P` is a forcing notion, so is its quotient `P̃` by the relation
"`p ≤ q` and `q ≤ p`", with the induced order. -/
theorem isForcingNotion_antisymmetrization {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsForcingNotion (Antisymmetrization P (· ≤ ·)) := by
  obtain ⟨⟨p₀, hp₀⟩, hext⟩ := hP
  refine ⟨⟨toAntisymmetrization (· ≤ ·) p₀, ?_⟩, ?_⟩
  · intro x
    obtain ⟨a, rfl⟩ : ∃ a, toAntisymmetrization (· ≤ ·) a = x :=
      ⟨ofAntisymmetrization (· ≤ ·) x, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) x⟩
    exact toAntisymmetrization_le_toAntisymmetrization_iff.mpr (hp₀ a)
  · intro x
    obtain ⟨a, rfl⟩ : ∃ a, toAntisymmetrization (· ≤ ·) a = x :=
      ⟨ofAntisymmetrization (· ≤ ·) x, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) x⟩
    obtain ⟨q₁, q₂, h₁, h₂, hinc⟩ := hext a
    refine ⟨toAntisymmetrization (· ≤ ·) q₁, toAntisymmetrization (· ≤ ·) q₂,
      toAntisymmetrization_le_toAntisymmetrization_iff.mpr h₁,
      toAntisymmetrization_le_toAntisymmetrization_iff.mpr h₂, ?_⟩
    rintro ⟨z, hz₁, hz₂⟩
    obtain ⟨r, rfl⟩ : ∃ r, toAntisymmetrization (· ≤ ·) r = z :=
      ⟨ofAntisymmetrization (· ≤ ·) z, toAntisymmetrization_ofAntisymmetrization (· ≤ ·) z⟩
    exact hinc ⟨r, toAntisymmetrization_le_toAntisymmetrization_iff.mp hz₁,
      toAntisymmetrization_le_toAntisymmetrization_iff.mp hz₂⟩

/-- Halbeisen 15.5. For a forcing notion `P`, the map `p ↦ [p]` from `P` to its quotient `P̃` is a
dense embedding: it preserves and reflects the order, and every element of the quotient lies above
the class of some condition. -/
theorem isDenseEmbedding_toAntisymmetrization {P : Type u} [Preorder P] (hP : IsForcingNotion P) :
    IsDenseEmbedding (toAntisymmetrization (α := P) (· ≤ ·)) := by
  have _standing : IsForcingNotion P := hP
  exact ⟨fun _ _ => toAntisymmetrization_le_toAntisymmetrization_iff.symm, fun q =>
    ⟨ofAntisymmetrization (· ≤ ·) q,
      le_of_eq (toAntisymmetrization_ofAntisymmetrization (· ≤ ·) q).symm⟩⟩

end Halbeisen
