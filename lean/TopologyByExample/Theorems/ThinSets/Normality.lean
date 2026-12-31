/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinSets.ClosedRows
import TopologyByExample.Cardinals.StandardDominatingOne
import TopologyByExample.Theorems.CountableTightness.Families
import TopologyByExample.Theorems.Separation

/-!
# Perfect normality of sequential hereditarily separable compacta

A right-separated sequence supplies functions taking value one at their
own point and zero on the tail. Their closed positive level sets meet
the sequence in countable sets. Adjoin one point to each closed set so
the associated relation contains the diagonal. The interiors still
cover the union, since arbitrarily small positive thresholds are used.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Cardinal CardinalCharacteristics

/-- If the bounding number exceeds `ℵ₁` and the thin set principle holds, every
sequential hereditarily separable compact Hausdorff space is perfectly normal. -/
theorem perfectlyNormalSpace_of_thinSetPrinciple
    (hb : ℵ₁ < boundingNumber) (ht : ThinSetPrinciple)
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilySeparableSpace X] [SequentialSpace X] : PerfectlyNormalSpace X := by
  suffices HereditarilyLindelofSpace X from
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  by_contra hL
  obtain ⟨x, f, hf, h1, h0⟩ := SeparatedFamilies.exists_rightSeparated_functions hL
  have hinj : Function.Injective x := by
    have hne (i j) (h : i < j) : x i ≠ x j := by
      intro he
      exact one_ne_zero ((h1 i).symm.trans ((congrArg (f i) he).trans (h0 i j h)))
    intro i j h
    exact le_antisymm (le_of_not_gt fun hji ↦ hne j i hji h.symm)
      (le_of_not_gt fun hij ↦ hne i j hij h)
  obtain ⟨e⟩ : Nonempty ((OmegaOne × ℕ) ≃ OmegaOne) := by
    apply Cardinal.eq.mp
    rw [mk_prod, mk_nat, lift_id, lift_id]
    exact Cardinal.mul_eq_left (aleph0_le_mk OmegaOne) (aleph0_le_mk OmegaOne) aleph0_ne_zero
  let F (i : OmegaOne) := insert (x i) {y | 1 / ((e.symm i).2 + 1 : ℝ) ≤ f (e.symm i).1 y}
  have hcover {y} (k) (hy : 0 < f k y) : y ∈ ⋃ i, interior (F i) := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hy
    refine mem_iUnion.mpr ⟨e (k, n), mem_interior_iff_mem_nhds.mpr ?_⟩
    filter_upwards [(hf k).continuousAt (lt_mem_nhds hn)] with z hz
    exact Or.inr (by simp only [mem_ofPred_eq, e.symm_apply_apply]; exact le_of_lt hz)
  refine ThinSets.no_rows (F := F) hb ht hinj (fun i ↦ ?_) (fun i ↦ mem_insert _ _)
    (fun i y hy ↦ ?_) (fun i ↦ ?_)
  · exact isClosed_singleton.union (isClosed_le continuous_const (hf (e.symm i).1))
  · rcases hy with h | h
    · exact h ▸ hcover i ((h1 i).symm ▸ zero_lt_one)
    · exact hcover (e.symm i).1 (lt_of_lt_of_le (by positivity) h)
  · refine ((OmegaOne.countable_Iic (e.symm i).1).insert i).mono fun j hj ↦ ?_
    rcases hj with h | h
    · exact .inl (hinj h)
    · refine .inr (mem_Iic.mpr (le_of_not_gt fun hlt ↦ ?_))
      exact (show (0 : ℝ) < 1 / ((e.symm i).2 + 1 : ℝ) by positivity).not_ge
        (le_trans h (h0 _ _ hlt).le)

end TopologyByExample
