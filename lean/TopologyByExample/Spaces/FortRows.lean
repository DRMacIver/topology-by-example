/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroComplements

/-!
# A space of uncountable rows and one limit point

All countable sets are closed. The positive rows form a cozero set,
but a disjoint cozero set can cover only countably much of the bottom row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FortRows

/-- The rows and one additional point. -/
inductive Space
  | pt (n : ℕ) (x : ℝ)
  | tip

open Space

instance : Nontrivial Space := ⟨pt 0 0, tip, by simp⟩

/-- Each neighbourhood meets the bottom row and every sufficiently high row
in a cocountable set. -/
def Open (U : Set Space) : Prop := tip ∈ U → ∃ N : ℕ,
  ∀ n : ℕ, n = 0 ∨ N < n → {x | pt n x ∉ U}.Countable

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := by
    intro _
    exact ⟨0, fun _ _ ↦ by simp⟩
  isOpen_inter U V hu hv h := by
    obtain ⟨i, hi⟩ := hu h.1
    obtain ⟨j, hj⟩ := hv h.2
    refine ⟨max i j, fun n hn ↦ ?_⟩
    refine ((hi n (by omega)).union (hj n (by omega))).mono ?_
    intro x hx
    exact or_iff_not_imp_left.mpr fun hn hm ↦ hx ⟨Classical.byContradiction hn, hm⟩
  isOpen_sUnion U hu h := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    obtain ⟨N, hn⟩ := hu V hv ht
    refine ⟨N, fun n h ↦ (hn n h).mono ?_⟩
    intro x hx he
    exact hx (mem_sUnion.mpr ⟨_, hv, he⟩)

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem isolated {U : Set Space} (h : tip ∉ U) : IsOpen U :=
  op.mpr fun ht ↦ (h ht).elim

instance : CountableSetsClosed Space := by
  constructor
  intro A ha
  refine isOpen_compl_iff.mp (op.mpr fun _ ↦ ⟨0, fun n _ ↦ ?_⟩)
  have hi : Function.Injective (pt n) := fun _ _ h ↦ (pt.inj h).2
  simp only [notMem_compl_iff]
  exact ha.preimage hi

instance : AlmostDiscreteSpace Space := by
  refine ⟨tip, ?_, ?_⟩
  · intro h
    obtain ⟨_, h'⟩ := op.mp h rfl
    exact not_countable_univ (by simpa using h' 0 (Or.inl rfl))
  rintro (_ | _) h
  · exact isolated (by simp)
  exact (h rfl).elim

private def row (n : ℕ) := range (pt (n + 1))

private theorem row_clopen (n) : IsClopen (row n) := by
  refine ⟨isOpen_compl_iff.mp (op.mpr fun _ ↦ ?_), isolated (by simp [row])⟩
  refine ⟨n + 1, fun m hm ↦ ?_⟩
  have h : n + 1 ≠ m := by omega
  simp [row, h]

/-- Any disjoint cozero set leaves uncountably many bottom points uncovered. -/
theorem not_cozero : ¬ CozeroComplementedSpace Space := by
  intro h
  let U := ⋃₀ range row
  have hu : IsCozero U := isCozero_sUnion (countable_range _) (forall_mem_range.mpr
    fun n ↦ clopen_zero (row_clopen n).compl)
  have ht : tip ∈ closure U := by
    refine mem_closure_iff.mpr fun V hv hm ↦ ?_
    obtain ⟨n, hn⟩ := op.mp hv hm
    by_contra he
    apply not_countable_univ (α := ℝ)
    refine (hn (n + 1) (Or.inr (by omega))).mono ?_
    intro x _ hx
    exact he ⟨_, hx, mem_sUnion.mpr ⟨_, mem_range_self n, mem_range_self x⟩⟩
  obtain ⟨V, hv, hd, hden⟩ := h.out U hu
  have hh := CozeroMore.miss hd hv ht
  obtain ⟨S, hs, hc, hS⟩ := CozeroMore.closed_cover hv
  have hcount : (pt 0 ⁻¹' V).Countable := by
    rw [← hS, preimage_sUnion]
    refine hs.biUnion fun s hm ↦ ?_
    have he : tip ∉ s := fun ht ↦ hh (hS ▸ subset_sUnion_of_mem hm ht)
    obtain ⟨_, hn⟩ := op.mp (hc s hm).isOpen_compl he
    have h₀ := hn 0 (Or.inl rfl)
    simp only [notMem_compl_iff] at h₀
    exact h₀
  apply not_countable_univ (α := ℝ)
  refine hcount.mono fun x _ ↦ ?_
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp (hden (pt 0 x)) {pt 0 x} (isolated (by simp)) rfl
  rcases hx with hx | hx
  · obtain ⟨_, ⟨n, rfl⟩, y, hy⟩ := mem_sUnion.mp hx
    simp at hy
  exact hx

end TopologyByExample.FortRows
