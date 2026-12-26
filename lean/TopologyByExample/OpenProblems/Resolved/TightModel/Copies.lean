/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Interval

/-!
# Trace comparison for the side conditions

Instead of projecting a finite matrix of elementary submodels, we
compare the initial segments of arrays. At a larger height every
lower array and each of its children must be represented in the
list at that height.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

/-- Data for comparing an array through a given ordinal. Child lists
are used as sets, so no choice of enumeration affects the relation. -/
structure Arrays (D : Deck V) where
  /-- Heights above this bound recognise the label. -/
  bound : ZFSet.{u} → ZFSet.{u}
  /-- Child arrays of the given entry. -/
  kids : ZFSet.{u} → Set ZFSet.{u}
  /-- Agreement through the specified ordinal. -/
  same : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Equality of traces gives an equivalence relation. -/
  equiv : ∀ δ, Equivalence (same δ)
  /-- Higher agreement implies lower agreement. -/
  drop : ∀ {α δ x y}, α ⊆ δ → same δ x y → same α x y
  /-- Reading children respects agreement. -/
  children : ∀ {δ x y}, same δ x y → ∀ u ∈ kids x, ∃ v ∈ kids y, same δ u v
  /-- Bounds are determined by labels. -/
  unique : ∀ {x y}, D.label x = D.label y → bound x = bound y

namespace Arrays

variable (A : Arrays D)

/-- All children of the first entry are represented in the second. -/
def Included (δ x y : ZFSet.{u}) := ∀ u ∈ A.kids x, ∃ v ∈ A.kids y, A.same δ u v

/-- The list at the higher level must also represent the lower token itself. -/
def Under (x y : ZFSet.{u}) := A.bound x ∈ D.ht y ∧
  (∃ v ∈ A.kids y, A.same (D.ht y) x v) ∧ A.Included (D.ht y) x y

/-- Equal heights allow different copies with matching lists. -/
def Peers (x y : ZFSet.{u}) := D.label x = D.label y ∧
  A.Included (D.ht x) x y ∧ A.Included (D.ht y) y x

/-- The three possible comparisons. -/
def Adjacent (x y : ZFSet.{u}) :=
  (D.ht x ∈ D.ht y → A.Under x y) ∧
  (D.ht y ∈ D.ht x → A.Under y x) ∧
  (D.ht x = D.ht y → A.Peers x y)

/-- Compose agreement of lists by composing the comparisons of individual arrays. -/
theorem compose (h : A.Included δ x y) (h' : A.Included δ y z) : A.Included δ x z := by
  intro a ha
  obtain ⟨b, hb, hab⟩ := h _ ha
  obtain ⟨c, hc, hbc⟩ := h' _ hb
  exact ⟨c, hc, (A.equiv _).trans hab hbc⟩

end Arrays

/-- A presentation by arrays in which matching copies of a token
are admissible and links are given by the three comparisons. -/
structure Copies (D : Deck V) extends Arrays D where
  /-- All arrays under consideration, including the children of entries. -/
  raw : Set ZFSet.{u}
  /-- Tokens are arrays. -/
  token : ∀ {x}, x ∈ D.X → x ∈ raw
  /-- All children of a token are arrays. -/
  child : ∀ {x y}, x ∈ D.X → y ∈ kids x → y ∈ raw
  /-- Validity can be checked from the label and the indicated trace. -/
  admit : ∀ {x y δ}, x ∈ D.X → y ∈ raw → bound x ∈ δ → δ ∈ aleph1In V →
    same δ x y → y ∈ D.X ∧ D.label x = D.label y
  /-- Compatibility is the comparison of arrays. -/
  link : ∀ {x y}, x ∈ D.X → y ∈ D.X → (D.Link x y ↔ toArrays.Adjacent x y)

end TopologyByExample.Forcing.LevelSelection
