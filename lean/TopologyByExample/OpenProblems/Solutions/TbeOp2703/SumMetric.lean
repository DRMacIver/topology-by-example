/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Reduction
public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Blocks

/-!
# A metric separating the auxiliary components by a constant distance

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric

instance (i : ℕ) : MetricSpace (Block i) := @Subtype.metricSpace _ _ PiNat.metricSpace

/-- Each auxiliary metric component contains a block and its isolated test points. -/
abbrev Component (i : ℕ) := AuxSpace (Block i)

/-- The metric sum on which to test the Wijsman topology. -/
@[expose] def Whole := (i : ℕ) × Component i

private theorem diam_bound {i : ℕ} (x y : Component i) : dist x y ≤ 2 := by
  rcases auxSpace_cases x with ⟨a, rfl⟩ | ⟨a, rfl⟩ <;>
    rcases auxSpace_cases y with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · exact (min_le_right ..).trans (by norm_num : (1 : ℝ) ≤ 2)
  · rw [dist_comm, dist_auxPt_auxIncl]
    linarith [auxG_le_one b a]
  · rw [dist_auxPt_auxIncl]
    linarith [auxG_le_one a b]
  · exact auxD_le_two a b

/-- Distance on the sum, with distinct components four units apart. -/
@[expose] def sepDist (x y : Whole) : ℝ :=
  if h : x.1 = y.1 then dist (h ▸ x.2) y.2 else 4

instance : MetricSpace Whole where
  dist := sepDist
  dist_self := by rintro ⟨i, x⟩; simp [sepDist]
  dist_comm := by
    rintro ⟨i, x⟩ ⟨j, y⟩
    by_cases h : i = j
    · subst j; simp [sepDist, dist_comm]
    · simp [sepDist, h, Ne.symm h]
  dist_triangle := by
    rintro ⟨i, x⟩ ⟨j, y⟩ ⟨k, z⟩
    by_cases e : i = j <;> by_cases h : j = k
    · subst k; subst j; simpa [sepDist] using dist_triangle x y z
    · subst j; simp [sepDist, h, dist_nonneg]
    · subst k; simp [sepDist, e, dist_nonneg]
    · by_cases g : i = k
      · subst k; simp [sepDist, e, h]; linarith [diam_bound x z]
      · norm_num [sepDist, e, h, g]
  eq_of_dist_eq_zero := by
    rintro ⟨i, x⟩ ⟨j, y⟩ h
    by_cases e : i = j
    · subst j
      exact congrArg (Sigma.mk i) (show x = y by simpa [sepDist] using h)
    · simp [sepDist, e] at h

/-- Include one component into the metric sum. -/
@[expose] def inc (i : ℕ) (x : Component i) : Whole := ⟨i, x⟩

/-- Distance inside one component is unchanged. -/
theorem dist_inc (i : ℕ) (x y : Component i) : dist (inc i x) (inc i y) = dist x y := by
  change sepDist _ _ = _
  simp [sepDist, inc]
  rfl

/-- Any two points in different components are at distance four. -/
theorem dist_other {i j : ℕ} (h : i ≠ j) (x : Component i) (y : Component j) :
    dist (inc i x) (inc j y) = 4 := by
  change sepDist _ _ = _
  simp [sepDist, inc, h]

/-- A component is an open isometric subspace. -/
theorem inc_openEmbedding (i : ℕ) : IsOpenEmbedding (inc i) := by
  have he := (Isometry.of_dist_eq (dist_inc i)).isEmbedding
  refine ⟨he, Metric.isOpen_iff.mpr ?_⟩
  rintro _ ⟨a, rfl⟩
  refine ⟨1, zero_lt_one, ?_⟩
  rintro ⟨j, b⟩ hb
  by_cases e : i = j
  · subst j; exact mem_range_self b
  · change dist (inc j b) (inc i a) < 1 at hb
    rw [dist_other (Ne.symm e)] at hb
    norm_num at hb

/-- The intersections with the components determine whether a set in the sum is closed. -/
theorem closed_of_traces {F : Set Whole} (h : ∀ i, IsClosed (inc i ⁻¹' F)) : IsClosed F := by
  apply isOpen_compl_iff.mp
  have he : Fᶜ = ⋃ i, inc i '' (inc i ⁻¹' F)ᶜ := by
    ext z
    constructor
    · rintro hz
      exact mem_iUnion.mpr ⟨z.1, z.2, hz, rfl⟩
    · intro hz
      obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.mp hz
      exact ha
  rw [he]
  exact isOpen_iUnion fun i ↦ (inc_openEmbedding i).isOpenMap _ (h i).isOpen_compl

/-- Uniform upper bound on the within-component distances. -/
theorem dist_component_le {i : ℕ} (x y : Component i) : dist x y ≤ 2 := diam_bound x y

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

