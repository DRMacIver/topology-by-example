/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Obstruction
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Result

/-!
# A countable dense subgroup carrying a witness

Choose the countably many terms of a double sequence witnessing the failure of
one-step convergence. Translate the outer limit to the identity and adjoin
all terms and intermediate limits to a countable dense subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [SeparableSpace G]

/-- The failure of one-step convergence in a separable group of order at
most two can be witnessed on a countable dense subgroup. -/
theorem exists_witness (hs : HasFiniteSequentialOrderLe G 2) (hn : ¬ FrechetUrysohnSpace G) :
    ∃ H : Subgroup G, Countable H ∧ Dense (H : Set G) ∧ Nonempty (Witness H) := by
  have hex : ∃ A : Set G, ∃ x ∈ closure A, x ∉ seqClosure A := by
    by_contra! h
    exact hn ⟨fun A x hx ↦ h A x hx⟩
  obtain ⟨A, x, hx, hnot⟩ := hex
  have he : seqClosure (seqClosure A) = closure A := hs A
  obtain ⟨u, hu, ht⟩ := he.symm ▸ hx
  choose v hv hlim using hu
  let z := fun n ↦ x⁻¹ * u n
  let w := fun n m ↦ x⁻¹ * v n m
  let B := ⋃ n, range (w n)
  obtain ⟨D, hc, hd⟩ := exists_countable_dense G
  let H := Subgroup.closure (D ∪ range z ∪ B)
  have hB : B.Countable := countable_iUnion fun _ ↦ countable_range _
  refine ⟨H, countable_generated ((hc.union (countable_range _)).union hB),
    hd.mono (fun y hy ↦ Subgroup.subset_closure (.inl (.inl hy))),
    ⟨⟨B, fun y hy ↦ Subgroup.subset_closure (.inr hy), ?_, z,
      fun i ↦ Subgroup.subset_closure (.inl (.inr (mem_range_self i))), ?_, ?_⟩⟩⟩
  · rintro ⟨s, hm, hl⟩
    refine hnot ⟨fun n ↦ x * s n, fun n ↦ ?_, ?_⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hm n)
      obtain ⟨j, hj⟩ := hi
      change x * s n ∈ A
      rw [← hj]
      simpa only [w, mul_inv_cancel_left] using hv i j
    · simpa only [mul_one] using (tendsto_const_nhds (x := x)).mul hl
  · exact fun i ↦ ⟨w i, fun j ↦ mem_iUnion.mpr ⟨i, mem_range_self j⟩,
      (tendsto_const_nhds (x := x⁻¹)).mul (hlim i)⟩
  · simpa only [inv_mul_cancel] using (tendsto_const_nhds (x := x⁻¹)).mul ht

/-- In the presence of the index-test dichotomy, small separating families
suffice for metrizability of separable groups of order at most two. -/
theorem metrizable_of_coordinates [T2Space G] [SequentialSpace G]
    (h : StrongDichotomy) (hs : HasFiniteSequentialOrderLe G 2)
    (F : Coordinates G) : MetrizableSpace G := by
  by_cases hf : FrechetUrysohnSpace G
  · exact h.dichotomy.malykhin.metrizable_of_separable
  obtain ⟨H, hc, hd, ⟨W⟩⟩ := exists_witness hs hf
  exact W.metrizable F hs hd h

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
