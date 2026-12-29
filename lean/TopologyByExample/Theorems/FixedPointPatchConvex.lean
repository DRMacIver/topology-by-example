/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcBlend
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Tactic.Abel

/-!
# Uniform segments near the moving part of an arc

Assume the patch looks convex in a chart near the parameters where
an arc leaves a prescribed closed set. A common positive radius then
works for straight interpolation near the whole moving portion of the
arc, including points approaching the boundary of the patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace X]

/-- A common radius for interpolating between patch points near
a parameter where the arc belongs to the patch. -/
theorem patch_segments {O : Set X} (ho : IsOpen O) {e : E → X} (he : IsOpenEmbedding e)
    {S : Set I} {p : I → X} {a : I → E} (ha : Continuous a)
    (ha' : ∀ s, e (a s) ∉ O ↔ s ∈ S) (hfix : EqOn (e ∘ a) p S)
    (hc : ∀ s ∈ frontier S, ∃ T : Set E, IsOpen T ∧ p s ∈ e '' T ∧ Convex ℝ (T ∩ e ⁻¹' O)) :
    ∃ r : ℝ, 0 < r ∧ ∀ s ∉ S, ∀ x y, dist x (a s) < r → dist y (a s) < r →
      e x ∈ O → e y ∈ O → ∀ t, e (arcBlend t x y) ∈ O := by
  let U := {T : Set E | IsOpen T ∧ Convex ℝ (T ∩ e ⁻¹' O)}
  have hcov : a '' closure Sᶜ ⊆ ⋃₀ U := by
    rintro _ ⟨s, hs, rfl⟩
    by_cases h : s ∈ S
    · have hf : s ∈ frontier S := by
        rw [frontier_eq_closure_inter_closure]
        exact ⟨subset_closure h, hs⟩
      obtain ⟨T, ht, hmem, ht'⟩ := hc s hf
      exact mem_sUnion.mpr ⟨T, ⟨ht, ht'⟩, he.injective.mem_set_image.mp
        (mem_of_eq_of_mem (hfix h) hmem)⟩
    have hmem : a s ∈ e ⁻¹' O := not_not.mp (mt (ha' s).mp h)
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (ho.preimage he.continuous) _ hmem
    refine mem_sUnion.mpr ⟨ball (a s) r, ⟨isOpen_ball, ?_⟩, mem_ball_self hr⟩
    rw [inter_eq_self_of_subset_left hsub]
    exact convex_ball _ _
  obtain ⟨r, hr, h⟩ := lebesgue_number_lemma_of_metric_sUnion (c := U)
    (isClosed_closure.isCompact.image ha) (fun _ hT ↦ hT.1) hcov
  refine ⟨r, hr, fun s hs x y hx hy hx' hy' t ↦ ?_⟩
  obtain ⟨T, hT, hsub⟩ := h _ (mem_image_of_mem a (subset_closure hs))
  have hseg := hT.2 (show x ∈ T ∩ e ⁻¹' O from ⟨hsub (mem_ball.mpr hx), hx'⟩)
    (show y ∈ T ∩ e ⁻¹' O from ⟨hsub (mem_ball.mpr hy), hy'⟩)
    (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)
  rw [sub_smul, one_smul] at hseg
  rw [arcBlend, smul_sub, show x + ((t : ℝ) • y - (t : ℝ) • x) =
    x - (t : ℝ) • x + (t : ℝ) • y by abel]
  exact hseg.2

end TopologyByExample.FixedPointIndex
