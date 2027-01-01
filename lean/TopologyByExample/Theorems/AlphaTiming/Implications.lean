/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Joint
public import TopologyByExample.Theorems.AlphaTall
public import TopologyByExample.Theorems.AlphaProfile

/-!
# Exact implications between ideal timing rules

A family of at most continuum many rules can be indexed by subsets
of ℕ. When 𝔭 = 𝔠 such a family can imply a given timing rule only if
one of its members already implies it by Katětov reduction. The same
criterion works for pointwise and for global implications.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal Cardinal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

variable {I J : Set (Set ℕ)} {F : Set ℕ → Set (Set ℕ)}

/-- All the given premises can hold simultaneously on a countable
Hausdorff space while the conclusion fails at its only nonisolated point. -/
theorem separate_family (h : pseudoIntersectionNumber = 𝔠) (hi : Law I)
    (hf : ∀ b, Law (F b)) (hn : ∀ b, ¬ Below I (F b)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧
      (∀ b, ∀ y : X, Static y (· ∉ F b)) ∧ ¬ Static x (· ∉ I) := by
  obtain ⟨X, t, x, hx, hj, hs⟩ := Projection.represent h hi hf hn
  exact ⟨X, t, x, hx, hs, hj.failure⟩

/-- Implication between timing principles at a point, allowing a
family of up to continuum many premises. -/
theorem implies_iff (h : pseudoIntersectionNumber = 𝔠) (hi : Law I)
    (hf : ∀ b, Law (F b)) :
    (∀ (X : Type) (_ : TopologicalSpace X) (x : X),
      (∀ b, Static x (· ∉ F b)) → Static x (· ∉ I)) ↔ ∃ b, Below I (F b) := by
  constructor
  · intro he
    by_contra! hn
    obtain ⟨X, t, x, -, hs, hx⟩ := separate_family h hi hf hn
    exact hx (he X t x fun b ↦ hs b x)
  rintro ⟨b, hb⟩ X t x hs
  exact static_of_below hi (hf b) hb (hs b)

/-- The same criterion holds for implications between properties
required at every point of a space. -/
theorem implies_globally_iff (h : pseudoIntersectionNumber = 𝔠) (hi : Law I)
    (hf : ∀ b, Law (F b)) :
    (∀ (X : Type) (_ : TopologicalSpace X),
      (∀ b, ∀ x : X, Static x (· ∉ F b)) → ∀ x : X, Static x (· ∉ I)) ↔
      ∃ b, Below I (F b) := by
  constructor
  · intro he
    by_contra! hn
    obtain ⟨X, t, x, -, hs, hx⟩ := separate_family h hi hf hn
    exact hx (he X t hs x)
  rintro ⟨b, hb⟩ X t hs x
  exact static_of_below hi (hf b) hb (hs b x)

/-- The full implication preorder is the Katětov order. -/
theorem static_implies_iff (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (hj : Law J) :
    (∀ (X : Type) (_ : TopologicalSpace X) (x : X),
      Static x (· ∉ J) → Static x (· ∉ I)) ↔ Below I J := by
  simpa only [forall_const, exists_const] using
    (implies_iff h hi (F := fun _ ↦ J) fun _ ↦ hj)

/-- A proper ideal can be all three row ideals on a single disjoint
array in an α₄ space if and only if it is tall. -/
theorem tall_iff_joint (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) :
    Tall I ↔ ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Model x ∧ Space .four X ∧ Joint x I := by
  constructor
  · intro ht
    obtain ⟨X, t, x, hx, he, hs⟩ := Projection.represent h hi
      (J := fun _ ↦ fin) (fun _ ↦ law_fin) (fun _ ↦ (tall_iff hi).mp ht)
    exact ⟨X, t, x, hx, (space_iff_at hx.isolated _).mpr (static_infinite.mp (hs ∅ x)), he⟩
  rintro ⟨X, t, x, hx, h4, s, hs, hd, he⟩
  exact he .hit ▸ (four_iff_tall.mp ((space_iff_at hx.isolated _).mp h4) s hs hd)

end TopologyByExample.Alpha.Timing
