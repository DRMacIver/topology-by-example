/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Tactic.Linarith

/-!
# Coverage by a close annular homeomorphism

The image of a suitable compact subannulus has no boundary points near the
central radii. Connectedness of small balls gives the desired coverage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex.CollarFill

/-- A connected set meeting a closed set and avoiding its boundary lies in it. -/
theorem subset_of_clopen {X : Type*} [TopologicalSpace X] {s c : Set X}
    (hs : IsPreconnected s) (hc : IsClosed c) (hi : ∀ x ∈ s, x ∈ c → c ∈ 𝓝 x)
    (hne : (s ∩ c).Nonempty) : s ⊆ c := by
  obtain ⟨x, hx, hx'⟩ := hne
  apply Subset.trans _ (interior_subset (s := c))
  refine hs.subset_of_closure_inter_subset isOpen_interior
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hi x hx hx')⟩ ?_
  rintro y ⟨hy, hy'⟩
  exact mem_interior_iff_mem_nhds.mpr (hi y hy' (closure_minimal interior_subset hc hy))

variable {E : Type*} [NormedAddCommGroup E]
    {h : OpenPartialHomeomorph E E} {x y : E}

/-- The closed shell with the specified inner and outer radii. -/
def band (a b : ℝ) : Set E := {x | a ≤ ‖x‖ ∧ ‖x‖ ≤ b}

theorem compact_band [ProperSpace E] (a b : ℝ) : IsCompact (band (E := E) a b) := by
  apply (isCompact_closedBall (0 : E) b).of_isClosed_subset
  · exact (isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const)
  · exact fun _ hx ↦ mem_closedBall_zero_iff.mpr hx.2

theorem band_mem_nhds {a b : ℝ} (hx : a < ‖x‖) (hx' : ‖x‖ < b) : band a b ∈ 𝓝 x := by
  filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx,
    (isOpen_lt continuous_norm continuous_const).mem_nhds hx'] with y hy hy'
  exact ⟨le_of_lt hy, le_of_lt hy'⟩

/-- Bounds on the norm of a point close to a specified point. -/
theorem near_norm {r : ℝ} (hd : dist y x < r) :
    ‖x‖ - r < ‖y‖ ∧ ‖y‖ < ‖x‖ + r := by
  rw [dist_eq_norm] at hd
  have h := abs_lt.mp ((abs_norm_sub_norm_le _ _).trans_lt hd)
  constructor <;> linarith

/-- An annular chart within a tenth of the identity throughout the annulus. -/
def Small (h : OpenPartialHomeomorph E E) : Prop :=
  ∀ x, 1 < ‖x‖ → ‖x‖ < 10 → x ∈ h.source ∧ dist (h x) x < 1 / 10

theorem Small.mem (hh : Small h) (hx : 1 < ‖x‖) (hx' : ‖x‖ < 10) : x ∈ h.source :=
  (hh x hx hx').1

theorem Small.bounds (hh : Small h) (hx : 1 < ‖x‖) (hx' : ‖x‖ < 10) :
    ‖x‖ - 1 / 10 < ‖h x‖ ∧ ‖h x‖ < ‖x‖ + 1 / 10 :=
  near_norm (hh x hx hx').2

/-- Every point well inside the annulus has a preimage in it. -/
theorem Small.covers [NormedSpace ℝ E] [ProperSpace E] (hh : Small h)
    (hy : 19 / 10 ≤ ‖y‖) (hy' : ‖y‖ ≤ 91 / 10) :
    ∃ x, 1 < ‖x‖ ∧ ‖x‖ < 46 / 5 ∧ h x = y := by
  let A : Set E := band (3 / 2) (19 / 2)
  have ha (x : E) (hx : x ∈ A) : 1 < ‖x‖ ∧ ‖x‖ < 10 :=
    ⟨by linarith [hx.1], by linarith [hx.2]⟩
  have hs : A ⊆ h.source := fun x hx ↦ hh.mem (ha x hx).1 (ha x hx).2
  have hc := ((compact_band _ _).image_of_continuousOn (h.continuousOn.mono hs)).isClosed
  have hyA : y ∈ A := ⟨by linarith, by linarith⟩
  have hs' : ball y (1 / 5) ⊆ h '' A := by
    apply subset_of_clopen (convex_ball _ _).isPreconnected hc
    · rintro z hz ⟨x, hx, rfl⟩
      have hz' := near_norm (mem_ball.mp hz)
      have hx' := hh.bounds (ha x hx).1 (ha x hx).2
      exact h.image_mem_nhds (hs hx) (band_mem_nhds (by linarith) (by linarith))
    · refine ⟨h y, mem_ball.mpr ?_, y, hyA, rfl⟩
      exact (hh y (ha y hyA).1 (ha y hyA).2).2.trans (by norm_num)
  obtain ⟨x, hx, he⟩ := hs' (mem_ball_self (by norm_num))
  have hb := hh.bounds (ha x hx).1 (ha x hx).2
  rw [he] at hb
  exact ⟨x, (ha x hx).1, by linarith, he⟩

end TopologyByExample.FixedPointIndex.CollarFill
