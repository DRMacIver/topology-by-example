/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 83: the existence of Q-points

This file records the claims of the Related Result about Q-points and P-points. The first claim says that if the
dominating number is the first uncountable cardinal, then a Q-point exists; the book attributes it to Mathias.
The second says that if the pseudo-intersection number equals the continuum, then Ramsey ultrafilters exist, and
hence P-points and Q-points exist; the book recalls this from its Proposition 11.8. The third says that if P-points
exist but Q-points do not, then the dominating number is strictly larger than the first uncountable cardinal. Each
notion is a glossary notion: the ultrafilters are `Ultrafilter ℕ`, the cardinals are `dominatingNumber` and
`pseudoIntersectionNumber`, and the continuum is `Cardinal.continuum`. Each claim is a Related Result, so it is
stated as a proposition and not proved here.

The Related Result also says that the existence of Q-points is consistent with a dominating number above the first
uncountable cardinal. That is a consistency statement and is recorded as a deferred part, not stated.

No degenerate-case hypothesis is needed and no hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 83. If the dominating number is the first uncountable cardinal, then there is a
Q-point. -/
def RelatedResult.qPoint_of_dominatingNumber_eq_aleph_one : Prop :=
  dominatingNumber = Cardinal.aleph.{0} 1 → ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U

/-- Halbeisen, Related Result 83. If the pseudo-intersection number equals the continuum, then there is a Ramsey
ultrafilter. -/
def RelatedResult.ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 83. If the pseudo-intersection number equals the continuum, then there are both a
P-point and a Q-point. -/
def RelatedResult.pPoint_and_qPoint_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum →
    (∃ U : Ultrafilter ℕ, IsPPointUltrafilter U) ∧ ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U

/-- Halbeisen, Related Result 83. If there is a P-point but no Q-point, then the dominating number is strictly
larger than the first uncountable cardinal. -/
def RelatedResult.aleph_one_lt_dominatingNumber_of_pPoint_and_no_qPoint : Prop :=
  (∃ U : Ultrafilter ℕ, IsPPointUltrafilter U) → (¬ ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U) →
    Cardinal.aleph.{0} 1 < dominatingNumber

end Halbeisen
