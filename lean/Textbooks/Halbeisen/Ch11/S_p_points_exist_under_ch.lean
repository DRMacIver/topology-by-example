/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.p_points_exist_under_ch: P-points exist under the continuum hypothesis

The item is a remark that the existence of P-points on `ω` follows from the continuum hypothesis, through the
book's Theorem 11.15 (the characterisation of the equality of the dominating number with the continuum). The
single claim is stated as one theorem, with the glossary's `CH` as its hypothesis and the glossary's
`IsPPointUltrafilter` for the P-point notion, which the chapter uses for its ultrafilter P-points. The proof, which
goes through Theorem 11.15 and the consequence of the continuum hypothesis for the dominating number, is pending in
this formalization. The historical attributions in the item (to Ketonen for the route through Theorem 11.15, and to
Rudin for the result under the continuum hypothesis) and the cross-reference to a later proposition are not
formalized, since they are not mathematical claims of the item. Nothing of the item is deferred. No hypothesis is
added to the book's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.p_points_exist_under_ch. Under the continuum hypothesis there is a P-point on `ω`. -/
theorem exists_isPPointUltrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U := by
  sorry

end Halbeisen
