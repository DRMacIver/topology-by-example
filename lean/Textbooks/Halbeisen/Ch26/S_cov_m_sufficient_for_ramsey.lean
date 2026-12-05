/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch14.RR108

/-!
# Halbeisen 26.S.cov_m_sufficient_for_ramsey: the meagre covering number as a sufficient condition

This item recalls how several earlier facts combine. The pseudo-intersection number equal to the continuum,
the continuum hypothesis and MA(countable) each give a Ramsey ultrafilter; the pseudo-intersection number is
at most the covering number of the meagre ideal; and MA(countable) is equivalent to the equality of that
covering number with the continuum, which is Related Result 108. The conclusion is that this equality is a
sufficient condition for a Ramsey ultrafilter. Each recalled fact is a separate statement here. Earlier
results are restated, with their proofs left to a later stage. Related Result 108 is an explicit hypothesis
of the statements that depend on it, since the book states it without proof. The book's question whether the
equality is also necessary is posed and not answered in this item, so it is not formalized.

Mathias forcing, with its model of ZFC in which `cov(M) < 𝔠` and a Ramsey ultrafilter exists, belongs to the
next item and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 11.8). If the pseudo-intersection
number is the continuum, then there is a Ramsey ultrafilter on `ω`. -/
theorem ramsey_exists_of_pseudoIntersectionNumber_eq_continuum
    (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. Under the continuum hypothesis there is a Ramsey ultrafilter
on `ω`. -/
theorem ramsey_exists_of_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 14.9). MA(countable) gives a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem ramsey_family_of_ma_countable
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v := by
  sorry

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Theorem 22.4). The pseudo-intersection number is at
most the covering number of the meagre ideal. -/
theorem pseudoIntersectionNumber_le_covMeagre' :
    pseudoIntersectionNumber ≤ covMeagre := by
  sorry

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Related Result 108, taken as a hypothesis). The
statement MA(countable) holds exactly when the covering number of the meagre ideal equals the continuum. -/
theorem ma_countable_iff_covMeagre_eq_continuum_of_related_result
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum) :
    MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} :=
  hRR

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. If the covering number of the meagre ideal equals the continuum,
then there is a Ramsey ultrafilter on `ω`. This uses Related Result 108, taken as a hypothesis. -/
theorem ramsey_exists_of_covMeagre_eq_continuum
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum)
    (hcov : covMeagre = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  sorry

end Halbeisen
