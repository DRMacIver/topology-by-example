/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Neighborhoods
import Mathlib.Data.Nat.Find

/-!
# Stopping at the first partition that refines an open cover

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4512

/-- Points have the same labels through step `n`. -/
@[expose] def cell {X L : Type} (f : ℕ → X → L) (n : ℕ) (x : X) : Set X :=
  {y | ∀ m ≤ n, f m y = f m x}

private theorem cell_overlap {X L : Type} {f : ℕ → X → L} {n m : ℕ} {x y z : X}
    (h : n ≤ m) (hx : z ∈ cell f n x) (hy : z ∈ cell f m y) :
    cell f n x = cell f n y := by
  have He (k) (hk : k ≤ n) : f k x = f k y := (hx k hk).symm.trans (hy k (hk.trans h))
  ext w
  exact forall_congr' fun k => forall_congr' fun hk => by rw [He k hk]

/-- If the atoms of successively more labels get arbitrarily fine, every open cover has
a disjoint open refinement covering all points in the interiors of their atoms. -/
theorem stopping_refinement {X L : Type} [TopologicalSpace X] (f : ℕ → X → L)
    (U : Set (Set X)) (hf : ∀ x, ∃ n, ∃ W ∈ U, cell f n x ⊆ W) :
    ∃ V : Set (Set X), (∀ D ∈ V, IsOpen D ∧ ∃ W ∈ U, D ⊆ W) ∧ V.PairwiseDisjoint id ∧
      ∀ x, (∀ n, x ∈ interior (cell f n x)) → x ∈ ⋃₀ V := by
  classical
  let k (x : X) := Nat.find (hf x)
  let V := range fun x => interior (cell f (k x) x)
  have hgood (x : X) : ∃ W ∈ U, cell f (k x) x ⊆ W := Nat.find_spec (hf x)
  have hEq {x y z : X} (h : k x ≤ k y) (hx : z ∈ cell f (k x) x) (hy : z ∈ cell f (k y) y) :
      cell f (k x) x = cell f (k y) y := by
    have he := cell_overlap h hx hy
    have hsmall : ∃ W ∈ U, cell f (k x) y ⊆ W := he ▸ hgood x
    have hxy : k x = k y := h.antisymm (Nat.find_min' (hf y) hsmall)
    simpa only [← hxy] using he
  refine ⟨V, ?_, ?_, fun x hx => mem_sUnion.mpr ⟨_, mem_range_self x, hx _⟩⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨W, hw, hW⟩ := hgood x
    exact ⟨isOpen_interior, W, hw, interior_subset.trans hW⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
    apply disjoint_left.mpr
    intro z hx hy
    have ha := interior_subset hx
    have hb := interior_subset hy
    rcases le_total (k x) (k y) with h | h
    · exact hn (congrArg interior (hEq h ha hb))
    · exact hn (congrArg interior (hEq h hb ha).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp4512
