/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBatches

/-!
# Organizing compact-response batches along a well-order

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] [LinearOrder X]

/-- Countable batches covering the space together with the
avoidance needed by the winning strategy. -/
structure Ordered (B : Bounds X) (V D : X → Set X) : Prop where
  /-- Every batch is countable. -/
  countable : ∀ i, (D i).Countable
  /-- The assigned neighbourhoods of the centres cover the space. -/
  cover : ∀ x, ∃ i, x ∈ area V (D i)
  /-- Each compact request is already covered at the end of its batch. -/
  protect : ∀ i, ∀ x ∈ D i, ∀ k,
    B.atPoint k x ⊆ (⋃ j < i, area V (D j)) ∪ area V (D i)
  /-- Later centres avoid every response to an earlier centre. -/
  later : ∀ i j, i < j → ∀ x ∈ D i, ∀ y ∈ D j, ∀ k, y ∉ B.atPoint k x

variable [WellFoundedLT X] {V : X → Set X}

theorem Bounds.order (B : Bounds X) (ho : ∀ x, IsOpen (V x)) (hm : ∀ x, x ∈ V x) :
    ∃ D : X → Set X, Ordered B V D := by
  let rest (i : X) (d : ∀ j, j < i → Set X) :=
    (⋃ j, ⋃ hj : j < i, area V (d j hj))ᶜ
  have hc (i d) : IsClosed (rest i d) :=
    (isOpen_iUnion fun j ↦ isOpen_iUnion fun hj ↦ area_open ho (d j hj)).isClosed_compl
  let step (i d) := (B.batch ho hm (hc i d) i).choose
  let D : X → Set X := wellFounded_lt.fix step
  let Y (i : X) := (⋃ j < i, area V (D j))ᶜ
  have spec (i) : D i ⊆ Y i ∧ (D i).Countable ∧ (i ∈ Y i → i ∈ D i) ∧
      ∀ x ∈ D i, ∀ k, B.atPoint k x ∩ Y i ⊆ area V (D i) := by
    have he : D i = step i (fun j _ ↦ D j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (B.batch ho hm (hc i (fun j _ ↦ D j)) i).choose_spec
  refine ⟨D, fun i ↦ (spec i).2.1, ?_, ?_, ?_⟩
  · intro x
    by_cases h : x ∈ Y x
    · exact ⟨x, mem_iUnion₂.mpr ⟨x, (spec x).2.2.1 h, hm x⟩⟩
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp (not_not.mp h)
    exact ⟨i, hi⟩
  · intro i x hx k y hy
    exact or_iff_not_imp_left.mpr fun hn ↦ (spec i).2.2.2 x hx k ⟨hy, hn⟩
  intro i j hij x hx y hy k hyk
  have hn : y ∈ Y j := (spec j).1 hy
  have hi : y ∈ Y i := by
    intro he
    obtain ⟨t, ht, h⟩ := mem_iUnion₂.mp he
    exact hn (mem_iUnion₂.mpr ⟨t, ht.trans hij, h⟩)
  exact hn (mem_iUnion₂.mpr ⟨i, hij, (spec i).2.2.2 x hx k ⟨hyk, hi⟩⟩)

end TopologyByExample.CompactPoint
