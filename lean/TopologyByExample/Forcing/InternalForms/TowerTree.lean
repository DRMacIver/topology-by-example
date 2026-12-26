/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Trees of sets of natural numbers of height `ω₂`

A tower tree is a binary tree of height `ω₂` whose nodes are infinite sets of natural numbers, such
that the sets are almost decreasing along each branch, the sets at incomparable nodes are almost
disjoint, and the tree has more than `𝔠` cofinal branches. At a node of limit level the set is then
a pseudointersection of the sets below it.

A node of level `α` is a sequence of zeros and ones of length `α`, given by the set of the positions
of the ones, and a cofinal branch is given by a subset of `ω₂`. Only the nodes which lie on cofinal
branches matter, so we define a tower tree by its set of branches, and we show that this agrees with
the definition by a downward closed set of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

/-- The ordinals below `ω₂`, the levels of a tower tree. -/
abbrev TowerLevel : Type := (Ordinal.omega (2 : Ordinal.{0})).ToType

/-- The sets `A b α`, for branches `b` in `B` and levels `α` below `ω₂`, form a tower tree: the set
`A b α` depends only on the part of `b` below `α`, it is infinite, the sets on each branch are
almost decreasing, and the sets at two nodes are almost disjoint if the branches differ at some
position below both levels. -/
@[expose] def IsTowerTree (B : Set (Set TowerLevel))
    (A : Set TowerLevel → TowerLevel → Set ℕ) : Prop :=
  (∀ b ∈ B, ∀ c ∈ B, ∀ α, (∀ ξ < α, ξ ∈ b ↔ ξ ∈ c) → A b α = A c α) ∧
    (∀ b ∈ B, ∀ α, (A b α).Infinite) ∧
    (∀ b ∈ B, ∀ β, ∀ α < β, (A b β \ A b α).Finite) ∧
    ∀ b ∈ B, ∀ c ∈ B, ∀ ξ, ξ ∈ b → ξ ∉ c → ∀ α β, ξ < α → ξ < β → (A b α ∩ A c β).Finite

/-- The principle TT: there is a tower tree with more than `𝔠` cofinal branches. -/
@[expose] def ExistsTowerTree : Prop :=
  ∃ (B : Set (Set TowerLevel)) (A : Set TowerLevel → TowerLevel → Set ℕ), 𝔠 < #B ∧ IsTowerTree B A

