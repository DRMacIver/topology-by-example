/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelativeApprox
public import TopologyByExample.Theorems.FixedPointArcBands

/-!
# Approximation by an isotopy in a patch

For a significant change, the straight coordinate track must be
contained in the patch and the chosen region. Smaller changes may be
omitted close to a boundary where the patch narrows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Approximate a change along an arc within a small-motion region
of the open patch. -/
theorem OnChartLines.patch_approx [CompactSpace X] (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {e : V → X} (he : IsOpenEmbedding e)
    {a c : I → V} (hb : OnChartLines m (e ∘ a)) (ha : Continuous a) (hc : Continuous c)
    {O U : Set X} (ho : IsOpen O) (hu : IsOpen U)
    {ε : ℝ} (hU : BoundsMotion U ε) {τ : ℝ} (hτ : 0 < τ)
    (hstep : ∀ s, τ ≤ dist (a s) (c s) → ∀ t, e (arcBlend t (a s) (c s)) ∈ O ∩ U) :
    ∃ H ∈ Isotopy.supportedIn (range e ∩ O), (∀ t y, dist (H.map t y) y < ε) ∧
      ∃ d : I → V, Continuous d ∧ (∀ s, e (d s) = H.map 1 (e (a s))) ∧
        ∀ s, dist (d s) (c s) < 3 * τ := by
  let i : Fin m := ⟨0, by omega⟩
  obtain ⟨H, hh, hd⟩ := hb.relative_approx hm hX (show (0 : V) i = 0 from rfl)
    isCompact_empty (by simp) he ha hc (by simp) (ho.inter hu) hτ hstep
  exact ⟨H, fun t y hy ↦ hh t y fun h ↦ hy ⟨h.1.1, h.2.1⟩,
    hU H (fun t y hy ↦ hh t y fun h ↦ hy h.2.2), hd⟩

end TopologyByExample.FixedPointIndex
