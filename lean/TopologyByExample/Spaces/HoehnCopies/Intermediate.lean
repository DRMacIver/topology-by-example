/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Warp
public import TopologyByExample.Spaces.HoehnCopies.RadialExtension
public import TopologyByExample.Spaces.HoehnCopies.Chart
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Placing the two drawings in the wound strip

The change of radial parameter and the ambient warp put both fans
strictly inside the strip. Composing with the winding map gives charts
around the two fans. A suitably small offset keeps the separation
without increasing the approximation error appreciably.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

variable {n : ℕ} {δ η t ε : ℝ}

/-- Interior of the strip used for the drawing. -/
def openStrip (n : ℕ) : Set Plane :=
  Ioo (0 : ℝ) (lead n) ×ˢ Ioo (-3 : ℝ) ((ticks n : ℝ) + 2)

theorem openStrip_subset (n : ℕ) : openStrip n ⊆ strip n :=
  prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self

theorem tracePoint_mem (hη : 0 < η) (hu : 12 * η < 1)
    (b : Bool) (d : Arm) (ht : t ∈ Icc (0 : ℝ) (ticks n)) :
    tracePoint n η b d t ∈ openStrip n :=
  ⟨position_mem hη hu b d ht, (altitude_align n hη b t).mem ht⟩

theorem choose_gap (n : ℕ) (hδ : 0 < δ) (hl : δ ≤ 1) (hε : 0 < ε) :
    ∃ η > 0, 12 * η < 1 ∧ ∀ b d t, t ∈ Icc (0 : ℝ) (ticks n) →
      dist (wind n δ (tracePoint n η b d t))
        (wind n δ (level n d t, altitude n η b t)) < ε := by
  obtain ⟨ρ, hρ, hr⟩ := Metric.uniformContinuousOn_iff.mp
    ((strip_compact n).uniformContinuousOn_of_continuous (wind_cont n hδ hl).continuousOn) ε hε
  let η := min (1 / 24) ((ρ / 2) / (12 * (lead n : ℝ) + 11))
  have hη : 0 < η := lt_min (by norm_num) (by positivity)
  have hu : 12 * η < 1 := by linarith [show η ≤ 1 / 24 from min_le_left _ _]
  have hm : η * (12 * lead n + 11) ≤ ρ / 2 :=
    (le_div_iff₀ (by positivity : (0 : ℝ) < 12 * lead n + 11)).mp (min_le_right _ _)
  refine ⟨η, hη, hu, fun b d t ht ↦ ?_⟩
  apply hr _ (openStrip_subset _ (tracePoint_mem hη hu b d ht)) _
    ⟨level_mem d ht, Ioo_subset_Icc_self ((altitude_align n hη b t).mem ht)⟩
  have hh := ((position_near hη b d ht).trans hm).trans_lt (half_lt_self hρ)
  simpa [tracePoint, Prod.dist_eq, Real.dist_eq, hρ] using hh

/-- The two charts following the prescribed intermediate drawings exactly. -/
theorem intermediate (n : ℕ) (hδ : 0 < δ) (hl : δ ≤ 1) (hη : 0 < η) (hu : 12 * η < 1) :
    ∃ F : Bool → Chart, ∀ b d r, r ∈ Icc (0 : ℝ) 2 →
      (F b).draw (leg d r) = wind n δ (tracePoint n η b d (phase n d r)) := by
  obtain ⟨f, hf, hi, he⟩ := radial_extension n
  let P (b : Bool) := warp n η b ∘ f
  have hc (b : Bool) : Continuous (P b) := (warp_cont n η b).comp hf
  have hj (b : Bool) : Injective (P b) := (warp_inj n hη hu b).comp hi
  have hp (b : Bool) (d : Arm) (r : ℝ) (hr : r ∈ Icc 0 2) :
      P b (fan (leg d r)) = tracePoint n η b d (phase n d r) := by
    unfold P
    rw [comp_apply, fan_leg d hr, he, stretch, warp_ray]
  have hk (b : Bool) (x : T) : P b (fan x) ∈ openStrip n := by
    obtain ⟨d, r, hr, rfl⟩ := exists_leg x
    rw [hp _ _ _ hr]
    exact tracePoint_mem hη hu b d (phase_mem n d hr)
  let F (b : Bool) : Chart :=
    ⟨wind n δ ∘ P b, P b ⁻¹' openStrip n, (wind_cont n hδ hl).comp (hc b),
      fun _ hx _ hy heq ↦ hj b (wind_inj n hδ hl (openStrip_subset n hx)
        (openStrip_subset n hy) heq), hk b, (isOpen_Ioo.prod isOpen_Ioo).preimage (hc b)⟩
  exact ⟨F, fun b d r hr ↦ congrArg (wind n δ) (hp b d r hr)⟩

end TopologyByExample.HoehnCopies
