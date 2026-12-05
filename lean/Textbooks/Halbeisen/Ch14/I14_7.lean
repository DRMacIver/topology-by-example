/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.7: consequences of MA(σ-centred) for powers of the continuum

The item assumes MA(σ-centred), the instance of MA(PP) for the property of being σ-centred. Under that
assumption it claims two things: for every infinite cardinal κ below the continuum, the power 2^κ equals
the continuum; and, as a consequence, the continuum is a regular cardinal. The two claims are stated as
separate theorems, each under the same hypothesis. Cardinals are those of universe `0`, and "infinite"
means at least `ℵ₀`. The proofs are deferred to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 14.7. Assuming MA(σ-centred), every infinite cardinal `κ` below the continuum satisfies
`2^κ = 𝔠`. -/
theorem two_pow_eq_continuum_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    (κ : Cardinal.{0}) (hκ : Cardinal.aleph0 ≤ κ) (hlt : κ < Cardinal.continuum.{0}) :
    (2 : Cardinal.{0}) ^ κ = Cardinal.continuum.{0} := by
  sorry

/-- Halbeisen 14.7 (consequence). Assuming MA(σ-centred), the continuum is a regular cardinal. -/
theorem continuum_isRegular_of_maSigmaCentred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    IsRegularCardinal Cardinal.continuum.{0} := by
  sorry

end Halbeisen
