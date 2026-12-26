/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.FoldDiamond
public import TopologyByExample.Theorems.MeanChainable.Mean
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Excluding a long fold

Fine control of the coarse reading makes the shell lie near the diagonal.
The product mean then misses the marked point and contradicts parity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X : Type*} [MetricSpace X] {Q : Levels X} {m : Mean X}

/-- The coarse reading controls the metric at a scale small enough for
the product mean relative to the two reference points. -/
def Fits (m : Mean X) (Q : Levels X) : Prop :=
  ∃ η : ℝ, 0 < η ∧ η ≤ dist Q.a Q.b / 4 ∧
    (∀ x y, |Q.q x - Q.q y| ≤ 100 → dist x y < η) ∧
    ∀ u v : X × X, dist u.1 u.2 < η → dist v.1 v.2 < η →
      dist (m.prod u v).1 (m.prod u v).2 < dist Q.a Q.b / 2

theorem Fits.rev (h : Fits m Q) : Fits m Q.rev := by
  obtain ⟨η, hp, hd, hq, hm⟩ := h
  have he : dist Q.rev.a Q.rev.b = dist Q.a Q.b := dist_comm _ _
  unfold Fits
  rw [he]
  refine ⟨η, hp, hd, fun x y hx ↦ hq x y ?_, hm⟩
  rwa [Levels.rev_q, Levels.rev_q, neg_sub_neg, abs_sub_comm] at hx

theorem Fits.misses_mark (h : Fits m Q) {s : X → ℝ} (F : Fold Q s)
    (u : X × X) (hu : u ∈ F.diamond.shell) (v : X × X) (hv : v ∈ F.diamond.shell) :
    m.prod u v ∉ F.diamond.mark := by
  obtain ⟨η, _, hd, hq, hm⟩ := h
  have hs := hm u v (hq _ _ (F.shell_close hu)) (hq _ _ (F.shell_close hv))
  intro hh
  obtain ⟨hx, hy⟩ := F.mark_close hh
  have ha := hq _ _ hx
  have hb := hq _ _ hy
  rw [dist_comm] at ha
  linarith [dist_triangle Q.a (m.prod u v).1 Q.b,
    dist_triangle (m.prod u v).1 (m.prod u v).2 Q.b]

theorem Fits.no_fold [CompactSpace X] [PreconnectedSpace X] (h : Fits m Q)
    {s : X → ℝ} (hs : Continuous s) (hc : Q.Controls s) (F : Fold Q s) : False := by
  obtain ⟨δ, hδ, hp⟩ := F.p_close hc
  obtain ⟨ρ, hρ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hs) δ hδ
  exact m.no_diamond F.diamond F.p_low (F.p_high hc) hρ
    (fun x y hxy ↦ hp x y (by rw [← Real.dist_eq]; exact hu hxy)) (h.misses_mark F)

end TopologyByExample.MeanChainable
