/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Gauge
public import TopologyByExample.Theorems.FixedPointChart
public import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A controlled tube about a forward invariant arc

At a point of the open arc the first coordinate strictly increases.
Near the ends we instead require transverse contraction and retreat
on the exterior portions of the axis. A single continuous change of
radius bounds transverse errors in the first case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.DirectionalCancellation

open scoped unitInterval
open Cancellation

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X] {e : ℝ × E → X} {f : X → X} {O : Set X}

/-- A closed tube about the unit segment in the first coordinate. -/
def tube (E : Type) [NormedAddCommGroup E] (R : ℝ) : Set (ℝ × E) :=
  Icc (-R) (1 + R) ×ˢ closedBall 0 R

theorem compact_tube (E : Type) [NormedAddCommGroup E] [ProperSpace E] (R : ℝ) :
    IsCompact (tube E R) := isCompact_Icc.prod (isCompact_closedBall _ _)

omit [NormedSpace ℝ E] [ProperSpace E] in
theorem axis_mem {R s : ℝ} (hR : 0 < R) (hs : s ∈ Icc (0 : ℝ) 1) :
    (s, (0 : E)) ∈ tube E R :=
  ⟨⟨(neg_nonpos.mpr hR.le).trans hs.1, hs.2.trans (le_add_of_nonneg_right hR.le)⟩,
    mem_closedBall_self hR.le⟩

/-- A local condition at either end of the axis. -/
def EndLaw (f : X → X) (e : ℝ × E → X) (p : ℝ × E) : Prop :=
  ∀ q, f (e p) = e q → (p.2 ≠ 0 → ‖q.2‖ < ‖p.2‖) ∧
    (p.2 = 0 → p.1 ∉ Icc (0 : ℝ) 1 → q.1 < p.1)

/-- The axis is invariant. The map advances its interior and has
contracting transverse coordinates at both ends. -/
structure Forward (f : X → X) (e : ℝ × E → X) : Prop where
  /-- Images of points of the interval. -/
  axis : ∀ s ∈ Icc (0 : ℝ) 1, ∃ u ∈ Icc (0 : ℝ) 1, f (e (s, 0)) = e (u, 0) ∧
    (s ∈ Ioo (0 : ℝ) 1 → s < u)
  /-- Neighbourhoods at the ends are allowed to extend beyond the segment. -/
  ends : ∀ s : ℝ, s = 0 ∨ s = 1 → ∀ᶠ p in 𝓝 (s, 0), EndLaw f e p

/-- Either a contracting end law or strictly forward motion with
a controlled transverse coordinate. -/
def Control (f : X → X) (e : ℝ × E → X) (ν : ℝ → ℝ) (p : ℝ × E) : Prop :=
  EndLaw f e p ∨ p.1 ∈ Icc (0 : ℝ) 1 ∧
    ∀ q, f (e p) = e q → p.1 < q.1 ∧ (p.2 ≠ 0 → ‖q.2‖ < ν ‖p.2‖)

variable [TietzeExtension.{0, 0} (ℝ × E)]

