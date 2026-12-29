/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointProgress
public import Mathlib.Topology.UnitInterval

/-!
# Small motions on a compact space

Restricting an isotopy to a short initial segment keeps its graph
in a prescribed open neighborhood of the diagonal. A motion without
fixed points after time zero retains that property under rescaling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology

namespace TopologyByExample.FixedPointIndex.Isotopy

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- An isotopy of a compact space starts uniformly close to the identity. -/
theorem exists_short (H : Isotopy X) {U : Set (X × X)}
    (ho : IsOpen U) (hu : ∀ x, (x, x) ∈ U) :
    ∃ a : I, 0 < a ∧ ∀ s x, (x, (H.stop a).map s x) ∈ U := by
  have he : ∀ᶠ t in 𝓝 (0 : I), ∀ x ∈ (univ : Set X), (x, H.map t x) ∈ U := by
    refine isCompact_univ.eventually_forall_of_forall_eventually fun x _ ↦ ?_
    have hc := (continuous_snd.prodMk H.continuous).continuousAt (x := (0, x))
    exact hc.eventually (ho.mem_nhds (by simpa only [H.start] using hu x))
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp he
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hδ one_pos)
  let a : I := ⟨r, hr.le, (lt_min_iff.mp hr').2.le⟩
  refine ⟨a, hr, fun s x ↦ hd (a := s * a) ?_ x (mem_univ x)⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
    sub_zero, abs_of_nonneg (s * a).property.1]
  have hi : ((s * a : I) : ℝ) ≤ r := unitInterval.mul_le_right (x := s) (y := a)
  exact hi.trans_lt (lt_min_iff.mp hr').1

/-- Any prescribed uniform bound on displacement can be imposed on the
whole isotopy without introducing fixed points at positive times. -/
theorem small_of_motion {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    {G : Isotopy Y} (hf : ∀ t : I, 0 < t → ∀ x, G.map t x ≠ x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy Y, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  obtain ⟨a, ha, h⟩ := G.exists_short
    (isOpen_lt (continuous_snd.dist continuous_fst) (continuous_const (y := ε)))
    fun x ↦ show dist x x < ε by rwa [dist_self]
  exact ⟨G.stop a, h, fun t ht ↦ hf (t * a) (mul_pos ht ha)⟩

end TopologyByExample.FixedPointIndex.Isotopy
