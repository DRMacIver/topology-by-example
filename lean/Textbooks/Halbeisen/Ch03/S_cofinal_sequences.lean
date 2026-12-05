/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cofinal_sequences: running suprema of a cofinal family

Let `lim` be an infinite limit ordinal, and let `β` be a family of ordinals indexed by the ordinals below the
cofinality of `lim`, whose range is cofinal in `lim`. For each index `ν` below the cofinality, the running
supremum of the family up to `ν` is below `lim`; these suprema form a monotone sequence of length `cf(lim)`
whose supremum is `lim`. So cofinal sets of ordinals can be replaced by cofinal sequences.

Conventions. The cofinality `cf(lim)` is Mathlib's `Ordinal.cof lim`, a cardinal, and the index set
`ξ ∈ cf(lim)` is the initial ordinal `(Ordinal.cof lim).ord`. The union of a set of ordinals is its supremum,
written `sSup`, as in the glossary notion `IsCofinalIn`. The book's standing assumption that `lim` is an
infinite limit ordinal is the hypothesis `Order.IsSuccLimit lim`, which implies that `lim` is infinite. The
family `β` is total on the ordinals, and only its values below the cofinality matter. The running supremum
is the local definition `cofinalRunningSup`. Nothing here is formalized from the book's "notice that"
remarks beyond the claims listed in the theorems below.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen 3.S.cofinal_sequences (local). The running supremum of a family `β` up to `ν`, the union
of the values `β ξ` for `ξ < ν`. -/
noncomputable def cofinalRunningSup (β : Ordinal.{u} → Ordinal.{u}) (ν : Ordinal.{u}) : Ordinal.{u} :=
  sSup (β '' Set.Iio ν)

/-- Halbeisen 3.S.cofinal_sequences. For an infinite limit ordinal, a family whose values below the
cofinality form a cofinal set in the limit has running suprema below the limit at every index below the
cofinality. -/
theorem cofinalRunningSup_lt_of_mem {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord) :
    cofinalRunningSup β ν < lim := by
  sorry

/-- Halbeisen 3.S.cofinal_sequences. The running suprema form an increasing sequence, not necessarily
strictly, along the indices below the cofinality. -/
theorem cofinalRunningSup_monotone {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν ν' : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord)
    (hν' : ν' ∈ Set.Iio (Ordinal.cof lim).ord) (hle : ν ≤ ν') :
    cofinalRunningSup β ν ≤ cofinalRunningSup β ν' := by
  sorry

/-- Halbeisen 3.S.cofinal_sequences. The union of the running suprema over the indices below the
cofinality is the infinite limit ordinal itself. -/
theorem cofinalRunningSup_sSup_eq {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) :
    sSup (cofinalRunningSup β '' Set.Iio (Ordinal.cof lim).ord) = lim := by
  sorry

end Halbeisen
