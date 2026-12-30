/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Displacement
public import TopologyByExample.Theorems.PlanarLipschitz.Progression
import Mathlib.Tactic.Linarith

/-!
# Restricting a displacement argument to invariant continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K S : Set ℂ} {f : ℂ → ℂ} {r : ℕ → ℝ}

/-- Any progression of scales for a map is valid on a smaller domain. -/
theorem Scales.restrict (s : Scales K f r) (hs : S ⊆ K) : Scales S f r :=
  ⟨s.start, s.grow, fun i x hx y hy ↦ s.control i x (hs hx) y (hs hy)⟩

/-- The displacement argument on the containing continuum is still
valid on any invariant subcontinuum, even if that subcontinuum separates
the plane. The input scale is unchanged and the output scale can only
increase. -/
theorem Displacement.restrict (D : Displacement K f) (hs : S ⊆ K) (hk : IsCompact S)
    (hc : IsConnected S) (hm : MapsTo f S S) :
    ∃ E : Displacement S f, E.R = D.R ∧ D.a ≤ E.a ∧ E.A = D.A := by
  have hf := D.cont.mono hs
  have hdist : ContinuousOn (fun x ↦ dist x (f x)) S := by
    simp_rw [dist_eq_norm]
    exact (continuousOn_id.sub hf).norm
  obtain ⟨p, hp, hmin⟩ := hk.exists_isMinOn hc.nonempty hdist
  let a := dist p (f p) / 8
  have ha : D.a ≤ a := by unfold a; linarith [D.sep p (hs hp)]
  have he : 8 * a = dist p (f p) := by unfold a; linarith
  let C : Carrier S := ⟨hk, hc, p, hp, D.radius, D.large, hs.trans D.bounded⟩
  refine ⟨⟨C, hm, hf, D.A, D.continuous_arg.mono hs, fun x hx ↦ D.arg x (hs hx),
    a, D.pos.trans_le ha, ⟨p, hp, he⟩, fun x hx ↦ he.trans_le (hmin hx),
    D.R, D.radius_pos, D.radius_unit, D.radius_small.trans ha, ?_⟩, rfl, ha, rfl⟩
  intro x hx y hy hxy
  obtain ⟨hd, ht⟩ := D.osc x (hs hx) y (hs hy) hxy
  exact ⟨hd.trans_le ha, ht⟩

end TopologyByExample.PlanarLipschitz
