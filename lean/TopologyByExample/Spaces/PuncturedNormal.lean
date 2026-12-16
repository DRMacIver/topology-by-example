/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedSupports
import all TopologyByExample.Spaces.MarkedSupports

/-!
# The punctured Σ-product is not normal

The sets of vectors supported entirely on the natural numbers or entirely on
their complement cannot be separated. A single spike on the second side
avoids all tests around spikes on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MarkedSupports

private def side (A : Set ℝ) := {x : Space | ∀ j ∉ A, value x j = 0}

private theorem side_closed (A : Set ℝ) : IsClosed (side A) := by
  simp only [side, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply j).comp emb.continuous) continuous_const

private theorem in_side (A : Set ℝ) {a : ℝ} (ha : a ∈ A) : spike a ∈ side A := by
  intro j hj
  have hne : j ≠ a := fun h ↦ hj (h.symm ▸ ha)
  simp [value, spike, point, hne]

/-- Supports in the natural numbers and their complement give two closed
sets which have no disjoint open neighbourhoods. -/
theorem not_normal : ¬ NormalSpace Space := by
  classical
  let A := range (Nat.cast : ℕ → ℝ)
  have hc : A.Countable := countable_range _
  have hi : A.Infinite := infinite_range_of_injective Nat.cast_injective
  have hd : Disjoint (side A) (side Aᶜ) := by
    apply disjoint_left.mpr
    intro x hx hy
    apply x.property
    apply Subtype.ext
    funext i
    by_cases h : i ∈ A
    · exact hy i (not_not.mpr h)
    exact hx i h
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation (side_closed A) (side_closed Aᶜ) hd
  choose B hb using fun a : A ↦ finite_test hu (hU (in_side A a.property))
  have : Countable A := hc.to_subtype
  have hs : (A ∪ ⋃ a, (B a : Set ℝ)).Countable :=
    hc.union (countable_iUnion fun a ↦ (B a).finite_toSet.countable)
  obtain ⟨b, hba, hbb⟩ : ∃ b : ℝ, b ∉ A ∧ ∀ a, b ∉ B a := by
    obtain ⟨b, _, hb⟩ := not_subset.mp (show ¬univ ⊆ A ∪ ⋃ a, (B a : Set ℝ) from
      fun h ↦ not_countable_univ (hs.mono h))
    exact ⟨b, fun h ↦ hb (Or.inl h), fun a h ↦ hb (Or.inr (mem_iUnion.mpr ⟨a, h⟩))⟩
  obtain ⟨C, hC⟩ := finite_test hv (hV (in_side Aᶜ hba))
  obtain ⟨a, ha, hac⟩ := not_subset.mp (show ¬A ⊆ C from fun h ↦ hi (C.finite_toSet.subset h))
  let x := point {a, b} (by simp) (insert_nonempty _ _)
  refine disjoint_left.mp hd' (hb ⟨a, ha⟩ x ?_) (hC x ?_)
  · intro j hj
    have hne : j ≠ b := fun e ↦ hbb ⟨a, ha⟩ (e ▸ hj)
    simp [x, point, value, spike, hne]
  intro j hj
  have hne : j ≠ a := fun e ↦ hac (e ▸ hj)
  simp [x, point, value, spike, hne]

end TopologyByExample.MarkedSupports
