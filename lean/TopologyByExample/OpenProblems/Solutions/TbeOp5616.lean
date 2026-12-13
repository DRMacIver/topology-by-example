/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-!
# TBE-OP-5616: the half-disc topology is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchHalfDiscHasStrongly2Homogeneous`. Call a point `p`
*regular* if every neighbourhood of `p` contains the closure of some neighbourhood of `p`; an
autohomeomorphism sends regular points to regular points. A point `(0, 1)` of the open upper
half-plane is regular, since its neighbourhoods are the Euclidean ones. The point `(0, 0)` is not:
the closure of each basic neighbourhood `{(0, 0)} ∪ D`, `D` an open half-disc of radius `r`,
contains the points `(a, 0)` with `|a| < r`, so it does not lie in the open neighbourhood
`{(0, 0)} ∪ D₁`, `D₁` the open half-disc of radius `1`. So no autohomeomorphism sends `(0, 1)` to
`(0, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5616

open Set Filter Topology TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- A point is regular if every neighbourhood of it contains the closure of a neighbourhood. -/
def RegularAt {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, closure V ⊆ U

/-- Autohomeomorphisms preserve regular points. -/
theorem RegularAt.map {X : Type*} [TopologicalSpace X] {p : X} (hp : RegularAt p)
    (h : X ≃ₜ X) : RegularAt (h p) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := hp (h ⁻¹' U) (h.continuous.continuousAt.preimage_mem_nhds hU)
  refine ⟨h '' V, h.isOpenMap.image_mem_nhds hV, ?_⟩
  rw [← h.image_closure]
  exact (image_mono hVU).trans (image_preimage_subset _ _)

/-- The point `(0, 1)` of the open upper half-plane is regular. -/
theorem regularAt_upper : RegularAt (HalfDisc.ofPlane (0, 1)) := by
  have hpos : 0 < (HalfDisc.ofPlane (0, 1)).toPlane.2 := by
    rw [HalfDisc.toPlane_ofPlane (by norm_num)]; norm_num
  intro U hU
  rw [HalfDisc.nhds_of_pos hpos] at hU ⊢
  obtain ⟨t, ht, htU⟩ := mem_comap.1 hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
  refine ⟨HalfDisc.toPlane ⁻¹' Metric.ball _ (ε / 2),
    preimage_mem_comap (Metric.ball_mem_nhds _ (half_pos hε)), ?_⟩
  refine (closure_minimal (preimage_mono Metric.ball_subset_closedBall)
    (Metric.isClosed_closedBall.preimage HalfDisc.continuous_toPlane)).trans ?_
  exact (preimage_mono ((Metric.closedBall_subset_ball (half_lt_self hε)).trans hball)).trans htU

/-- The point `(0, 0)` of the `x`-axis is not regular. -/
theorem not_regularAt_axisPt : ¬RegularAt (HalfDisc.axisPt 0) := by
  intro h
  obtain ⟨V, hV, hVU⟩ := h _ ((HalfDisc.isOpen_insert_disc 0 one_pos).mem_nhds
    (mem_insert (HalfDisc.axisPt 0) (HalfDisc.disc 0 1)))
  obtain ⟨r, hr, hrV⟩ := (HalfDisc.hasBasis_nhds_axisPt 0).mem_iff.1 hV
  set a := min (r / 2) (1 / 2)
  have ha : 0 < a := lt_min (half_pos hr) one_half_pos
  have har : |a - 0| < r := by
    rw [sub_zero, abs_of_pos ha]; linarith [min_le_left (r / 2) (1 / 2)]
  obtain ⟨s, -, hsub⟩ := HalfDisc.insert_disc_subset_closure har
  rcases hVU (closure_mono hrV (hsub (mem_insert _ _))) with h | h
  · have := congrArg (fun p ↦ p.toPlane.1) h
    simp only [HalfDisc.toPlane_axisPt] at this
    exact ha.ne' this
  · exact HalfDisc.notMem_disc_of_mem_axis (by simp [HalfDisc.axis]) h

/-- TBE-OP-5616 fails: the half-disc topology is not strongly 2-homogeneous, because no
autohomeomorphism sends the regular point `(0, 1)` to the non-regular point `(0, 0)`. -/
theorem disproved : ¬FrontierMined.PartialMatchHalfDiscHasStrongly2Homogeneous := by
  have hne : ∀ h : HalfDisc ≃ₜ HalfDisc, h (HalfDisc.ofPlane (0, 1)) ≠ HalfDisc.axisPt 0 :=
    fun h hh ↦ not_regularAt_axisPt (hh ▸ regularAt_upper.map h)
  refine not_stronglyTwoHomogeneousSpace_of_forall_ne ?_ hne
  intro heq
  exact hne (Homeomorph.refl _) heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5616
