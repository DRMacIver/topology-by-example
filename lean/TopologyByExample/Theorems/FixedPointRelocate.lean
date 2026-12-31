/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTameBoxes
import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Moving a point within a chart with finitely many points fixed

Every orbit under changes supported in an open subset of a chart is open
in that subset. A Euclidean chart of dimension at least two stays connected
on deletion of finitely many points, so there is just one orbit there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] {U : Set X}
local notation "V" => Fin m → ℝ

open CWComplexes in
private theorem nearby_chart_move {e : V → X} (he : IsOpenEmbedding e)
    (hU : IsOpen U) (hs : U ⊆ range e) {x : X} (hx : x ∈ U) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ⊆ U ∧ ∀ y ∈ W,
      ∃ φ : X ≃ₜ X, φ x = y ∧ ∀ z, z ∉ U → φ z = z := by
  obtain ⟨p, rfl⟩ := hs hx
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (hU.preimage he.continuous) p hx
  obtain ⟨g, hg, h₀, hb⟩ := unit_chart_box he p hr
  have hu : g '' ball 0 1 ⊆ U := hb.le.trans (image_subset_iff.mpr hsub)
  refine ⟨g '' ball 0 (1 / 2), hg.isOpenMap _ isOpen_ball,
    ⟨0, mem_ball_self (half_pos one_pos), h₀⟩,
    (image_mono (ball_subset_ball (half_le_self one_pos.le))).trans hu, ?_⟩
  rintro _ ⟨a, ha, rfl⟩
  have ha' := (mem_ball_zero_iff.mp ha).le
  let σ := euclideanBallShift a one_pos ha'
  have hσ (u) (hu : u ∉ ball (0 : V) 1) : σ u = u :=
    euclideanBallShift_eq_self a one_pos ha' (not_lt.mp fun h ↦ hu (mem_ball_zero_iff.mpr h))
  obtain ⟨φ, hφ, ho⟩ := extend_chart_homeomorph hg σ hσ
  refine ⟨φ, ?_, fun z hz ↦ ho z (fun h ↦ hz (hu h))⟩
  rw [← h₀, hφ, show σ 0 = a from euclideanBallShift_zero a one_pos ha']

/-- Move the first point to the second by a homeomorphism supported in a
connected open part of a chart. -/
theorem move_in_open_chart {e : V → X} (he : IsOpenEmbedding e)
    (hU : IsOpen U) (hs : U ⊆ range e) (hc : IsPreconnected U)
    {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ φ : X ≃ₜ X, φ x = y ∧ ∀ z, z ∉ U → φ z = z := by
  let A := {u ∈ U | ∃ φ : X ≃ₜ X, φ x = u ∧ ∀ z, z ∉ U → φ z = z}
  have hA : IsOpen A := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro u ⟨hu, φ, hφ, ho⟩
    obtain ⟨W, hw, hwu, hsub, hm⟩ := nearby_chart_move he hU hs hu
    refine ⟨W, fun v hv ↦ ?_, hw, hwu⟩
    obtain ⟨ψ, hψ, hp⟩ := hm v hv
    exact ⟨hsub hv, φ.trans ψ, (congrArg ψ hφ).trans hψ, fun z hz ↦
      (congrArg ψ (ho z hz)).trans (hp z hz)⟩
  have hB : IsOpen (U \ A) := by
    refine isOpen_iff_forall_mem_open.mpr fun u hu ↦ ?_
    obtain ⟨W, hw, hwu, hsub, hm⟩ := nearby_chart_move he hU hs hu.1
    refine ⟨W, fun v hv ↦ ⟨hsub hv, ?_⟩, hw, hwu⟩
    rintro ⟨-, φ, hφ, ho⟩
    obtain ⟨ψ, hψ, hp⟩ := hm v hv
    exact hu.2 ⟨hu.1, φ.trans ψ.symm, ψ.symm_apply_eq.mpr (hφ.trans hψ.symm),
      fun z hz ↦ ψ.symm_apply_eq.mpr ((ho z hz).trans (hp z hz).symm)⟩
  have hsub : U ⊆ A ∪ U \ A := fun z hz ↦ (em (z ∈ A)).imp_right (fun h ↦ ⟨hz, h⟩)
  exact (hc.subset_left_of_subset_union hA hB disjoint_sdiff_right hsub
    ⟨x, hx, hx, .refl X, rfl, fun _ _ ↦ rfl⟩ hy).2

/-- In dimension at least two, finitely many points can be held fixed during
the relocation in a chart. -/
theorem move_in_chart_off_finite (hm : 1 < m) {e : V → X} (he : IsOpenEmbedding e)
    {s : Set X} (hs : s.Finite) {x y : X} (hx : x ∈ range e \ s) (hy : y ∈ range e \ s) :
    ∃ φ : X ≃ₜ X, φ x = y ∧ ∀ z, z ∉ range e \ s → φ z = z := by
  have hr : 1 < Module.rank ℝ (Fin m → ℝ) :=
    Module.one_lt_rank_of_one_lt_finrank (by rw [Module.finrank_pi, Fintype.card_fin]; exact hm)
  have hpre := hs.preimage he.injective.injOn
  have hp := hpre.countable.isPathConnected_compl_of_one_lt_rank hr
  have hc := hp.isConnected.isPreconnected.image
    e he.continuous.continuousOn
  rw [← preimage_compl, image_preimage_eq_inter_range, inter_comm] at hc
  exact move_in_open_chart he (he.isOpen_range.sdiff hs.isClosed) sdiff_subset hc hx hy

end TopologyByExample.FixedPointIndex
