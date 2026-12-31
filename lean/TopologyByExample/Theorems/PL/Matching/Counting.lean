/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Base
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Counting incidences in a finite simplicial complex

A sum of coface counts over faces of fixed size is a binomial coefficient times the number
of selected cofaces. We use this both on the complex and in vertex links.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

variable {V : Type*}

/-- The members of a family contained in a prescribed set. -/
def below (A : Finset (Finset V)) (t : Finset V) : Finset (Finset V) := by
  classical
  exact A.filter (· ⊆ t)

/-- Membership in the family below a given set. -/
@[simp] theorem mem_below {A : Finset (Finset V)} {s t : Finset V} :
    s ∈ below A t ↔ s ∈ A ∧ s ⊆ t := by
  classical
  exact mem_filter

/-- Reorder a sum over incident pairs of faces. -/
theorem sum_incidence {A B : Finset (Finset V)} (f : Finset V → Finset V → ℕ) :
    (∑ s ∈ A, ∑ t ∈ above B s, f s t) = ∑ t ∈ B, ∑ s ∈ below A t, f s t := by
  classical
  simp only [above, below, sum_filter]
  exact sum_comm

/-- Count inclusions of a member of one family in a member of another. -/
theorem sum_above_eq_sum_below (A B : Finset (Finset V)) :
    (∑ s ∈ A, #(above B s)) = ∑ t ∈ B, #(below A t) := by
  classical
  simp only [card_eq_sum_ones]
  exact sum_incidence fun _ _ ↦ 1

variable [Finite V] {K : PreAbstractSimplicialComplex V} {k n : ℕ}

/-- The rank-k subfaces of a face are all its k-element subsets for positive k. -/
theorem below_eq_powersetCard {t : Finset V} (ht : t ∈ K) (hk : 0 < k) :
    below (cells K k) t = t.powersetCard k := by
  ext s
  rw [mem_below, mem_cells, mem_powersetCard]
  refine ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨?_, h.2⟩, h.1⟩⟩
  exact (K.isRelLowerSet_faces ht).2 h.1 (card_pos.mp (h.2.symm ▸ hk))

/-- Sum incidences with selected faces of a given size. -/
theorem sum_above {B : Finset (Finset V)} (hB : B ⊆ cells K n) (hk : 0 < k) :
    (∑ s ∈ cells K k, #(above B s)) = #B * n.choose k := by
  rw [sum_above_eq_sum_below]
  calc
    _ = ∑ _t ∈ B, n.choose k := by
      refine sum_congr rfl fun t ht ↦ ?_
      obtain ⟨htK, htcard⟩ := mem_cells.mp (hB ht)
      rw [below_eq_powersetCard htK hk, card_powersetCard, htcard]
    _ = _ := by rw [sum_const, Nat.nsmul_eq_mul]

/-- If each face of one rank has a fixed number of cofaces in another rank,
the level sizes satisfy the corresponding double-counting identity. -/
theorem card_cells_mul {m : ℕ} (hk : 0 < k)
    (h : ∀ s ∈ cells K k, #(above (cells K n) s) = m) :
    #(cells K k) * m = #(cells K n) * n.choose k := by
  rw [← sum_above (Subset.refl (cells K n)) hk, sum_congr rfl h, sum_const, Nat.nsmul_eq_mul]

end TopologyByExample.PL.Matching
