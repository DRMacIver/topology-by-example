/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.5: the pseudo-intersection number under MA(σ-centred)

The item states that the restriction of Martin's Axiom to σ-centred posets, MA(σ-centred), implies
that the pseudo-intersection number 𝔭 equals the continuum 𝔠. The hypothesis is the glossary
predicate `MAProp` applied to the property `IsSigmaCentred`, which quantifies over nonempty posets in
`Type` and families of fewer than 𝔠 open dense sets. The pseudo-intersection number is the glossary
definition `pseudoIntersectionNumber`, a least cardinal taken over families in `[ω]^ω` with the
strong finite intersection property and no pseudo-intersection. The statement is the single equation
of the item; its proof is deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 14.5. If every σ-centred poset has the property that every family of fewer than 𝔠
open dense subsets admits a generic filter, then the pseudo-intersection number 𝔭 is 𝔠. -/
theorem pseudoIntersectionNumber_eq_continuum_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    pseudoIntersectionNumber = Cardinal.continuum.{0} := by
  sorry

end Halbeisen
