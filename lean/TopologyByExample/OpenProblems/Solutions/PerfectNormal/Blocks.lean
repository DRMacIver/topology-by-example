/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Selection
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Finite

/-!
# Finite tests for the ordinal construction

The graph r associates a set of smaller or equal ordinals to each point. A set
is large if no finite collection of earlier sets covers it. A new set is decided
on each earlier set if membership there depends on finitely many old coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- No finite family of blocks indexed below a covers E. -/
def Large (a r E : ZFSet.{0}) : Prop :=
  ∀ B : Set ZFSet.{0}, B.Finite → B ⊆ a.toSet → ∃ x ∈ E, ∀ b ∈ B, x ∉ apply r b

/-- Membership on each old block is decided by finitely many earlier coordinates. -/
def Decided (a r U : ZFSet.{0}) : Prop :=
  ∀ b ∈ a, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ a.toSet ∧
    ∀ x ∈ apply r b, ∀ y ∈ apply r b,
      (∀ c ∈ B, x ∈ apply r c ↔ y ∈ apply r c) → (x ∈ U ↔ y ∈ U)

/-- At x, a neighbourhood contains the block at x minus finitely many earlier blocks. -/
def BasicOpen (X K U : ZFSet.{0}) : Prop :=
  U ⊆ X ∧ ∀ x ∈ U, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
    ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) → y ∈ U

/-- Membership in a value of a graph is definable even for partial graphs. -/
theorem mem_apply_def (M : Set ZFSet.{0}) [TransitiveModel M] (x r b : ℕ) :
    DefinablePred M (fun ρ ↦ ρ x ∈ apply (ρ r) (ρ b)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ Y ∈ M, ZFSet.pair (ρ b) Y ∈ ρ r ∧ ρ x ∈ Y) :=
    DefinablePred.ex ((Delta0Pred.pair_mem trans nonempty (b + 1) 0 (r + 1)).toDefinable.and
      (DefinablePred.mem nonempty (x + 1) 0))
  refine h.of_iff fun ρ hρ ↦ ?_
  rw [apply, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨Y, _, hp, hy⟩
    exact ⟨Y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hy⟩
  · rintro ⟨Y, hY, hy⟩
    obtain ⟨hYr, hp⟩ := ZFSet.mem_sep.mp hY
    exact ⟨Y, trans (ran_mem (hρ r)) hYr, hp, hy⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
