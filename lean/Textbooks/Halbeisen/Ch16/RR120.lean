/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen, Related Result 120: hereditarily sets of cardinality below κ

For an infinite regular cardinal κ, the class `H_κ` of Chapter 16 collects the sets whose transitive
closure has cardinality less than κ (the glossary's `hereditarilyLT`). The Related Result makes three
claims about the two classes `H_ω` and `H_{ω₁}`: that `H_ω` coincides with `V_ω`, that it consists of
the hereditarily finite sets, and that `H_{ω₁}` consists of the hereditarily countable sets. Each claim
is stated here pointwise, as an equivalence for every set. The definition of `H_κ` is the glossary's,
and the phrase "hereditarily of cardinality less than κ" is terminology, so neither is stated as a
claim. The notions "hereditarily finite" and "hereditarily countable" are not in the glossary; they are
given here as the finiteness, respectively countability, of the transitive closure. Both claims concern
κ = ℵ₀ and κ = ℵ₁, which are regular, so no regularity hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

namespace RR120

-- LOCAL DEF
/-- Halbeisen, Related Result 120. new: a set is hereditarily finite when its transitive closure
`TC(x)` is a finite set. -/
def TCFinite (x : ZFSet.{u}) : Prop :=
  (transitiveClosure x : Set ZFSet.{u}).Finite

-- LOCAL DEF
/-- Halbeisen, Related Result 120. new: a set is hereditarily countable when its transitive closure
`TC(x)` is countable, in the book's sense (finite or countably infinite, that is `Set.Countable`). -/
def TCCountable (x : ZFSet.{u}) : Prop :=
  (transitiveClosure x : Set ZFSet.{u}).Countable

end RR120

/-- Halbeisen, Related Result 120. The class `H_ω` of sets hereditarily of cardinality less than ℵ₀
has the same members as `V_ω`. -/
def RelatedResult.hereditarilyLT_aleph0_eq_vLevel_omega : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph0.{u}) ↔ x ∈ vLevel ZFSet.omega

/-- Halbeisen, Related Result 120. The class `H_ω` of sets hereditarily of cardinality less than ℵ₀
consists of the hereditarily finite sets, that is, the sets whose transitive closure is finite. -/
def RelatedResult.hereditarilyLT_aleph0_eq_hereditarilyFinite : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph0.{u}) ↔ RR120.TCFinite x

/-- Halbeisen, Related Result 120. The class `H_{ω₁}` of sets hereditarily of cardinality less than ℵ₁
consists of the hereditarily countable sets, that is, the sets whose transitive closure is countable. -/
def RelatedResult.hereditarilyLT_aleph_one_eq_hereditarilyCountable : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph 1) ↔ RR120.TCCountable x

end Halbeisen