/-- The principle TT in terms of nodes. There are a set `T` of nodes `(α, s)`, where `s` is a set of
ordinals below `α`, which with a node contains its restrictions to smaller levels, and an infinite
set `A (α, s)` for each node such that `A (β, s)` is almost contained in `A (α, s ∩ α)` for
`α < β`, the sets at incomparable nodes are almost disjoint, and there are more than `𝔠` subsets `b`
of `ω₂` such that all `(α, b ∩ α)` are nodes. -/
theorem existsTowerTree_iff : ExistsTowerTree ↔
    ∃ (T : Set (TowerLevel × Set TowerLevel)) (A : TowerLevel × Set TowerLevel → Set ℕ),
      (∀ p ∈ T, p.2 ⊆ Iio p.1) ∧ (∀ p ∈ T, ∀ α < p.1, (α, p.2 ∩ Iio α) ∈ T) ∧
      (∀ p ∈ T, (A p).Infinite) ∧
      (∀ p ∈ T, ∀ α < p.1, (A p \ A (α, p.2 ∩ Iio α)).Finite) ∧
      (∀ p ∈ T, ∀ q ∈ T, (∃ ξ, ξ < p.1 ∧ ξ < q.1 ∧ ¬(ξ ∈ p.2 ↔ ξ ∈ q.2)) →
        (A p ∩ A q).Finite) ∧
      𝔠 < #{b : Set TowerLevel | ∀ α, (α, b ∩ Iio α) ∈ T} := by
  classical
  constructor
  · rintro ⟨B, A, hB, h₁, h₂, h₃, h₄⟩
    let T : Set (TowerLevel × Set TowerLevel) := {p | ∃ b ∈ B, p.2 = b ∩ Iio p.1}
    let A' (p : TowerLevel × Set TowerLevel) : Set ℕ := if h : p ∈ T then A h.choose p.1 else ∅
    have hA {b : Set TowerLevel} (hb : b ∈ B) (α : TowerLevel) : A' (α, b ∩ Iio α) = A b α := by
      have h : (α, b ∩ Iio α) ∈ T := ⟨b, hb, rfl⟩
      rw [show A' (α, b ∩ Iio α) = A h.choose α from dite_eq_left h]
      refine h₁ _ h.choose_spec.1 _ hb _ fun ξ hξ ↦ ?_
      have h' := Set.ext_iff.mp h.choose_spec.2 ξ
      simpa [hξ] using h'.symm
    have hr (b : Set TowerLevel) {α β : TowerLevel} (h : α < β) :
        b ∩ Iio β ∩ Iio α = b ∩ Iio α := by
      rw [inter_assoc, inter_eq_right.mpr (Iio_subset_Iio h.le)]
    refine ⟨T, A', ?_, ?_, ?_, ?_, ?_,
      hB.trans_le (mk_le_mk_of_subset fun b hb α ↦ ⟨b, hb, rfl⟩)⟩
    · rintro ⟨α, s⟩ ⟨b, -, h⟩
      obtain rfl : s = b ∩ Iio α := h
      exact inter_subset_right
    · rintro ⟨β, s⟩ ⟨b, hb, h⟩ α hα
      obtain rfl : s = b ∩ Iio β := h
      exact ⟨b, hb, hr b hα⟩
    · rintro ⟨α, s⟩ ⟨b, hb, h⟩
      obtain rfl : s = b ∩ Iio α := h
      exact (hA hb α).symm ▸ h₂ b hb α
    · rintro ⟨β, s⟩ ⟨b, hb, h⟩ α hα
      obtain rfl : s = b ∩ Iio β := h
      change (A' (β, b ∩ Iio β) \ A' (α, b ∩ Iio β ∩ Iio α)).Finite
      rw [hr b hα, hA hb, hA hb]
      exact h₃ b hb β α hα
    · rintro ⟨α, s⟩ ⟨b, hb, h⟩ ⟨β, t⟩ ⟨c, hc, h'⟩
        ⟨ξ, hα, hβ, hξ⟩
      obtain rfl : s = b ∩ Iio α := h
      obtain rfl : t = c ∩ Iio β := h'
      rw [hA hb, hA hc]
      have h : ¬(ξ ∈ b ↔ ξ ∈ c) := fun he ↦ hξ (and_congr he (iff_of_true hα hβ))
      by_cases hξ : ξ ∈ b
      · exact h₄ b hb c hc ξ hξ (fun h' ↦ h (iff_of_true hξ h')) α β hα hβ
      · rw [inter_comm]
        exact h₄ c hc b hb ξ (not_not.mp fun h' ↦ h (iff_of_false hξ h')) hξ β α hβ hα
  · rintro ⟨T, A, -, -, h₂, h₃, h₄, hB⟩
    refine ⟨_, fun b α ↦ A (α, b ∩ Iio α), hB, ?_, fun b hb α ↦ h₂ _ (hb α),
      fun b hb β α hα ↦ ?_, fun b hb c hc ξ hξ hξ' α β hα hβ ↦
        h₄ _ (hb α) _ (hc β) ⟨ξ, hα, hβ, fun h ↦ hξ' (h.mp ⟨hξ, hα⟩).1⟩⟩
    · intro b _ c _ α h
      have : b ∩ Iio α = c ∩ Iio α := by
        ext ξ
        exact and_congr_left fun hξ ↦ h ξ hξ
      simp only [this]
    · have h := h₃ _ (hb β) α hα
      change (A (β, b ∩ Iio β) \ A (α, b ∩ Iio β ∩ Iio α)).Finite at h
      rwa [inter_assoc, inter_eq_right.mpr (Iio_subset_Iio hα.le)] at h

end TopologyByExample
