/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Closed unbounded and stationary sets of countable ordinals

Consequences of the pressing-down lemma in the form in which they are used: a function on a
stationary set whose values are determined, up to countably many possibilities, by smaller ordinals
is constant on a stationary subset; and the ordinals closed under a function form a closed unbounded
set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.CountableStationary

theorem cof_omegaOne : Order.cof OmegaOne = ℵ₁ :=
  (Ordinal.cof_toType _).trans (by simp)

theorem cof_ne : Order.cof OmegaOne ≠ ℵ₀ := by
  rw [cof_omegaOne]
  exact aleph0_lt_aleph_one.ne'

instance : IsRegularCardinalOrder OmegaOne where
  type_lt_le_ord_cof := by
    rw [cof_omegaOne]
    change Ordinal.type (α := (Ordinal.omega 1 : Ordinal.{0}).ToType) (· < ·) ≤ _
    rw [Ordinal.type_toType, ord_aleph]

/-- A stationary set divided into countably many pieces has a stationary piece. -/
theorem exists_fiber {α : Type} {S : Set OmegaOne} (hS : IsStationary S) (f : OmegaOne → α)
    (hf : (f '' S).Countable) : ∃ a, IsStationary {β ∈ S | f β = a} := by
  have : Countable (f '' S) := hf.to_subtype
  obtain ⟨a, ha⟩ := (isStationary_iUnion_iff_of_countable (ι := f '' S)
    (f := fun a ↦ {β ∈ S | f β = a}) cof_ne).1
      (hS.mono fun β hβ ↦ mem_iUnion.2 ⟨⟨f β, β, hβ, rfl⟩, hβ, rfl⟩)
  exact ⟨a, ha⟩

/-- Pressing down for functions with values in countable sets growing with the ordinal. -/
theorem exists_constant {α : Type} {S : Set OmegaOne} (hS : IsStationary S) (f : OmegaOne → α)
    (r : OmegaOne → OmegaOne) (hr : ∀ β ∈ S, r β < β)
    (hf : ∀ μ, (f '' {β ∈ S | r β = μ}).Countable) : ∃ a, IsStationary {β ∈ S | f β = a} := by
  obtain ⟨μ, hμ⟩ := exists_isStationary_preimage_singleton cof_ne hS hr
  obtain ⟨a, ha⟩ := exists_fiber hμ f (hf μ)
  exact ⟨a, ha.mono fun β hβ ↦ ⟨hβ.1.1, hβ.2⟩⟩

/-- The limit ordinals closed under a function form a closed unbounded set. -/
theorem isClub_closed (h : OmegaOne → OmegaOne) :
    IsClub {β | ⊥ < β ∧ ∀ δ < β, succ δ < β ∧ h δ < β} := by
  have h₁ : IsClub {β | ∀ δ < β, β ∈ Ioi (max (succ δ) (h δ))} :=
    IsClub.diag cof_ne fun δ ↦ isClub_Ioi _
  have h₂ := (isClub_Ioi (⊥ : OmegaOne)).inter cof_ne h₁
  convert h₂ using 1
  ext β
  simp only [mem_inter_iff, mem_Ioi, mem_ofPred_eq, max_lt_iff]

/-- A stationary set is uncountable. -/
theorem not_countable_of_isStationary {S : Set OmegaOne} (hS : IsStationary S) : ¬S.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨β, hβ, hbβ⟩ := hS (isClub_Ioi b)
  exact (hb hβ).not_gt hbβ

/-- An uncountable set contains elements above every ordinal. -/
theorem exists_gt_mem {S : Set OmegaOne} (hS : ¬S.Countable) (b : OmegaOne) : ∃ β ∈ S, b < β := by
  by_contra! h
  exact hS ((OmegaOne.countable_Iic b).mono fun β hβ ↦ h β hβ)

end TopologyByExample.OpenProblems.Resolved.CountableStationary
