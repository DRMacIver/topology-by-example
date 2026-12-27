/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.Rigid
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Two leaves over each point of the finite-subset order

The extra minimal points select a leaf above each point of the fourth level.
Their number is exponential in the size of the underlying order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Set Function Topology

/-- Ordinary points, two leaves over each ordinary point, and selectors of top-level leaves. -/
inductive Node (I : Type)
  | core (p : Point I)
  | leaf (p : Point I) (b : Bool)
  | pick (f : Subsets I → Bool)

open Node

variable {I : Type} [LinearOrder I]

/-- The fourth level of the finite-subset order. -/
abbrev upper (g : Subsets I) : Point I := ⟨g, 3⟩

/-- A selector is strictly below precisely its chosen leaves. -/
def Below : Node I → Node I → Prop
  | core p, core q => p ≤ q
  | core p, leaf q _ => p ≤ q
  | leaf p b, leaf q c => p = q ∧ b = c
  | pick f, leaf q b => q.level = 3 ∧ f q.set = b
  | pick f, pick g => f = g
  | _, _ => False

instance : PartialOrder (Node I) where
  le := Below
  le_refl x := by cases x <;> simp [Below]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp [Below] <;> grind [le_trans]
  le_antisymm x y := by
    cases x <;> cases y <;> simp [Below] <;> grind [le_antisymm]

instance : TopologicalSpace (Node I) := Topology.upperSet _
instance : Topology.IsUpperSet (Node I) := ⟨rfl⟩

/-- The topology consists of upper sets. -/
theorem isOpen_iff {U : Set (Node I)} : IsOpen U ↔ IsUpperSet U :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-- The least open neighbourhood of a point. -/
theorem open_above (x : Node I) : IsOpen (Ici x) := isOpen_iff.mpr (IsUpperSet.Ici _)

/-- The order is recovered from specialization. -/
theorem t0 : T0Space (Node I) :=
  ⟨fun _ _ h ↦ le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)⟩

@[simp] theorem core_le_core {p q : Point I} : core p ≤ core q ↔ p ≤ q := Iff.rfl
@[simp] theorem core_le_leaf {p q : Point I} {b} : core p ≤ leaf q b ↔ p ≤ q := Iff.rfl

@[simp] theorem pick_le_leaf {f : Subsets I → Bool} {p : Point I} {b} :
    pick f ≤ leaf p b ↔ p.level = 3 ∧ f p.set = b := Iff.rfl

@[simp] theorem leaf_le {p : Point I} {b} {x : Node I} :
    leaf p b ≤ x ↔ leaf p b = x := by
  cases x <;> change Below _ _ ↔ _ <;> simp [Below]

/-- There are no other maximal points. -/
theorem maximal_iff {x : Node I} :
    (∀ y, x ≤ y → x = y) ↔ ∃ p b, x = leaf p b := by
  constructor
  · intro h
    cases x with
    | core p => cases h (leaf p false) (core_le_leaf.mpr le_rfl)
    | leaf p b => exact ⟨p, b, rfl⟩
    | pick f => cases h (leaf (upper ∅) (f ∅)) ⟨rfl, rfl⟩
  · rintro ⟨p, b, rfl⟩ _ h
    exact leaf_le.mp h

/-- A leaf is isolated. -/
theorem open_leaf (p : Point I) (b : Bool) : IsOpen ({leaf p b} : Set (Node I)) :=
  isOpen_iff.mpr fun _ _ h hmem ↦ by
    obtain rfl := mem_singleton_iff.mp hmem
    exact (leaf_le.mp h).symm

/-- Every point lies below a leaf. -/
theorem leaf_above (x : Node I) : ∃ p b, x ≤ leaf p b := by
  cases x with
  | core p => exact ⟨p, false, core_le_leaf.mpr le_rfl⟩
  | leaf p b => exact ⟨p, b, le_rfl⟩
  | pick f => exact ⟨upper ∅, f ∅, ⟨rfl, rfl⟩⟩

/-- No ordinary point is below every point of the top level. -/
theorem exists_above_missed [Uncountable I] (p : Point I) :
    ∃ g, ¬ p ≤ upper g := by
  obtain ⟨g, hg⟩ := exists_far (countable_singleton p.set)
  refine ⟨g, fun h ↦ hg p.set rfl p.level 3 ?_⟩
  rw [symmDiff_comm]
  exact Point.link_of_le h

/-- Order comparison reduces to inclusion of the sets of leaves above two points. -/
theorem le_of_leaves [Uncountable I] {x y : Node I}
    (h : ∀ p b, y ≤ leaf p b → x ≤ leaf p b) : x ≤ y := by
  cases y with
  | leaf p b => exact h p b le_rfl
  | core p =>
    have hf := h p false (core_le_leaf.mpr le_rfl)
    have ht := h p true (core_le_leaf.mpr le_rfl)
    cases x with
    | core _ => exact core_le_core.mpr (core_le_leaf.mp hf)
    | leaf _ _ =>
      simp at hf ht
      grind
    | pick _ =>
      simp at hf ht
      grind
  | pick g =>
    have hu (a : Subsets I) := h (upper a) (g a) ⟨rfl, rfl⟩
    cases x with
    | core p =>
      obtain ⟨a, ha⟩ := exists_above_missed p
      exact (ha (core_le_leaf.mp (hu a))).elim
    | pick f => exact funext fun a ↦ (pick_le_leaf.mp (hu a)).2
    | leaf p b =>
      obtain ⟨a, ha⟩ := exists_above_missed p
      exact (ha (Node.leaf.inj (leaf_le.mp (hu a))).1.le).elim

end TopologyByExample.FiniteSubsetOrder.LeafPairs
