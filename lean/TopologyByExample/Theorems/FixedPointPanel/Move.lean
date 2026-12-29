/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Strip
public import Mathlib.Logic.Relation
import Mathlib.Tactic.Linarith

/-!
# Replacing a subarc by a second edge of a planar disk

A panel consists of two graphs in a three-dimensional chart
meeting at their endpoints. Its closed region lies in a given open
patch and misses the complementary parts of the arc except where
the two graphs meet. We remember the parametrisation throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [TopologicalSpace X]

/-- A single panel from `β` to `γ` on the unit interval, with
the closed swept strip contained in `O`. -/
structure Diagram (O : Set X) (β γ : ℝ → X) (e : V → X) (a b : ℝ)
    (l r : ℝ → ℝ) : Prop where
  /-- The coordinate chart. -/
  chart : IsOpenEmbedding e
  /-- The left endpoint is interior. -/
  left : 0 < a
  /-- A nondegenerate panel. -/
  lt : a < b
  /-- The right endpoint is interior. -/
  right : b < 1
  /-- Continuous heights with common endpoints. -/
  heights : Heights a b l r
  /-- Each interior fibre has positive length. -/
  strict : ∀ s ∈ Ioo a b, l s < r s
  /-- All motion occurs in the patch. -/
  inside : strip e a b l r ⊆ O
  /-- Initial parametrised arc. -/
  start : ∀ s ∈ Icc a b, β s = e (s, 0, l s)
  /-- Final parametrised arc. -/
  finish : ∀ s ∈ Icc a b, γ s = e (s, 0, r s)
  /-- The complementary subarcs are stationary. -/
  outside : ∀ u ∈ Icc (0 : ℝ) 1, u ∉ Ioo a b → β u = γ u
  /-- No complementary point is swept up by the moving part. -/
  clear : ∀ s ∈ Ioo a b, ∀ z ∈ Icc (l s) (r s), ∀ u ∈ Icc (0 : ℝ) 1,
    u ∉ Ioo a b → e (s, 0, z) ≠ β u

/-- A change along a single panel. -/
def Move (O : Set X) (β γ : ℝ → X) : Prop :=
  ∃ e a b l r, Diagram O β γ e a b l r

variable {O : Set X} {β γ : ℝ → X}

/-- Reverse a panel by reversing the height coordinate. -/
theorem Move.symm (h : Move O β γ) : Move O γ β := by
  obtain ⟨e, a, b, l, r, D⟩ := h
  let F : V ≃ₜ V :=
    { toFun := fun x ↦ (x.1, x.2.1, -x.2.2)
      invFun := fun x ↦ (x.1, x.2.1, -x.2.2)
      left_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (neg_neg _))
      right_inv := fun _ ↦ Prod.ext rfl (Prod.ext rfl (neg_neg _))
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  refine ⟨e ∘ F, a, b, fun s ↦ -r s, fun s ↦ -l s, D.chart.comp F.isOpenEmbedding,
    D.left, D.lt, D.right, ⟨D.lt.le, D.heights.upper.neg, D.heights.lower.neg,
      fun s hs ↦ neg_le_neg (D.heights.order s hs), congrArg Neg.neg D.heights.left.symm,
      congrArg Neg.neg D.heights.right.symm⟩, fun s hs ↦ neg_lt_neg (D.strict s hs),
    ?_, ?_, ?_, fun u hu hn ↦ (D.outside u hu hn).symm, ?_⟩
  · rintro _ ⟨s, hs, z, hz, rfl⟩
    exact D.inside ⟨s, hs, -z, ⟨le_neg.mpr hz.2, neg_le.mpr hz.1⟩, rfl⟩
  · intro s hs
    change γ s = e (s, 0, - -r s)
    rw [neg_neg]
    exact D.finish s hs
  · intro s hs
    change β s = e (s, 0, - -l s)
    rw [neg_neg]
    exact D.start s hs
  · intro s hs z hz u hu hn
    rw [← D.outside u hu hn]
    exact D.clear s hs (-z) ⟨le_neg.mpr hz.2, neg_le.mpr hz.1⟩ u hu hn

/-- A finite sequence of panel moves can also be reversed. -/
theorem reverse (h : Relation.ReflTransGen (Move O) β γ) :
    Relation.ReflTransGen (Move O) γ β := by
  induction h with
  | refl => exact .refl
  | tail _ h ih => exact .head h.symm ih

end TopologyByExample.FixedPointIndex.Panel
