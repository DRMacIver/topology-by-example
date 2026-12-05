/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.kappa_omega_from_continuum: the power condition for a continuum of size kappa

An unnumbered remark in the text, made after the forcing constructions of the chapter: if the continuum is
a given cardinal `κ`, then `κ` must satisfy `κ ^ ℵ₀ = κ`, because the continuum absorbs countable powers
(`𝔠 ^ ℵ₀ = 𝔠`). The remark adds that this power condition is the only requirement on `κ` for forcing
the continuum to have size `κ`. Here `ω` as an exponent is `Cardinal.aleph0`, and `𝔠` is
`Cardinal.continuum`; both are cardinals in `Cardinal.{0}`. Mathlib's `Cardinal.continuum_power_aleph0`
is the counterpart of the absorption identity.

Formalized: the absorption identity `𝔠 ^ ℵ₀ = 𝔠`, and the necessity of the power condition, that
`𝔠 = κ` implies `κ ^ ℵ₀ = κ`. Not formalized (class DEFERRED_META): the sufficiency of the power
condition, namely that `κ ^ ℵ₀ = κ` makes it possible to force `𝔠 = κ`. That statement concerns a
forcing extension `V[G]` and is the content of Theorem 15.22, which is not part of this file. No
hypothesis is added to either statement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 15.S.kappa_omega_from_continuum. The continuum absorbs countable powers: the power of
`𝔠` to the countable cardinal `ℵ₀` is `𝔠` again. The book uses this as its reason for the remark
that follows. -/
theorem continuum_power_aleph0_eq :
    Cardinal.continuum.{0} ^ Cardinal.aleph0.{0} = Cardinal.continuum.{0} :=
  Cardinal.continuum_power_aleph0

/-- Halbeisen 15.S.kappa_omega_from_continuum. If the continuum is the cardinal `κ`, then `κ` satisfies
`κ ^ ℵ₀ = κ`. This is the necessary condition on `κ` recorded by the remark; its sufficiency is not
formalized here. -/
theorem power_aleph0_eq_of_continuum_eq (κ : Cardinal.{0}) (h : Cardinal.continuum.{0} = κ) :
    κ ^ Cardinal.aleph0.{0} = κ := by
  subst h
  exact Cardinal.continuum_power_aleph0

end Halbeisen
