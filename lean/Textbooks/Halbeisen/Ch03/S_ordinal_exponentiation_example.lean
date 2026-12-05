/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.ordinal_exponentiation_example: the ordinal power of two to the power omega

This item is an example, stated without a proof in the book. It records that raising the ordinal two to the
ordinal omega, using ordinal exponentiation, gives omega again. The statement is about Mathlib's
`Ordinal.{u}`, with `ω` as `Ordinal.omega0` and the power as Mathlib's `^`. This is the type level of the
chapter (no sets are inspected). The example is stated about the named ordinals `2` and `ω`.

The book's second sentence is a remark that this power must not be confused with cardinal exponentiation,
which the book defines later; it asserts nothing that can be stated here, so it is not formalized as a
claim. No claim of this item is deferred.

Convention: the book's exponentiation is defined by recursion, and Mathlib's `^` agrees with it for a
non-zero base. The base here is `2`, which is non-zero, so the statement is the book's claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.ordinal_exponentiation_example. Raising the ordinal two to the power omega, in the sense
of ordinal exponentiation, gives omega. -/
theorem ordinal_two_pow_omega : (2 : Ordinal.{u}) ^ Ordinal.omega0.{u} = Ordinal.omega0.{u} :=
  Ordinal.opow_omega0 one_lt_two (Ordinal.ofNat_lt_omega0 2)

end Halbeisen
