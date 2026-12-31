/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Rate
public import TopologyByExample.Theorems.PlanarLipschitz.Power
import Mathlib.Tactic.Linarith

/-!
# Double logarithmic growth for Hölder maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory Real
open scoped ENNReal NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {C p : ℝ≥0}

/-- A positive Hölder exponent gives a double logarithmic lower bound
on the number of controlled scales. -/
theorem holder_scales (hk : IsCompact K) (hm : MapsTo f K K)
    (hf : HolderOnWith C p f K) (hp : 0 < p) :
    CountBound K f (fun δ ↦ log (log (1 / δ))) := by
  intro R hR
  let q := max 2 (2 / (p : ℝ))
  have hq : 2 ≤ q := le_max_left _ _
  have hq' : 1 < q := by linarith
  have hp' : 2 ≤ q * p := (div_le_iff₀ (show 0 < (p : ℝ) from hp)).mp (le_max_right _ _)
  let b := C * (4 : ℝ) ^ (p : ℝ)
  let A := max 1 (max b (1 / R))
  have hA : 1 ≤ A := le_max_left _ _
  have hb : max b (1 / R) ≤ exp A :=
    (show max b (1 / R) ≤ A from le_max_right _ _).trans (by linarith [add_one_le_exp A])
  have hR' : exp (-A) ≤ R := by
    rw [exp_neg, inv_eq_one_div, div_le_iff₀ (exp_pos _), mul_comm]
    exact (div_le_iff₀ hR).mp ((le_max_right _ _).trans hb)
  refine ⟨log A + log q, add_pos_of_nonneg_of_pos (log_nonneg hA) (log_pos hq'),
    exp (-A), exp_pos _, ?_⟩
  intro δ hδ hδ'
  obtain ⟨i, hi, hl⟩ := power_count hA hq' hδ hδ'
  obtain ⟨r, hs, hr, h⟩ := power_scales hk hm hf hA hR'
    ((le_max_left _ _).trans hb) hq hp' i
  exact ⟨r, hs, hi.trans_eq hr, i + 1, h, hl⟩

/-- Even a positive Hölder exponent strictly less than one forces
simultaneous growth of normalised area and enclosing length. -/
theorem log_log_growth (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : HolderOnWith C p f K) (hp : 0 < p) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ c > 0, ∃ ε > 0, ∀ δ > 0, δ ≤ ε →
      c * δ * log (log (1 / δ)) ≤ volume.real (thickening δ K \ K) ∧
      ∀ U : Set ℂ, IsOpen U → Bornology.IsBounded U → K ⊆ U →
        frontier U ⊆ thickening δ K →
          ENNReal.ofReal (c * log (log (1 / δ))) ≤ μH[1] (frontier U) :=
  growth_of_count hk hc ho (hf.continuousOn hp) hm hn (holder_scales hk hm hf hp)

/-- A sub-double-logarithmic upper bound along a sequence of shrinking
collars forces fixed points for every positive Hölder exponent. -/
theorem fixed_holder (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : HolderOnWith C p f K) (hp : 0 < p) (hm : MapsTo f K K)
    (h : ∀ c > 0, ∃ᶠ δ in 𝓝[>] (0 : ℝ),
      volume.real (thickening δ K \ K) < c * δ * log (log (1 / δ))) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨c, hc', ε, he, hlow⟩ := log_log_growth hk hc ho hf hp hm hn
  obtain ⟨δ, hδ, hδ'⟩ := ((h c hc').and_eventually (Ioc_mem_nhdsGT he)).exists
  exact hδ.not_ge (hlow δ hδ'.1 hδ'.2).1

end TopologyByExample.PlanarLipschitz
