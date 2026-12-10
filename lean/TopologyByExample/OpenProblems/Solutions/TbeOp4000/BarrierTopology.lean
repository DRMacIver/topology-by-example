/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.WheelPaths

/-!
# A neighborhood criterion from circle barriers

A compact circle separating the image of its center from images of exterior points yields
a neighborhood in the range on which the inverse of the map is small.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Function Topology Complex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- If arbitrarily small intact circles separate the images of their centers from the images
of exterior points, a continuous injection on a co-countable set is an embedding. -/
theorem isEmbedding_of_circle_barriers {S : Set ℂ} (hS : Sᶜ.Countable) {f : ℂ → ℂ}
    (hf : ContinuousOn f S) (hi : InjOn f S)
    (hb : ∀ c ∈ S, ∀ y ∈ S, ∀ r : ℝ, 0 < r → sphere c r ⊆ S → r < dist y c →
      ¬ JoinedIn (f '' sphere c r)ᶜ (f c) (f y)) :
    IsEmbedding (S.domRestrict f) := by
  refine IsEmbedding.mk' _ (fun a b he => Subtype.ext (hi a.prop b.prop he)) fun x => ?_
  apply le_antisymm _ hf.domRestrict.continuousAt.tendsto.le_comap
  intro U hU
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hU
  have hrad := hS.image (fun z => dist z x.val)
  obtain ⟨r, hclear, hr⟩ := (hrad.dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr hε)
  have hC : sphere x.val r ⊆ S := by
    intro z hz
    by_contra h
    exact hclear ⟨z, h, hz⟩
  have hclosed := ((isCompact_sphere x.val r).image_of_continuousOn (hf.mono hC)).isClosed
  have hx : f x.val ∉ f '' sphere x.val r := by
    rintro ⟨z, hz, he⟩
    have heq := hi (hC hz) x.prop he
    exact hr.1.ne (by simpa [heq] using hz)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp (hclosed.isOpen_compl.mem_nhds hx)
  apply mem_comap.mpr
  refine ⟨ball (f x.val) δ, ball_mem_nhds _ hδ, ?_⟩
  intro y hy
  apply hsub
  change dist y.val x.val < ε
  by_contra! hn
  apply hb x.val x.prop y.val y.prop r hr.1 hC (hr.2.trans_le hn)
  exact ((Metric.isPathConnected_ball hδ).joinedIn _ (mem_ball_self hδ) _ hy).mono hball

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
