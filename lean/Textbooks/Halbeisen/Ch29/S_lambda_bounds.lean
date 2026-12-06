/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.lambda_bounds: bounds on the cardinal λ(F) of a family of functions

The item bounds the cardinal `λ(F)` of a family `F` of functions in the Baire space. Two claims are
made. For every family `F ⊆ ω^ω`, `λ(F)` is at most `𝔠⁺`; the Lean states this for every
`F : Set (ℕ → ℕ)` with `Order.succ Cardinal.continuum` for `𝔠⁺`. For a family of size `𝔠`, `ℵ₁` is at
most `λ(F)`; the Lean states this with the hypothesis `Cardinal.mk ↥F = Cardinal.continuum` and
`Cardinal.aleph 1` for `ℵ₁`. The Lean `λ(F)` is the glossary's `lambdaF`, the least cardinal `κ` such
that every subfamily of `F` lying pointwise below a fixed function has size less than `κ`.

The book's proof of the second claim and its remarks on the first are not stated separately; only the
claims themselves are formalized. Nothing in the item is deferred. Both claims are proved from the
bridge lemmas of the Chapter 29 glossary, which carry the book's argument: the upper bound is immediate
from the definition, and the lower bound goes through the uncountable case, since a family of size `𝔠`
is not countable.

No degenerate-case hypothesis, reading choice or erratum is needed: the first claim holds for every
family, and the second is stated for the families of size `𝔠` that the book names.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.lambda_bounds. For every family `F` of functions in `ω^ω`, `λ(F)` is at most `𝔠⁺`. -/
theorem lambda_bound_upper_succ_continuum (F : Set (ℕ → ℕ)) :
    lambdaF F ≤ Order.succ Cardinal.continuum :=
  lambdaF_le_succ_continuum F

/-- Halbeisen 29.S.lambda_bounds. For every family `F` of functions in `ω^ω` of size `𝔠`, `ℵ₁` is at most
`λ(F)`. -/
theorem aleph_one_le_lambda_of_size_continuum {F : Set (ℕ → ℕ)}
    (hF : Cardinal.mk ↥F = Cardinal.continuum) :
    Cardinal.aleph 1 ≤ lambdaF F :=
  aleph_one_le_lambdaF_of_card hF

end Halbeisen
