/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import MLC.Shrink
public import TopologyByExample.Theorems.ComplexDynamics.TuningLimits

/-!
# From the copy estimates to shrinking along every infinite itinerary

We follow the infinite cases of the audit of Theorem F 1.1. Infinitely
many primitive levels suffice. Otherwise discard a fixed prefix, apply
rigidity in the bounded satellite case or the record estimates in the
unbounded case, and restore the prefix by uniform continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open MLC Filter Topology Metric

namespace TopologyByExample.Tuning

/-- Diameter convergence follows from the primitive and record estimates,
together with uniqueness for purely satellite words of bounded type. -/
theorem tendsto_diam_of_estimates {T : TuningData} {rot : T.P → ℝ}
    (hT : TuningFacts T) (hS : SizeClaims T rot)
    (hr : ∀ l : ℕ → T.P, (∀ n, T.satellite (l n)) → (∃ b, ∀ n, T.period (l n) ≤ b) →
      ∀ c c', T.Itin c l → T.Itin c' l → c' = c)
    (l : ℕ → T.P) : Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0) := by
  by_cases hp : ∃ᶠ n in atTop, ¬ T.satellite (l n)
  · apply (tendsto_diam_iff T l).mpr
    exact fun _ _ ↦ unique_of_small (shrink_primitive hT hS hp)
  obtain ⟨r, hs⟩ := eventually_atTop.mp
    (show ∀ᶠ n in atTop, T.satellite (l n) by simpa only [not_frequently, not_not] using hp)
  apply tendsto_diam_of_tail r
  apply (tendsto_diam_iff T _).mpr
  let v := fun k ↦ l (r + k)
  have hv (k : ℕ) : T.satellite (v k) := hs _ (Nat.le_add_right r k)
  by_cases hb : ∃ b, ∀ k, T.period (v k) ≤ b
  · exact hr v hv hb
  · push Not at hb
    exact fun _ _ ↦ unique_of_small (shrink_satellite hT hS hv hb)

end TopologyByExample.Tuning
