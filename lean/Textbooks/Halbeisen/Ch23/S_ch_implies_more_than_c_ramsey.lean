/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23
import Halbeisen.Ch14.I14_9
import Halbeisen.Ch14.S_ch_implies_ma

/-!
# Halbeisen 23.S.ch_implies_more_than_c_ramsey: CH gives more than 𝔠 Ramsey ultrafilters

The item is part of the opening remark of the chapter on Sacks forcing, recalling an earlier result
on Ramsey ultrafilters. It says that the continuum hypothesis implies that there are strictly more
Ramsey ultrafilters on `ω` than the continuum 𝔠 has elements. The Lean statement reads this
literally: the cardinality of the type of Ramsey ultrafilters on `ℕ` (the glossary predicate
`IsRamseyUltrafilter`, which includes freeness) strictly exceeds `Cardinal.continuum`, under the
glossary predicate `CH` as an explicit hypothesis. The set is written as the subtype
`{U : Ultrafilter ℕ // IsRamseyUltrafilter U}`, so the cardinal is `Cardinal.mk` at universe `0`.

The claim is a consequence of three earlier results: the family of `2 ^ 𝔠` pairwise non-isomorphic
Ramsey ultrafilters obtained from Martin's Axiom for countable posets (item 14.9), the implication
from the continuum hypothesis to Martin's Axiom (item 14.S.ch_implies_ma), and Cantor's theorem
`𝔠 < 2 ^ 𝔠`. Under the continuum hypothesis, every family of fewer than `𝔠` dense sets is countable,
so the countable-poset form of Martin's Axiom is available. No degenerate-case hypothesis is added,
and no cited or unproved proposition is taken as a hypothesis.

Nothing in the item is deferred. The book's proof is omitted as obvious and is not formalized in
this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.S.ch_implies_more_than_c_ramsey. The continuum hypothesis implies that the Ramsey
ultrafilters on `ω` form a collection with strictly more than `𝔠` members. -/
theorem ch_implies_more_than_c_ramsey_ultrafilters (hCH : CH) :
    Cardinal.continuum.{0} < Cardinal.mk {U : Ultrafilter ℕ // IsRamseyUltrafilter U} := by
  -- Under CH, every family of fewer than `𝔠` sets has at most `ℵ₀` members, so MA(countable) holds.
  have hMA : MAProp (fun (P : Type) [Preorder P] => Countable P) := by
    intro P _ _ hP D hD hlt
    have hccc : CCC P := fun A _ => by
      have : Countable P := hP
      exact Set.to_countable A
    have hle : Cardinal.mk D ≤ Cardinal.aleph0.{0} :=
      (lt_continuum_iff_le_aleph0_of_ch hCH _).mp hlt
    exact maκ_aleph0 P hccc D hD hle
  obtain ⟨U, hRam, hcard, -⟩ := exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA
  have h2 : Cardinal.continuum.{0} < (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} :=
    Cardinal.cantor _
  have hle : Cardinal.mk U ≤ Cardinal.mk {V : Ultrafilter ℕ // IsRamseyUltrafilter V} := by
    refine Cardinal.mk_le_of_injective (f := fun u : U => (⟨u.1, hRam u.1 u.2⟩ :
      {V : Ultrafilter ℕ // IsRamseyUltrafilter V})) ?_
    intro a b hab
    have h : a.1 = b.1 := congrArg (fun x : {V : Ultrafilter ℕ // IsRamseyUltrafilter V} => x.1) hab
    exact Subtype.ext h
  rw [← hcard] at h2
  exact lt_of_lt_of_le h2 hle

end Halbeisen
