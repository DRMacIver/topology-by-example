/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGermTransport
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.Normed.Module.Ball.Pointwise

/-!
# Extending a local homeomorphism across a compact ball

A point with arbitrarily local realisations of its germ suffices to
extend the entire chart expression on a closed ball containing it,
provided that the closed ball and its image lie in that chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.CanLocalize

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X] {e : E → X} {h : X ≃ₜ X} {o : E} {R : ℝ}

/-- Realise the coordinate expression of h on a compact subset
of a ball containing o, with compact support in coordinate space. -/
theorem extend_compact (he : IsOpenEmbedding e) (hc : CanLocalize h (e o))
    (ho : o ∈ ball 0 R) {K : Set E} (hk : IsCompact K) (hK : K ⊆ ball 0 R)
    (hsub : ∀ x ∈ ball 0 R, h (e x) ∈ range e) :
    ∃ H : E ≃ₜ E, (∃ L, IsCompact L ∧ ∀ x ∉ L, H x = x) ∧
      ∀ x ∈ K, e (H x) = h (e x) := by
  have hr : 0 < R := dist_nonneg.trans_lt (mem_ball.mp ho)
  let u : OpenPartialHomeomorph E E := OpenPartialHomeomorph.univBall 0 R
  have hu : u.source = univ := OpenPartialHomeomorph.univBall_source _ _
  let a := e ∘ u
  have ha : IsOpenEmbedding a := he.comp (u.isOpenEmbedding hu)
  have heq : range a = e '' ball 0 R := by
    rw [show a = e ∘ u from rfl, range_comp, ← image_univ, ← hu, u.image_source_eq_target]
    exact congrArg (e '' ·) (OpenPartialHomeomorph.univBall_target 0 hr)
  obtain ⟨G, ⟨D, hd, hd', hfix⟩, hg⟩ := extend_in_patch ha hc
    (heq.ge (mem_image_of_mem e ho)) (hk.image he.continuous) ((image_mono hK).trans heq.ge)
  have hdsub : D ⊆ range e := by
    rw [heq] at hd'
    refine hd'.trans (union_subset (image_subset_range ..) ?_)
    rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact hsub x hx
  obtain ⟨H, hH, hH'⟩ := restrict_to_chart he hd hdsub hfix
  exact ⟨H, hH, fun x hx ↦ (hH' x).trans (hg (mem_image_of_mem _ hx))⟩

/-- Extend the whole coordinate expression of h on a closed ball in
the chart to a compactly supported homeomorphism of coordinate space. -/
theorem extend_closedBall (he : IsOpenEmbedding e) (hc : CanLocalize h (e o))
    (ho : o ∈ ball 0 R) (hsub : ∀ x ∈ closedBall 0 R, h (e x) ∈ range e) :
    ∃ H : E ≃ₜ E, (∃ L, IsCompact L ∧ ∀ x ∉ L, H x = x) ∧
      ∀ x ∈ closedBall 0 R, e (H x) = h (e x) := by
  have hr : 0 < R := dist_nonneg.trans_lt (mem_ball.mp ho)
  obtain ⟨δ, hδ, hs⟩ := (isCompact_closedBall (0 : E) R).exists_cthickening_subset_open
    (he.isOpen_range.preimage (h.continuous.comp he.continuous)) (fun x hx ↦ hsub x hx)
  rw [cthickening_closedBall hδ.le hr.le] at hs
  have hlt : R < δ + R := lt_add_of_pos_left _ hδ
  exact extend_compact he hc (ball_subset_ball hlt.le ho) (isCompact_closedBall _ _)
    (closedBall_subset_ball hlt) (fun _ hx ↦ hs (ball_subset_closedBall hx))

assert_standard_axioms extend_closedBall

end TopologyByExample.FixedPointIndex.CanLocalize
