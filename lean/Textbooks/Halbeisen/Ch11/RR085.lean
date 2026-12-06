/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 85: the existence of P-points

This file states the claims of Related Result 85 about P-points. The first is Rudin's result: under the
continuum hypothesis P-points exist, and any two of them are carried onto each other by a homeomorphism of
the remainder `βω ∖ ω` onto itself. The second is that the continuum hypothesis gives Ramsey ultrafilters,
and that every Ramsey ultrafilter is a P-point. P-points are read as the ultrafilter notion
`IsPPointUltrafilter` of Chapter 11, applied to the points of `BetaOmegaRemainder`; this is a reading choice,
since the topological notion `IsPPointOfSpace` is the other candidate. The claim that the converse of the last
implication fails is not stated, because the book proves it only through a later result and the statement
depends on that result's hypotheses. The Shelah consistency results are relative consistency statements and
are not formalised. Nothing here is proved: the item is a Related Result.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 85 (Rudin). Under the continuum hypothesis, any two P-points of `βω ∖ ω`
are carried onto each other by a homeomorphism of `βω ∖ ω` onto itself. Not proved here. -/
def RelatedResult.rudin_pPoints_homeomorphic : Prop :=
  CH → ∀ U V : BetaOmegaRemainder, IsPPointUltrafilter U.1 → IsPPointUltrafilter V.1 →
    ∃ h : BetaOmegaRemainder ≃ₜ BetaOmegaRemainder, h U = V

/-- Halbeisen, Related Result 85 (Rudin). Under the continuum hypothesis there exists a P-point.
Not proved here. -/
def RelatedResult.ch_implies_pPoint_exists : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U

/-- Halbeisen, Related Result 85. Under the continuum hypothesis there exists a Ramsey ultrafilter.
Not proved here. -/
def RelatedResult.ch_implies_ramsey_ultrafilter_exists : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 85. Every Ramsey ultrafilter is a P-point. Not proved here. -/
def RelatedResult.ramsey_ultrafilter_is_pPoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsRamseyUltrafilter U → IsPPointUltrafilter U

end Halbeisen
