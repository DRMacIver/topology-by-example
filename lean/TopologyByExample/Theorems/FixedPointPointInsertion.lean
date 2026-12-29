/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTame
import TopologyByExample.Theorems.FixedPointPatchRegions
import Mathlib.Data.Fintype.Option

/-!
# Adjoining a point to a compactum with fine chart box covers

A point outside the compactum has positive separation from it.
In a sufficiently fine cover, discard unused boxes and there is
room for another box at the prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {K : Set X}
local notation "V" => (Fin m → ℝ)

/-- An arbitrary finite indexing type suffices for the chart box condition. -/
theorem inChartBoxes_of_finite {ι : Type} [Finite ι] (e : ι → V → X)
    (he : ∀ i, IsOpenEmbedding (e i))
    (hd : ∀ i j, i ≠ j → Disjoint (e i '' ball 0 1) (e j '' ball 0 1))
    {ε : ℝ} (hε : ∀ i, ∀ x ∈ e i '' ball 0 1, ∀ y ∈ e i '' ball 0 1, dist x y < ε)
    (hc : ∀ x ∈ K, ∃ i, x ∈ e i '' ball 0 1) :
    InChartBoxes m ε K := by
  let := Fintype.ofFinite ι
  let l := (Fintype.equivFin ι).symm
  refine ⟨_, e ∘ l, fun i ↦ he _, fun i j h ↦ hd _ _ (l.injective.ne h),
    fun i ↦ hε _, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hc x hx
  obtain ⟨j, rfl⟩ := l.surjective i
  exact mem_iUnion.mpr ⟨j, hi⟩

/-- Small disjoint chart box covers persist after adjoining a point
having its own chart. -/
theorem HasSmallChartBoxes.insert {o : X} (h : HasSmallChartBoxes m K) (hk : IsCompact K)
    (hc : ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = o) :
    HasSmallChartBoxes m (insert o K) := by
  by_cases ho : o ∈ K
  · rwa [insert_eq_of_mem ho]
  obtain ⟨δ, hδ, hsep⟩ := Metric.mem_nhds_iff.mp (hk.isClosed.isOpen_compl.mem_nhds ho)
  intro ε hε
  let r := min δ ε / 2
  have hr : 0 < r := half_pos (lt_min hδ hε)
  obtain ⟨a, ha, h₀, hu⟩ := chart_box_at hc (ball_mem_nhds o hr)
  obtain ⟨n, e, he, hd, hdia, hcov⟩ := h _ hr
  let J := {i | (K ∩ e i '' ball 0 1).Nonempty}
  have hdis (i : J) : Disjoint (a '' ball 0 1) (e i '' ball 0 1) := by
    obtain ⟨z, hz, hi⟩ := i.property
    refine disjoint_left.mpr fun y hy hy' ↦ hsep (mem_ball.mpr ?_) hz
    exact ((dist_triangle z y o).trans_lt
      ((add_lt_add (hdia _ z hi y hy') (mem_ball.mp (hu hy))).trans_eq
        (add_halves _))).trans_le (min_le_left _ _)
  let g : Option J → V → X
    | none => a
    | some i => e i
  apply inChartBoxes_of_finite g
  · rintro (_ | i)
    · exact ha
    exact he i
  · rintro (_ | i) (_ | j) hne
    · exact (hne rfl).elim
    · exact hdis j
    · exact (hdis i).symm
    exact hd i j (fun heq ↦ hne (congrArg some (Subtype.ext heq)))
  · rintro (_ | i) x hx y hy
    · exact ((dist_triangle_right x y o).trans_lt
        ((add_lt_add (mem_ball.mp (hu hx)) (mem_ball.mp (hu hy))).trans_eq
          (add_halves _))).trans_le (min_le_right _ _)
    exact (hdia i x hx y hy).trans_le
      ((half_le_self (lt_min hδ hε).le).trans (min_le_right _ _))
  rintro x (rfl | hx)
  · exact ⟨none, 0, mem_ball_self one_pos, h₀⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  exact ⟨some ⟨i, x, hx, hi⟩, hi⟩

end TopologyByExample.FixedPointIndex
