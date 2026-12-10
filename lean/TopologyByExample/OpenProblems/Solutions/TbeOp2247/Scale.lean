/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2247.Frame

/-!
# A positive scale detected from a single game move

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanScale : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private theorem ball_bound (b : X × ℝ) (hb : 0 < b.2) :
    ∃ t : ℝ, 0 < t ∧ ∀ c : X × ℝ, ball b.1 b.2 ⊆ ball c.1 c.2 →
      ¬ (ball c.1 c.2).Subsingleton → t ≤ c.2 := by
  classical
  by_cases h : (ball b.1 b.2).Subsingleton
  · refine ⟨b.2 / 2, by positivity, fun c hsub hn ↦ ?_⟩
    by_contra! hl
    apply hn
    apply h.anti
    intro x hx
    have ha := hsub (mem_ball_self hb)
    rw [mem_ball] at hx ha ⊢
    linarith [dist_triangle_right x b.1 c.1]
  · obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp h
    refine ⟨dist x y / 2, by positivity [dist_pos.mpr hxy], fun c hsub _ ↦ ?_⟩
    have hx' := mem_ball.mp (hsub hx)
    have hy' := mem_ball.mp (hsub hy)
    linarith [dist_triangle_right x y c.1]

/-- A legal move bounds below the radii of all nonsingleton balls it forces. -/
theorem forced_scale (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) :
    ∃ t : ℝ, 0 < t ∧ ∀ c : X × ℝ, (∀ F ∈ U, Hits e F (ball c.1 c.2)) →
      ¬ (ball c.1 c.2).Subsingleton → t ≤ c.2 := by
  classical
  let f := (frame_exists e hU hA zero_lt_one).some
  choose t ht hb using fun b : ↥f.balls ↦ ball_bound b.val (f.small b b.property).2.1
  let : Nonempty ↥f.balls := f.inhabited.to_subtype
  let J : Finset ℝ := Finset.univ.image t
  have hJ : J.Nonempty := Finset.univ_nonempty.image _
  refine ⟨J.min' hJ, ?_, fun c hf hn ↦ ?_⟩
  · obtain ⟨b, -, he⟩ := Finset.mem_image.mp (J.min'_mem hJ)
    exact he ▸ ht b
  · obtain ⟨b, hb', hsub⟩ := f.forces _ fun F h ↦ hf F (f.legal.2.2 h)
    let i : ↥f.balls := ⟨b, hb'⟩
    exact (J.min'_le _ (Finset.mem_image_of_mem t (Finset.mem_univ i))).trans (hb i c hsub hn)

/-- A neighborhood records a positive scale for its stationary reply. -/
def scale (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : ℝ := (forced_scale e hU hA).choose

/-- At a legal move, use ball radii at most half the detected scale. -/
def reply (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : Frame e A U (scale e hU hA / 2) :=
  (frame_exists e hU hA (half_pos (forced_scale e hU hA).choose_spec.1)).some

/-- A nonsingleton ball forced by the current open set bounds all new radii. -/
theorem reply_small (e : X ≃ₜ Y) {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) (c : X × ℝ) (hf : ∀ F ∈ U, Hits e F (ball c.1 c.2))
    (hn : ¬ (ball c.1 c.2).Subsingleton) {b : X × ℝ} (hb : b ∈ (reply e hU hA).balls) :
    b.2 ≤ c.2 / 2 :=
  ((reply e hU hA).small _ hb).2.2.trans
    (div_le_div_of_nonneg_right ((forced_scale e hU hA).choose_spec.2 c hf hn) (by norm_num))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

