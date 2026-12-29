/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A common lower bound of two relations on ω₁

Use pairs of rows but the disjoint sum of the column sets. A putative
reduction to the disjoint sum of countably many copies of ω₁ would pick
columns from one side cofinally often in each copy. These choices give
a reduction of one of the original relations.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileTukeyColumns

open SpmAndArxivSurveys

private abbrev W := OmegaOne

private def test (R T : W → W → Prop) (p : W × W) : W ⊕ W → Prop
  | .inl a => R p.1 a
  | .inr b => T p.2 b

private theorem splits (R T : W → W → Prop)
    (h : IsTukeyBelow (test R T) aleph0TimesOmega1Rel) :
    IsTukeyBelow R aleph0TimesOmega1Rel ∨ IsTukeyBelow T aleph0TimesOmega1Rel := by
  classical
  obtain ⟨f, g, h⟩ := h
  let left (n : ℕ) := ∀ α : W, ∃ β ≥ α, ∃ c : W, g (n, β) = .inl c
  by_cases hl : ∀ x : W, ∃ y : W, left (f (x, y)).1
  · left
    choose y hy using hl
    choose! β hβ c hc using fun n (hn : left n) α ↦ hn α
    refine ⟨fun x ↦ f (x, y x), fun d ↦ c d.1 d.2, ?_⟩
    rintro x ⟨n, α⟩ ⟨he, hα⟩
    have hn : left n := (show (f (x, y x)).1 = n from he) ▸ hy x
    have hx := h (x, y x) (n, β n α) ⟨he, hα.trans (hβ n hn α)⟩
    rw [hc n hn α] at hx
    exact hx
  right
  push Not at hl
  obtain ⟨x, hx⟩ := hl
  have hr (n : ℕ) (hn : ¬ left n) (α : W) : ∃ β ≥ α, ∃ c : W, g (n, β) = .inr c := by
    unfold left at hn
    push Not at hn
    obtain ⟨γ, hγ⟩ := hn
    refine ⟨max γ α, le_max_right _ _, ?_⟩
    cases he : g (n, max γ α) with
    | inl c => exact (hγ _ (le_max_left _ _) c he).elim
    | inr c => exact ⟨c, rfl⟩
  choose! β hβ c hc using hr
  refine ⟨fun y ↦ f (x, y), fun d ↦ c d.1 d.2, ?_⟩
  rintro y ⟨n, α⟩ ⟨he, hα⟩
  have hn : ¬ left n := (show (f (x, y)).1 = n from he) ▸ hx y
  have hy := h (x, y) (n, β n α) ⟨he, hα.trans (hβ n hn α)⟩
  rw [hc n hn α] at hy
  exact hy

/-- Relations outside the lower cone of the disjoint sum are downwards-directed. -/
public theorem op1727 : MooreTukeyClassAboveAleph0Omega1DownwardsDirected := by
  intro R T hr ht
  have hw : ℵ₀ ≤ #W := aleph0_le_mk _
  obtain ⟨p⟩ : Nonempty (W ≃ W × W) := Cardinal.eq.mp (by rw [mk_prod, lift_id, mul_eq_self hw])
  obtain ⟨q⟩ : Nonempty (W ≃ W ⊕ W) := Cardinal.eq.mp (by rw [mk_sum, lift_id, add_eq_self hw])
  refine ⟨fun a b ↦ test R T (p a) (q b), ?_,
    ⟨fun a ↦ (p a).1, fun b ↦ q.symm (.inl b), ?_⟩,
    ⟨fun a ↦ (p a).2, fun b ↦ q.symm (.inr b), ?_⟩⟩
  · rintro ⟨f, g, h⟩
    apply (splits R T ?_).elim hr ht
    refine ⟨f ∘ p.symm, q ∘ g, fun a b hb ↦ ?_⟩
    simpa using h (p.symm a) b hb
  · intro a b h
    simpa [test] using h
  intro a b h
  simpa [test] using h

assert_standard_axioms op1727

end TopologyByExample.OpenProblems.Resolved.ProfileTukeyColumns
