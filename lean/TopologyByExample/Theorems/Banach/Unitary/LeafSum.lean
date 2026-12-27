/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.FreeProduct

/-!
# Positivity by pruning a tree

When the vectors at a longest word are moved through the last
contraction, all pairings involving other vertices stay the same.
The change of the whole quadratic form is the loss in squared norm
of the sum of the vectors at that leaf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open FreeGroup
open scoped ComplexOrder

variable {ι : Type u} {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable [DecidableEq ι] (A : FreeContractions ι E) {α : Type w}

namespace FreeContractions

/-- Quadratic form of a finite family of vectors placed at vertices.
Several vectors may be at the same vertex. -/
def energy (s : Finset α) (g : α → FreeGroup ι) (x : α → E) : ℂ :=
  ∑ i ∈ s, ∑ j ∈ s, A.pairing (g i) (g j) (x i) (x j)

/-- Only pairs of vectors both at the leaf contribute to the difference. -/
theorem leaf_difference {t g h : FreeGroup ι} {p : List (ι × Bool)} {a : ι × Bool}
    (ht : t.toWord = p ++ [a]) (hg : g.toWord.length ≤ t.toWord.length)
    (hh : h.toWord.length ≤ t.toWord.length) (x y : E) :
    A.pairing g h x y -
        A.pairing (if g = t then FreeGroup.mk p else g) (if h = t then FreeGroup.mk p else h)
          (if g = t then A.edge a x else x) (if h = t then A.edge a y else y) =
      ⟪if g = t then x else 0, if h = t then y else 0⟫_ℂ -
        ⟪A.edge a (if g = t then x else 0), A.edge a (if h = t then y else 0)⟫_ℂ := by
  by_cases h₁ : g = t <;> by_cases h₂ : h = t
  · subst g h
    simp
  · subst g
    simp only [ite_true, ite_eq_right h₂, inner_zero_right, map_zero, sub_self, sub_eq_zero]
    rw [← A.pairing_reverse h t, ← A.pairing_reverse h (FreeGroup.mk p),
      A.pairing_leaf ht hh h₂]
  · subst h
    simp [h₁, A.pairing_leaf ht hg h₁]
  · simp [h₁, h₂]

/-- Pruning one vertex decreases the quadratic form in the real order on ℂ. -/
theorem energy_prune {t : FreeGroup ι} {p : List (ι × Bool)} {a : ι × Bool}
    (ht : t.toWord = p ++ [a]) (s : Finset α) (g : α → FreeGroup ι) (x : α → E)
    (hh : ∀ i ∈ s, (g i).toWord.length ≤ t.toWord.length) :
    A.energy s (fun i ↦ if g i = t then FreeGroup.mk p else g i)
      (fun i ↦ if g i = t then A.edge a (x i) else x i) ≤ A.energy s g x := by
  let z (i : α) := if g i = t then x i else 0
  apply sub_nonneg.mp
  unfold energy
  rw [← Finset.sum_sub_distrib]
  have e : ∀ i ∈ s, (∑ j ∈ s, A.pairing (g i) (g j) (x i) (x j)) -
      (∑ j ∈ s, A.pairing (if g i = t then FreeGroup.mk p else g i)
        (if g j = t then FreeGroup.mk p else g j)
        (if g i = t then A.edge a (x i) else x i) (if g j = t then A.edge a (x j) else x j)) =
      ⟪z i, ∑ j ∈ s, z j⟫_ℂ - ⟪A.edge a (z i), A.edge a (∑ j ∈ s, z j)⟫_ℂ := by
    intro i hi
    rw [map_sum, inner_sum, inner_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun j hj ↦ A.leaf_difference ht (hh i hi) (hh j hj) _ _
  rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, ← sum_inner, ← sum_inner, ← map_sum,
    inner_self_eq_norm_sq_to_K, inner_self_eq_norm_sq_to_K, sub_nonneg, ← RCLike.ofReal_pow,
    ← RCLike.ofReal_pow, RCLike.ofReal_le_ofReal]
  exact pow_le_pow_left₀ (norm_nonneg _) (A.norm_le _ _) _

end FreeContractions

end TopologyByExample.Banach
