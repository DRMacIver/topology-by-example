/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceCompact
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Order.Preorder.Finite

/-!
# Scatteredness of column sequence spaces

Fixing as many finite coordinates as possible isolates a point in any
nonempty subset of a compact column. The terms and tips pose no obstacle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace

/-- Each nonempty set in a compact column has a relatively isolated point. -/
theorem cube_isolated {n : ℕ} {D : Set (Cube n)} (hd : D.Nonempty) :
    ∃ x ∈ D, ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ D ⊆ {x} := by
  let F (x : Cube n) : Set (Fin n) := {i | x i ≠ ⊤}
  obtain ⟨x, hx, hm⟩ := Set.Finite.exists_maximalFor' F D (toFinite _) hd
  let U := ⋂ i ∈ F x, {y : Cube n | y i = x i}
  refine ⟨x, hx, U, ?_, mem_iInter₂.mpr fun _ _ ↦ rfl, ?_⟩
  · refine (toFinite _).isOpen_biInter fun i hi ↦ ?_
    change IsOpen ((fun y : Cube n ↦ y i) ⁻¹' {x i})
    exact (ENat.isOpen_singleton (show x i ≠ ⊤ from hi)).preimage (continuous_apply i)
  rintro y ⟨hu, hy⟩
  have he (i : Fin n) (hi : i ∈ F x) : y i = x i := mem_iInter₂.mp hu i hi
  have hs : F x ⊆ F y := fun i hi h ↦ hi ((he i hi).symm.trans h)
  have ht := hm hy hs
  apply funext
  intro i
  by_cases hi : i ∈ F x
  · exact he i hi
  exact (not_ne_iff.mp (mt (fun h ↦ ht h) hi)).trans (not_ne_iff.mp hi).symm

namespace Data

open Space

variable {I : Type} (A : Data I)

/-- Every column sequence space is scattered. -/
theorem scattered : ScatteredSpace A.Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ i n, term i n ∈ S
  · obtain ⟨i, n, ht⟩ := h
    exact ⟨_, ht, _, (A.isOpen_term i n).mem_nhds rfl, inter_subset_left⟩
  push Not at h
  obtain ⟨p, hp⟩ := hs
  cases p with
  | term i n => exact (h i n hp).elim
  | tip i =>
    refine ⟨_, hp, _, (A.isOpen_tail i 0).mem_nhds (tip_mem_tail.mpr rfl), ?_⟩
    rintro _ ⟨rfl | ⟨n, _, rfl⟩, hm⟩
    · rfl
    exact (h i n hm).elim
  | base n x =>
    obtain ⟨y, hy, U, ho, hu, he⟩ := cube_isolated (D := base n ⁻¹' S) ⟨x, hp⟩
    refine ⟨base n y, hy, _, (A.isOpen_band ho 0).mem_nhds (base_mem_band.mpr hu), ?_⟩
    rintro _ ⟨⟨z, hz, rfl⟩ | ⟨i, _, rfl⟩, hm⟩
    · exact congrArg (base n) (he ⟨hz, hm⟩)
    exact (h i n hm).elim

end Data

end TopologyByExample.ColumnSequences
