/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Samples
public import TopologyByExample.Theorems.PlanarLipschitz.Orbit
import Mathlib.Tactic.Linarith

/-!
# An orbit followed by finite traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {a : ℝ}

namespace Samples

variable (A : Samples K f a)

private theorem partner_tends {i : ℕ} {p : ℂ}
    (hx : Tendsto (fun j ↦ A.X j i) atTop (𝓝[K] p)) :
    Tendsto (fun j ↦ A.Y j i) atTop (𝓝[K] p) := by
  refine tendsto_nhdsWithin_iff.mpr
    ⟨Metric.tendsto_nhds.mpr ?_, (A.steps i).mono fun _ h ↦ h.partner⟩
  intro ε hε
  have h₁ := Metric.tendsto_nhds.mp (tendsto_nhdsWithin_iff.mp hx).1 (ε / 2)
    (by linarith)
  have h₂ := (A.vanishing i).eventually_lt_const (show 0 < ε / 4 by linarith)
  filter_upwards [h₁, h₂, A.steps i] with j hj hj' h
  linarith [h.close, dist_triangle_left (A.Y j i) p (A.X j i)]

/-- At each fixed position both endpoints converge to the corresponding
point of the forward orbit of the limiting initial centre. -/
theorem converge (hf : ContinuousOn f K) (hm : MapsTo f K K) (i : ℕ) :
    Tendsto (fun j ↦ A.X j i) atTop (𝓝[K] (f^[i] A.x)) ∧
    Tendsto (fun j ↦ A.Y j i) atTop (𝓝[K] (f^[i] A.x)) := by
  suffices h : Tendsto (fun j ↦ A.X j i) atTop (𝓝[K] (f^[i] A.x)) from
    ⟨h, A.partner_tends h⟩
  induction i with
  | zero =>
    exact tendsto_nhdsWithin_iff.mpr ⟨A.initial, (A.steps 0).mono fun _ h ↦ h.centre⟩
  | succ i ih =>
    rw [iterate_succ_apply']
    have ht := (hf _ (hm.iterate i A.mem)).tendsto
    refine tendsto_nhdsWithin_iff.mpr
      ⟨?_, (A.steps (i + 1)).mono fun _ h ↦ h.centre⟩
    intro S hs
    change ∀ᶠ j in atTop, A.X j (i + 1) ∈ S
    have h₁ := ih.eventually (ht.eventually (eventually_mem_set.mpr hs))
    have h₂ := (A.partner_tends ih).eventually (ht.eventually (eventually_mem_set.mpr hs))
    filter_upwards [h₁, h₂, A.steps i] with j hj hj' h
    exact h.next.elim (fun e ↦ e.symm ▸ hj) (fun e ↦ e.symm ▸ hj')

end Samples

/-- A connected neighbourhood of an input point would have a small
connected image containing the blocked pair. This includes the initial
point of the limiting orbit. -/
theorem Displacement.torn (D : Displacement K f) (A : Samples K f D.a) (i : ℕ) :
    Torn K D.R (f^[i] A.x) := by
  rintro ⟨S, hs, hsub, hc⟩
  obtain ⟨h₁, h₂⟩ := A.converge D.cont D.maps i
  obtain ⟨j, h, hx, hy⟩ := ((A.steps i).and
    ((h₁.eventually (eventually_mem_set.mpr hs)).and
      (h₂.eventually (eventually_mem_set.mpr hs)))).exists
  have hK := hsub.trans inter_subset_left
  refine h.blocked.no_connected h.pos ?_ (hc.image f (D.cont.mono hK))
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨y, hy', rfl⟩
  refine ⟨D.maps (hK hy'), mem_ball.mpr (D.osc _ (hK hy') _ h.centre ?_).1⟩
  linarith [dist_triangle_right y (A.X j i) (f^[i] A.x),
    mem_ball.mp (hsub hy').2, mem_ball.mp (hsub hx).2]

end TopologyByExample.PlanarLipschitz
