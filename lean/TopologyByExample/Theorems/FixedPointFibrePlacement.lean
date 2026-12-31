/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFibreMotion
import TopologyByExample.Theorems.FixedPointFibreClamp
import TopologyByExample.Theorems.FixedPointFibreMajorant
import TopologyByExample.Theorems.FixedPointFibreWindow

/-!
# Moving a compact family into an open neighbourhood of its vertical hull

The prescribed heights may have multiple values above a single
point. Approximation from above on the base, followed by a monotone
clamp on each vertical line, realises a uniformly small motion into
any open neighbourhood of all intervals between prescribed heights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {P Z : Type} [TopologicalSpace P] [CompactSpace P] [MetricSpace Z] [ProperSpace Z]

/-- Move compactly parametrised points into an open set containing all
vertical intervals between target heights in a common fibre, keeping
the base fixed and controlling both support and displacement. -/
theorem fibre_placement {z : P → Z} (hz : Continuous z) {u v : P → ℝ}
    (hu : Continuous u) (hv : Continuous v) {a : ℝ} (ha : 0 < a)
    (hd : ∀ x, dist (v x) (u x) ≤ a) {U : Set (ℝ × Z)} (ho : IsOpen U)
    (hs : ∀ x y, z x = z y → ∀ w ∈ Icc (v x) (v y), (w, z x) ∈ U) :
    ∃ H : Isotopy (ℝ × Z), (∀ t p, (H.map t p).2 = p.2) ∧
      (∀ t p, dist (H.map t p) p ≤ a) ∧
      (∀ t p, (∀ x, a ≤ dist p (u x, z x)) → H.map t p = p) ∧
      ∀ x, H.map 1 (u x, z x) ∈ U := by
  cases isEmpty_or_nonempty P with
  | inl h =>
    exact ⟨Isotopy.refl _, fun _ _ ↦ rfl, fun _ p ↦ (dist_self p).trans_le ha.le,
      fun _ _ _ ↦ rfl, fun x ↦ isEmptyElim x⟩
  | inr h =>
    have : Nonempty Z := h.map z
    let b x := (u x, z x)
    obtain ⟨δ, hδ, hw⟩ := fibre_window hz hu hv ho hs a
    obtain ⟨c, hc, hc'⟩ := fibre_majorant hz hv hδ
    obtain ⟨g, hg, hm, hd', hg', hg''⟩ := fibre_clamp (range_nonempty b) ha hc
    obtain ⟨H, hH, hD, hF, hA⟩ := fibre_motion hg hm ha hd' hδ
    refine ⟨H, hH, hD, fun t p hp ↦ hF t p (hg' p ?_), fun x ↦ ?_⟩
    · intro hmem
      obtain ⟨_, ⟨x, rfl⟩, hlt⟩ := mem_thickening_iff.mp hmem
      exact (hp x).not_gt hlt
    obtain ⟨hvx, y, hxy, hvy⟩ := hc' x
    obtain ⟨hl, hr⟩ := hg'' (b x) (mem_range_self x) (v x) (hd x) hvx
    have h := hw x y hxy (H.map 1 (b x)).1
      (by have hd₁ := hD 1 (b x); rw [Prod.dist_eq] at hd₁; exact (max_le_iff.mp hd₁).1)
    have he := hA (b x)
    rw [Real.dist_eq, abs_lt] at he
    have h' := h (by linarith only [hl, he.1]) (by linarith only [hr.trans hvy, he.2])
    convert h' using 1
    exact Prod.ext rfl (hH 1 (b x))

end TopologyByExample.FixedPointIndex
