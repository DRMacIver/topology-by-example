/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen, Related Result 184: the Ramsey property of projective sets

The projective classes of subsets of `[ω]^ω` are rendered on a type synonym `CantorInfSpace` for the infinite
subsets of `ℕ`, carrying the topology induced from Cantor space (the usual topology on `[ω]^ω`). A `k`-dimensional
set is a set of `k`-tuples, and each class is built by projecting away the first factor. The Lean index `n` of a
class stands for the book's level `n + 1`, so `projSigma 0` is the book's `Σ¹₁`. The Ramsey property of a
one-dimensional set is the glossary's `HasRamseyProperty` applied to its infinite members. The claims are the
facts the related result lists; its independence and consistency statements, its statement about the model `L`
and its open question are not stated.

Two conventions are flagged. The book does not say which topology `[ω]^ω` carries; the usual one is used here
(the Ellentuck topology would give a different hierarchy). The inclusion diagram is read as the four inclusions
`Δₙ ⊆ Σₙ`, `Δₙ ⊆ Πₙ`, `Σₙ ⊆ Δₙ₊₁` and `Πₙ ⊆ Δₙ₊₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Local definitions: the projective hierarchy -/

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The infinite subsets of `ℕ`, as a type synonym so that the
topology below can be an instance on this type rather than on `Set ℕ`. -/
def CantorInfSpace : Type := {x : Set ℕ // x.Infinite}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The infinite set `x` as a point of `CantorInfSpace`. -/
def toCantorInf (x : Set ℕ) (hx : x.Infinite) : CantorInfSpace :=
  (⟨x, hx⟩ : {x : Set ℕ // x.Infinite})

-- LOCAL DEF
open scoped Classical in
/-- Halbeisen, Related Result 184 (local). The usual topology on `[ω]^ω`: the topology inherited from
Cantor space, where an infinite set is identified with its indicator function. -/
noncomputable instance cantorInfTopology : TopologicalSpace CantorInfSpace :=
  TopologicalSpace.induced (fun x : CantorInfSpace => fun n : ℕ => decide (n ∈ x.1)) inferInstance

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The projection away from the first factor of a set `C` of
`(k + 1)`-tuples of infinite sets: the `k`-tuples `a` for which some infinite `x` makes `(x, a)` lie in `C`. -/
def projAlong {k : ℕ} (C : Set (Fin (k + 1) → CantorInfSpace)) : Set (Fin k → CantorInfSpace) :=
  {a | ∃ x : CantorInfSpace, (Fin.cons x a : Fin (k + 1) → CantorInfSpace) ∈ C}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Σ¹ₙ₊₁` of `k`-dimensional sets (Lean index `n`, book
level `n + 1`). The base case is the projection of a closed `(k + 1)`-dimensional set. The step is the projection
of a `(k + 1)`-dimensional `Π¹ₙ₊₁`-set, where a set is `Π¹` when its complement is `Σ¹` at the same level. -/
def projSigma : (n : ℕ) → (k : ℕ) → Set (Fin k → CantorInfSpace) → Prop
  | 0, k, A => ∃ C : Set (Fin (k + 1) → CantorInfSpace), IsClosed C ∧ A = projAlong C
  | n + 1, k, A => ∃ C : Set (Fin (k + 1) → CantorInfSpace), projSigma n (k + 1) Cᶜ ∧ A = projAlong C

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Π¹ₙ₊₁`: the complements of the `Σ¹ₙ₊₁` sets
(Lean index `n`, book level `n + 1`). -/
def projPi (n k : ℕ) (A : Set (Fin k → CantorInfSpace)) : Prop :=
  projSigma n k Aᶜ

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Δ¹ₙ₊₁`: the sets that are both `Σ¹ₙ₊₁` and
`Π¹ₙ₊₁` (Lean index `n`, book level `n + 1`). -/
def projDelta (n k : ℕ) (A : Set (Fin k → CantorInfSpace)) : Prop :=
  projSigma n k A ∧ projPi n k A

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The family of infinite `x ⊆ ω` whose one-tuple `(x)` lies in `A`,
for a one-dimensional set `A`. -/
def oneDimFamily (A : Set (Fin 1 → CantorInfSpace)) : Set (Set ℕ) :=
  {x | ∃ hx : x.Infinite, (fun _ : Fin 1 => toCantorInf x hx) ∈ A}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). A one-dimensional set `A ⊆ [ω]^ω` has the Ramsey property when its
family of infinite members does (the glossary's `HasRamseyProperty`, Chapter 4 and Chapter 10). -/
def RamseyOneDim (A : Set (Fin 1 → CantorInfSpace)) : Prop :=
  HasRamseyProperty (oneDimFamily A)

/-! ### The facts of Related Result 184 -/

/-- Halbeisen, Related Result 184. For every level, the sets of the book's `Σ¹ₙ(ℛ)` class and of its `Π¹ₙ(ℛ)`
class have the Ramsey property together: a set has the Ramsey property exactly when its complement does, so
the two statements are equivalent. -/
def RelatedResult.sigma_ramsey_iff_pi_ramsey : Prop :=
  ∀ n : ℕ, (∀ A : Set (Fin 1 → CantorInfSpace), projSigma n 1 A → RamseyOneDim A) ↔
    ∀ A : Set (Fin 1 → CantorInfSpace), projPi n 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184 (cited by the book to Judah and Shelah). The statement `Δ¹₂(ℛ)`, that every
`Δ¹₂` set has the Ramsey property, is equivalent to the statement `Σ¹₂(ℛ)`. -/
def RelatedResult.delta_two_ramsey_iff_sigma_two_ramsey : Prop :=
  (∀ A : Set (Fin 1 → CantorInfSpace), projDelta 1 1 A → RamseyOneDim A) ↔
    ∀ A : Set (Fin 1 → CantorInfSpace), projSigma 1 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184 (cited by the book to Silver and Ellentuck). Every `Σ¹₁` set has the Ramsey
property. The book's sentence that this is a theorem of ZFC is the provability claim, which is not stated here;
this is its object-level content. -/
def RelatedResult.sigma_one_ramsey : Prop :=
  ∀ A : Set (Fin 1 → CantorInfSpace), projSigma 0 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184. The inclusion diagram of the projective classes of subsets of `[ω]^ω`
(one-dimensional sets), read as four inclusions for every level `n`: each `Δ¹ₙ₊₁` set is `Σ¹ₙ₊₁` and `Π¹ₙ₊₁`, and
each `Σ¹ₙ₊₁` or `Π¹ₙ₊₁` set lies in `Δ¹ₙ₊₂`. -/
def RelatedResult.projective_inclusion_diagram : Prop :=
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projDelta n 1 A → projSigma n 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projDelta n 1 A → projPi n 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projSigma n 1 A → projDelta (n + 1) 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projPi n 1 A → projDelta (n + 1) 1 A)

end Halbeisen
