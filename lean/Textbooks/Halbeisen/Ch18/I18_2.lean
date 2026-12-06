/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.2: Cohen forcing products up to isomorphism

The item says that, for every ordinal `λ`, the Cohen poset `C_λ`, the Cohen power `C^λ` and the
Cohen posets indexed by the cardinality `|λ|` are equivalent, and that for every non-zero countable
ordinal `γ` the forcing notion `C` is equivalent to `C_γ` and to `C^γ`. The equivalence `≈` of
forcing notions is defined through generic extensions (Chapter 15) and is not formalized here; this
file states the order isomorphisms that the book's proof produces for each of the links, which is
the in-scope content. The initial ordinal `|λ|` is `λ.card.ord`, and `C` is `CohenFn = Fn(ω, 2)`.
Each statement is about the underlying preordered sets, not the smallest conditions. Mathlib's
`Ordinal.card` and `Cardinal.ord` supply `|λ|` and its initial ordinal.

The link `C_γ ≈ C^γ` for a countable `γ` is the general link at `λ = γ`, and the middle link
`C_{|λ|} ≈ C^{|λ|}` is the general link at `|λ|`.
Proofs are stated later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to `C_{|λ|}`,
the Cohen poset indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenOrd_iso_cohenOrd_card (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenOrdPoset lam.card.ord) := by
  sorry

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen power `C^λ` is order isomorphic to `C^{|λ|}`,
the Cohen power indexed by the initial ordinal of the cardinality of `λ`. -/
theorem cohenPower_iso_cohenPower_card (lam : Ordinal.{u}) :
    Nonempty (CohenPowerPoset lam ≃o CohenPowerPoset lam.card.ord) := by
  sorry

/-- Halbeisen 18.2. For every ordinal `λ`, the Cohen poset `C_λ` is order isomorphic to the Cohen
power `C^λ`. -/
theorem cohenOrd_iso_cohenPower (lam : Ordinal.{u}) :
    Nonempty (CohenOrdPoset lam ≃o CohenPowerPoset lam) := by
  sorry

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to `C_γ`. Countability of `γ` is `γ.card ≤ ℵ₀`, that is, `|γ|` is at most
countably infinite. -/
theorem cohenFn_iso_cohenOrd_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenOrdPoset γ) := by
  sorry

/-- Halbeisen 18.2. For every non-zero countable ordinal `γ`, the Cohen forcing `C = Fn(ω, 2)` is
order isomorphic to the Cohen power `C^γ`. This is the composite of the two links for `γ`. -/
theorem cohenFn_iso_cohenPower_of_countable (γ : Ordinal.{u}) (hγ : γ ≠ 0)
    (hc : γ.card ≤ Cardinal.aleph0) :
    Nonempty (CohenFn ≃o CohenPowerPoset γ) := by
  sorry

end Halbeisen