theorem Forward.control (h : Forward f e) (he : IsOpenEmbedding e) (hf : Continuous f) :
    ∃ ν, Gauge ν ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ᶠ p in 𝓝 (s, 0), Control f e ν p := by
  obtain ⟨g, hg⟩ := inverse_on_compact he (isCompact_closedBall 0 2)
  let k := g ∘ f ∘ e
  have hc : Continuous k := g.continuous.comp (hf.comp he.continuous)
  have hball (s) (hs : s ∈ Icc (0 : ℝ) 1) : (s, (0 : E)) ∈ ball 0 2 := by
    rw [mem_ball_zero_iff, Prod.norm_def, Real.norm_eq_abs, abs_of_nonneg hs.1, norm_zero]
    exact max_lt (hs.2.trans_lt (by norm_num)) (by norm_num)
  have hk (s) (hs : s ∈ Icc (0 : ℝ) 1) :
      f (e (s, 0)) ∈ e '' ball 0 2 ∧ (k (s, 0)).2 = 0 ∧
      (s ∈ Ioo (0 : ℝ) 1 → s < (k (s, 0)).1) := by
    obtain ⟨u, hu, hfu, hgt⟩ := h.axis s hs
    have hh := hball u hu
    have hk' : k (s, 0) = (u, 0) := by
      change g (f (e (s, 0))) = _
      rw [hfu, hg _ (ball_subset_closedBall hh)]
    rw [hfu, hk']
    exact ⟨mem_image_of_mem e hh, rfl, hgt⟩
  obtain ⟨ν, hν, hb⟩ := gauge_error hc.snd (fun s ↦ (hk _ s.property).2.1)
  refine ⟨ν, hν, fun s hs ↦ ?_⟩
  rcases hs.1.eq_or_lt with h₀ | h₀
  · exact (h.ends s (.inl h₀.symm)).mono fun p hp ↦ Or.inl hp
  rcases hs.2.eq_or_lt with h₁ | h₁
  · exact (h.ends s (.inr h₁)).mono fun p hp ↦ Or.inl hp
  have ho := (he.isOpenMap (ball 0 2) isOpen_ball).preimage (hf.comp he.continuous)
  have hlt := isOpen_lt (continuous_fst (X := ℝ) (Y := E)) hc.fst
  filter_upwards [ho.mem_nhds (hk s hs).1, hlt.mem_nhds ((hk s hs).2.2 ⟨h₀, h₁⟩),
    (isOpen_Ioo.preimage continuous_fst).mem_nhds (show s ∈ Ioo (0 : ℝ) 1 from ⟨h₀, h₁⟩)]
    with p hp hlt' hI
  have hi : p.1 ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self hI
  refine Or.inr ⟨hi, fun q hq ↦ ?_⟩
  have hm : e q ∈ e '' ball 0 2 := hq ▸ (show f (e p) ∈ e '' ball 0 2 from hp)
  have h' : k p = q := by
    change g (f (e p)) = _
    rw [hq, hg _ (ball_subset_closedBall (he.injective.mem_set_image.mp hm))]
  rw [← h']
  exact ⟨hlt', hb ⟨p.1, hi⟩ p.2⟩

omit [NormedSpace ℝ E] [ProperSpace E] [TietzeExtension.{0, 0} (ℝ × E)] in
/-- Uniform radius for a condition holding near the closed segment. -/
theorem tube_inside {P : ℝ × E → Prop}
    (h : ∀ s ∈ Icc (0 : ℝ) 1, ∀ᶠ p in 𝓝 (s, (0 : E)), P p) :
    ∃ R : ℝ, 0 < R ∧ ∀ p ∈ tube E R, P p := by
  let D := Icc (0 : ℝ) 1 ×ˢ ({0} : Set E)
  have hd : IsCompact D := isCompact_Icc.prod isCompact_singleton
  have hh : D ⊆ interior {p | P p} := by
    rintro ⟨s, v⟩ ⟨hs, hv⟩
    obtain rfl : v = 0 := hv
    exact mem_interior_iff_mem_nhds.mpr (h s hs)
  obtain ⟨R, hR, hu⟩ := hd.exists_cthickening_subset_open isOpen_interior hh
  refine ⟨R, hR, ?_⟩
  rintro ⟨s, v⟩ ⟨⟨hl, hr⟩, hv⟩
  let u := min 1 (max 0 s)
  have hi : u ∈ Icc (0 : ℝ) 1 :=
    ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩
  have hl' : s - R ≤ u := le_min (by linarith) ((sub_le_self _ hR.le).trans (le_max_right _ _))
  have hr' : u ≤ s + R := (min_le_right _ _).trans
    (max_le (by linarith) (le_add_of_nonneg_right hR.le))
  refine interior_subset (hu (show (s, v) ∈ cthickening R D from ?_))
  refine mem_cthickening_of_dist_le _ _ _ _ (show (u, (0 : E)) ∈ D from ⟨hi, rfl⟩) ?_
  rw [Prod.dist_eq, Real.dist_eq]
  exact max_le (abs_le.mpr ⟨by linarith, by linarith⟩) hv

theorem Forward.tube (h : Forward f e) (he : IsOpenEmbedding e) (hf : Continuous f)
    (ho : IsOpen O) (ha : ∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) :
    ∃ (ν : ℝ → ℝ) (R : ℝ), Gauge ν ∧ 0 < R ∧
      ∀ p ∈ DirectionalCancellation.tube E R, e p ∈ O ∧ Control f e ν p := by
  obtain ⟨ν, hv, hc⟩ := h.control he hf
  obtain ⟨R, hr, hd⟩ := tube_inside (P := fun p ↦ e p ∈ O ∧ Control f e ν p)
    (fun s hs ↦ Filter.Eventually.and ((ho.preimage he.continuous).mem_nhds (ha s hs)) (hc s hs))
  exact ⟨ν, R, hv, hr, hd⟩

end TopologyByExample.FixedPointIndex.DirectionalCancellation
