/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Parametric.Local
import TopologyByExample.Theorems.FixedPointIsotopyChart
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Continuity

/-!
# Localizing small isotopies at a chart centre

A family of isotopies that is stationary at a parameter value becomes
uniformly small in chart coordinates when restricted to a compact ball
and to nearby parameters. This uses compactness of the time interval
and of the ball only.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.TorusTrick

open CollarFill

variable {B X : Type} [TopologicalSpace B] [MetricSpace X] {e : E → X}

/-- A supported realization of an isotopy on one time-independent neighbourhood. -/
def Localizes (z : X) (U : Set X) (G : Isotopy X) : Prop :=
  ∃ D ∈ Isotopy.supportedIn U, ∀ᶠ x in 𝓝 z, ∀ t, D.map t x = G.map t x

theorem localizes_near (he : IsOpenEmbedding e) {a : B} (F : B → Isotopy X)
    (hc : Continuous fun p : B × I × X ↦ (F p.1).map p.2.1 p.2.2)
    (hz : ∀ b t, (F b).map t (e 0) = e 0) (ha : ∀ t x, (F a).map t x = x) :
    ∀ᶠ b in 𝓝 a, Localizes (e 0) (e '' ball 0 1) (F b) := by
  obtain ⟨R, hR, δ, hδ, hl⟩ := small_local
  let u := he.toOpenPartialHomeomorph e
  let g (p : B × I × E) := (F p.1).map p.2.1 (e p.2.2)
  have hg : Continuous g := hc.comp
    (continuous_fst.prodMk (continuous_snd.fst.prodMk (he.continuous.comp continuous_snd.snd)))
  have hu : ∀ᶠ b in 𝓝 a, ∀ p ∈ (univ : Set I) ×ˢ closedBall (0 : E) R,
      g (b, p) ∈ u.target ∧ dist (u.symm (g (b, p))) p.2 < δ := by
    apply (isCompact_univ.prod (isCompact_closedBall _ _)).eventually_forall_of_forall_eventually
    intro p _
    have heq : g (a, p) = e p.2 := ha _ _
    have ht : g (a, p) ∈ u.target := heq.symm ▸ u.map_source (mem_univ _)
    have hd := ((u.continuousAt_symm ht).comp
      (f := g) (hg.continuousAt (x := (a, p)))).dist continuousAt_snd.snd
    refine (hg.continuousAt.eventually (u.open_target.mem_nhds ht)).and
      (hd.eventually (gt_mem_nhds ?_))
    change dist (u.symm (g (a, p))) p.2 < δ
    rw [heq, show u.symm (e p.2) = p.2 from u.left_inv (mem_univ _), dist_self]
    exact hδ
  filter_upwards [hu] with b hb
  let v (t : I) := (((F b).map t).isOpenEmbedding.comp he).toOpenPartialHomeomorph _
  let h (t : I) := (v t).trans u.symm
  have ht (t : I) (x : E) (hx : ‖x‖ < R) :
      (F b).map t (e x) ∈ u.target ∧ dist (h t x) x < δ :=
    hb (t, x) ⟨trivial, mem_closedBall_zero_iff.mpr hx.le⟩
  have hs (t : I) (x : E) (hx : ‖x‖ < R) : x ∈ (h t).source ∧ dist (h t x) x < δ :=
    ⟨⟨mem_univ _, (ht t x hx).1⟩, (ht t x hx).2⟩
  have hv : Varies h (ball 0 R) := by
    intro t x hx
    exact (u.continuousAt_symm (ht t x (mem_ball_zero_iff.mp hx)).1).comp
      (f := fun p : I × E ↦ (F b).map p.1 (e p.2)) (x := (t, x))
      ((F b).continuous.comp
        (continuous_fst.prodMk (he.continuous.comp continuous_snd))).continuousAt
  have hf (t : I) (x : E) (hx : (F b).map t (e x) = e x) : h t x = x := by
    change u.symm ((F b).map t (e x)) = x
    rw [hx]
    exact u.left_inv (mem_univ _)
  obtain ⟨G, hG, h₁⟩ := hl h hs hv (fun t ↦ hf t 0 (hz b t))
    (fun x ↦ hf 0 x ((F b).start _))
  obtain ⟨D, hd, hD⟩ := extend_chart_isotopy he G hG
  refine ⟨D, hD, ?_⟩
  have h₀ := ball_mem_nhds (0 : E) (Real.pi_pos.trans hR)
  filter_upwards [he.image_mem_nhds.mpr (h₁.and h₀)] with y hy
  obtain ⟨x, ⟨hx, hx'⟩, rfl⟩ := hy
  intro t
  rw [hd, hx t]
  exact u.right_inv (ht t x (mem_ball_zero_iff.mp hx')).1

end TopologyByExample.FixedPointIndex.TorusTrick
