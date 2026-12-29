/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Embedding

/-!
# Order complexes and their weak realizations

Use the weak topology on the finite chains of an arbitrary partial
order. Every order embedding induces a closed embedding by extension
of weights by zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]

/-- The abstract complex of finite nonempty chains of a partial order. -/
def orderComplex (P : Type*) [PartialOrder P] : PreAbstractSimplicialComplex P where
  faces := {s | s.Nonempty ∧ ∀ i ∈ s, ∀ j ∈ s, i ≤ j ∨ j ≤ i}
  isRelLowerSet_faces := fun {_} hs ↦ ⟨hs.1, fun _ ht hn ↦
    ⟨hn, fun i hi j hj ↦ hs.2 i (ht hi) j (ht hj)⟩⟩

@[simp] theorem mem_orderComplex {s : Finset P} :
    s ∈ orderComplex P ↔ s.Nonempty ∧ ∀ i ∈ s, ∀ j ∈ s, i ≤ j ∨ j ≤ i := Iff.rfl

/-- The realization of the order complex with the weak topology. -/
abbrev OrderSpace (P : Type*) [PartialOrder P] := WeakRealization (orderComplex P)

namespace OrderSpace

theorem comparable (x : OrderSpace P) {i j : P} (hi : 0 < x.weight i) (hj : 0 < x.weight j) :
    i ≤ j ∨ j ≤ i :=
  (mem_orderComplex.mp x.support_mem).2 i (WeakRealization.mem_support_iff_pos.mpr hi)
    j (WeakRealization.mem_support_iff_pos.mpr hj)

theorem exists_pos (x : OrderSpace P) : ∃ i, 0 < x.weight i := by
  obtain ⟨i, hi⟩ := face_nonempty x.support_mem
  exact ⟨i, WeakRealization.mem_support_iff_pos.mp hi⟩

variable (e : P ↪o Q)

theorem mem_orderComplex_map {s : Finset P} :
    s.map e.toEmbedding ∈ orderComplex Q ↔ s ∈ orderComplex P := by
  simp only [mem_orderComplex, Finset.map_nonempty, Finset.forall_mem_map,
    RelEmbedding.coe_toEmbedding, OrderEmbedding.le_iff_le]

/-- Extend weights along an order embedding. -/
def map : OrderSpace P → OrderSpace Q :=
  WeakRealization.map e.toEmbedding fun _ h ↦ (mem_orderComplex_map e).mpr h

@[simp] theorem map_weight (x : OrderSpace P) (i : P) :
    (map e x).weight (e i) = x.weight i := WeakRealization.map_weight _ _ x i

theorem map_weight_off (x : OrderSpace P) {j : Q} (h : j ∉ range e) :
    (map e x).weight j = 0 := WeakRealization.map_weight_off _ _ x h

theorem isClosedEmbedding_map : IsClosedEmbedding (map e) :=
  WeakRealization.isClosedEmbedding_map _ _

@[simp] theorem support_map (x : OrderSpace P) :
    (map e x).support = x.support.map e.toEmbedding := WeakRealization.support_map _ _ _

/-- The image of a suborder consists of the points supported on it. -/
theorem mem_range_map (x : OrderSpace Q) :
    x ∈ range (map e) ↔ ↑x.support ⊆ range e := by
  classical
  rw [map, WeakRealization.mem_range_map]
  constructor
  · rintro ⟨s, _, hs⟩
    rw [← hs, Finset.coe_map]
    exact image_subset_range _ _
  · intro hx
    let t := x.support.preimage e.toEmbedding e.injective.injOn
    have he : t.map e.toEmbedding = x.support := by
      apply Finset.coe_injective
      rw [Finset.coe_map, Finset.coe_preimage]
      exact image_preimage_eq_of_subset hx
    exact ⟨t, (mem_orderComplex_map e).mp (he.symm ▸ x.support_mem), he⟩

end OrderSpace

end TopologyByExample.PL
