/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch17

/-!
# Halbeisen, Related Result 129: measurable cardinals

This file records the definition of a measurable cardinal, which the Related Result introduces, and
the set-theoretic claims it makes about such cardinals. The definition is the book's: an uncountable
aleph `κ` carrying a non-principal ultrafilter over `κ` that is `κ`-complete, meaning that the
intersection of any family of fewer than `κ` members of the ultrafilter (indexed by an ordinal `α < κ`,
where `α` is non-zero so that the intersection is defined) is again a member. It is stated here as a
local definition, because the Chapter 17 glossary has no notion of measurable cardinal. The ultrafilter
is an `Ultrafilter` on the type `κ.ord.ToType` of ordinals below `κ`, and non-principality is the
glossary's `≤ Filter.cofinite`.

The Related Result's remark that, in the presence of the Axiom of Choice, measurable cardinals are much
larger than inaccessible cardinals is recorded as the Prop-valued definition
`RelatedResult.measurable_inaccessible_limit`, read precisely as: a
measurable cardinal is inaccessible and is a limit of inaccessible cardinals. The main claim, that `ω₁`
can be measurable in a symmetric model, is a model-theoretic statement over a ground model and is a
deferred part. The historical remark about Hausdorff has no formal content.

Nothing in this file is proved.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 129 (local definition). A measurable cardinal is an uncountable aleph `κ`
(an aleph with `ℵ₀ < κ`) such that some ultrafilter `U` on `κ`, not principal, is closed under
intersections of fewer than `κ` of its members: whenever `0 < α < κ` and every member `x ξ` of a
family indexed by `ξ ∈ α` lies in `U`, the intersection of that family lies in `U`. The ultrafilter
lives on the set `κ`, which is the type `κ.ord.ToType` of ordinals below `κ.ord`; the index `α` ranges
over ordinals below `κ.ord`, and the family is indexed by the elements of `α`. The condition `0 < α`
restores the book's convention that an intersection is taken only over a non-empty family. -/
def IsMeasurableCardinal (κ : Cardinal.{u}) : Prop :=
  IsAleph κ ∧ Cardinal.aleph0 < κ ∧
    ∃ U : Ultrafilter κ.ord.ToType, (U : Filter κ.ord.ToType) ≤ Filter.cofinite ∧
      ∀ α : Ordinal.{u}, α < κ.ord → 0 < α →
        ∀ x : α.ToType → Set κ.ord.ToType, (∀ ξ, x ξ ∈ U) → (⋂ ξ, x ξ) ∈ U

/-- Halbeisen, Related Result 129. With choice, measurable cardinals are far larger than inaccessible
cardinals; read precisely: every measurable cardinal is itself inaccessible, and the inaccessible
cardinals below it are unbounded in it. Inaccessibility is Mathlib's `Cardinal.IsInaccessible`, which
the Chapter 16 glossary bridges to the book's definition (`isInaccessible_iff`). Recorded as a claim,
not proved. -/
def RelatedResult.measurable_inaccessible_limit : Prop :=
  ∀ κ : Cardinal.{u}, IsMeasurableCardinal κ →
    κ.IsInaccessible ∧
      ∀ μ₀ : Cardinal.{u}, μ₀ < κ → ∃ μ : Cardinal.{u}, μ₀ < μ ∧ μ < κ ∧ μ.IsInaccessible

end Halbeisen
