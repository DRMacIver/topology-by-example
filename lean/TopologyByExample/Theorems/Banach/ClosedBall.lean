/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.SublevelModels

/-!
# Closed balls and partially included boundaries

For a bounded convex set with interior, every completely metrizable set
between its interior and closure has the same topology as the ambient
separable infinite-dimensional Banach space. The part of the boundary
included need not itself be convex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Bornology Metric

namespace TopologyByExample.Banach

open ConvexModel

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
  [CompleteSpace E]

/-- Any Gδ set between the interior and the closure of a bounded convex
body in a separable infinite-dimensional Banach space is a countable power
of the real line up to homeomorphism. -/
theorem between_convex_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    {W A : Set E} (hc : Convex ℝ W) (hn : (interior W).Nonempty) (hb : IsBounded W)
    (hA : IsGδ A) (ha : interior W ⊆ A) (ha' : A ⊆ closure W) :
    Nonempty (A ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨J, hj, hJ⟩ := exists_compact_normingMap E
  obtain ⟨p, hp, hcp, hnp, he⟩ := hJ.exists_height
  have hr := lt_add_one (p 0)
  obtain ⟨d, hdo, hdc, -⟩ := normalize_sublevel hp hcp hnp hr
  obtain ⟨e, heo, hec, -⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hn hb
  let f := d.trans e.symm
  have ho : {x | p x < p 0 + 1} ⊆ f ⁻¹' A := by
    have hs : d '' {x | p x < p 0 + 1} ⊆ e '' A := by
      rw [hdo, ← heo]
      exact image_mono ha
    intro x hx
    obtain ⟨y, hy, hy'⟩ := hs (mem_image_of_mem d hx)
    change e.symm (d x) ∈ A
    rwa [← hy', e.symm_apply_apply]
  have hcl : f ⁻¹' A ⊆ {x | p x ≤ p 0 + 1} := by
    intro x hx
    have hx' : e.symm (d x) ∈ closure W := ha' hx
    have hm := mem_image_of_mem e hx'
    rw [e.apply_symm_apply, hec, ← hdc, d.injective.mem_set_image] at hm
    exact hm
  have := (hA.preimage f.continuous).isCompletelyMetrizableSpace
  obtain ⟨a⟩ := between_sublevels hi hj hJ.injective hp hcp hnp hr he ho hcl
  exact ⟨((f.image _).trans (.setCongr (f.image_preimage A))).symm.trans a⟩

/-- In particular a bounded Gδ convex set with interior has the topology
of a countable product of real lines. -/
theorem bounded_convex_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (hc : Convex ℝ A) (hn : (interior A).Nonempty) (hb : IsBounded A)
    (hA : IsGδ A) : Nonempty (A ≃ₜ (ℕ → ℝ)) :=
  between_convex_homeomorph_realPower hi hc hn hb hA interior_subset subset_closure

/-- Every closed ball of positive radius, with the norm topology. -/
theorem closedBall_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E) (x : E)
    {r : ℝ} (hr : 0 < r) : Nonempty (↥(closedBall x r) ≃ₜ (ℕ → ℝ)) :=
  bounded_convex_homeomorph_realPower hi (convex_closedBall x r)
    ⟨x, mem_interior_iff_mem_nhds.mpr (closedBall_mem_nhds x hr)⟩
    isBounded_closedBall isClosed_closedBall.isGδ

/-- The norm-closed ball is homeomorphic to the ambient separable
infinite-dimensional Banach space. -/
theorem closedBall_homeomorph (hi : ¬ FiniteDimensional ℝ E) (x : E)
    {r : ℝ} (hr : 0 < r) : Nonempty (↥(closedBall x r) ≃ₜ E) :=
  ⟨(closedBall_homeomorph_realPower hi x hr).some.trans (homeomorph_realPower hi).some.symm⟩

end TopologyByExample.Banach
