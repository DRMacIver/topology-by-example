/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Axiom
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# Companions for two kinds of bookkeeping requests

Use a listed preserving order itself. For any other relation, look
for a preserving order with monotone labels contained in rows of the
relation, reaching arbitrarily high points densely. These requirements
refer only to the two relations, the domain and the family to be kept.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

/-- An order on `W` with monotone labels. Each label lies in some row of
`S` and arbitrarily high points occur densely. -/
@[expose] def Labelled (V : Set ZFSet.{u}) (W R S : ZFSet.{u}) : Prop :=
  ∃ l ∈ V,
    (∀ ξ ∈ W, ∃ β ∈ W, ∀ x ∈ W, ZFSet.pair ξ x ∈ l → ZFSet.pair β x ∈ S) ∧
    (∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair η ξ ∈ R → ∀ x ∈ W,
      ZFSet.pair ξ x ∈ l → ZFSet.pair η x ∈ l) ∧
    ∀ γ ∈ W, ∀ ξ ∈ W, ∃ η ∈ W, ZFSet.pair η ξ ∈ R ∧
      ∃ x ∈ W, γ ∈ x ∧ ZFSet.pair η x ∈ l

/-- If `S` is a preserving order then select it. Otherwise select a preserving
order, with labels if possible. Requirements on `R` are conditional on the
existence of preserving orders in the model in question. -/
@[expose] def Selects (V : Set ZFSet.{u}) (W O B R S : ZFSet.{u}) : Prop :=
  (KeepingOrder V W O B S → R = S) ∧
    ∀ D ∈ V, D ⊆ ZFSet.prod W W → KeepingOrder V W O B D →
      KeepingOrder V W O B R ∧ (¬ KeepingOrder V W O B S → Labelled V W D S → Labelled V W R S)

/-- There is always a selection, including in models in which the family
has ceased to be unbounded. -/
theorem exists_selection {V : Set ZFSet.{u}} {W O B S : ZFSet.{u}}
    (hs : S ∈ V) (hss : S ⊆ ZFSet.prod W W) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Selects V W O B R S := by
  by_cases h : KeepingOrder V W O B S
  · exact ⟨S, hs, hss, fun _ ↦ rfl, fun _ _ _ _ ↦ ⟨h, fun hn ↦ (hn h).elim⟩⟩
  by_cases h₁ : ∃ D ∈ V, D ⊆ ZFSet.prod W W ∧ KeepingOrder V W O B D ∧ Labelled V W D S
  · obtain ⟨D, hd, hds, hk, hl⟩ := h₁
    exact ⟨D, hd, hds, fun hh ↦ (h hh).elim, fun _ _ _ _ ↦ ⟨hk, fun _ _ ↦ hl⟩⟩
  by_cases h₂ : ∃ D ∈ V, D ⊆ ZFSet.prod W W ∧ KeepingOrder V W O B D
  · obtain ⟨D, hd, hds, hk⟩ := h₂
    exact ⟨D, hd, hds, fun hh ↦ (h hh).elim, fun D' hd' hs' hk' ↦
      ⟨hk, fun _ hl ↦ (h₁ ⟨D', hd', hs', hk', hl⟩).elim⟩⟩
  exact ⟨S, hs, hss, fun _ ↦ rfl, fun D hd hds hk ↦ (h₂ ⟨D, hd, hds, hk⟩).elim⟩

private theorem pure_labelled (w r s : ℕ) :
    PureFormula.{u} fun V ρ ↦ Labelled V (ρ w) (ρ r) (ρ s) := by
  unfold Labelled
  pure_terms

/-- Uniform formula for the selection rule. -/
theorem pure_selects (w o b r s : ℕ) :
    PureFormula.{u} fun V ρ ↦ Selects V (ρ w) (ρ o) (ρ b) (ρ r) (ρ s) := by
  refine ((pure_keepingOrder s w o b).imp (PureDelta0.eq r s).toPureFormula).and ?_
  exact ((PureDelta0.subsetProd 0 (w + 1) (w + 1)).toPureFormula.imp
    ((pure_keepingOrder 0 (w + 1) (o + 1) (b + 1)).imp
    ((pure_keepingOrder (r + 1) (w + 1) (o + 1) (b + 1)).and
    ((pure_keepingOrder (s + 1) (w + 1) (o + 1) (b + 1)).not.imp
    ((pure_labelled (w + 1) 0 (s + 1)).imp
      (pure_labelled (w + 1) (r + 1) (s + 1))))))).all

end TopologyByExample.Forcing.RandomFree
