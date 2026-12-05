/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ultrafilter_positive_fixed: positive sets of an ultrafilter

The item states that for an ultrafilter `U` on `ω` the positive sets `U⁺` coincide with `U` itself. Here
`U` is an `Ultrafilter ℕ`, and `positiveSets` is the glossary notion `F⁺` for a `Filter ℕ`, applied to the
underlying filter of `U`; the book's `U ⊆ 𝒫(ω)` is the type of `U`. The claim is stated for every ultrafilter,
as the book does here, and does not need the book's standing condition `F ⊆ [ω]^ω` on filters (the item
applies to arbitrary subsets of `𝒫(ω)`), so that condition is not restored. The statement is an immediate
consequence of the book's description of `F⁺` as the union of the ultrafilters containing `F`, and the proof
reduces to the complement property of ultrafilters.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.ultrafilter_positive_fixed. For an ultrafilter `U` on `ω`, a set is positive for `U`
exactly when it belongs to `U`, so the positive sets of `U` are `U`. new. -/
theorem positiveSets_ultrafilter_eq (U : Ultrafilter ℕ) :
    positiveSets (U : Filter ℕ) = {x : Set ℕ | x ∈ U} := by
  ext x
  -- `x` is positive exactly when its complement is not in `U`; for an ultrafilter, the complement of a
  -- set is in `U` exactly when the set is not.
  have h : xᶜ ∈ U ↔ x ∉ U := Ultrafilter.compl_mem_iff_notMem
  change xᶜ ∉ (U : Filter ℕ) ↔ x ∈ U
  constructor
  · intro hc
    by_contra hx
    exact hc (h.2 hx)
  · intro hx hc
    exact (h.1 hc) hx

end Halbeisen
