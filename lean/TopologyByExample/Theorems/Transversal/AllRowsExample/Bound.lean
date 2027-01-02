/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sublinear section sizes along an ultrafilter

A free ultrafilter on the columns allows us to impose a size condition
on the finite sections. Every graph is allowed. No allowed set meets
every column in infinitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.AllRowsExample

open TopologyByExample.Alpha.Matrix SetTheory Triple

/-- Along the ultrafilter the column sizes are finite and grow sublinearly. -/
def Small (q : Ultrafilter ℕ) (A : Set D) : Prop :=
  ∀ k : ℕ, {n | (row n ∩ A).Finite ∧ k * (row n ∩ A).ncard ≤ n} ∈ q

variable {q : Ultrafilter ℕ} {A B : Set D}

/-- The section bounds pass to subsets. -/
theorem Small.mono (h : Small q A) (he : B ⊆ A) : Small q B := by
  intro k
  apply mem_of_superset (h k)
  rintro n ⟨hf, hn⟩
  have hs := inter_subset_inter (Subset.refl (row n)) he
  exact ⟨hf.subset hs, (Nat.mul_le_mul_left k (ncard_le_ncard hs hf)).trans hn⟩

/-- Adding two sublinear section sizes gives a sublinear bound. -/
theorem Small.union (ha : Small q A) (hb : Small q B) : Small q (A ∪ B) := by
  intro k
  apply mem_of_superset (inter_mem (ha (2 * k)) (hb (2 * k)))
  rintro n ⟨⟨fa, h⟩, ⟨fb, h'⟩⟩
  rw [mem_ofPred_eq, inter_union_distrib_left]
  refine ⟨fa.union fb, (Nat.mul_le_mul_left k (ncard_union_le _ _)).trans ?_⟩
  rw [Nat.mul_add]
  rw [Nat.mul_assoc] at h h'
  omega

/-- There is no size restriction on a set of columns outside the ultrafilter. -/
theorem Small.columns {L : Set ℕ} (hl : L ∉ q) : Small q (Prod.fst ⁻¹' L) := by
  intro k
  apply mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hl)
  intro n hn
  have he : row n ∩ Prod.fst ⁻¹' L = (∅ : Set D) := by
    apply eq_empty_of_forall_notMem
    rintro z ⟨hz, hm⟩
    exact hn ((show z.1 = n from hz) ▸ (show z.1 ∈ L from hm))
  rw [mem_ofPred_eq, he, ncard_empty, Nat.mul_zero]
  exact ⟨finite_empty, Nat.zero_le _⟩

/-- The ultrafilter sees every fixed lower bound on the column label. -/
theorem tail_mem (hq : IsFreeUltrafilter q) (k : ℕ) : {n | k ≤ n} ∈ q :=
  hq (mem_cofinite.mpr ((finite_Iio k).subset fun n h ↦
    show n < k from lt_of_not_ge (show ¬k ≤ n from h)))

/-- A set meeting each column at most once meets the sublinear bounds. -/
theorem Small.of_graph (hq : IsFreeUltrafilter q) (h : ∀ n, (row n ∩ A).Subsingleton) :
    Small q A := by
  intro k
  apply mem_of_superset (tail_mem hq k)
  intro n hn
  have hl : (row n ∩ A).ncard ≤ 1 :=
    (ncard_le_one_iff (h n).finite).mpr fun ha hb ↦ h n ha hb
  exact ⟨(h n).finite, (Nat.mul_le_mul_left k hl).trans (by rwa [Nat.mul_one])⟩

/-- The columns with infinite section form an exceptional set. -/
theorem Small.few_infinite (h : Small q A) : many A ∉ q := by
  intro he
  obtain ⟨i, hi, hf, -⟩ := Ultrafilter.nonempty_of_mem (inter_mem he (h 1))
  exact mem_many.mp hi hf

/-- No small set meets every standard column infinitely. -/
theorem Small.not_two (h : Small q A) : ¬Captures row A .two := by
  intro hc
  exact h.few_infinite (mem_of_superset univ_mem fun i _ ↦ mem_many.mpr (hc i))

end TopologyByExample.Alpha.Transversal.AllRowsExample
