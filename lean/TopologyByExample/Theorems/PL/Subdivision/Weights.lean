/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Subdivision.Restriction
import Mathlib.Tactic.TypeStar

/-!
# Barycentric interpolation over a weighted flag

The contribution of each face is divided equally among its vertices. All sums are over
the finite support of the flag. The coordinate formula commutes with arbitrary injective
simplicial maps, including embeddings that change the universe of the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Function

namespace Subdivision

variable {V W : Type*} {K : PreAbstractSimplicialComplex V} {L : PreAbstractSimplicialComplex W}

open Classical in
/-- Distribute the weight of each face uniformly on its vertices, and evaluate at a label. -/
def weight (x : OrderSpace K.faces) (i : V) : ℝ :=
  ∑ p ∈ x.support, x.weight p * ((if i ∈ p.val then 1 else 0) / p.val.card)

/-- The strictly positive coordinates are the original vertices of the flag. -/
theorem weight_pos (x : OrderSpace K.faces) (i : V) :
    0 < weight x i ↔ i ∈ labels x.support := by
  classical
  rw [weight, labels, Finset.mem_biUnion]
  constructor
  · intro h
    by_contra hn
    have hi (p : K.faces) (hp : p ∈ x.support) : i ∉ p.val :=
      fun h ↦ hn ⟨p, hp, h⟩
    exact h.ne' (Finset.sum_eq_zero fun p hp ↦ by rw [ite_eq_right (hi p hp), zero_div, mul_zero])
  · rintro ⟨p, hp, hi⟩
    refine Finset.sum_pos' (fun q _ ↦ mul_nonneg (x.nonneg q) (div_nonneg ?_ (Nat.cast_nonneg _)))
      ⟨p, hp, mul_pos (WeakRealization.mem_support_iff_pos.mp hp) ?_⟩
    · split
      · exact zero_le_one
      · exact le_rfl
    · rw [ite_eq_left hi]
      exact div_pos one_pos (Nat.cast_pos.mpr (Finset.card_pos.mpr (face_nonempty p.property)))

variable (e : V ↪ W) (h : ∀ s ∈ K, s.map e ∈ L)

open Classical in
private theorem uniform_map (e : V ↪ W) (s : Finset V) (i : V) :
    ((if e i ∈ s.map e then 1 else 0) / (s.map e).card : ℝ) =
      ((if i ∈ s then 1 else 0) / s.card : ℝ) := by
  simp only [Finset.mem_map', Finset.card_map]

theorem weight_map (x : OrderSpace K.faces) (i : V) :
    weight (OrderSpace.map (faceMap e h) x) (e i) = weight x i := by
  rw [weight, OrderSpace.support_map, Finset.sum_map, weight]
  refine Finset.sum_congr rfl fun p _ ↦ ?_
  exact congrArg₂ (· * ·) (OrderSpace.map_weight (faceMap e h) x p) (uniform_map e p.val i)

theorem weight_map_off (x : OrderSpace K.faces) {j : W} (hj : j ∉ range e) :
    weight (OrderSpace.map (faceMap e h) x) j = 0 := by
  rw [weight, OrderSpace.support_map, Finset.sum_map]
  refine Finset.sum_eq_zero fun p _ ↦ ?_
  have hn : j ∉ p.val.map e := fun h ↦ by
    obtain ⟨i, _, hi⟩ := Finset.mem_map.mp h
    exact hj ⟨i, hi⟩
  rw [RelEmbedding.coe_toEmbedding, faceMap_val, ite_eq_right hn, zero_div, mul_zero]

end Subdivision

end TopologyByExample.PL
