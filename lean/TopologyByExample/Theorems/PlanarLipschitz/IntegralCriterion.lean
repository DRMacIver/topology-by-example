/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Integral
import Mathlib.Tactic.FieldSimp

/-!
# Fixed points from an integral divergence condition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory

variable {K : Set ℂ} {f : ℂ → ℂ} {ε : ℝ} {E ω : ℝ → ℝ}

/-- A monotone error bound E near the diagonal suffices if the integral
of t/E(t) diverges at zero. -/
theorem fixed_of_integral (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hε : 0 < ε)
    (hE : MonotoneOn E (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < E t)
    (hd : ¬IntegrableOn (fun t ↦ t / E t) (Ioc 0 1))
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y ∈ Ioo 0 ε →
      dist (f x) (f y) ≤ dist x y + E (dist x y)) :
    ∃ x ∈ K, f x = x := by
  have ht (i) : third i ∈ Ioc 0 1 := ⟨third_pos i, third_le i⟩
  refine fixed_of_divergent_series hk hc ho hm third_pos
    (fun i ↦ (third_step i).le) (e := fun i ↦ E (third i)) (fun i ↦ hp _ (ht i))
    (fun hs ↦ hd (integrable_of_thirds hE hp hs)) ?_
  filter_upwards [third_tendsto.eventually (eventually_lt_nhds hε)] with i hi
  intro x hx y hy hxy
  by_cases he : x = y
  · subst y
    simpa using (hp _ (ht i)).le
  have hd' := dist_pos.mpr he
  refine (h x hx y hy ⟨hd', hxy.trans hi⟩).trans ?_
  exact add_le_add_right (hE ⟨hd', hxy.le.trans (third_le i)⟩ (ht i) hxy.le) _

/-- A relative error satisfying the Osgood condition. -/
theorem fixed_osgood (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : MapsTo f K K) (hε : 0 < ε)
    (hω : MonotoneOn ω (Ioc 0 1)) (hp : ∀ t ∈ Ioc 0 1, 0 < ω t)
    (hd : ¬IntegrableOn (fun t ↦ (ω t)⁻¹) (Ioc 0 1))
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y ∈ Ioo 0 ε →
      dist (f x) (f y) ≤ (1 + ω (dist x y)) * dist x y) :
    ∃ x ∈ K, f x = x := by
  refine fixed_of_integral hk hc ho hm hε (E := fun t ↦ ω t * t) ?_
    (fun t ht ↦ mul_pos (hp t ht) ht.1) ?_ ?_
  · exact fun _ hx _ hy hxy ↦ mul_le_mul (hω hx hy hxy) hxy hx.1.le (hp _ hy).le
  · intro hi
    refine hd (hi.congr_fun ?_ measurableSet_Ioc)
    intro t ht
    change t / (ω t * t) = (ω t)⁻¹
    field_simp [(hp t ht).ne', ht.1.ne']
  · intro x hx y hy hxy
    simpa only [add_mul, one_mul] using h x hx y hy hxy

end TopologyByExample.PlanarLipschitz
