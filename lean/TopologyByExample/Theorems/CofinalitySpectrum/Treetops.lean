/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Cofinal
public import TopologyByExample.Theorems.CofinalitySpectrum.Tree
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Reduction to regular sequences

It suffices to bound strictly increasing sequences indexed by infinite regular cardinals.
Any nonempty well-ordered chain without a last member has such a cofinal subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

open Order

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  {T : Tree B X} {κ : Cardinal.{u}}

/-- Upper bounds for increasing chains of precisely the indicated order type. -/
def Tree.Bounds (T : Tree B X) (μ : Cardinal.{u}) : Prop :=
  ∀ w : Stage μ → Word B X, (∀ i, w i ∈ T.node) → Chain w →
    ∃ z ∈ T.node, ∀ i, (w i).Prefix z

theorem Tree.treetops_of_regular (h : ∀ μ ≤ κ, μ.IsRegular → T.Bounds μ) : T.Treetops κ := by
  intro I _ _ hI w hw hc
  cases isEmpty_or_nonempty I with
  | inl he =>
    obtain ⟨z, hz, _⟩ := T.root
    exact ⟨z, hz, isEmptyElim⟩
  | inr hi =>
    have le_word {i j : I} (hij : i ≤ j) : (w i).Prefix (w j) := by
      rcases hij.eq_or_lt with rfl | hlt
      · exact .refl _
      exact (hc hlt).1
    by_cases ht : ∃ i : I, IsTop i
    · obtain ⟨i, ht⟩ := ht
      exact ⟨w i, hw i, fun j ↦ le_word (ht j)⟩
    have : NoMaxOrder I := ⟨fun i ↦ by
      by_contra! hn
      exact ht ⟨i, hn⟩⟩
    have hr : (cof I).IsRegular := ⟨aleph0_le_cof, (cof_ord_cof I).ge⟩
    obtain ⟨f, hf, hcof⟩ := cofinal_sequence (Y := I) rfl
    obtain ⟨z, hz, htop⟩ := h _ ((cof_le_cardinalMk I).trans hI) hr (w ∘ f)
      (fun i ↦ hw (f i)) (fun _ _ h ↦ hc (hf h))
    refine ⟨z, hz, fun i ↦ ?_⟩
    obtain ⟨j, hj⟩ := hcof i
    exact (le_word hj).trans (htop j)

end TopologyByExample.CofinalitySpectrum
