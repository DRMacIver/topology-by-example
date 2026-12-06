/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 81: Weakly Ramsey ultrafilters

This file states two of the claims made by the Related Result: the inclusion of the Ramsey ultrafilters among the
weakly Ramsey ones, and the fact that weakly Ramsey ultrafilters are P-points. Both are stated for the glossary notions `IsRamseyUltrafilter`,
`IsWeaklyRamseyUltrafilter` and `IsPPointUltrafilter`, and neither is proved here. The Related Result also asserts
two separation claims, each consistent with ZFC (a weakly Ramsey ultrafilter that is not Ramsey, and a P-point that
is not weakly Ramsey). Consistency is a claim about models of set theory, so these are not stated in Lean (a
deferred part of the item).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 81. Every Ramsey ultrafilter is weakly Ramsey. -/
def RelatedResult.ramsey_ultrafilter_is_weakly_ramsey : Prop :=
  ∀ U : Ultrafilter ℕ, IsRamseyUltrafilter U → IsWeaklyRamseyUltrafilter U

/-- Halbeisen, Related Result 81. Every weakly Ramsey ultrafilter is a P-point. -/
def RelatedResult.weakly_ramsey_ultrafilter_is_ppoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsWeaklyRamseyUltrafilter U → IsPPointUltrafilter U

end Halbeisen
