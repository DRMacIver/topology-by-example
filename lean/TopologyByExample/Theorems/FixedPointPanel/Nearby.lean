/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Extension
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Tactic.Linarith

/-!
# Supported comparisons of nearby charts

Compare members of a continuous family of charts on a fixed
compact cube. When the charts are independent of the parameter in
two transverse slabs, the comparison along the first axis can be
supported in a smaller cube while keeping both end rays fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick Real Metric

variable {X T : Type} [TopologicalSpace X] [TopologicalSpace T]

private theorem nearby {F : T → E → X} (he : ∀ t, IsOpenEmbedding (F t))
    (hf : Continuous fun p : T × E ↦ F p.1 p.2) (t : T) (R : ℝ) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ u in 𝓝 t, ∃ h : OpenPartialHomeomorph E E,
      ∀ x, ‖x‖ < R → x ∈ h.source ∧ dist (h x) x < δ ∧ F t (h x) = F u x := by
  let e (u : T) := (he u).toOpenPartialHomeomorph (F u)
  have hu : ∀ᶠ u in 𝓝 t, ∀ x ∈ closedBall (0 : E) R,
      F u x ∈ (e t).target ∧ dist ((e t).symm (F u x)) x < δ := by
    apply (isCompact_closedBall _ _).eventually_forall_of_forall_eventually
    intro x _
    have ht : F t x ∈ (e t).target := (e t).map_source (mem_univ _)
    have hc := hf.continuousAt (x := (t, x))
    have hd := (((e t).continuousAt_symm ht).comp
      (f := fun p : T × E ↦ F p.1 p.2) hc).dist continuousAt_snd
    refine (hc.eventually ((e t).open_target.mem_nhds ht)).and (hd.eventually (gt_mem_nhds ?_))
    change dist ((e t).symm (F t x)) x < δ
    rw [show (e t).symm (F t x) = x from (e t).left_inv (mem_univ _), dist_self]
    exact hδ
  filter_upwards [hu] with u h
  refine ⟨(e u).trans (e t).symm, fun x hx ↦ ?_⟩
  obtain ⟨ht, hd⟩ := h x (mem_closedBall_zero_iff.mpr hx.le)
  exact ⟨⟨mem_univ _, ht⟩, hd, (e t).right_inv ht⟩

/-- Nearby charts that are constant in two slabs differ on their
central axis by a change supported in a cube of prescribed radius. -/
theorem local_comparison :
    ∃ R : ℝ, π < R ∧ ∀ {F : T → E → X},
      (∀ t, IsOpenEmbedding (F t)) → (Continuous fun p : T × E ↦ F p.1 p.2) →
      ∀ (t : T) (d c : ℝ), 0 < d → d < c → c < π / 8 →
        (∀ u x, ‖x‖ < R → d ≤ |x 0| → |x 0| ≤ π / 8 → F u x = F t x) →
        ∀ᶠ u in 𝓝 t, ∃ G : E ≃ₜ E, (∀ x, c ≤ ‖x‖ → G x = x) ∧
          (∀ s : ℝ, |s| ≤ π / 8 → F t (G (axis s)) = F u (axis s)) ∧
          ∀ s : ℝ, d ≤ |s| → G (axis s) = axis s := by
  obtain ⟨R, hR, h⟩ := extension
  refine ⟨R, hR, fun {F} he hf t d c hd hdc hc hw ↦ ?_⟩
  obtain ⟨δ, hδ, hext⟩ := h d c hd hdc hc
  filter_upwards [nearby he hf t R hδ] with u hu
  obtain ⟨f, hh⟩ := hu
  have hw' (x : E) (hx : ‖x‖ < R) (hy : d ≤ |x 0|) (hz : |x 0| ≤ π / 8) : f x = x :=
    (he t).injective ((hh x hx).2.2.trans (hw u x hx hy hz))
  obtain ⟨G, hG, hg, hfix⟩ := hext f (fun x hx ↦ ⟨(hh x hx).1, (hh x hx).2.1⟩) hw'
  refine ⟨G, hG, fun s hs ↦ ?_, hfix⟩
  rw [hg s hs]
  exact (hh _ ((norm_axis s).le.trans_lt (by linarith [pi_pos]))).2.2

end TopologyByExample.FixedPointIndex.Panel
