/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.separation_from_replacement: separation read off a replacement image

The item builds, for a predicate `ψ` on pure sets, the class function that sends a pure set `z` to the singleton
`{z}` when `ψ z` holds and to the empty set otherwise. It then observes that the union of the image of a set `x`
under this function is the subset of `x` cut out by `ψ`. The Lean statement is that set identity, with the
function written out as the local definition `separationSingletonFn`. Sets are the members of `ZFSet.{u}`,
predicates are arbitrary Lean predicates (the book's first-order formula `ψ` is read as an arbitrary predicate,
as in the chapter glossary), the image is `ZFSet.range` over the members of `x`, and the subset is `ZFSet.sep`.
The image is a set by the stronger form of Replacement, which holds in the glossary automatically, so the item
needs no further hypothesis.

The item is set level, since it is a claim about which pure sets are members of which. The degenerate case is
not an issue: an empty `x` gives an empty image and an empty union, matching the empty subset.

Not formalized: the claim that the Axiom Schema of Separation can be derived from the stronger form of
Replacement together with the Axiom of Union. That is a derivability claim about first-order theories, which
belongs to the deferred meta-theoretic part of this item.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

open scoped Classical in
-- LOCAL DEF
/-- The class function attached to a predicate: a pure set goes to its singleton when the predicate holds of it,
and to the empty set otherwise. -/
noncomputable def separationSingletonFn (ψ : ZFSet.{u} → Prop) (z : ZFSet.{u}) : ZFSet.{u} :=
  if ψ z then ({z} : ZFSet.{u}) else ∅

/-- Halbeisen 3.S.separation_from_replacement. For a predicate `ψ` and a pure set `x`, the union of the image of `x`
under the class function attached to `ψ` is the set of members of `x` satisfying `ψ`. -/
theorem sUnion_range_separationSingletonFn_eq_sep (ψ : ZFSet.{u} → Prop) (x : ZFSet.{u}) :
    ZFSet.sUnion (ZFSet.range (fun y : x => separationSingletonFn ψ y.1)) = ZFSet.sep ψ x := by
  -- An element of the union is an element of some image singleton `separationSingletonFn ψ i` with `i` a member
  -- of `x`; that singleton is nonempty only when `ψ i` holds, and then it equals `{i}`. Conversely a member
  -- `z` of `x` with `ψ z` is the element of the image coming from `z` itself.
  ext z
  simp only [ZFSet.mem_sUnion, ZFSet.mem_range, ZFSet.mem_sep]
  constructor
  · rintro ⟨w, ⟨i, rfl⟩, hz⟩
    unfold separationSingletonFn at hz
    split_ifs at hz with h
    · rw [ZFSet.mem_singleton] at hz
      subst hz
      exact ⟨i.2, h⟩
    · exact absurd hz (ZFSet.notMem_empty z)
  · rintro ⟨hx, hψ⟩
    refine ⟨separationSingletonFn ψ z, ⟨⟨z, hx⟩, rfl⟩, ?_⟩
    simp [separationSingletonFn, hψ]

end Halbeisen
