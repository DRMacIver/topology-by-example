/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.AlphaProductsBound

/-!
# The product criteria and the individual factors

For our examples the four convergence properties coincide on countable products. In
uncountable products only the α₄ property can hold. The same construction
can prescribe its truth value at every cardinal below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Arity

/-- Every assignment of one vertex to each factor forms an allowed set. -/
def Compatible {V J : Type} (K : Set (Set V)) (S : J → Set V) : Prop :=
  ∀ f : J → V, (∀ j, f j ∈ S j) → range f ∈ K

/-- The individual spaces are countable Hausdorff spaces with exactly
one nonisolated point. They are strongly Fréchet and lie in gap four. -/
structure Witness (X : Type*) [TopologicalSpace X] : Prop where
  /-- The underlying set is countable. -/
  countable : Countable X
  /-- The topology is Hausdorff. -/
  hausdorff : T2Space X
  /-- Exactly one point is nonisolated. -/
  almostDiscrete : AlmostDiscreteSpace X
  /-- Strong Fréchet selection, in particular α₄. -/
  strong : StronglyFrechetUrysohn X
  /-- Failure of α₃. -/
  not_three : ¬Space .three X

/-- The exact criteria on a product with index set J and prescribed
α₄ pattern p. -/
structure Outcome (J : Type) (X : Type*) [TopologicalSpace X] (p : Prop) : Prop where
  /-- The α₄ criterion. -/
  four : Space .four X ↔ p
  /-- The countable strong fan tightness criterion. -/
  fan : FanTightness .one X ↔ Countable J
  /-- The strong Fréchet–Urysohn criterion. -/
  strong : StronglyFrechetUrysohn X ↔ Countable J ∧ p
  /-- The Fréchet–Urysohn criterion. -/
  frechet : FrechetUrysohnSpace X ↔ Countable J ∧ p
  /-- The sequentiality criterion. -/
  sequential : SequentialSpace X ↔ Countable J ∧ p

variable {J : Type} {X : Type*} [TopologicalSpace X] {p q : Prop}

/-- Replacing the criterion by an equivalent formulation. -/
theorem Outcome.congr (h : Outcome J X p) (he : p ↔ q) : Outcome J X q :=
  (propext he) ▸ h

/-- Strong selection gives all three sequential properties, and it
suffices to establish necessity for sequentiality. -/
theorem Outcome.of_implications (hα : Space .four X ↔ p)
    (hf : FanTightness .one X ↔ Countable J) (hs : Countable J ∧ p → StronglyFrechetUrysohn X)
    (ht : SequentialSpace X → Countable J ∧ p) : Outcome J X p := by
  have hu (h : FrechetUrysohnSpace X) : SequentialSpace X := inferInstance
  exact ⟨hα, hf, ⟨fun h ↦ ht (hu h.frechet), hs⟩,
    ⟨fun h ↦ ht (hu h), fun h ↦ (hs h).frechet⟩, ⟨ht, fun h ↦ hu (hs h).frechet⟩⟩

/-- Each individual space lies in the fourth gap. -/
theorem Witness.gap (h : Witness X) : Space .four X ∧ ¬Space .three X :=
  ⟨h.strong.alphaFour, h.not_three⟩

/-- A product of at least one such factor fails α₃, so α₄ decides
whether it lies in gap four. -/
theorem Witness.not_three_product [Nonempty J] {Y : J → Type*} [∀ j, TopologicalSpace (Y j)]
    (h : ∀ j, Witness (Y j)) : ¬Space .three (∀ j, Y j) := by
  have hn (j) : Nonempty (Y j) := by
    have := (h j).almostDiscrete
    exact AlmostDiscreteSpace.nonempty
  let j := Classical.arbitrary J
  exact fun hα ↦ (h j).not_three (of_pi hα j)

/-- Each α-property is α₄ itself or implies α₃. -/
theorem four_or_three {k : Kind} (h : Space k X) : k = .four ∨ Space .three X := by
  cases k with
  | one => exact .inr (two_three (one_two h))
  | half => exact .inr (two_three (half_two h))
  | two => exact .inr (two_three h)
  | three => exact .inr h
  | four => exact .inl rfl

/-- In products of at least one such factor, the criterion gives the answer
for each of the five α-properties. -/
theorem Witness.product_profile [Nonempty J] {Y : J → Type*} [∀ j, TopologicalSpace (Y j)]
    (h : ∀ j, Witness (Y j)) (ho : Outcome J (∀ j, Y j) p) (k : Kind) :
    Space k (∀ j, Y j) ↔ k = .four ∧ p := by
  constructor
  · intro hx
    obtain rfl := (four_or_three hx).resolve_right (Witness.not_three_product h)
    exact ⟨rfl, ho.four.mp hx⟩
  rintro ⟨rfl, hp⟩
  exact ho.four.mpr hp

/-- In nonempty powers the only remaining question in the α-chain is α₄. -/
theorem Witness.not_three_power (h : Witness X) (I : Type) [Nonempty I] :
    ¬Space .three (I → X) :=
  Witness.not_three_product (Y := fun _ : I ↦ X) fun _ ↦ h

open CardinalCharacteristics

/-- An α₄ product of nonempty non-indiscrete spaces has fewer than 𝔟
factors, without any additional set-theoretic assumptions. -/
theorem small_of_four {Y : J → Type*} [∀ j, TopologicalSpace (Y j)]
    [∀ j, Nonempty (Y j)] [∀ j, NontrivialTopology (Y j)]
    (h : Space .four (∀ j, Y j)) : #J < boundingNumber := by
  have h' := small_of_four_pi h
  rwa [show {j | NontrivialTopology (Y j)} = univ from
    eq_univ_of_forall fun _ ↦ inferInstance, mk_univ] at h'

end TopologyByExample.Alpha.Arity
