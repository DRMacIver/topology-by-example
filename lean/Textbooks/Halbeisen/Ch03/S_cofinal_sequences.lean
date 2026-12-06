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

/-- The values of `β` below the cofinality are below the limit. -/
private theorem cofinal_val_lt {lim : Ordinal.{u}} {β : Ordinal.{u} → Ordinal.{u}}
    (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) {ξ : Ordinal.{u}}
    (hξ : ξ < (Ordinal.cof lim).ord) : β ξ < lim :=
  Set.mem_Iio.1 (hβ.1 (Set.mem_image_of_mem β (Set.mem_Iio.2 hξ)))

/-- The image of `β` below an index `ν` below the cofinality is bounded by the limit. -/
private theorem running_bddAbove {lim : Ordinal.{u}} {β : Ordinal.{u} → Ordinal.{u}}
    (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) {ν : Ordinal.{u}}
    (hν : ν < (Ordinal.cof lim).ord) : BddAbove (β '' Set.Iio ν) :=
  ⟨lim, fun _ hx => by
    obtain ⟨ξ, hξ, rfl⟩ := hx
    exact (cofinal_val_lt hβ (lt_trans (Set.mem_Iio.1 hξ) hν)).le⟩

/-- Halbeisen 3.S.cofinal_sequences. For an infinite limit ordinal, a family whose values below the
cofinality form a cofinal set in the limit has running suprema below the limit at every index below the
cofinality. -/
theorem cofinalRunningSup_lt_of_mem {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord) :
    cofinalRunningSup β ν < lim := by
  -- The bound only uses the cardinality of the index set; the hypothesis `hlim` is not needed here.
  have _ := hlim
  unfold cofinalRunningSup
  have hν' : ν < (Ordinal.cof lim).ord := Set.mem_Iio.1 hν
  have hcard : ν.card < Ordinal.cof lim := Cardinal.lt_ord.1 hν'
  have hcount : Cardinal.mk (β '' Set.Iio ν) < Cardinal.lift.{u + 1} (Ordinal.cof lim) := by
    calc Cardinal.mk (β '' Set.Iio ν) ≤ Cardinal.mk (Set.Iio ν) := Cardinal.mk_image_le
      _ = Cardinal.lift.{u + 1} ν.card := Ordinal.cardinalMk_Iio ν
      _ < Cardinal.lift.{u + 1} (Ordinal.cof lim) := Cardinal.lift_lt.2 hcard
  apply Ordinal.sSup_lt_of_lt_cof
  · rw [← Ordinal.lift_cof]
    exact hcount
  · rintro _ ⟨ξ, hξ, rfl⟩
    exact cofinal_val_lt hβ (lt_trans (Set.mem_Iio.1 hξ) hν')

/-- Halbeisen 3.S.cofinal_sequences. The running suprema form an increasing sequence, not necessarily
strictly, along the indices below the cofinality. -/
theorem cofinalRunningSup_monotone {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim)
    {ν ν' : Ordinal.{u}} (hν : ν ∈ Set.Iio (Ordinal.cof lim).ord)
    (hν' : ν' ∈ Set.Iio (Ordinal.cof lim).ord) (hle : ν ≤ ν') :
    cofinalRunningSup β ν ≤ cofinalRunningSup β ν' := by
  -- Monotonicity only uses the inclusion of the index sets, so `hlim` and `hν` are not needed.
  have _ := hlim
  have _ := hν
  unfold cofinalRunningSup
  refine csSup_le' ?_
  rintro _ ⟨ξ, hξ, rfl⟩
  exact le_csSup (running_bddAbove hβ (Set.mem_Iio.1 hν')) ⟨ξ, Set.mem_Iio.2
    (lt_of_lt_of_le (Set.mem_Iio.1 hξ) hle), rfl⟩

/-- Halbeisen 3.S.cofinal_sequences. The union of the running suprema over the indices below the
cofinality is the infinite limit ordinal itself. -/
theorem cofinalRunningSup_sSup_eq {lim : Ordinal.{u}} (hlim : Order.IsSuccLimit lim)
    {β : Ordinal.{u} → Ordinal.{u}} (hβ : IsCofinalIn (β '' Set.Iio (Ordinal.cof lim).ord) lim) :
    sSup (cofinalRunningSup β '' Set.Iio (Ordinal.cof lim).ord) = lim := by
  have hκ : Order.IsSuccLimit (Ordinal.cof lim).ord :=
    Cardinal.isSuccLimit_ord (Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 hlim))
  apply le_antisymm
  · refine csSup_le' ?_
    rintro _ ⟨ν, hν, rfl⟩
    exact (cofinalRunningSup_lt_of_mem hlim hβ hν).le
  · refine (le_of_eq hβ.2.symm).trans ?_
    refine csSup_le' ?_
    rintro _ ⟨ξ, hξ, rfl⟩
    have hsucc : Order.succ ξ ∈ Set.Iio (Ordinal.cof lim).ord :=
      Set.mem_Iio.2 (hκ.succ_lt (Set.mem_Iio.1 hξ))
    refine le_trans ?_ (le_csSup ?_ ⟨Order.succ ξ, hsucc, rfl⟩)
    · unfold cofinalRunningSup
      exact le_csSup (running_bddAbove hβ (Set.mem_Iio.1 hsucc))
        ⟨ξ, Set.mem_Iio.2 (Order.lt_succ ξ), rfl⟩
    · refine ⟨lim, fun _ hx => ?_⟩
      obtain ⟨ν, hν, rfl⟩ := hx
      exact (cofinalRunningSup_lt_of_mem hlim hβ hν).le

end Halbeisen
