/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeTower.Prune

/-!
# Unbounded parts of relations

For excluding Souslin trees, the only maps needed from the relations to a
coloured forest are maps preserving edges on an unbounded domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel

variable {V Z : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel Z] {S : ZFSet.{u}}

local notation "O" => aleph1In V

/-- Every antichain is bounded in the first uncountable ordinal. -/
def BoundedAnti (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ aleph1In V → (∀ a ∈ A, ∀ b ∈ A, ZFSet.pair a b ∉ S) →
    ∃ β ∈ aleph1In V, A ⊆ β

theorem BoundedAnti.down (h : BoundedAnti Z S) (hs : V ⊆ Z) (ho : aleph1In Z = O) :
    BoundedAnti V S := by
  unfold BoundedAnti at h
  rw [ho] at h
  exact fun A ha ↦ h A (hs ha)

/-- A partial map on an unbounded domain preserving the indicated edges.
Only the existence of an image is needed, so single-valuedness is immaterial. -/
def Lift (W S e T : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod W W ∧
    (∀ γ ∈ W, ∃ a ∈ W, γ ∈ a ∧ ∃ x ∈ W, ZFSet.pair a x ∈ e) ∧
    ∀ a ∈ W, ∀ b ∈ W, ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair a x ∈ e → ZFSet.pair b y ∈ e →
      ZFSet.pair a b ∈ S → ZFSet.pair x y ∈ T

end TopologyByExample.Forcing.FreeTower
