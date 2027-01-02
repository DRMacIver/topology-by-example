/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Rows

/-!
# A limit of the compact path test

A colouring with arbitrarily late all-true columns can be detected by
scanning from any row. These scans give a diagram on a comeagre domain,
although one can easily avoid every such colouring. Thus a reduction to
a single nonmeagre family loses information.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Paths PiNat
namespace Columns

local instance : PolishSpace Colouring := {}

/-- The first n+1 entries of column n are true. -/
def hit (n : ℕ) : Set Colouring := ⋂ i ∈ Iic n, {c | c (Nat.pair i n) = true}

theorem clopen_hit (n : ℕ) : IsClopen (hit n) :=
  (finite_Iic n).isClopen_biInter fun _ _ ↦
    (isClopen_discrete {true}).preimage (continuous_apply _)

/-- The family with arbitrarily late successful columns. -/
def runs : Set Colouring := ⋂ m : ℕ, ⋃ n ≥ m, hit n

theorem residual_runs : runs ∈ residual Colouring := by
  apply countable_iInter_mem.mpr
  intro m
  apply residual_of_dense_open (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (clopen_hit n).isOpen)
  apply dense_iff_inter_open.mpr
  rintro W hw ⟨c, hc⟩
  obtain ⟨_, ⟨t, k, rfl⟩, ht, hs⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open hc hw
  let p (i : ℕ) := if i < k then c i else true
  refine ⟨p, hs (mem_cylinder_iff.mpr fun i hi ↦ ?_),
    mem_iUnion₂.mpr ⟨max m k, le_max_left _ _, mem_iInter₂.mpr fun i _ ↦ ?_⟩⟩
  · simpa [p, hi] using mem_cylinder_iff.mp ht i hi
  · have h : k ≤ Nat.pair i (max m k) := (le_max_right _ _).trans (Nat.right_le_pair _ _)
    exact ite_eq_right h.not_gt

theorem avoids : (fun _ ↦ false) ∉ runs := by
  intro h
  obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp (mem_iInter.mp h 0)
  exact Bool.false_ne_true (mem_iInter₂.mp hn 0 (Nat.zero_le n))

variable {Z : Type*} [TopologicalSpace Z] (p : Z → Colouring)

theorem diagram (hp : Continuous p) (hs : range p ⊆ runs) : Nonempty (Diagram p true) := by
  refine Rows.diagram true p hp fun c hc m ↦ ?_
  obtain ⟨k, h, h'⟩ := mem_iUnion₂.mp (mem_iInter.mp (hs hc) m)
  exact ⟨k, mem_iInter₂.mp h' m h⟩

/-- The nonmeagre diagram condition alone cannot yield a contradiction. -/
theorem large : LargeDiagram := by
  obtain ⟨G, hg, hg', hd⟩ := mem_residual.mp residual_runs
  obtain ⟨p, hp, he⟩ := parametrise hg'.measurableSet.analyticSet hd.nonempty
  refine ⟨p, true, hp, ?_, diagram p hp (he.subset.trans hg)⟩
  rw [he]
  intro hm
  have hh : IsMeagre Gᶜ := by
    rw [IsMeagre, compl_compl]
    exact residual_of_dense_Gδ hg' hd
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (by simpa using hm.union hh)

end Columns
end TopologyByExample.LiphamComplexity
