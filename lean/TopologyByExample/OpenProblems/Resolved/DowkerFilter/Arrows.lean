/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Blocks

/-!
# Simultaneous directed tests

At each label, use two bits at transposed positions to specify one
direction of an edge. The only possible obstruction to tests at two
vertices is a loop or a common diagonal label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {I S : Type}

/-- The two positions recording one edge have interchanged endpoints. -/
def flip (p : (I × S) × S) : (I × S) × S := ((p.1.1, p.2), p.1.2)

theorem flip_flip (p : (I × S) × S) : flip (flip p) = p := rfl

/-- Directed edges towards the vertex `x`, with the specified labels and sources. -/
def arrows (H : Set (I × S)) (x : S) : Set ((I × S) × S) :=
  (fun a ↦ (a, x)) '' H

/-- All labels and sources appearing at either end of the given edges. -/
def anchors (E : Set ((I × S) × S)) :=
  Prod.fst '' E ∪ (fun p ↦ (flip p).1) '' E

/-- All vertices appearing at either end of the given edges. -/
def vertices (E : Set ((I × S) × S)) :=
  Prod.snd '' E ∪ (fun p ↦ (flip p).2) '' E

/-- Neither direction of a fresh directed edge has been specified. -/
def Fresh (E : Set ((I × S) × S)) (p : (I × S) × S) := p ∉ E ∧ flip p ∉ E

theorem fresh_anchor {E : Set ((I × S) × S)} {p : (I × S) × S}
    (h : p.1 ∉ anchors E) : Fresh E p :=
  ⟨fun hp ↦ h (.inl (mem_image_of_mem _ hp)), fun hp ↦ h (.inr ⟨_, hp, rfl⟩)⟩

theorem fresh_vertex {E : Set ((I × S) × S)} {p : (I × S) × S}
    (h : p.2 ∉ vertices E) : Fresh E p :=
  ⟨fun hp ↦ h (.inl (mem_image_of_mem _ hp)), fun hp ↦ h (.inr ⟨_, hp, rfl⟩)⟩

theorem anchors_small {E : Set ((I × S) × S)} (he : #E ≤ ℵ₁) : #(anchors E) ≤ ℵ₁ :=
  small_union (mk_image_le.trans he) (mk_image_le.trans he)

theorem vertices_small {E : Set ((I × S) × S)} (he : #E ≤ ℵ₁) : #(vertices E) ≤ ℵ₁ :=
  small_union (mk_image_le.trans he) (mk_image_le.trans he)

theorem no_reverse {A B : Set (I × S)} {x y : S}
    (ha : ∀ l ∈ A, l.2 ≠ y) (hb : ∀ l ∈ B, l.2 ≠ x)
    (hd : ∀ i, (i, x) ∈ A → (i, y) ∉ B) :
    ∀ p ∈ arrows A y ∪ arrows B x, flip p ∉ arrows A y ∪ arrows B x := by
  rintro _ (⟨⟨i, z⟩, hi, rfl⟩ | ⟨⟨i, z⟩, hi, rfl⟩)
    (⟨⟨j, w⟩, hj, h⟩ | ⟨⟨j, w⟩, hj, h⟩)
  · exact ha _ hi (Prod.mk.inj h).2.symm
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := (show (j = i ∧ w = y) ∧ x = z by simpa [flip] using h)
    exact hd _ hi hj
  · obtain ⟨⟨rfl, rfl⟩, rfl⟩ := (show (j = i ∧ w = x) ∧ y = z by simpa [flip] using h)
    exact hd _ hj hi
  · exact hb _ hi (Prod.mk.inj h).2.symm

/-- The extension property of the directed tests for one small block of
requirements. The two finite lists ask for edges in opposite directions. -/
def Tests (R : I × S → S → Prop) (D : Set S) (H : S → Set (I × S))
    (E : Set ((I × S) × S)) : Prop :=
  ∀ y : S, ∀ B : Set (I × S), B.Finite →
    (∀ C : Set ((I × S) × S), C.Countable → ∃ x ∈ D,
      ∀ p ∈ arrows (H x) y ∪ arrows B x, flip p ∉ arrows (H x) y ∪ arrows B x ∧
        Fresh E p ∧ Fresh C p) →
    ∃ x ∈ D, (∀ l ∈ H x, R l y) ∧ ∀ l ∈ B, R l x

/-- A family of directed graphs with simultaneous tests on small blocks. -/
structure Rich (R : I × S → S → Prop) : Prop where
  asymmetric : ∀ i x y, R (i, x) y → ¬ R (i, y) x
  positive : Positive R univ
  tests : ∀ (D : Set S), #D ≤ ℵ₁ → ∀ H : S → Set (I × S), (∀ x, (H x).Finite) →
    ∃ E : Set ((I × S) × S), #E ≤ ℵ₁ ∧ Tests R D H E

end TopologyByExample.Forcing.DowkerFilter
