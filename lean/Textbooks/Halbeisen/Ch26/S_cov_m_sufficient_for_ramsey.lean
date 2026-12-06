/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch14.RR108
import Halbeisen.Ch11.S_ch_implies_ramsey
import Halbeisen.Ch14.I14_9
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch22.I22_4
import Halbeisen.Ch09.I9_0

/-!
# Halbeisen 26.S.cov_m_sufficient_for_ramsey: the meagre covering number as a sufficient condition

This item recalls how several earlier facts combine. The pseudo-intersection number equal to the continuum,
the continuum hypothesis and MA(countable) each give a Ramsey ultrafilter; the pseudo-intersection number is
at most the covering number of the meagre ideal; and MA(countable) is equivalent to the equality of that
covering number with the continuum, which is Related Result 108. The conclusion is that this equality is a
sufficient condition for a Ramsey ultrafilter. Each recalled fact is a separate statement here. The
Ramsey-ultrafilter facts are obtained from the earlier chapters' proofs (Chapter 11 and Chapter 14), and the
Related Result is a hypothesis. The bound of the pseudo-intersection number by the covering number is Theorem 22.4,
imported from its own file rather than proved again here. Related Result 108 is an explicit hypothesis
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
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum hp

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. Under the continuum hypothesis there is a Ramsey ultrafilter
on `ω`. -/
theorem ramsey_exists_of_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_CH hCH

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 14.9). MA(countable) gives a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem ramsey_family_of_ma_countable
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v :=
  exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA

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
  have hMA : MAProp (fun (P : Type) [Preorder P] => Countable P) :=
    (show MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} from hRR).2
      hcov
  obtain ⟨U, hU, hcard, -⟩ := exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA
  have hne : U.Nonempty := by
    rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, hcard]
    exact Cardinal.power_ne_zero _ two_ne_zero
  obtain ⟨u, hu⟩ := hne
  exact ⟨u, hU u hu⟩

end Halbeisen
