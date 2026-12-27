/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Tests

/-!
# Bounded word trees and treetops

The family of words is external. It need not contain every function on an initial segment.
The last two fields of the tree record particular instances of pseudofiniteness for definable
subsets of the length order and of the value order respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]

/-- A discrete length order with an infinite ceiling and words over quadruples from X. -/
structure Tree (B X : Type u) [LinearOrder B] [BoundedOrder B] [LinearOrder X] where
  /-- Length ceiling. -/
  d : B
  /-- The ceiling is nonstandard. -/
  infinite : (Iic d).Infinite
  /-- Nonzero lengths have immediate predecessors. -/
  pred : ∀ b : B, ⊥ < b → ∃ a < b, ∀ c < b, c ≤ a
  /-- The words of the tree. -/
  node : Set (Word B X)
  /-- The empty word belongs to the tree. -/
  root : ∃ w ∈ node, w.len = ⊥
  /-- All word lengths are bounded by the ceiling. -/
  bound : ∀ w ∈ node, w.len ≤ d
  /-- All prefixes are available, ignoring unused positions. -/
  restrict : ∀ w ∈ node, ∀ b ≤ w.len, w.trim b ∈ node
  /-- A letter can be appended up to the ceiling. -/
  append : ∀ w ∈ node, w.len < d → ∀ r : Entry X, ∃ z ∈ node, w.Prefix z ∧
    w.len < z.len ∧ (∀ b > w.len, z.len ≤ b) ∧ z.used = insert r w.used
  /-- The lengths up to which a test succeeds have a greatest member. -/
  longest : ∀ w ∈ node, ∀ P, Test P →
    ∃ b, IsGreatest {a | a ≤ w.len ∧ P (w.trim a).used} b
  /-- Coordinate values in a nonempty fibre have both endpoints. -/
  extrema : ∀ w ∈ node, ∀ f g, Coord f → Coord g → ∀ a : X,
    let S := g '' {r ∈ w.used | f r = a}
    S.Nonempty → (∃ x, IsLeast S x) ∧ (∃ y, IsGreatest S y)

/-- A strictly increasing sequence in the prefix order. -/
def Chain {I : Type u} [LinearOrder I] (w : I → Word B X) : Prop :=
  ∀ ⦃i j⦄, i < j → (w i).Prefix (w j) ∧ (w i).len < (w j).len

/-- Existence of treetops up to and including size κ. -/
def Tree.Treetops (T : Tree B X) (κ : Cardinal.{u}) : Prop :=
  ∀ {I : Type u} [LinearOrder I] [WellFoundedLT I], #I ≤ κ →
    ∀ w : I → Word B X, (∀ i, w i ∈ T.node) → Chain w →
      ∃ z ∈ T.node, ∀ i, (w i).Prefix z

namespace Tree

variable {T : Tree B X} {κ : Cardinal.{u}} {I : Type u} [LinearOrder I] [WellFoundedLT I]

/-- Trim to the longest prefix satisfying a test shared by the entire sequence. -/
theorem top_test (hT : T.Treetops κ) (hi : #I ≤ κ)
    (w : I → Word B X) (hw : ∀ i, w i ∈ T.node) (hc : Chain w)
    {P} (ht : Test P) (hp : ∀ i, P (w i).used) :
    ∃ z ∈ T.node, (∀ i, (w i).Prefix z) ∧ P z.used := by
  obtain ⟨z, hz, h⟩ := hT hi w hw hc
  obtain ⟨b, ⟨hb, hpb⟩, hmax⟩ := T.longest z hz P ht
  refine ⟨z.trim b, T.restrict z hz b hb, fun i ↦ Word.prefix_trim (h i) ?_, hpb⟩
  exact hmax ⟨(h i).1, by rw [Word.trim_used (h i)]; exact hp i⟩

end Tree

end TopologyByExample.CofinalitySpectrum
