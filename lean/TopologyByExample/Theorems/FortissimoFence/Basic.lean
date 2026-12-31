/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin046
public import Mathlib.Order.Filter.Cocardinal

/-!
# A fan of infinite fences with a Fortissimo space of endpoints

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

/-- Vertices and edges in the half-infinite path, represented by their endpoints. -/
abbrev D := {d : ℕ × ℕ // d.1 ≤ d.2 ∧ d.2 ≤ d.1 + 1}

/-- The left end of a vertex or edge. -/
def L (d : D) := d.val.1

/-- The right end of a vertex or edge. -/
def R (d : D) := d.val.2

/-- The initial vertex of the path. -/
def z : D := ⟨(0, 0), le_rfl, Nat.zero_le _⟩

/-- Incidence, ordered by inclusion. -/
def sub (d e : D) := L e ≤ L d ∧ R d ≤ R e

theorem low (n : ℕ) : {d : D | R d ≤ n}.Finite := by
  refine (((finite_Iic n).prod (finite_Iic n)).preimage
    (Subtype.val_injective (p := fun z : ℕ × ℕ ↦ z.1 ≤ z.2 ∧ z.2 ≤ z.1 + 1)).injOn).subset ?_
  exact fun d h ↦ ⟨d.property.1.trans h, h⟩

/-- The levels of an arm, with `none` for the endpoint. -/
abbrev T := Option D

/-- One fence with an endpoint for each label, with all initial vertices
topologically indistinguishable. -/
def Space (A : Type*) := Fortissimo A × T

variable {A : Type*}

/-- The distinguished label sees cofinitely many arms at finite levels
and cocountably many at the endpoint. -/
def Opens (U : Set (Space A)) : Prop :=
  (∀ i j, (i, some z) ∈ U → (j, some z) ∈ U) ∧
  (∀ i d e, (i, some d) ∈ U → sub d e → (i, some e) ∈ U) ∧
  (∀ d, (Fortissimo.point, some d) ∈ U → ∀ᶠ i in cofinite, (i, some d) ∈ U) ∧
  (∀ i, (i, none) ∈ U → ∃ N, ∀ d, N ≤ R d → (i, some d) ∈ U) ∧
  ((Fortissimo.point, none) ∈ U → ∀ᶠ i in cocountable, (i, none) ∈ U)

instance : TopologicalSpace (Space A) where
  IsOpen := Opens
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ _ _ _ ↦ trivial,
    fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩,
    fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter := by
    intro U V h k
    refine ⟨fun i j x ↦ ⟨h.1 i j x.1, k.1 i j x.2⟩,
      fun i d e x y ↦ ⟨h.2.1 i d e x.1 y, k.2.1 i d e x.2 y⟩,
      fun d x ↦ (h.2.2.1 d x.1).and (k.2.2.1 d x.2), ?_,
      fun x ↦ (h.2.2.2.2 x.1).and (k.2.2.2.2 x.2)⟩
    intro i x
    obtain ⟨m, hm⟩ := h.2.2.2.1 i x.1
    obtain ⟨n, hn⟩ := k.2.2.2.1 i x.2
    exact ⟨max m n, fun d hd ↦ ⟨hm d ((le_max_left _ _).trans hd),
      hn d ((le_max_right _ _).trans hd)⟩⟩
  isOpen_sUnion := by
    intro S h
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rintro i j ⟨U, hu, hx⟩
      exact ⟨U, hu,(h U hu).1 i j hx⟩
    · rintro i d e ⟨U, hu, hx⟩ he
      exact ⟨U, hu,(h U hu).2.1 i d e hx he⟩
    · rintro d ⟨U, hu, hx⟩
      exact ((h U hu).2.2.1 d hx).mono fun i hi ↦ ⟨U, hu, hi⟩
    · rintro i ⟨U, hu, hx⟩
      obtain ⟨n, hn⟩ := (h U hu).2.2.2.1 i hx
      exact ⟨n, fun d hd ↦ ⟨U, hu, hn d hd⟩⟩
    · rintro ⟨U, hu, hx⟩
      exact ((h U hu).2.2.2.2 hx).mono fun i hi ↦ ⟨U, hu, hi⟩

theorem op {U : Set (Space A)} : IsOpen U ↔ Opens U := Iff.rfl

instance : Nonempty (Space A) := ⟨(Fortissimo.point, none)⟩

end

end TopologyByExample.FortissimoFence
