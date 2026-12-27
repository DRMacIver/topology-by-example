/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
public import TauCetiPlane.Topology.ConnectedComponents

/-!
# Components and images at infinity

Two forms of properness are useful for unbounded planar domains. An open
embedding into a preconnected space with proper image excludes compact
components in the source. A map escaping to infinity takes closed subsets
of its domain to closed sets, under the hypotheses below.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

/-- A locally compact Hausdorff space embedded as a proper open subspace of
a preconnected Hausdorff space has no compact component. We use an ambient
closed set for the source to work directly with `connectedComponentIn`. -/
theorem not_isCompact_connectedComponentIn_of_isOpenEmbedding
    {X Y : Type*} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [TopologicalSpace Y] [T2Space Y] [PreconnectedSpace Y] {F : Set X}
    (hF : IsClosed F) {j : F → Y} (hj : IsOpenEmbedding j) (hmiss : ¬ Function.Surjective j)
    {x : X} (hx : x ∈ F) : ¬ IsCompact (connectedComponentIn F x) := by
  intro hc
  obtain ⟨V, ho, hsub, hvc, hd⟩ :=
    hF.exists_isOpen_isCompact_closure_disjoint_frontier hc
  have hcl := isClopen_preimage_val ho hd
  have hk : IsCompact ((Subtype.val : F → X) ⁻¹' V) :=
    (hF.isClosedEmbedding_subtypeVal.isCompact_preimage hvc).of_isClosed_subset
      hcl.isClosed (preimage_mono subset_closure)
  have hjcl : IsClopen (j '' (Subtype.val ⁻¹' V)) :=
    ⟨(hk.image hj.continuous).isClosed, hj.isOpenMap _ hcl.isOpen⟩
  have hall := hjcl.eq_univ (Set.Nonempty.image j ⟨⟨x, hx⟩, hsub (mem_connectedComponentIn hx)⟩)
  apply hmiss
  intro y
  have hy : y ∈ j '' (Subtype.val ⁻¹' V) := hall.symm ▸ mem_univ y
  exact image_subset_range _ _ hy

variable {X Y : Type*} [MetricSpace X] [ProperSpace X] [MetricSpace Y] {S : Set X} {f : X → Y}

/-- A continuous map escaping to infinity has closed image on every closed
set where it is continuous. -/
theorem isClosed_image_of_tendsto_cobounded (hS : IsClosed S) (hc : ContinuousOn f S)
    (ht : Tendsto f (cobounded X) (cobounded Y)) : IsClosed (f '' S) := by
  refine closure_subset_iff_isClosed.mp fun y hy ↦ ?_
  have hb : IsBounded (f ⁻¹' closedBall y 1) :=
    isBounded_def.mpr (ht (isBounded_def.mp isBounded_closedBall))
  have hk := hb.isCompact_closure.inter_left hS
  refine (image_mono inter_subset_left : f '' (S ∩ closure (f ⁻¹' closedBall y 1)) ⊆ _)
    ((hk.image_of_continuousOn (hc.mono inter_subset_left)).isClosed.closure_subset ?_)
  rw [_root_.mem_closure_iff]
  intro W hw hyw
  obtain ⟨_, ⟨hzw, hzb⟩, x, hx, rfl⟩ := _root_.mem_closure_iff.mp hy _
    (hw.inter isOpen_ball) ⟨hyw, mem_ball_self zero_lt_one⟩
  exact ⟨f x, hzw, x, ⟨hx, subset_closure (ball_subset_closedBall hzb)⟩, rfl⟩

/-- An extension that is continuous on the closure and tends to infinity
there sends the closure onto the closure of the image. -/
theorem image_closure_of_tendsto_cobounded (hc : ContinuousOn f (closure S))
    (ht : Tendsto f (cobounded X) (cobounded Y)) :
    f '' closure S = closure (f '' S) :=
  hc.image_closure.antisymm (closure_minimal (image_mono subset_closure)
    (isClosed_image_of_tendsto_cobounded isClosed_closure hc ht))

end TopologyByExample
