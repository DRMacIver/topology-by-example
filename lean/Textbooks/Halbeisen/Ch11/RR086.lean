/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 86: simple P_κ-points

This file records the single formal claim made by the item: a simple P_κ-point always satisfies the P-point
property, so the first kind of point is a special case of the second. The notion of a simple P_κ-point is the glossary definition `IsSimplePKappaPoint`, which already requires
the cardinal to be regular and uncountable, and P-points are the glossary notion `IsPPointUltrafilter`. The claim
is stated and not proved here, as the book states it without proof.

Three parts of the Related Result are not stated. The conjecture that a simple P_{ω₁}-point and a P_{ω₂}-point can
exist together consistently with ZFC is an open conjecture about consistency, so it is recorded as a deferred part.
The remark on weak P-points and on other points of the remainder of βω is a pointer to the literature, and is not
formalised either.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 86. Whenever a free ultrafilter `U` is a simple `P_κ`-point for some cardinal `κ`,
then `U` is a P-point. The regularity and uncountability of `κ` are carried by `IsSimplePKappaPoint`, so the
claim quantifies over all cardinals `κ` and all ultrafilters `U` that satisfy that glossary definition. -/
def RelatedResult.simple_p_kappa_point_is_p_point : Prop :=
  ∀ (κ : Cardinal.{0}) (U : Ultrafilter ℕ), IsSimplePKappaPoint κ U → IsPPointUltrafilter U

end Halbeisen
