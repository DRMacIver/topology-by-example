/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Chart
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# An estimate on coordinate translations along the rays

The base contains a ray over each real number. Near a point, two old
points on a common ray can have nearly equal translated coordinates
with bounded labels only if their ray parameters are close. The additive
error in the estimate allows a continuous change of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface

/-- Lower bound for the difference of two translations on each ray in
a neighbourhood. Only nonnegative ray parameters are tested. -/
def Estimate (g : Point → ℝ) (V : Set Point) (N ε : ℝ) : Prop :=
  ∀ x u v : ℝ, 0 ≤ u → u ≤ v → ⟨x, u⟩ ∈ V → ⟨x, v⟩ ∈ V →
    N * (v - u) - ε ≤ g ⟨x, v⟩ - g ⟨x, u⟩

-- Each plan has its own topology on the same set of labels.
set_option linter.concreteInstances false

/-- Arbitrarily steep lower estimates in sufficiently small neighbourhoods. -/
def SteepAt [TopologicalSpace Point] (g : Point → ℝ) (p : Point) : Prop :=
  ∀ N ε : ℝ, 0 < N → 0 < ε → ∃ V ∈ 𝓝 p, Estimate g V N ε

variable {g k : Point → ℝ} {p : Point} {N ε : ℝ}

/-- Restrict an estimate to a smaller set. -/
theorem Estimate.mono {U V : Set Point} (h : Estimate g U N ε) (hv : V ⊆ U) :
    Estimate g V N ε :=
  fun x u v hu huv hp hq ↦ h x u v hu huv (hv hp) (hv hq)

variable [TopologicalSpace Point]

/-- Continuous changes of origin preserve the local estimates. -/
theorem SteepAt.change (h : SteepAt g p) (hc : ContinuousAt (k - g) p) : SteepAt k p := by
  intro N ε hn he
  obtain ⟨V, hv, hV⟩ := h N (ε / 2) hn (by positivity)
  have h₁ : {q | (k - g) q < (k - g) p + ε / 4} ∈ 𝓝 p :=
    hc.preimage_mem_nhds (gt_mem_nhds (by linarith))
  have h₂ : {q | (k - g) p - ε / 4 < (k - g) q} ∈ 𝓝 p :=
    hc.preimage_mem_nhds (lt_mem_nhds (by linarith))
  refine ⟨_, inter_mem hv (inter_mem h₁ h₂), fun x u v hu huv hp hq ↦ ?_⟩
  have ha : k ⟨x, u⟩ - g ⟨x, u⟩ < (k - g) p + ε / 4 := hp.2.1
  have hb : (k - g) p - ε / 4 < k ⟨x, v⟩ - g ⟨x, v⟩ := hq.2.2
  linarith [hV x u v hu huv hp.1 hq.1]

/-- A single ray has sufficiently small oscillation near any of its
points, in every chart containing that whole ray. -/
theorem thin_ray (f : Chart) (hc : Continuous f.z) {a b : ℝ}
    (ha : ∀ y, (⟨a, y⟩ : Point) ∈ f.domain)
    (hn : 0 < N) (he : 0 < ε) :
    ∃ V ∈ 𝓝 (⟨a, b⟩ : Point), ∀ u v, (⟨a, u⟩ : Point) ∈ V →
      (⟨a, v⟩ : Point) ∈ V → N * (v - u) ≤ ε := by
  let r := ε / (2 * N)
  have hr : 0 < r := by unfold r; positivity
  have hl : f.z ⟨a, b - r⟩ < f.z ⟨a, b⟩ := f.strict _ _ _ (by linarith) (ha _)
  have hu : f.z ⟨a, b⟩ < f.z ⟨a, b + r⟩ := f.strict _ _ _ (by linarith) (ha _)
  refine ⟨f.z ⁻¹' Ioo (f.z ⟨a, b - r⟩) (f.z ⟨a, b + r⟩),
    hc.continuousAt.preimage_mem_nhds (Ioo_mem_nhds hl hu), fun u v hu hv ↦ ?_⟩
  have h : v - u < 2 * r := by linarith [f.order hu.1, f.order hv.2]
  have h' : 2 * N * r = ε := mul_div_cancel₀ ε (by positivity)
  linarith [mul_lt_mul_of_pos_left h hn]

end TopologyByExample.ChartDiagonal
