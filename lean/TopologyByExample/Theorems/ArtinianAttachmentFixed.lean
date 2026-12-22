/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
public import TopologyByExample.Theorems.ArtinianProductFixed
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Fixed points for finite chain attachments

A map sending an old point into the chain attached there must send the
last connecting position into that same chain. Moving down from there
or up into the final segment gives a fixed point by finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

private theorem fixed_in_arm {f : ChainAttachment a m → ChainAttachment a m} (hf : Continuous f)
    {i : ι} {p : Fin (n + 1)} (he : f (arm i m) = arm i p) : ∃ x, f x = x := by
  rcases le_or_gt p m with hp | hp
  · let S := {j | ∃ k, f (arm i j) = arm i k ∧ k ≤ j}
    obtain ⟨j, ⟨k, hj, hk⟩, hmin⟩ := (toFinite S).exists_minimal ⟨m, p, he, hp⟩
    have hs := (arm_spec.mpr (show i = i ∧ k ≤ j from ⟨rfl, hk⟩)).map hf
    rw [hj] at hs
    have hmem : k ∈ S := by
      cases h : f (arm i k) with
      | old x => rw [h] at hs; exact (no_spec _ _ _ hs).elim
      | arm t l =>
        rw [h] at hs
        obtain ⟨rfl, hl⟩ := arm_spec.mp hs
        exact ⟨l, h, hl⟩
    exact ⟨arm i j, hj.trans (congrArg _ (hk.antisymm (hmin hmem hk)))⟩
  let S := {j | ∃ k, f (arm i j) = arm i k ∧ j ≤ k ∧ m < k}
  obtain ⟨j, ⟨k, hj, hk, hm⟩, hmax⟩ :=
    (toFinite S).exists_maximal ⟨m, p, he, hp.le, hp⟩
  have hs := (arm_spec.mpr (show i = i ∧ j ≤ k from ⟨rfl, hk⟩)).map hf
  rw [hj] at hs
  have hmem : k ∈ S := by
    cases h : f (arm i k) with
    | old x => rw [h] at hs; exact (hm.not_ge (across.mp hs).1).elim
    | arm t l =>
      rw [h] at hs
      obtain ⟨rfl, hl⟩ := arm_spec.mp hs
      exact ⟨l, h, hl, hm.trans_le hl⟩
  exact ⟨arm i j, hj.trans (congrArg _ ((hmax hmem hk).antisymm hk))⟩

/-- A finite chain at each marked point preserves and reflects the fixed-point property. -/
theorem fixed_iff : FixedPointProperty (ChainAttachment a m) ↔ FixedPointProperty X := by
  constructor
  · refine fun h ↦ ⟨fun f hf ↦ ?_⟩
    obtain ⟨x, hx⟩ := h.out (old ∘ f ∘ project)
      (old_closed.continuous.comp (hf.comp continuous_project))
    exact ⟨project x, congrArg project hx⟩
  refine fun h ↦ ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (project ∘ f ∘ old)
    (continuous_project.comp (hf.comp old_closed.continuous))
  change project (f (old x)) = x at hx
  cases he : f (old x) with
  | old y =>
    rw [he] at hx
    exact ⟨old x, he.trans (congrArg old hx)⟩
  | arm i j =>
    rw [he] at hx
    change a i = x at hx
    subst x
    have hs := (below i (le_refl m)).map hf
    rw [he] at hs
    cases hh : f (arm i m) with
    | old y => rw [hh] at hs; exact (no_spec _ _ _ hs).elim
    | arm t k =>
      rw [hh] at hs
      obtain ⟨rfl, _⟩ := arm_spec.mp hs
      exact fixed_in_arm hf hh

end TopologyByExample.ChainAttachment
