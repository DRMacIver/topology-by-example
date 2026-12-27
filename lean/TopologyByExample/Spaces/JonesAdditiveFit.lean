/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveGrowth
import Mathlib.Analysis.Calculus.ContDiff.Deriv

/-!
# Matching nearby points with a marked motion

At an unmarked input we adjust the horizontal coordinate first.
The vertical adjustment compensates for the derivative change
as well as the error of the original motion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup JonesGraph

namespace Motion

variable {P : Set ℝ} {c d : ℝ} {m : Motion}

private theorem align (hm : Step c origin m) (hs : c + d ≤ 1 / 2)
    {w : ℝ → ℝ} {C : ℝ} (hw : Bound C w) (hf : Flat P w)
    (p q : Plane) (hn : w p.1 ≠ 0) (α β : ℝ)
    (ha : |α| * C ≤ d) (hb : |β| * C ≤ d)
    (hx : α = (q.1 - m.h p.1) / w p.1)
    (hy : β = (q.2 - ((m.h.slope p.1 + α * deriv w p.1) * p.2 + m.b p.1)) / w p.1) :
    ∃ e, Step d m e ∧ Keeps P m e ∧ e.skew p = q := by
  obtain ⟨e, he, ha', hd', hb'⟩ :=
    grow hm hs ((hw.scale α).mono ha) ((hw.scale β).mono hb)
  have hd (x) : deriv (fun y ↦ α * w y) x = α * deriv w x :=
    ((diff hw x).hasDerivAt.const_mul _).deriv
  have hu : Flat P (fun y ↦ α * w y) :=
    fun x h ↦ by simp [hd, (hf x h).1, (hf x h).2]
  refine ⟨e, he, preserves hu (fun x h ↦ by rw [(hf x h).1, mul_zero]) ha' hd' hb', ?_⟩
  apply Prod.ext
  · change e.h p.1 = q.1
    rw [ha', hx, div_mul_cancel₀ _ hn, add_sub_cancel]
  change e.h.slope p.1 * p.2 + e.b p.1 = q.2
  rw [hd', hb', hd, hy, div_mul_cancel₀ _ hn, ← add_assoc, add_sub_cancel]

theorem fit (hm : Step c origin m) (hs : c + d ≤ 1 / 2) (hd : 0 < d)
    (hp : P.Finite) (p : Plane) (hn : p.1 ∉ P) :
    ∀ᶠ z : Plane × Plane in 𝓝 (p, m.skew p),
      ∃ e, Step d m e ∧ Keeps P m e ∧ e.skew z.1 = z.2 := by
  obtain ⟨w, C, hw, hf, hz⟩ := weight hp
  let z₀ := (p, m.skew p)
  let α (z : Plane × Plane) := (z.2.1 - m.h z.1.1) / w z.1.1
  let β (z : Plane × Plane) :=
    (z.2.2 - ((m.h.slope z.1.1 + α z * deriv w z.1.1) * z.1.2 + m.b z.1.1)) / w z.1.1
  have hn' : w z₀.1.1 ≠ 0 := mt (hz p.1).mp hn
  have hw' := (smooth hw).continuous
  have hw'' := (smooth hw).continuous_deriv (by simp)
  have hb := m.continuous
  have hh := m.h.continuous
  have hl := m.h.continuous_slope
  have ha : ContinuousAt α z₀ := by
    unfold α
    exact ContinuousAt.div (by fun_prop) (by fun_prop) hn'
  have ht : ContinuousAt β z₀ := by
    unfold β
    exact ContinuousAt.div (by fun_prop) (by fun_prop) hn'
  have ha₀ : α z₀ = 0 := by
    change (m.h p.1 - m.h p.1) / w p.1 = 0
    rw [sub_self, zero_div]
  have hb₀ : β z₀ = 0 := by
    unfold β
    rw [ha₀, zero_mul, add_zero]
    change (m.h.slope p.1 * p.2 + m.b p.1 - (m.h.slope p.1 * p.2 + m.b p.1)) / w p.1 = 0
    rw [sub_self, zero_div]
  have small (v : Plane × Plane → ℝ) (hv : ContinuousAt v z₀) (h₀ : v z₀ = 0) :
      ∀ᶠ z in 𝓝 z₀, |v z| * C < d :=
    (hv.abs.mul continuousAt_const).eventually (gt_mem_nhds (by simpa [h₀] using hd))
  have hw₀ : ContinuousAt (fun z : Plane × Plane ↦ w z.1.1) z₀ := by fun_prop
  filter_upwards [small α ha ha₀, small β ht hb₀, hw₀.eventually_ne hn'] with z h₁ h₂ h₃
  exact align hm hs hw hf z.1 z.2 h₃ (α z) (β z) h₁.le h₂.le rfl rfl

end Motion

end TopologyByExample.JonesAdditive
