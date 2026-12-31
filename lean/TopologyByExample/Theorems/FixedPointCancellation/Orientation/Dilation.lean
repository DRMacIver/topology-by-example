/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Three
public import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Charge
import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Complement
import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Negative
import TopologyByExample.Theorems.FixedPointCancellation.Strip.Corners
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# A radial model for a stationary affine germ in dimension three

Normalizing a regular germ leaves just one transverse sign. The
complementary index is one for an isotopy fixing the centre. This
excludes the negative sign. A planar path on the transverse coordinates
now gives the source or sink indicated by the original index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {X : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]
    {J : Isotopy X} {e : D 1 → X} {x : D 1} {A : D 1 →ₗ[ℝ] D 1}

private theorem half_tail :
    Regular ((1 / 2 : ℝ) • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1)) ∧
    Contracts ((1 / 2 : ℝ) • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1)) := by
  have hn (y : Sweep.V 1) : ‖(1 / 2 : ℝ) • y‖ = ‖y‖ / 2 := by
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]
    linarith
  refine ⟨⟨fun y hy ↦ ?_, fun y hy ↦ ?_⟩, fun y ↦ (hn y).le⟩
  · exact (smul_eq_zero.mp (show (1 / 2 : ℝ) • y = 0 from hy)).resolve_left (by norm_num)
  have h := hn y
  rw [show (1 / 2 : ℝ) • y = y from hy] at h
  exact norm_le_zero_iff.mp (by linarith)

/-- The local index chooses the scalar endpoint of the regular path at any
stationary fixed point with regular affine germ in dimension three. -/
theorem Germ.dilation (I : Index X) (he : IsOpenEmbedding e) (hg : Germ (J.map 1) e x A)
    (hr : Regular A) (hJ : ∀ t, J.map t (e x) = e x) :
    ∃ d : Side, I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = d.charge ∧
      Connects A (d.ratio • LinearMap.id) := by
  obtain ⟨d, a, ha, hc⟩ := hr.three
  obtain ⟨ht, hk⟩ := half_tail
  refine ⟨d, Germ.side_charge (f := ⟨J.map 1, (J.map 1).continuous⟩) I he hg ha ht hk hc, ?_⟩
  rcases ha with rfl | rfl
  · exact hc.trans d.radial_path
  obtain ⟨f, hf, hi⟩ := hg.displacement_charge I he hJ
  obtain ⟨g, heq, hg'⟩ := hf.charge_path I he hc.id_sub
  have h : (1 : ℚ) = -1 := hi.symm.trans (heq.trans (hg'.single_negative I he))
  norm_num at h

/-- Normalize a stationary isolated affine fixed point to a source or a sink
through regular linear maps, according to its index. -/
theorem FiniteAffine.dilate_path (I : Index X) {S : Set (D 1)} {d : Side}
    (a : FiniteAffine (J.map 1) e S) (hx : x ∈ S) (hJ : ∀ t, J.map t (e x) = e x)
    (hj : I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = d.charge) :
    ∃ A, Germ (J.map 1) e x A ∧ Connects A (d.ratio • LinearMap.id) := by
  obtain ⟨A, hg⟩ := a.affine _ hx
  obtain ⟨d', h, hp⟩ := hg.dilation I a.chart (a.regular hg) hJ
  have hd := Side.charge_injective (h.symm.trans hj)
  exact ⟨A, hg, hd ▸ hp⟩

assert_standard_axioms Germ.dilation
assert_standard_axioms FiniteAffine.dilate_path

end TopologyByExample.FixedPointIndex.Cancellation
