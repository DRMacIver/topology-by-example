/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.TietzeExtension
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Homotopy.Basic

/-!
# Replacing a self-map inside a coordinate ball

Coordinate functions on a closed ball extend over the ambient normal space.
This gives a pasting lemma with an arbitrary parameter space. In particular,
replacing a map within one chart while keeping its boundary values gives a
homotopic map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X Y Z E : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  [TopologicalSpace Y] [TopologicalSpace Z] [NormedAddCommGroup E]
  [TietzeExtension.{0, 0} E] {e : E → X}

/-- Extend inverse coordinates on a compact set. -/
theorem inverse_on_compact (he : IsOpenEmbedding e) {K : Set E} (hK : IsCompact K) :
    ∃ w : C(X, E), ∀ x ∈ K, w (e x) = x := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hc := (he.continuous.comp (continuous_subtypeVal (p := (· ∈ K)))).isClosedEmbedding
    (he.injective.comp Subtype.val_injective)
  obtain ⟨w, hw⟩ := ContinuousMap.exists_extension' hc
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(K, E))
  exact ⟨w, fun x hx ↦ congrFun hw ⟨x, hx⟩⟩

/-- A radial interpolation parameter, one on the half ball and zero
outside the open unit ball. -/
def cutoff : C(E, ℝ) :=
  ⟨fun x ↦ max 0 (min 1 (2 - 2 * ‖x‖)), by fun_prop⟩

omit [TietzeExtension.{0, 0} E] in
theorem cutoff_small {x : E} (hx : ‖x‖ ≤ 1 / 2) : cutoff x = 1 := by
  change max 0 (min 1 (2 - 2 * ‖x‖)) = (1 : ℝ)
  rw [min_eq_left (by linarith), max_eq_right zero_le_one]

omit [TietzeExtension.{0, 0} E] in
theorem cutoff_unit {x : E} (hx : ‖x‖ = 1) : cutoff x = 0 := by
  change max 0 (min 1 (2 - 2 * ‖x‖)) = (0 : ℝ)
  simp [hx]

omit [TietzeExtension.{0, 0} E] in
theorem cutoff_mem (x : E) : cutoff x ∈ I :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

variable [ProperSpace E]

/-- Paste a continuous family of maps into a coordinate ball, using two
closed sets meeting at the boundary of the ball. -/
theorem paste (he : IsOpenEmbedding e) (f : C(Z × X, Y)) (g : C(Z × E, Y))
    (hb : ∀ z x, ‖x‖ = 1 → g (z, x) = f (z, e x)) :
    ∃ p : C(Z × X, Y), (∀ z x, ‖x‖ ≤ 1 → p (z, e x) = g (z, x)) ∧
      ∀ z x, x ∉ e '' ball 0 1 → p (z, x) = f (z, x) := by
  classical
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  let K := e '' closedBall 0 1
  let U := e '' ball 0 1
  let p (v : Z × X) := if v.2 ∈ K then g (v.1, w v.2) else f v
  have hp (z : Z) (x : E) (hx : ‖x‖ ≤ 1) : p (z, e x) = g (z, x) := by
    have h : x ∈ closedBall (0 : E) 1 := mem_closedBall_zero_iff.mpr hx
    simp only [p, ite_eq_left (show e x ∈ K from ⟨x, h, rfl⟩), hw x h]
  have hq (z : Z) (y : X) (hy : y ∉ U) : p (z, y) = f (z, y) := by
    by_cases h : y ∈ K
    · obtain ⟨x, hx, rfl⟩ := h
      have hl : ‖x‖ ≤ 1 := mem_closedBall_zero_iff.mp hx
      rw [hp z x hl, hb z x (hl.antisymm (le_of_not_gt fun h ↦
        hy ⟨x, mem_ball_zero_iff.mpr h, rfl⟩))]
    exact ite_eq_right h
  refine ⟨⟨p, ?_⟩, hp, hq⟩
  have hK : IsClosed K := ((isCompact_closedBall _ _).image he.continuous).isClosed
  have hU : IsOpen U := he.isOpenMap _ isOpen_ball
  have hc : Prod.snd ⁻¹' K ∪ Prod.snd ⁻¹' Uᶜ = (univ : Set (Z × X)) :=
    eq_univ_of_forall fun v ↦ or_iff_not_imp_left.mpr
      fun h hu ↦ h (image_mono ball_subset_closedBall hu)
  rw [← continuousOn_univ, ← hc]
  refine ContinuousOn.union_of_isClosed ?_ ?_ (hK.preimage continuous_snd)
    (hU.isClosed_compl.preimage continuous_snd)
  · apply (g.continuous.comp (continuous_fst.prodMk
      (w.continuous.comp continuous_snd))).continuousOn.congr
    exact fun v h ↦ ite_eq_left h
  · exact f.continuous.continuousOn.congr fun v h ↦ hq v.1 v.2 h

variable [NormedSpace ℝ E]

/-- Change a self-map in a coordinate ball through a straight line homotopy. -/
theorem replace_in_ball (he : IsOpenEmbedding e) (f : C(X, X)) (F G : C(E, E))
    (hF : ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x)) (hG : ∀ x, ‖x‖ = 1 → G x = F x) :
    ∃ g : C(X, X), f.Homotopic g ∧ (∀ x, ‖x‖ ≤ 1 → g (e x) = e (G x)) ∧
      ∀ y, y ∉ e '' ball 0 1 → g y = f y := by
  let H : C(I × E, X) :=
    ⟨fun v ↦ e (F v.2 + (v.1 : ℝ) • (G v.2 - F v.2)), by
      apply he.continuous.comp
      exact (F.continuous.comp continuous_snd).add
        ((continuous_subtypeVal.comp continuous_fst).smul
          ((G.continuous.comp continuous_snd).sub (F.continuous.comp continuous_snd)))⟩
  have hb (t : I) (x : E) (hx : ‖x‖ = 1) : H (t, x) = (f.comp .snd) (t, e x) := by
    change e (F x + (t : ℝ) • (G x - F x)) = f (e x)
    rw [hG _ hx, sub_self, smul_zero, add_zero, hF x hx.le]
  obtain ⟨p, hp, hq⟩ := paste he (f.comp .snd) H hb
  let g : C(X, X) := ⟨fun y ↦ p (1, y), p.continuous.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨g, ⟨⟨p, ?_, fun _ ↦ rfl⟩⟩, ?_, hq 1⟩
  · intro y
    by_cases hy : y ∈ e '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := hy
      have hl := (mem_ball_zero_iff.mp hx).le
      change p (0, e x) = _
      rw [hp _ x hl, hF x hl]
      change e (F x + (0 : ℝ) • (G x - F x)) = _
      rw [zero_smul, add_zero]
    exact hq 0 y hy
  · intro x hx
    change p (1, e x) = _
    rw [hp _ x hx]
    change e (F x + (1 : ℝ) • (G x - F x)) = _
    rw [one_smul, add_sub_cancel]

end TopologyByExample.FixedPointIndex
