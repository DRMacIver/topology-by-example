/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 14: Goodstein sequences

The Related Result introduces hereditary base `n` representations and Goodstein sequences, and records Goodstein's
theorem: every Goodstein sequence reaches zero. Natural numbers are Lean's `ℕ`. The hereditary base `b` representation
of `m` is rendered by the recursive function `hereditaryBump b c m`, which rewrites each base-`b` digit of `m`, and
recursively each exponent, using base `c` instead; with `c = b + 1` this is the book's replacement of `n` by `n + 1`.
The Goodstein step `goodsteinStep n m` subtracts one from that value, and `goodsteinSeq m k` is the sequence
`m₀, m₁, …` with `m₀ = m` and `m_{k+1} = G_{k+2}(m_k)`. The book's convention `G_n(0) = 0` holds automatically,
since the bump of `0` is `0`. The theorem is stated for every `m : ℕ`; the book's positive integers are a subset of
this, and `m = 0` is trivial.

The worked examples about `m = 265` are stated about the named objects: the hereditary base `2` representation,
the first Goodstein steps `265₁, …, 265₆`, and the ordinal `α₃(265)`, which replaces each base-`5` digit by `ω`
(`omegaBump`). The book's argument that the sequence is eventually zero, via a strictly decreasing sequence of
ordinals, is left to the reader and is only sketched. The remark that Goodstein's theorem is not provable in Peano
Arithmetic is a metamathematical claim about provability and is not formalised here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 14 (auxiliary). The value obtained from the hereditary base `b` representation of `m`
by replacing the base `b` with `c`, both in the digits of `m` and recursively in the exponents. The sum runs over the
digit positions `i < m`; for `b ≥ 2` positions `i ≥ m` carry no digit, and the recursive call is on `i < m`. -/
-- LOCAL DEF
def hereditaryBump (b c : ℕ) (m : ℕ) : ℕ :=
  ∑ i : Fin m, ((m / b ^ (i : ℕ)) % b) * c ^ hereditaryBump b c (i : ℕ)
termination_by m
decreasing_by simp_wf

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein step `G_n` applied to `m`: replace `n` by `n + 1` in the
hereditary base `n` representation of `m` and subtract one. For `m = 0` this gives `0`. -/
-- LOCAL DEF
def goodsteinStep (n m : ℕ) : ℕ :=
  hereditaryBump n (n + 1) m - 1

/-- Halbeisen, Related Result 14 (auxiliary). The Goodstein sequence `m₀, m₁, …` for `m`: `m₀ = m` and
`m_{k+1} = G_{k+2}(m_k)`, so the first step uses base `2`. -/
-- LOCAL DEF
def goodsteinSeq (m : ℕ) : ℕ → ℕ
  | 0 => m
  | k + 1 => goodsteinStep (k + 2) (goodsteinSeq m k)

/-- Halbeisen, Related Result 14. Goodstein's theorem: for every natural number `m`, some term of the Goodstein
sequence for `m` is zero. -/
def RelatedResult.goodstein_sequence_eventually_zero : Prop :=
  ∀ m : ℕ, ∃ k : ℕ, goodsteinSeq m k = 0

/-- Halbeisen, Related Result 14 (auxiliary). The ordinal obtained from the hereditary base `b` representation of `m`
by replacing each base `b` with `ω`, both in the digits of `m` and recursively in the exponents. The terms are
summed with the highest exponent first, as in Cantor normal form. -/
-- LOCAL DEF
noncomputable def omegaBump (b m : ℕ) : Ordinal.{0} :=
  ((List.ofFn fun i : Fin m =>
    Ordinal.omega0.{0} ^ omegaBump b (i : ℕ) * (((m / b ^ (i : ℕ)) % b : ℕ) : Ordinal.{0})).reverse).sum
termination_by m
decreasing_by simp_wf

/-- Halbeisen, Related Result 14 (example). The hereditary base `2` representation of `265` is
`2^(2^(2+1)) + 2^(2+1) + 1`: replacing the base `2` throughout it by any `c` gives `c^(c^(c+1)) + c^(c+1) + 1`. -/
theorem goodstein_265_hereditary_base_two (c : ℕ) :
    hereditaryBump 2 c 265 = c ^ c ^ (c + 1) + c ^ (c + 1) + 1 := by
  sorry

/-- Halbeisen, Related Result 14 (example). The book's `G_2(265)`: the step from `265₀` to `265₁` is
`3^(3^(3+1)) + 3^(3+1)`. -/
theorem goodstein_265_step_two :
    goodsteinStep 2 265 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  sorry

/-- Halbeisen, Related Result 14 (example). The displayed terms `265₁, …, 265₆` of the Goodstein sequence for `265`. -/
theorem goodstein_265_term_one : goodsteinSeq 265 1 = 3 ^ (3 ^ (3 + 1)) + 3 ^ (3 + 1) := by
  sorry

theorem goodstein_265_term_two :
    goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ (4 + 1) - 1 ∧
      goodsteinSeq 265 2 = 4 ^ (4 ^ (4 + 1)) + 4 ^ 4 * 3 + 4 ^ 3 * 3 + 4 ^ 2 * 3 + 4 * 3 + 3 := by
  sorry

theorem goodstein_265_term_three :
    goodsteinSeq 265 3 =
      5 ^ (5 ^ (5 + 1)) + 5 ^ 5 * 3 + 5 ^ 3 * 3 + 5 ^ 2 * 3 + 5 * 3 + 2 := by
  sorry

theorem goodstein_265_term_four :
    goodsteinSeq 265 4 =
      6 ^ (6 ^ (6 + 1)) + 6 ^ 6 * 3 + 6 ^ 3 * 3 + 6 ^ 2 * 3 + 6 * 3 + 1 := by
  sorry

theorem goodstein_265_term_five :
    goodsteinSeq 265 5 =
      7 ^ (7 ^ (7 + 1)) + 7 ^ 7 * 3 + 7 ^ 3 * 3 + 7 ^ 2 * 3 + 7 * 3 := by
  sorry

theorem goodstein_265_term_six :
    goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 3 - 1 ∧
      goodsteinSeq 265 6 = 8 ^ (8 ^ (8 + 1)) + 8 ^ 8 * 3 + 8 ^ 3 * 3 + 8 ^ 2 * 3 + 8 * 2 + 7 := by
  sorry

/-- Halbeisen, Related Result 14 (example). The ordinal `α₃(265)`: the hereditary base `5` representation of
`265₃` with each `5` replaced by `ω`, which is `ω^(ω^(ω+1)) + ω^ω·3 + ω^3·3 + ω^2·3 + ω·3 + 2`. -/
theorem goodstein_265_alpha_three :
    omegaBump 5 (goodsteinSeq 265 3) =
      Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} ^ (Ordinal.omega0.{0} + 1)) + Ordinal.omega0.{0} ^ Ordinal.omega0.{0} * 3
        + Ordinal.omega0.{0} ^ 3 * 3 + Ordinal.omega0.{0} ^ 2 * 3 + Ordinal.omega0.{0} * 3 + 2 := by
  sorry

end Halbeisen
