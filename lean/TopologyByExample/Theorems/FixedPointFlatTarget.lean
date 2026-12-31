/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatAvoid
import TopologyByExample.Theorems.FixedPointArcCoordinates
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Abel

/-!
# Finding an avoiding displacement in the first chart

Approximate first in the target chart to avoid the obstacle.
Pull back this approximation to coordinates in the source chart.
A second approximation there preserves avoidance and arranges
that the displacement graph is carried by finitely many flats.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m k l : ℕ} [NeZero m] {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)
variable {e f : (Fin m → ℝ) → X} {K L : Set (Fin m → ℝ)}

/-- Move the compact source set slightly in its own coordinates
to avoid the target set in the second chart. -/
theorem OnFlats.avoid_in_chart (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    (hk : IsCompact K) (hK : OnFlats k K) (hL : OnFlats l L) (hdim : k + l < m)
    (hs : e '' K ⊆ range f) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : K → V, Continuous q ∧ (∀ x, dist (q x) x.val < ε) ∧
      ∀ x, e (q x) ∉ f '' L := by
  let := isCompact_iff_compactSpace.mp hk
  have hcoords (x : K) : ∃ y, f y = e x.val := hs (mem_image_of_mem e x.property)
  choose a ha using hcoords
  have hc : Continuous a := by
    apply hf.isEmbedding.continuous_iff.mpr
    rw [show f ∘ a = e ∘ (fun x : K ↦ x.val) from funext ha]
    exact he.continuous.comp continuous_subtypeVal
  obtain ⟨δ, hδ, hd⟩ := arc_coordinates he
    (continuous_subtypeVal (p := fun y ↦ y ∈ K)) hε
  obtain ⟨r, hr, hr'⟩ := arc_image_control hf.continuous hc hδ
  obtain ⟨p, hp, hp', hmiss⟩ := OnFlats.approximate_off hk hK hL hdim hc hr
  obtain ⟨q, hq, hq', hnear⟩ := hd _ (hf.continuous.comp hp)
    (fun x ↦ by rw [← ha x]; exact hr' x _ (hp' x))
  refine ⟨q, hq, hnear, fun x hx ↦ ?_⟩
  rw [hq'] at hx
  exact hmiss x (hf.injective.mem_set_image.mp hx)

/-- The avoiding displacement can have graph on finitely many k-flats
in the product of two copies of the source coordinate space. -/
theorem OnFlats.avoiding_displacement (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    (hk : IsCompact K) (hl : IsCompact L) (hK : OnFlats k K) (hL : OnFlats l L)
    (hdim : k + l < m) (hs : e '' K ⊆ range f) {ε : ℝ} (hε : 0 < ε) :
    ∃ b : V → V, Continuous b ∧ OnFlats k ((fun x ↦ (x, b x)) '' K) ∧
      (∀ x ∈ K, ‖b x‖ < ε) ∧ ∀ x ∈ K, e (x + b x) ∉ f '' L := by
  obtain ⟨q, hq, hsmall, hmiss⟩ := avoid_in_chart he hf hk hK hL hdim hs (half_pos hε)
  let := isCompact_iff_compactSpace.mp hk
  have hu := ((hl.image hf.continuous).isClosed.isOpen_compl).preimage he.continuous
  obtain ⟨δ, hδ, hnear⟩ := (isCompact_range hq).exists_cthickening_subset_open hu
    (range_subset_iff.mpr fun x ↦ hmiss x)
  obtain ⟨b, hb, hr, hd⟩ := approximate_affine_rules_on hk (hq.sub continuous_subtypeVal)
    (lt_min hδ (half_pos hε))
  have hdist (x : K) : dist (x.val + b x) (q x) < min δ (ε / 2) := by
    have h := hd x
    rw [dist_eq_norm] at h ⊢
    rwa [show x.val + b x - q x = b x - (q x - x.val) by abel]
  refine ⟨b, hb, hK.graph hr, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · have h := (dist_triangle _ (q ⟨x, hx⟩) x).trans_lt
      ((add_lt_add (lt_min_iff.mp (hdist ⟨x, hx⟩)).2 (hsmall ⟨x, hx⟩)).trans_eq (add_halves ε))
    change dist (x + b x) x < ε at h
    rwa [dist_eq_norm, add_sub_cancel_left] at h
  exact hnear (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self ⟨x, hx⟩)
    (lt_min_iff.mp (hdist ⟨x, hx⟩)).1.le)

end TopologyByExample.FixedPointIndex
