/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Collapse
public import TopologyByExample.Theorems.Banach.Shrinking.CompactMin
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal

/-!
# Approximating a collapse by homeomorphisms

Perturbing the reach by a positive amount changes nothing outside
the corresponding central ball. Both possible outputs inside that
ball are close to the original base point with ball coordinate zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking.Wedge

variable {Z E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {d : Z → ℝ}

/-- Perturbation is invisible beyond the chosen radius. -/
theorem compress_eq (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) (p : (Z × I) × Disk E)
    (h : δ p.1.1 < ‖(compress hd δ p).2.val‖) :
    compress hd δ p = compress hd 0 p := by
  rcases p with ⟨⟨z, s⟩, y⟩
  change δ z < ‖(scale (hd z) (δ z) s y).val‖ at h
  have he : scale (hd z) (δ z) s y = scale (hd z) 0 s y := by
    rw [norm_scale] at h
    exact Subtype.ext (congrArg (· • y.val)
      (reach_eq_of_lt (hd z) s.property.1 (norm_mem y).2 h))
  refine Prod.ext (Prod.ext rfl (Subtype.ext ?_)) he
  change lower (floorAt _ (δ z) ‖(scale (hd z) (δ z) s y).val‖) s =
    lower (floorAt (d z) 0 ‖(scale (hd z) 0 s y).val‖) s
  rw [floorAt_eq_of_le (norm_nonneg _) h.le, he]

theorem norm_compress_le (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) (p : (Z × I) × Disk E) :
    ‖(compress hd 0 p).2.val‖ ≤ ‖(compress hd δ p).2.val‖ := by
  rcases p with ⟨⟨z, s⟩, y⟩
  change ‖(scale (hd z) 0 s y).val‖ ≤ ‖(scale (hd z) (δ z) s y).val‖
  rw [norm_scale, norm_scale, reach_zero (hd z) s.property.1]
  exact mul_le_mul_of_nonneg_right (min_le_min_left _ (le_max_left _ _)) (norm_nonneg _)

variable [MetricSpace Z]

theorem dist_compress_le (hd : ∀ z, 0 ≤ d z) (δ : Z → ℝ) (p : (Z × I) × Disk E) :
    dist (p.1, centre E) (compress hd δ p) ≤ ‖(compress hd δ p).2.val‖ := by
  rw [Prod.dist_eq, dist_comm (centre E), dist_centre, max_le_iff, Prod.dist_eq]
  refine ⟨max_le ?_ ?_, le_rfl⟩
  · change dist p.1.1 p.1.1 ≤ _
    rw [dist_self]
    exact norm_nonneg _
  let a := floorAt (d p.1.1) (δ p.1.1) ‖(compress hd δ p).2.val‖
  let s : ℝ := (compress hd δ p).1.2
  have h₀ : 0 ≤ a := floorAt_nonneg
  have h₁ : 0 ≤ s := (compress hd δ p).1.2.property.1
  have he : raise a s = p.1.2 :=
    congrArg (fun x : Z × I ↦ (x.2 : ℝ)) (recover_compress hd δ p)
  have hl : s ≤ (p.1.2 : ℝ) := down_le hd δ p
  rw [Subtype.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hl)]
  change (p.1.2 : ℝ) - s ≤ _
  rw [← he, raise]
  have ha : a ≤ ‖(compress hd δ p).2.val‖ / 2 := floorAt_le (hd _) (norm_nonneg _)
  nlinarith [mul_nonneg h₀ h₁]

/-- Shrinking an entire family of closed balls to points can be done
by a near-homeomorphism. -/
theorem near_compress (hd : ∀ z, 0 ≤ d z) (hc : Continuous d) :
    IsNearHomeomorphism (compress (E := E) hd 0) := by
  intro U ho he
  obtain ⟨r, hr, hp, -, hu⟩ := Frechet.exists_tolerance ho he
  obtain ⟨δ, hδ, hm⟩ := exists_continuous_min
    (hr.comp (continuous_id.prodMk (continuous_const (y := centre E))))
  have hpos (z : Z) : 0 < δ z := by
    obtain ⟨s, hs⟩ := (hm z).1
    exact hs ▸ hp _
  refine ⟨perturb hd hc hδ hpos, fun p ↦ ?_⟩
  change (compress hd 0 p, compress hd δ p) ∈ U
  rcases lt_or_ge (δ p.1.1) ‖(compress hd δ p).2.val‖ with h | h
  · rw [compress_eq hd δ p h]
    exact he _
  have hl : ‖(compress hd δ p).2.val‖ < 3 * r (p.1, centre E) := by
    have hle : δ p.1.1 ≤ r (p.1, centre E) := (hm p.1.1).2 p.1.2
    linarith [hpos p.1.1]
  exact hu (p.1, centre E) _ _
    ((dist_compress_le hd 0 p).trans_lt ((norm_compress_le hd δ p).trans_lt hl))
    ((dist_compress_le hd δ p).trans_lt hl)

end TopologyByExample.Banach.Shrinking.Wedge
