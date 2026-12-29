/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSourcePatch

/-!
# Making closed tracks stationary inside one chart

When the tracks from one open set remain in a single chart, replace
them by straight segments between their endpoints on a prescribed
closed subset. The homotopy keeps both endpoint maps unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Make tracks stationary on a closed set of coincidences of the
endpoint maps, with support in an open region whose tracks lie in
one chart. -/
theorem stationary_chart_tracks {F U : Set X} (hF : IsClosed F)
    (ho : IsOpen U) (hs : F ⊆ U) {e : V → X} (he : IsOpenEmbedding e)
    {H : I × X → X} (hh : Continuous H)
    (hc : ∀ x ∈ U, ∀ t, H (t, x) ∈ e '' closedBall 0 1)
    (hfix : ∀ x ∈ F, H (1, x) = H (0, x)) :
    ∃ L : I × X → X, Continuous L ∧ (∀ x, L (0, x) = H (0, x)) ∧
      (∀ x, L (1, x) = H (1, x)) ∧ (∀ x ∈ F, ∀ t, L (t, x) = H (0, x)) ∧
      ∀ x ∉ U, ∀ t, L (t, x) = H (t, x) := by
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall 0 1)
  let p (y : I × X) := w (H (0, y.2)) + (y.1 : ℝ) • (w (H (1, y.2)) - w (H (0, y.2)))
  have hp : Continuous p := by unfold p; fun_prop
  have hsub : MapsTo H ((univ : Set I) ×ˢ U) (e '' closedBall 0 1) :=
    fun x hx ↦ hc x.2 hx.2 x.1
  obtain ⟨L, hl, hout, hin, hnear⟩ := patch_in_source he w.continuous hw hh hp
    (isClosed_univ.prod hF) (isOpen_univ.prod ho) (prod_mono (Subset.refl _) hs) hsub
  have hkeep (t) (x) (h : p (t, x) = w (H (t, x))) : L (t, x) = H (t, x) := by
    by_cases hx : x ∈ U
    · obtain ⟨z, hz, hd⟩ := hnear (t, x) ⟨mem_univ _, hx⟩
      rw [h, dist_self] at hd
      obtain rfl := dist_le_zero.mp hd
      obtain ⟨y, hy, heq⟩ := hc x hx t
      rw [hz, ← heq, hw y hy]
    exact hout _ (fun h ↦ hx h.2)
  refine ⟨L, hl, fun x ↦ hkeep _ _ (by simp [p]), fun x ↦ hkeep _ _ (by simp [p]),
    fun x hx t ↦ ?_, fun x hx t ↦ hout _ (fun h ↦ hx h.2)⟩
  have heq : p (t, x) = w (H (0, x)) := by simp [p, hfix x hx]
  obtain ⟨y, hy, hy'⟩ := hc x (hs hx) 0
  rw [hin _ ⟨mem_univ _, hx⟩, heq, ← hy', hw y hy]

end TopologyByExample.FixedPointIndex
