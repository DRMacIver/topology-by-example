/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.schur_mod_p: Schur's solvability result for the Fermat equation modulo primes

This item records, without proof, a result attributed to Schur in the notes to the chapter: for each
natural number `m`, the equation `x ^ m + y ^ m = z ^ m` has a solution in the integers modulo `p` with `x`, `y`, `z` all
non-zero, for all sufficiently large primes `p`. The book gives no proof and cites the literature. The
statement is formalized as a `Prop`-valued definition, with `ZMod p` for the integers modulo `p`.

A "non-zero solution" is read, as is usual for Fermat-type equations, as one in which none of `x`, `y`, `z`
is zero. The weaker reading `(x, y, z) ≠ (0, 0, 0)` would make the statement trivial, since `(0, 1, 1)`
is always a solution.

Degenerate case (S3): for `m = 0` the equation reads `1 + 1 = 1` in every `ZMod p`, which is false, so
the literal statement fails for `m = 0`. The item plainly concerns positive exponents, so the formalization
adds the hypothesis `0 < m`. This is the only addition to the book's statement.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 4.S.schur_mod_p (cited, not proved in the book). For every positive natural number `m`
there is a bound `N` such that for every prime `p ≥ N` the equation `x ^ m + y ^ m = z ^ m` has a solution
`(x, y, z)` in `ZMod p` with `x`, `y` and `z` all non-zero. The degenerate case `m = 0` is excluded (see the module
docstring). -/
def Cited.schur_mod_p_nontrivial_solution : Prop :=
  ∀ m : ℕ, 0 < m → ∃ N : ℕ, ∀ p : ℕ, p.Prime → N ≤ p →
    ∃ x y z : ZMod p, x ≠ 0 ∧ y ≠ 0 ∧ z ≠ 0 ∧ x ^ m + y ^ m = z ^ m

end Halbeisen
