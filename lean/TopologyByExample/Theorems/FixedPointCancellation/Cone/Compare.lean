/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Cone.Radius
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Order.Compact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Comparison on a ball by collapsing its interior

Retain a full ray over each boundary point, but only the vertex
over each interior point. Avoidance between these limiting fibres
suffices for a homeomorphism supported on the original ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Cone

variable {V X : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [ProperSpace V] [TopologicalSpace X] [T2Space X]
  {e : V → X} {f : X → X} {Φ : V → V}

/-- On every return to the ball, a map separates the radial fibres
above the source and target. -/
def Separates (e : V → X) (f : X → X) (Φ : V → V) : Prop :=
  ∀ x y : V, ‖x‖ ≤ 1 → ‖y‖ ≤ 1 → f (e x) = e y →
    ∀ t ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc (0 : ℝ) 1,
      (1 - ‖x‖) * t = 0 → (1 - ‖y‖) * s = 0 → Φ (t • x) ≠ s • y

/-- Uniform approximability by homeomorphisms of the ball fixing its boundary. -/
def Approximable (Φ : V → V) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ H : V ≃ₜ V, (∀ x, x ∉ ball 0 1 → H x = x) ∧
    ∀ x, ‖x‖ ≤ 1 → dist (Φ x) (H x) < ε

private theorem margin (he : Continuous e) (hf : Continuous f) (hΦ : Continuous Φ)
    (ha : Separates e f Φ) :
    ∃ ε : ℝ, 0 < ε ∧
      ∀ x y : V, ‖x‖ ≤ 1 → ‖y‖ ≤ 1 → f (e x) = e y →
        ∀ t ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc (0 : ℝ) 1,
          (1 - ‖x‖) * t ≤ ε → (1 - ‖y‖) * s ≤ ε → ε ≤ dist (Φ (t • x)) (s • y) := by
  let B := closedBall (0 : V) 1
  let I := Icc (0 : ℝ) 1
  let S : Set ((V × V) × (ℝ × ℝ)) :=
    ((B ×ˢ B) ×ˢ (I ×ˢ I)) ∩ {p | f (e p.1.1) = e p.1.2}
  have hc : IsCompact B := isCompact_closedBall _ _
  have hs : IsCompact S := ((hc.prod hc).prod
    (isCompact_Icc.prod isCompact_Icc)).inter_right (isClosed_eq (by fun_prop) (by fun_prop))
  let d (p : (V × V) × (ℝ × ℝ)) :=
    max (max ((1 - ‖p.1.1‖) * p.2.1) ((1 - ‖p.1.2‖) * p.2.2))
      (dist (Φ (p.2.1 • p.1.1)) (p.2.2 • p.1.2))
  have hd : Continuous d := by unfold d; fun_prop
  by_cases hn : S.Nonempty
  · obtain ⟨⟨⟨x, y⟩, t, s⟩, ⟨⟨⟨hx, hy⟩, ht, hq⟩, h⟩, hm⟩ := hs.exists_isMinOn hn hd.continuousOn
    replace hx := mem_closedBall_zero_iff.mp hx
    replace hy := mem_closedBall_zero_iff.mp hy
    have hp : 0 < d ((x, y), t, s) := by
      change t ∈ Icc (0 : ℝ) 1 at ht
      change s ∈ Icc (0 : ℝ) 1 at hq
      by_contra! heq
      obtain ⟨⟨h₁, h₂⟩, h₃⟩ := (max_le_iff.mp heq).imp_left max_le_iff.mp
      exact ha x y hx hy h t ht s hq
        (h₁.antisymm (mul_nonneg (sub_nonneg.mpr hx) ht.1))
        (h₂.antisymm (mul_nonneg (sub_nonneg.mpr hy) hq.1))
        (dist_le_zero.mp h₃)
    let ε := d ((x, y), t, s) / 2
    refine ⟨ε, half_pos hp, fun v w hv hw h' p hP q hQ hp' hq' ↦ ?_⟩
    have lo := (half_lt_self hp).trans_le (isMinOn_iff.mp hm ((v, w), p, q)
      ⟨⟨⟨mem_closedBall_zero_iff.mpr hv, mem_closedBall_zero_iff.mpr hw⟩, hP, hQ⟩, h'⟩)
    exact ((lt_max_iff.mp lo).resolve_left (not_lt_of_ge (max_le hp' hq'))).le
  · refine ⟨1, one_pos, fun x y hx hy h t ht s hq _ _ ↦ ?_⟩
    exact (hn ⟨((x, y), t, s),
      ⟨⟨mem_closedBall_zero_iff.mpr hx, mem_closedBall_zero_iff.mpr hy⟩, ht, hq⟩, h⟩).elim

/-- A ball homeomorphism can be made to disagree with every return
of the original map, under the limiting radial test. -/
theorem compare (he : Continuous e) (hf : Continuous f) (hΦ : Continuous Φ)
    (ha : Separates e f Φ) (hb : Approximable Φ) :
    ∃ K : V ≃ₜ V, (∀ x, x ∉ ball 0 1 → K x = x) ∧
      ∀ x : V, ‖x‖ ≤ 1 → f (e x) ≠ e (K x) := by
  obtain ⟨ε, hε, hm⟩ := margin he hf hΦ ha
  obtain ⟨R, hr, hc⟩ := compression V hε
  obtain ⟨H, hh, hd⟩ := hb ε hε
  let K := (R.trans H).trans R.symm
  have hk (x : V) (hx : x ∉ ball 0 1) : K x = x := by
    change R.symm (H (R x)) = x
    rw [hr _ hx, hh _ hx, R.symm_apply_eq, hr _ hx]
  refine ⟨K, hk, fun x hx h ↦ ?_⟩
  have hy : ‖K x‖ ≤ 1 := by
    by_contra! h'
    have hu : K x ∉ ball 0 1 := mt mem_ball_zero_iff.mp h'.le.not_gt
    have hh' : K x = x := K.injective (hk _ hu)
    exact h'.not_ge (hh'.symm ▸ hx)
  obtain ⟨t, ht, ht', hxt⟩ := hc x hx
  obtain ⟨s, hs, hs', hys⟩ := hc (K x) hy
  have hp : ‖t • x‖ ≤ 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans hx
  have eq : H (t • x) = s • K x := by
    rw [← ht', ← hs']
    exact (R.apply_symm_apply _).symm
  exact (hd _ hp).not_ge (by rw [eq]; exact hm x _ hx hy h t ht s hs hxt hys)

assert_standard_axioms compare

end TopologyByExample.FixedPointIndex.Cancellation.Cone
