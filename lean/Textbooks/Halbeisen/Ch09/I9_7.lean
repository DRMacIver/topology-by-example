/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.7: the reaping number is at most the ultrafilter number

The item states that the reaping number `𝔯` is at most the ultrafilter number `𝔲`. Both cardinal
characteristics are the least cardinalities of families with their property, as given by the chapter
glossary (`reapingNumber` and `ultrafilterNumber`), so the claim is that a base for a non-principal
ultrafilter of least cardinality is a reaping family, which yields the inequality.

The proof follows the book. A base `F` of a non-principal ultrafilter `U` is a reaping family: suppose an
infinite set `x` splits every member of `F`. Either `x` or its complement belongs to `U`. If `x ∈ U`, some
member of `F` lies inside `x`, so it cannot be split by `x`, since its difference with `x` is empty. If
`ω \ x ∈ U`, some member of `F` lies inside `ω \ x`, so it is disjoint from `x` and cannot be split either.
Both cases are contradictions. The inequality then follows from a witness of minimal cardinality.

No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A base `F` for a non-principal ultrafilter is a reaping family: no infinite set splits all of its
members. The argument is the book's, read through the base property of `F`. -/
private theorem isReapingFamily_of_isBase {F : Set (Set ℕ)} {U : Ultrafilter ℕ}
    (hF : IsBaseForNonprincipalUltrafilter F U) : IsReapingFamily F := by
  obtain ⟨hFsub, -, hbase⟩ := hF
  refine ⟨hFsub, ?_⟩
  rintro ⟨x, hx, hsplit⟩
  rcases U.mem_or_compl_mem x with hxU | hxcU
  · -- `x ∈ U`: the base has a member `y ⊆ x`, which `x` cannot split.
    have hmem : x ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ z ∈ F, z ⊆ y} := by
      rw [hbase]
      exact hxU
    obtain ⟨-, y, hyF, hyx⟩ := hmem
    have hdiff : (y \ x).Infinite := (hsplit y hyF).2
    rw [Set.sdiff_eq_empty.2 hyx] at hdiff
    exact hdiff Set.finite_empty
  · -- `ω \ x ∈ U`: the base has a member `y ⊆ ω \ x`, which is disjoint from `x`.
    have hmem : xᶜ ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ z ∈ F, z ⊆ y} := by
      rw [hbase]
      exact hxcU
    obtain ⟨-, y, hyF, hyx⟩ := hmem
    have hinter : (y ∩ x).Infinite := (hsplit y hyF).1
    have hdisj : Disjoint y x := Set.disjoint_left.2 fun n hny hnx => hyx hny hnx
    rw [Set.disjoint_iff_inter_eq_empty.1 hdisj] at hinter
    exact hinter Set.finite_empty

/-- Halbeisen 9.7. The reaping number is at most the ultrafilter number. -/
theorem reapingNumber_le_ultrafilterNumber : reapingNumber ≤ ultrafilterNumber := by
  obtain ⟨F, U, hF, hcard⟩ := ultrafilterNumber_exists_witness
  calc reapingNumber ≤ Cardinal.mk F := reapingNumber_le_of_witness (isReapingFamily_of_isBase hF)
    _ = ultrafilterNumber := hcard

end Halbeisen
