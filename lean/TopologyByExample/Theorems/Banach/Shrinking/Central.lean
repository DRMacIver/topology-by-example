/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Rescale
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal

/-!
# A small neighbourhood of the centre of each disk

Choosing the horizontal tolerance and the new central radius together
controls every pair of points lying over nearby base points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X E : Type*} [NormedAddCommGroup X] [NormedAddCommGroup E]

/-- A horizontal perturbation followed by compression into the indicated
central balls makes the images of nearby fibres close. -/
theorem exists_central_control {V : Set ((X × Disk E) × X × Disk E)}
    (ho : IsOpen V) (hd : ∀ p, (p, p) ∈ V) :
    ∃ (α : X → ℝ) (W : Set (X × X)), Continuous α ∧ (∀ x, 0 < α x ∧ α x ≤ 1) ∧
      IsOpen W ∧ (∀ x, (x, x) ∈ W) ∧
      ∀ x, ∃ T ∈ 𝓝 x, ∀ a ∈ T, ∀ b ∈ T, ∀ p q : X × Disk E,
        (a, p.1) ∈ W → (b, q.1) ∈ W →
          ‖p.2.val‖ ≤ α p.1 → ‖q.2.val‖ ≤ α q.1 → (p, q) ∈ V := by
  obtain ⟨r, hr, hp, hl, hm⟩ := Frechet.exists_tolerance ho hd
  let R (x : X) := r (x, centre E)
  have hc : Continuous R := hr.comp (continuous_id.prodMk continuous_const)
  have hR (x) : 0 < R x := hp _
  have hL (x y) : 2 * (R x - R y) ≤ dist x y := by
    simpa only [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
      using hl (x, centre E) (y, centre E)
  let W := {p : X × X | dist p.1 p.2 < R p.1}
  refine ⟨fun x ↦ min 1 (R x), W, continuous_const.min hc,
    fun x ↦ ⟨lt_min zero_lt_one (hR _), min_le_left _ _⟩,
    isOpen_lt (continuous_fst.dist continuous_snd) (hc.comp continuous_fst),
    fun x ↦ by simpa [W] using hR x, fun x ↦ ?_⟩
  let T := ball x (R x / 2)
  have hclose (a) (ha : a ∈ T) (p : X × Disk E) (hw : (a, p.1) ∈ W)
      (hb : ‖p.2.val‖ ≤ min 1 (R p.1)) :
      dist (x, centre E) p < 3 * r (x, centre E) := by
    have hh : dist a p.1 < R a := hw
    have h : dist x p.1 < 2 * R x := by
      have hax : dist a x < R x / 2 := ha
      linarith [hL a x, dist_triangle x a p.1, dist_comm x a, hR x]
    rw [Prod.dist_eq, dist_comm (centre E), dist_centre]
    change max _ _ < 3 * R x
    exact max_lt (by linarith [hR x]) (by
      linarith [(le_min_iff.mp hb).2, hL p.1 x, dist_comm x p.1, hR x])
  exact ⟨T, ball_mem_nhds _ (half_pos (hR _)), fun a ha b hb p q h₁ h₂ h₃ h₄ ↦
    hm (x, centre E) _ _ (hclose a ha p h₁ h₃) (hclose b hb q h₂ h₄)⟩

end TopologyByExample.Banach.Shrinking
