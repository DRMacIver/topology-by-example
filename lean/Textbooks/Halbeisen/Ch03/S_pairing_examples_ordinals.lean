/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.pairing_examples_ordinals: small explicit sets that are or are not ordinals

This item is an example, stated without a proof in the book. Three explicit pure sets, the empty set,
the set whose only member is the empty set, and the set with the empty set and that singleton as its
two members, are ordinals in the book's sense. A fourth explicit set, the set whose only member is the
singleton of the empty set, is not an ordinal. Each claim is stated about the named set (not about
some set with the property) and uses the glossary's notion of ordinal, which is Mathlib's
`ZFSet.IsOrdinal` (the glossary's `isOrdinal_iff` bridges it to the book's wording). The sets are
written with the usual `ZFSet` notation: `∅`, `{∅}`, `{∅, {∅}}` and `{{∅}}`.

No claim of this item is deferred, and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.pairing_examples_ordinals. The empty set is an ordinal. -/
theorem pairing_examples_empty_isOrdinal : (∅ : ZFSet.{u}).IsOrdinal := by
  exact ZFSet.isOrdinal_empty

/-- Halbeisen 3.S.pairing_examples_ordinals. The set whose only member is the empty set is an
ordinal. -/
theorem pairing_examples_singleton_empty_isOrdinal : ({∅} : ZFSet.{u}).IsOrdinal := by
  exact ZFSet.isOrdinal_succ ZFSet.isOrdinal_empty

/-- Halbeisen 3.S.pairing_examples_ordinals. The set with the empty set and the singleton of the
empty set as its two members is an ordinal. -/
theorem pairing_examples_pair_empty_singleton_isOrdinal :
    ({∅, {∅}} : ZFSet.{u}).IsOrdinal := by
  have h := ZFSet.isOrdinal_succ (pairing_examples_singleton_empty_isOrdinal)
  convert h using 1
  ext x
  simp [or_comm]

/-- Halbeisen 3.S.pairing_examples_ordinals. The set whose only member is the singleton of the empty
set is not an ordinal. -/
theorem pairing_examples_singleton_singleton_empty_not_isOrdinal :
    ¬ ({{∅}} : ZFSet.{u}).IsOrdinal := by
  intro h
  have hmem : ({∅} : ZFSet.{u}) ∈ ({{∅}} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  have hsub : ∅ ∈ ({{∅}} : ZFSet.{u}) := h.isTransitive {∅} hmem (ZFSet.mem_singleton.2 rfl)
  have e : (∅ : ZFSet.{u}) = {∅} := ZFSet.mem_singleton.1 hsub
  have key : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  rw [← e] at key
  exact ZFSet.notMem_empty _ key

end Halbeisen
