/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.Banach.Selection.Normal
import TopologyByExample.Spaces.TinyBundle010
import Mathlib.Analysis.Convex.Basic

/-!
# TBE-OP-3850 under the point-finite refinement condition

Countably compact spaces have finite subcovers of point-finite open
covers, so the deleted ordinal square meets the catalogue hypothesis.
Its nonnormality prevents even a continuous real interval selection.
This argument pertains to the locally finite open refinement condition
and does not settle the version requiring subordinate partitions of unity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologyByExample.Banach

namespace TopologyByExample.OpenProblems.Resolved.PointFiniteSelections

open QagtPartQ2

/-- Countable compactness suffices for the cover condition used in TBE-OP-3850. -/
theorem isPfNormal_of_countablyCompact (X : Type*) [TopologicalSpace X]
    [T2Space X] [CountablyCompactSpace X] : IsPfNormal X := by
  refine ⟨inferInstance, fun 𝒰 ho hc hf ↦ ?_⟩
  let U (i : 𝒰) := i.val
  have hg (x : X) : ∃ i, x ∈ U i := by
    obtain ⟨V, hV, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hc]; exact mem_univ _)
    exact ⟨⟨V, hV⟩, hx⟩
  have hfin (x : X) : {i | x ∈ U i}.Finite := by
    refine ((hf x).preimage (f := U) Subtype.val_injective.injOn).subset ?_
    exact fun i hi ↦ ⟨i.property, hi⟩
  obtain ⟨t, ht, hcov⟩ := exists_finite_of_pointFinite_cover (fun i ↦ ho _ i.property) hg hfin
  have : Finite t := ht.to_subtype
  refine ⟨t, fun i ↦ U i.val, locallyFinite_of_finite _,
    fun i ↦ ⟨ho _ i.val.property, _, i.val.property, Subset.rfl⟩, iUnion_eq_univ_iff.mpr ?_⟩
  intro x
  obtain ⟨i, hi, hx⟩ := hcov x
  exact ⟨⟨i, hi⟩, hx⟩

/-- TBE-OP-3850 fails on the deleted ordinal square with target ℝ. -/
theorem op3850 : ¬ GutevPfNormalBanachLscGlobalMapOffZeroSelection := by
  intro h
  apply DeletedOrdinalSquare.not_normalSpace
  apply normalSpace_of_real_interval_selection
  intro F hl hv
  refine h _ ℝ (isPfNormal_of_countablyCompact _) inferInstance F (fun _ ↦ 1)
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp hl) ?_ continuous_const ?_
  · intro x
    have hall : (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x) := by
      rcases hv x with h₀ | h₁ | hi
      · rw [h₀]
        exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
      · rw [h₁]
        exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
      · rw [hi]
        exact ⟨nonempty_Icc.mpr zero_le_one, isClosed_Icc, convex_Icc _ _⟩
    exact ⟨hall.1, hall.2.1, fun _ hy _ hz _ ht hu ↦
      hall.2.2 hy hz ht (sub_nonneg.mpr hu) (by rw [add_comm, sub_add_cancel])⟩
  · intro x hx
    rcases hv x with h₀ | h₁ | hi
    · exact (hx (h₀.symm ▸ mem_singleton _)).elim
    · rw [h₁]
      exact mem_singleton _
    · rw [hi]
      exact ⟨zero_le_one, le_rfl⟩

end TopologyByExample.OpenProblems.Resolved.PointFiniteSelections
