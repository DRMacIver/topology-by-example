/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Move
import Mathlib.Tactic.Linarith

/-!
# Combining panel moves across stationary intervals

Two pieces of the moving arc may be handled separately even
when some of the complementary parameters have already been
changed. A separating interval on which the two paths agree is
left untouched.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

variable {X : Type} [TopologicalSpace X]

/-- Change from `σ` to `τ` on an open interval, allowing both
alternatives on complementary parameters. -/
def Switch (O : Set X) (σ τ : ℝ → X) (a b : ℝ) : Prop :=
  ∀ β γ : ℝ → X, (∀ u ∈ Icc (0 : ℝ) 1, β u = σ u ∨ β u = τ u) →
    EqOn β σ (Ioo a b) → EqOn γ τ (Ioo a b) → EqOn β γ (Ioo a b)ᶜ →
    Relation.ReflTransGen (Move O) β γ

variable {O : Set X} {σ τ : ℝ → X} {a b p q : ℝ}

/-- Agreeing paths require no changes. -/
theorem Switch.same (h : EqOn σ τ (Ioo a b)) : Switch O σ τ a b := by
  intro β γ _ hβ hγ hout
  have heq : β = γ := by
    funext u
    by_cases hu : u ∈ Ioo a b
    · exact (hβ hu).trans ((h hu).trans (hγ hu).symm)
    exact hout hu
  exact heq ▸ Relation.ReflTransGen.refl

/-- Ignore any stationary interval extending past either end. -/
theorem Switch.empty (h : b ≤ a) : Switch O σ τ a b :=
  .same fun _ hu ↦ (h.not_gt (hu.1.trans hu.2)).elim

/-- Split at a stationary interval, which may overhang one or
both ends of the original interval. -/
theorem Switch.split (hp : p < b) (hq : a < q) (hpq : p ≤ q)
    (hd : EqOn σ τ (Icc p q)) (hl : Switch O σ τ a p) (hr : Switch O σ τ q b) :
    Switch O σ τ a b := by
  intro β γ hmix hβ hγ hout
  let η (u : ℝ) := if u < p then γ u else β u
  have hleft {u : ℝ} (hu : u < p) : η u = γ u := ite_eq_left hu
  have hright {u : ℝ} (hu : p ≤ u) : η u = β u := ite_eq_right hu.not_gt
  have hab {u : ℝ} (hu : u ∈ Ioo a p) : u ∈ Ioo a b := ⟨hu.1, hu.2.trans hp⟩
  have hqb {u : ℝ} (hu : u ∈ Ioo q b) : u ∈ Ioo a b := ⟨hq.trans hu.1, hu.2⟩
  have hl' : Relation.ReflTransGen (Move O) β η := by
    refine hl β η hmix (hβ.mono fun _ ↦ hab)
      (fun u hu ↦ (hleft hu.2).trans (hγ (hab hu))) ?_
    intro u hu
    rcases lt_or_ge u p with hu' | hu'
    · rw [hleft hu']
      exact hout (fun hv ↦ hu ⟨hv.1, hu'⟩)
    exact (hright hu').symm
  refine hl'.trans (hr η γ ?_ (fun u hu ↦
    (hright (hpq.trans hu.1.le)).trans (hβ (hqb hu))) (hγ.mono fun _ ↦ hqb) ?_)
  · intro u hu
    rcases lt_or_ge u p with hu' | hu'
    · rw [hleft hu']
      by_cases hv : u ∈ Ioo a b
      · exact Or.inr (hγ hv)
      rw [← hout hv]
      exact hmix u hu
    rw [hright hu']
    exact hmix u hu
  · intro u hu
    rcases lt_or_ge u p with hu' | hu'
    · exact hleft hu'
    rw [hright hu']
    by_cases hv : u ∈ Ioo a b
    · have huq : u ≤ q := le_of_not_gt fun h ↦ hu ⟨h, hv.2⟩
      exact (hβ hv).trans ((hd ⟨hu', huq⟩).trans (hγ hv).symm)
    exact hout hv

end TopologyByExample.FixedPointIndex.Panel
