/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Strict increase of short distances on compact sets

A map which strictly increases short distances need not increase
them by any fixed factor greater than one. Compactness still gives
a uniform positive gain at every fixed range of positive scales.
Connectedness keeps lifts of small sets within those scales.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {Y : Type*} [PseudoMetricSpace Y] {G : Y → Y} {K : Set Y} {r ε : ℝ}

/-- On `K` all positive distances at most `r` strictly increase. -/
def ExpandsShortDistances (G : Y → Y) (K : Set Y) (r : ℝ) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, dist x y ∈ Ioc 0 r → dist x y < dist (G x) (G y)

namespace ExpandsShortDistances

/-- A uniform positive gain at scales bounded away from zero. -/
theorem exists_gap (h : ExpandsShortDistances G K r) (hk : IsCompact K)
    (hg : Continuous G) (hε : 0 < ε) :
    ∃ δ > 0, ∀ x ∈ K, ∀ y ∈ K, dist x y ∈ Icc ε r →
      dist x y + δ ≤ dist (G x) (G y) := by
  let D (p : Y × Y) := dist p.1 p.2
  let J (p : Y × Y) := dist (G p.1) (G p.2) - D p
  have hd : Continuous D := continuous_fst.dist continuous_snd
  have hj : Continuous J :=
    ((hg.comp continuous_fst).dist (hg.comp continuous_snd)).sub hd
  have hc := (hk.prod hk).inter_right ((isClosed_Icc (a := ε) (b := r)).preimage hd)
  have hp : ∀ p ∈ K ×ˢ K ∩ D ⁻¹' Icc ε r, 0 < J p :=
    fun p hp ↦ sub_pos.mpr (h p.1 hp.1.1 p.2 hp.1.2 ⟨hε.trans_le hp.2.1, hp.2.2⟩)
  obtain ⟨δ, hδ, hl⟩ := hc.exists_forall_le' hj.continuousOn hp
  exact ⟨δ, hδ, fun x hx y hy hxy ↦ le_sub_iff_add_le'.mp (hl (x, y) ⟨⟨hx, hy⟩, hxy⟩)⟩

/-- If a connected lift starts at `x` and its entire image stays within
distance `r` of `G x`, the lift stays strictly within distance `r` of `x`. -/
theorem dist_lt_of_isPreconnected (h : ExpandsShortDistances G K r) (hr : 0 < r)
    {U : Set Y} (hu : IsPreconnected U) (hs : U ⊆ K)
    {x y : Y} (hx : x ∈ U) (hy : y ∈ U) (hd : ∀ z ∈ U, dist (G x) (G z) ≤ r) :
    dist x y < r := by
  by_contra! hxy
  have hc := (continuous_const.dist continuous_id : Continuous (fun z ↦ dist x z))
  obtain ⟨z, hz, he⟩ := hu.intermediate_value hx hy hc.continuousOn
    (show r ∈ Icc (dist x x) (dist x y) from ⟨by simpa using hr.le, hxy⟩)
  have he' : dist x z = r := he
  exact (h x (hs hx) z (hs hz) (by rw [he']; exact ⟨hr, le_rfl⟩)).not_ge
    ((hd z hz).trans_eq he'.symm)

end ExpandsShortDistances

end TopologyByExample
