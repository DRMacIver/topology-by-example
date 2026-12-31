/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cuts
import Mathlib.Tactic.Linarith

/-!
# Arbitrarily fine sets of coordinate cuts

Use the midpoints of possible gaps to bound the mesh of a grid
built from a finite net. Extra cuts allow every face of a previous
decomposition to be aligned with the new grid.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Cuts

variable {m : ℕ} {F : Cuts} {A B C : Panel m} {x : V m}

/-- Upper bound on diameters of elementary rectangles inside the working cube. -/
def Fine (F : Cuts) (m : ℕ) (ε : ℝ) : Prop :=
  ∀ A : Panel m, F.Elementary A → A.region ⊆ cube m →
  ∀ x ∈ A.region, ∀ y ∈ A.region, dist x y < ε

theorem fine_with (S : Set ℝ) (hs : S.Finite) (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Cuts, S ⊆ F.pos ∧ F.Fine m ε := by
  obtain ⟨t, _, ht, hcov⟩ := Metric.finite_approx_of_totallyBounded
    (isCompact_Icc (a := -(1 / 4 : ℝ)) (b := 1 / 4)).totallyBounded (ε / 2) (half_pos hε)
  let F : Cuts := {
    pos := insert (-(1 / 4 : ℝ)) (insert (1 / 4) (S ∪ t))
    finite := ((hs.union ht).insert _).insert _
    left := mem_insert _ _
    right := mem_insert_of_mem _ (mem_insert _ _) }
  refine ⟨F, fun _ h ↦ mem_insert_of_mem _ (mem_insert_of_mem _ (Or.inl h)), ?_⟩
  intro A ha hA x hx y hy
  apply (dist_pi_lt_iff hε).mpr
  intro i
  have hc := mem_cube.mp (hA A.ctr_mem) i
  obtain ⟨u, hu⟩ := mem_iUnion.mp (hcov hc)
  obtain ⟨hu, h⟩ := mem_iUnion.mp hu
  have hu' : u ∈ F.pos := mem_insert_of_mem _ (mem_insert_of_mem _ (Or.inr hu))
  rw [Metric.mem_ball, Real.dist_eq, abs_lt, Panel.ctr] at h
  rw [Real.dist_eq, abs_lt]
  rcases ha.2 i u hu' with h' | h' <;>
    constructor <;> linarith [hx.1 i, hx.2 i, hy.1 i, hy.2 i]

theorem fine_aligned (P : Tiling m) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Cuts, (∀ A ∈ P.faces, F.Aligned A) ∧ F.Fine m ε := by
  let S := ⋃ A ∈ P.faces, Set.range A.lo ∪ Set.range A.hi
  have hs : S.Finite := P.finite.biUnion fun _ _ ↦ (finite_range _).union (finite_range _)
  obtain ⟨F, hsub, hf⟩ := fine_with S hs m hε
  refine ⟨F, fun A ha i ↦ ⟨hsub ?_, hsub ?_⟩, hf⟩
  · exact mem_biUnion ha (Or.inl (mem_range_self i))
  · exact mem_biUnion ha (Or.inr (mem_range_self i))

end Cuts

end TopologyByExample.FixedPointIndex.Sweep
