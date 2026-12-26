/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColumnSequenceTests
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Obstructions from unbounded heights

The countable union of the compact columns is closed and disjoint from
the tips. It witnesses failure of pseudonormality for unbounded heights.
Its decreasing tails give a countable paracompactness test.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences.Data

open Set Filter Topology TopologicalSpace Space

variable {I : Type} {A : Data I}

/-- The closed countable bottom tests pseudonormality. -/
theorem bounded_of_pseudonormal (h : PseudonormalSpace A.Space) : A.Bounded :=
  A.bottom_separated_iff.mp (h.out A.bottom_profile.2 A.bottom_profile.1
    A.tips_profile.1 (A.disjoint_tips _))

theorem not_pseudonormal (h : ¬A.Bounded) : ¬PseudonormalSpace A.Space :=
  mt bounded_of_pseudonormal h

theorem not_normal (h : ¬A.Bounded) : ¬NormalSpace A.Space :=
  fun _ ↦ not_pseudonormal h PseudonormalSpace.of_normal

theorem not_metrizable (h : ¬A.Bounded) : ¬MetrizableSpace A.Space :=
  fun _ ↦ not_normal h inferInstance

/-- The compact columns with indices at least k. -/
def fromColumn (A : Data I) (k : ℕ) : Set A.Space :=
  A.portions fun n ↦ {_x : Cube n | k ≤ n}

theorem closed_fromColumn (A : Data I) (k : ℕ) : IsClosed (A.fromColumn k) := by
  refine A.isClosed_portions fun n ↦ ?_
  by_cases h : k ≤ n <;> simp [h]

theorem antitone_fromColumn (A : Data I) : Antitone A.fromColumn := by
  intro k l h p hp
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hp
  exact base_mem_portions.mpr (h.trans hx)

theorem iInter_fromColumn (A : Data I) : ⋂ k, A.fromColumn k = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro p hp
  obtain ⟨n, x, _, rfl⟩ := mem_iUnion.mp (mem_iInter.mp hp 0)
  exact Nat.lt_irrefl n (base_mem_portions.mp (mem_iInter.mp hp (n + 1)))

/-- Taking finite intersections before bounding the band heights handles
any decreasing choice of compact tails. -/
theorem bounded_of_countablyParacompact (h : CountablyParacompactSpace A.Space) : A.Bounded := by
  obtain ⟨G, ho, hs, he⟩ := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp
    h _ A.closed_fromColumn A.antitone_fromColumn A.iInter_fromColumn
  let V (n : ℕ) := ⋂ k ∈ Iic n, G k
  have hv (n : ℕ) : IsOpen (V n) := (finite_Iic n).isOpen_biInter fun k _ ↦ ho k
  have hb (n : ℕ) (x : Cube n) (_ : x ∈ (univ : Set (Cube n))) : base n x ∈ V n :=
    mem_iInter₂.mpr fun k hk ↦ hs k (base_mem_portions.mpr hk)
  choose U g _ hu hg using fun n ↦ compact_band isCompact_univ (hv n) (hb n)
  refine ⟨g, fun i ↦ ?_⟩
  have ht : tip i ∉ ⋂ k, closure (G k) := by rw [he]; exact notMem_empty _
  obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr ht)
  obtain ⟨l, hl⟩ := tail_of_open isClosed_closure.isOpen_compl hk
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop l] with n hn hn'
  by_contra! hn''
  have hx : term i n ∈ V n := hg n (term_mem_band.mpr ⟨hu n (mem_univ _), hn''⟩)
  exact hl (term_mem_tail.mpr ⟨rfl, hn'⟩) (subset_closure (mem_iInter₂.mp hx k hn))

theorem not_countablyParacompact (h : ¬A.Bounded) : ¬CountablyParacompactSpace A.Space :=
  mt bounded_of_countablyParacompact h

end TopologyByExample.ColumnSequences.Data
