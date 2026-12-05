/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.pointwise_order_variant: the pointwise variant of dominating and unbounded families

The remark considers the strict order on functions `ω → ω` that compares values coordinatewise: `f < g` holds
when `f k < g k` for every `k`. Dominating and unbounded families are defined as in the chapter, with this order in
place of eventual domination. Two claims are stated: the least cardinality of a pointwise dominating family is
`𝔡`, and the least cardinality of a pointwise unbounded family is `ℵ₀`, witnessed by the family of constant
functions. The order and both families are defined here as local notions, because the glossary records the
variant only as a statement. The remark's own justifications are not formalized as separate claims; the two
theorems below are the content of the remark. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise strict order on `ω → ω`: `f` is below `g` when
`f k < g k` for every `k`. -/
def PointwiseLT (f g : ℕ → ℕ) : Prop :=
  ∀ k : ℕ, f k < g k

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `D ⊆ ω^ω` is pointwise dominating when every `f` lies
pointwise below some member of `D`. -/
def IsPointwiseDominatingFamily (D : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ D, PointwiseLT f g

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `B ⊆ ω^ω` is pointwise unbounded when for every `f` some
member `g` of `B` is not pointwise below `f`. -/
def IsPointwiseUnboundedFamily (B : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ B, ¬ PointwiseLT g f

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number is the least cardinality of a
pointwise dominating family. -/
noncomputable def pointwiseDominatingNumber : Cardinal.{0} :=
  sInf {κ | ∃ D : Set (ℕ → ℕ), IsPointwiseDominatingFamily D ∧ #D = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is the least cardinality of a
pointwise unbounded family. -/
noncomputable def pointwiseBoundingNumber : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (ℕ → ℕ), IsPointwiseUnboundedFamily B ∧ #B = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω`. -/
def constantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ k : ℕ, f k = n}

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number equals the dominating number `𝔡`. -/
theorem pointwiseDominatingNumber_eq_dominatingNumber :
    pointwiseDominatingNumber = dominatingNumber := by
  sorry

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω` is pointwise unbounded. -/
theorem constantFunctions_isPointwiseUnboundedFamily :
    IsPointwiseUnboundedFamily constantFunctions := by
  sorry

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is `ℵ₀`. -/
theorem pointwiseBoundingNumber_eq_aleph0 :
    pointwiseBoundingNumber = Cardinal.aleph0 := by
  sorry

end Halbeisen
