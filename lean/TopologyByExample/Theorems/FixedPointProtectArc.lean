/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointMoveOffArc
import TopologyByExample.Theorems.FixedPointAvoidance

/-!
# Removing arc intersections while preserving the fixed set

On a closed set of parameters away from fixed points, the image arc
can be pushed off the original one by a postcomposition. The support
is disjoint from the fixed set, and small displacement prevents the
creation of new fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Postcompose a homeomorphism to remove intersections between the
given part of the image arc and the original arc. The chart is
preserved throughout, and no fixed point is created or lost. -/
theorem protect_arc (hm : 4 ≤ m) {v : V} (hv : v ≠ 0) (hn : ‖v‖ < 1)
    {e : V → X} (he : IsOpenEmbedding e) (h : X ≃ₜ X)
    {C : Set I} (hc : IsClosed C) (hmv : ∀ s ∈ C, h (chartArc e v s) ≠ chartArc e v s) :
    ∃ P : Isotopy X, (∀ t y, y ∈ range e → P.map t y ∈ range e) ∧
      (∀ y, P.map 1 (h y) = y ↔ h y = y) ∧
      ∀ s ∈ C, P.map 1 (h (chartArc e v s)) ∉ range (chartArc e v) := by
  let b := h ∘ chartArc e v
  have hb : OnChartLines m b := (chartArc.onChartLines he hv hn).move h
  let K := C ∩ b ⁻¹' (e '' closedBall 0 1)
  have hk : IsClosed K := hc.inter
    (((isCompact_closedBall _ _).image he.continuous).isClosed.preimage hb.embedding.continuous)
  let := isCompact_iff_compactSpace.mp hk.isCompact
  let U := range e ∩ {x | h x ≠ x}
  have hu : IsOpen U := he.isOpen_range.inter (isOpen_ne_fun h.continuous continuous_id)
  have hsub : range (b ∘ ((↑) : K → I)) ⊆ U := by
    rintro _ ⟨x, rfl⟩
    exact ⟨image_subset_range _ _ x.property.2, fun heq ↦ hmv x x.property.1 (h.injective heq)⟩
  have hb' := hb.restrict hk.isClosedEmbedding_subtypeVal
  obtain ⟨D, hd, hD, hcl⟩ := normal_exists_closure_subset
    (isCompact_range hb'.embedding.continuous).isClosed hu hsub
  obtain ⟨r, hr, hr'⟩ := displacement_gap isClosed_closure.isCompact h.continuous
    (fun x hx ↦ (hcl hx).2)
  have hL := isCompact_range (chartArc.continuous he v)
  obtain ⟨a, ha, ha'⟩ := hL.exists_cthickening_subset_open (he.isOpenMap _ isOpen_ball)
    (chartArc.subset_cube e hn)
  obtain ⟨P, hnear, hfix, hmiss⟩ := hb'.move_off_arc hm he v
    (fun x ↦ x.property.2) hd hD (lt_min hr ha)
  have hd' : D ⊆ U := subset_closure.trans hcl
  refine ⟨P, fun t y hy ↦ ?_, fun y ↦ ⟨fun heq ↦ ?_, fun heq ↦ ?_⟩,
    fun s hs hbad ↦ ?_⟩
  · by_contra hout
    have hpt := hfix t _ (fun h ↦ hout (hd' h).1)
    exact hout (((P.map t).injective hpt).symm ▸ hy)
  · by_cases hy : y ∈ D
    · have hlt := (lt_min_iff.mp (hnear 1 (h y))).1
      rw [heq, dist_comm] at hlt
      exact (hlt.not_ge (hr' y (subset_closure hy))).elim
    exact (P.map 1).injective (heq.trans (hfix 1 y hy).symm)
  · rw [heq]
    exact hfix 1 y fun h ↦ (hd' h).2 heq
  · have hdist := (lt_min_iff.mp (hnear 1 (b s))).2
    rw [dist_comm] at hdist
    have hk' : b s ∈ e '' ball 0 1 :=
      ha' (mem_cthickening_of_dist_le _ _ _ _ hbad hdist.le)
    exact hmiss ⟨s, hs, image_mono ball_subset_closedBall hk'⟩ hbad

end TopologyByExample.FixedPointIndex
