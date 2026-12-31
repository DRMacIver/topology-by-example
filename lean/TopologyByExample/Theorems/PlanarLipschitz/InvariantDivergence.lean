/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.InvariantScales
public import TopologyByExample.Theorems.PlanarLipschitz.Approximation
public import TopologyByExample.Theorems.PlanarLipschitz.Refining
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Divergence on invariant continua and a finite-length image criterion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K S : Set ℂ} {f : ℂ → ℂ}

/-- Without a modulus of continuity the normalised area and enclosing
length still tend to infinity uniformly over the invariant continua. -/
theorem invariant_divergence (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) (M : ℝ) :
    ∃ ε > 0, ∀ δ > 0, δ ≤ ε → ∀ S ⊆ K, IsCompact S → IsConnected S → MapsTo f S S →
      M * δ ≤ volume.real (thickening δ S \ S) ∧
      ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → S ⊆ U →
        frontier U ⊆ thickening δ S → ENNReal.ofReal M ≤ μH[1] (frontier U) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨c, hp, R, hr, h⟩ := D.invariant_bounds
  obtain ⟨n, hn'⟩ := exists_nat_gt (M / c)
  have hle : M ≤ c * ↑(n + 1) := by
    push_cast
    linarith [(div_lt_iff₀ hp).mp hn']
  obtain ⟨_, r, s, rfl, hb⟩ := many_scales hk hf hm hr n
  refine ⟨r 0, s.start, ?_⟩
  intro δ hδ hδ' S hs hk' hc' hm'
  obtain ⟨area, long⟩ := h S hs hk' hc' hm' r (s.restrict hs) _ hb
  constructor
  · refine (mul_le_mul_of_nonneg_right hle hδ.le).trans ?_
    rw [mul_right_comm]
    exact area δ hδ hδ'
  intro U hU hu hsub hfront
  exact (ENNReal.ofReal_le_ofReal hle).trans
    (long U hU hu hsub (hfront.trans (thickening_mono hδ' _)))

/-- The invariant continuum can vary with the scale. -/
theorem fixed_of_linear_invariant (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K) {M : ℝ}
    (h : ∀ ε > 0, ∃ δ ∈ Ioc 0 ε, ∃ S ⊆ K, IsCompact S ∧ IsConnected S ∧ MapsTo f S S ∧
      volume.real (thickening δ S \ S) ≤ M * δ) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨ε, he, hlow⟩ := invariant_divergence hk hc ho hf hm hn (M + 1)
  obtain ⟨δ, hδ, S, hs, hk', hc', hi, hsmall⟩ := h ε he
  linarith [hδ.1, (hlow δ hδ.1 hδ.2 S hs hk' hc' hi).1]

/-- A continuous self-map has a fixed point if its image has finite
length, without any geometric assumption on the rest of the continuum. -/
theorem fixed_of_finite_image (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hl : μH[1] (f '' K) ≠ ∞) :
    ∃ x ∈ K, f x = x := by
  let S := f '' K
  have hs : IsCompact S := hk.image_of_continuousOn hf
  have hs' : IsConnected S := hc.image f hf
  have hi : MapsTo f S S := fun _ h ↦ mem_image_of_mem _ (hm.image_subset h)
  let l := (μH[1] : Measure ℂ).real S
  refine fixed_of_linear_invariant hk hc ho hf hm (M := 16 * Real.pi * max 1 l) ?_
  intro ε he
  let δ := min ε 1
  have hd : 0 < δ := lt_min he zero_lt_one
  refine ⟨δ, ⟨hd, min_le_left _ _⟩, S, hm.image_subset, hs, hs', hi, ?_⟩
  have hsub : thickening δ S \ S ⊆ thickening (2 * δ) S :=
    sdiff_subset.trans (thickening_mono (by linarith) _)
  refine (measureReal_mono hsub hs.isBounded.thickening.measure_lt_top.ne).trans ?_
  refine (area_of_preconnected hs hs'.isPreconnected hl hd).trans ?_
  rw [mul_right_comm (16 * Real.pi) (max 1 l)]
  exact mul_le_mul_of_nonneg_left (max_le_max (min_le_right _ _) le_rfl)
    (mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le) hd.le)

end TopologyByExample.PlanarLipschitz
