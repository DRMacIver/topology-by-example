/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Annulus
import Mathlib.Tactic.Linarith

/-!
# A continuous family on a common annulus

A little extra room in the displacement bound gives a single compact
subannulus whose image covers a prescribed open band for every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Function Filter Topology

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {T : Type*} [TopologicalSpace T] {V : Type*} [NormedAddCommGroup V]

/-- The forward evaluations are jointly continuous at every point over a set. -/
def Varies (h : T → OpenPartialHomeomorph V V) (S : Set V) : Prop :=
  ∀ t x, x ∈ S → ContinuousAt (fun p : T × V ↦ h p.1 p.2) (t, x)

/-- A family of close embeddings of the same open annulus. -/
structure Family (h : T → OpenPartialHomeomorph V V) : Prop where
  /-- The uniform displacement bound on the working annulus. -/
  close : ∀ t x, 1 < ‖x‖ → ‖x‖ < 10 → x ∈ (h t).source ∧ dist (h t x) x < 1 / 40
  /-- Joint continuity throughout the annulus. -/
  varies : Varies h {x | 1 < ‖x‖ ∧ ‖x‖ < 10}

namespace Family

variable {h : T → OpenPartialHomeomorph V V}

theorem small (hh : Family h) (t : T) : Small (h t) :=
  fun x hl hu ↦ ⟨(hh.close t x hl hu).1, (hh.close t x hl hu).2.trans (by norm_num)⟩

/-- A larger compact shell around the support of the radius change. -/
def broad (V : Type*) [NormedAddCommGroup V] : Set V := band (3 / 2) (199 / 20)

theorem broad_bounds {x : V} (hx : x ∈ broad V) : 1 < ‖x‖ ∧ ‖x‖ < 10 :=
  ⟨by linarith [hx.1], by linarith [hx.2]⟩

theorem broad_sub (hh : Family h) (t : T) : broad V ⊆ (h t).source :=
  fun _ hx ↦ (hh.small t).mem (broad_bounds hx).1 (broad_bounds hx).2

theorem narrow_sub : band (E := V) 2 (49 / 5) ⊆ broad V :=
  fun _ hx ↦ ⟨by linarith [hx.1], by linarith [hx.2]⟩

theorem covers [NormedSpace ℝ V] [ProperSpace V] (hh : Family h) (t : T) {y : V}
    (hy : 19 / 10 < ‖y‖) (hy' : ‖y‖ < 99 / 10) : y ∈ h t '' broad V := by
  have hc : IsClosed (h t '' broad V) :=
    ((compact_band _ _).image_of_continuousOn ((h t).continuousOn.mono (hh.broad_sub t))).isClosed
  have hs : ball y (1 / 40) ⊆ h t '' broad V := by
    apply subset_of_clopen (convex_ball _ _).isPreconnected hc
    · rintro z hz ⟨x, hx, rfl⟩
      have hb := near_norm (mem_ball.mp hz)
      have hd := near_norm (hh.close t x (broad_bounds hx).1 (broad_bounds hx).2).2
      exact (h t).image_mem_nhds (hh.broad_sub t hx)
        (band_mem_nhds (by linarith) (by linarith))
    · refine ⟨h t y, mem_ball.mpr (hh.close t y (by linarith) (by linarith)).2, y,
        ⟨by linarith, by linarith⟩, rfl⟩
  exact hs (mem_ball_self (by norm_num))

end Family

end TopologyByExample.FixedPointIndex.CollarFill
