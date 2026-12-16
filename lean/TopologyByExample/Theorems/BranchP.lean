/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin015
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Countable intersections and an unbounded function on the rigid tree

Each label is a successor cardinal. At a fixed vertex, even a countable union
of permitted sets of deleted branches is still small enough to delete.
Labelling countably many first-level branches by the natural numbers gives
an unbounded continuous function, constant zero off those branches.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Order Topology

namespace TopologyByExample.Spaces.BranchCard

open Branch

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

/-- Deleting all the exceptional branches at once yields a neighbourhood in the intersection. -/
theorem pSpace : PSpace (X k) where
  isOpen_of_isGδ S hS := by
    obtain ⟨U, hu, rfl⟩ := hS.eq_iInter_nat
    intro x hx
    choose A hA hs using fun n ↦ (hu n) x (mem_iInter.mp hx n)
    refine ⟨⋃ n, A n, ?_, subset_iInter fun n ↦
      (basic_anti k x (subset_iUnion A n)).trans (hs n)⟩
    obtain ⟨c, hc, hk⟩ := successor (val k x)
    rw [hk]
    refine lt_succ_of_le ((mk_iUnion_le A).trans ?_)
    rw [mk_nat]
    exact (mul_le_mul' hc (ciSup_le fun n ↦
      le_of_lt_succ (hk ▸ hA n))).trans_eq (Cardinal.mul_eq_self hc)

/-- The first step from the root determines the value on each nonempty branch. -/
theorem not_pseudocompact : ¬PseudocompactSpace (X k) := by
  let e := Infinite.natEmbedding I
  let g : I → ℝ := Function.extend e (fun n ↦ (n : ℝ)) (fun _ ↦ 0)
  let f : X k → ℝ := fun x ↦ (val k x).getLast?.elim 0 g
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro V _ x hx
    refine ⟨range e, (mk_range_le (f := e)).trans_lt (by rw [mk_nat]; exact Branch.bound k x), ?_⟩
    rintro y (rfl | ⟨i, hi, hiy⟩)
    · exact hx
    have he : f y = f x := by
      obtain ⟨l, hl⟩ := hiy
      unfold f
      rw [← hl, List.getLast?_append_cons]
      cases h : val k x with
      | nil =>
          exact Function.extend_apply' (f := e) (fun n ↦ (n : ℝ)) (fun _ ↦ 0) i hi
      | cons j t => rw [← List.singleton_append, List.getLast?_append_of_ne_nil _ (by simp)]
    exact show f y ∈ V from he.symm ▸ (show f x ∈ V from hx)
  intro hp
  obtain ⟨a, ha⟩ := (hp.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt a
  exact hn.not_ge (ha ⟨pt k [e n],
    e.injective.extend_apply (fun m ↦ (m : ℝ)) (fun _ ↦ 0) n⟩)

end TopologyByExample.Spaces.BranchCard
