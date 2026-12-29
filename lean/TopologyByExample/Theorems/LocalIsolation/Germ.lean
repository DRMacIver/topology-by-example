/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Extension
public import TopologyByExample.Theorems.TorusTrick.Compactification
public import TopologyByExample.Theorems.FixedPointGermCompression
public import TopologyByExample.Theorems.FixedPointIsotopyChart
public import TopologyByExample.Theorems.FixedPointIsotopySpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Localizing every fixed germ of a small motion in dimension three

The torus extension on a chart and radial compactification give a
homeomorphism supported in this chart with the prescribed germ. At
a fixed point one can compress the support towards the point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Real
open scoped unitInterval

variable {X : Type} [MetricSpace X] [CompactSpace X]
local notation "D" => TorusTrick.E

private theorem nearby {e : D → X} (he : IsOpenEmbedding e) (R : ℝ)
    {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ F in 𝓝 (Isotopy.refl X), ∃ h : OpenPartialHomeomorph D D,
      ∀ x, ‖x‖ < R → x ∈ h.source ∧ dist (h x) x < δ ∧ e (h x) = F.map 1 (e x) := by
  let a := he.toOpenPartialHomeomorph e
  have hc : Continuous fun p : Isotopy X × D ↦ p.1.map 1 (e p.2) :=
    (Isotopy.isometry_evaluations.continuous.comp continuous_fst).fst.eval
      (continuous_const.prodMk (he.continuous.comp continuous_snd))
  have hu : ∀ᶠ F in 𝓝 (Isotopy.refl X), ∀ x ∈ closedBall (0 : D) R,
      F.map 1 (e x) ∈ a.target ∧ dist (a.symm (F.map 1 (e x))) x < δ := by
    apply (isCompact_closedBall _ _).eventually_forall_of_forall_eventually
    intro x _
    have ht : e x ∈ a.target := a.map_source (mem_univ _)
    have h := hc.continuousAt (x := (Isotopy.refl X, x))
    have hd := ((a.continuousAt_symm ht).comp
      (f := fun p : Isotopy X × D ↦ p.1.map 1 (e p.2)) h).dist continuousAt_snd
    refine (h.eventually (a.open_target.mem_nhds ht)).and (hd.eventually (gt_mem_nhds ?_))
    change dist (a.symm (e x)) x < δ
    rw [show a.symm (e x) = x from a.left_inv (mem_univ _), dist_self]
    exact hδ
  filter_upwards [hu] with F h
  let b := ((F.map 1).isOpenEmbedding.comp he).toOpenPartialHomeomorph (F.map 1 ∘ e)
  refine ⟨b.trans a.symm, fun x hx ↦ ?_⟩
  obtain ⟨ht, hd⟩ := h x (mem_closedBall_zero_iff.mpr hx.le)
  exact ⟨⟨mem_univ _, ht⟩, hd, a.right_inv ht⟩

private theorem realize {e : D → X} (he : IsOpenEmbedding e) :
    ∃ b : ℝ, 0 < b ∧ ∀ᶠ F in 𝓝 (Isotopy.refl X), ∃ g : X ≃ₜ X,
      (∀ y ∉ e '' closedBall 0 1, g y = y) ∧ EqOn g (F.map 1) (e '' ball 0 b) := by
  let b : ℝ := min (π / 8) (1 / 4)
  obtain ⟨R, hR, hl⟩ := TorusTrick.lift_lines
  obtain ⟨δ, hδ, hl'⟩ := hl (1 / 4) (by norm_num)
  refine ⟨b, by unfold b; positivity, ?_⟩
  filter_upwards [nearby he R hδ] with F hF
  obtain ⟨h, hh⟩ := hF
  obtain ⟨H, hd, heq, -⟩ := hl' h (fun x hx ↦ ⟨(hh x hx).1, (hh x hx).2.1⟩)
  obtain ⟨G, hG, heG, -⟩ := TorusTrick.compactify (by norm_num : (0 : ℝ) < 1 / 2)
    (by norm_num : (1 : ℝ) / 2 < 1) H (fun x ↦ (hd x).le)
  obtain ⟨g, hg, hf⟩ := extend_chart_homeomorph he G
    (fun x hx ↦ hG x (le_of_not_gt (mt mem_ball_zero_iff.mpr hx)))
  refine ⟨g, fun y hy ↦ hf y (fun h ↦ hy (image_mono ball_subset_closedBall h)), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨hx₁, hx₂⟩ := lt_min_iff.mp (mem_ball_zero_iff.mp hx)
  have hn : ‖H x‖ ≤ 1 / 2 := by
    rw [← dist_zero_right]
    exact (dist_triangle _ x _).trans (by rw [dist_zero_right]; linarith [hd x])
  rw [hg, heG x (by linarith) hn, heq x hx₁.le]
  exact (hh x (by linarith [pi_pos])).2.2

/-- A neighbourhood of the identity isotopy in which every fixed germ
of the endpoint is locally realisable at arbitrarily small scales. -/
theorem localizable (hc : ∀ x : X, ∃ e : D → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∀ᶠ F in 𝓝 (Isotopy.refl X), ∀ x, F.map 1 x = x → CanLocalize (F.map 1) x := by
  suffices ∀ᶠ F in 𝓝 (Isotopy.refl X), ∀ x ∈ (univ : Set X),
      F.map 1 x = x → CanLocalize (F.map 1) x from
    this.mono fun F h x ↦ h x (mem_univ _)
  apply isCompact_univ.eventually_forall_of_forall_eventually
  intro x _
  obtain ⟨e, he, rfl⟩ := hc x
  obtain ⟨b, hb, hr⟩ := realize he
  have ho := he.isOpenMap _ (isOpen_ball (x := (0 : D)) (ε := b))
  have hu := ho.mem_nhds (mem_image_of_mem e (mem_ball_self hb))
  filter_upwards [continuousAt_fst.eventually hr, continuousAt_snd.eventually hu] with p hp hp'
  intro hf
  obtain ⟨g, hg, h⟩ := hp
  have h' : ⇑g =ᶠ[𝓝 p.2] p.1.map 1 := h.eventuallyEq_of_mem (ho.mem_nhds hp')
  exact (CanLocalize.of_chart_compact he (image_subset_range _ _ hp')
    (h'.eq_of_nhds.trans hf) ((isCompact_closedBall _ _).image he.continuous)
      (image_subset_range _ _) hg).congr h'

assert_standard_axioms localizable

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
