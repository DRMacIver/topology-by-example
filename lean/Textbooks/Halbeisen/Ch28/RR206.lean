/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch28

/-!
# Halbeisen, Related Result 206: a unique P-point is a Ramsey ultrafilter

This file states the one claim of Related Result 206 that is made in ZFC, as a proposition with no proof
obligation. Its P-points and Ramsey ultrafilters are the glossary predicates `IsPPointUltrafilter` and
`IsRamseyUltrafilter` on `Ultrafilter ℕ`. The book's phrase "there is a unique P-point" is read as uniqueness
up to isomorphism, expressed by the glossary relation `IsomorphicUltrafilters`: the literal reading, with
exactly one P-point, is refutable in ZFC, since a P-point has many distinct permuted copies. The statement is
universal over the P-point in question, so the existence of a P-point is not asserted separately.

The consistency claims of the Related Result (that the model of Proposition 28.5 may contain P-points that are
not Ramsey, and that consistently there is a unique P-point up to isomorphism) are not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 206 (a unique P-point is Ramsey). Every P-point that is isomorphic to every
P-point is a Ramsey ultrafilter. -/
def RelatedResult.unique_pPoint_is_ramsey : Prop :=
  ∀ U : Ultrafilter ℕ, IsPPointUltrafilter U →
    (∀ V : Ultrafilter ℕ, IsPPointUltrafilter V → IsomorphicUltrafilters U V) →
      IsRamseyUltrafilter U

end Halbeisen
