/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.ulam_generalisation: Ulam's generalisation on measures

The book mentions, without proof, a strengthening due to Ulam of the measure-theoretic results of
Banach and Kuratowski. In brief, it asserts that a set-theoretic obstruction (the absence of large
regular limit cardinals up to the continuum) forces every countably additive, finite, real-line measure
that gives singletons no mass to be trivial. The book cites the literature for it and gives no proof,
so the claim is recorded as the cited proposition `Cited.ulam_generalisation`, a `Prop`-valued
definition, and is not a theorem.

The glossary of Chapter 29 supplies the measure notions: `IsFiniteSigmaMeasure` (σ-additive with total
mass not infinite), `IsZeroForPoints`, and `VanishesIdentically`, on functions `Set ℝ → ENNReal`. The
notion of a weakly inaccessible cardinal is not in the glossary. It is used only by this item, so it is
defined in this file (`IsWeaklyInaccessible`, read as an uncountable regular limit cardinal in the sense
of the Chapter 3 glossary). The hypothesis about cardinals is quantified over `Cardinal.{0}`, since the
measures live on `ℝ`.

No part of the item is deferred. No hypothesis is added or removed, and no degenerate case is excluded:
the zero measure satisfies every hypothesis and conclusion alike.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 29.S.ulam_generalisation. A cardinal is weakly inaccessible when it is uncountable, regular
and a limit cardinal. Only this item uses the notion, so it is defined here and not in the glossary.
new. -/
def IsWeaklyInaccessible (κ : Cardinal.{0}) : Prop :=
  Cardinal.aleph0 < κ ∧ IsRegularCardinal κ ∧ IsLimitCardinal κ

/-- Halbeisen 29.S.ulam_generalisation (cited, not proved in the book). Assuming that no cardinal at most the
continuum is weakly inaccessible, each finite countably additive measure on all subsets of `ℝ` that
assigns zero to singletons is identically zero. -/
def Cited.ulam_generalisation : Prop :=
  (∀ κ : Cardinal.{0}, κ ≤ Cardinal.continuum → ¬ IsWeaklyInaccessible κ) →
    ∀ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ → IsZeroForPoints μ → VanishesIdentically μ

end Halbeisen
