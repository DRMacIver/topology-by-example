/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSamples
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Solving demands on a metrizable sample

A late member of a cover of small mesh cannot meet a small inner
neighbourhood and also reach beyond the demanded one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Bases.Sample

open Set Topology TopologicalSpace Metric

variable {X : Type} [TopologicalSpace X] {B : Bases X} {S T : Set (X × ℕ)}
    (P : B.Sample S T) [MetrizableSpace P.Y]

/-- Fix a compatible metric on the sampled subspace. -/
local instance metric : MetricSpace P.Y := metrizableSpaceMetric _

private def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem radius_pos (n : ℕ) : 0 < radius n := Nat.one_div_pos_of_nat

private theorem radius_anti : Antitone radius :=
  fun _ _ h ↦ one_div_le_one_div_of_le (by positivity) (add_le_add_left (Nat.cast_le.mpr h) _)

private theorem near (x : P.Y) {r : ℝ} (hr : 0 < r) :
    ∃ k, ∀ p : P.Y, p.val ∈ B.U x.val k → dist p x < r := by
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype _ x _).mp (ball_mem_nhds x hr)
  obtain ⟨k, hk⟩ := B.basis _ _ hw
  exact ⟨k, fun p hp ↦ mem_ball.mp (hs (hk hp))⟩

private theorem left_cut (d : X × ℕ) (hd : d ∈ S) :
    ∃ i, ∀ p q : P.Y, p.val ∈ B.U d.1 i → dist p q < 2 * radius i → q.val ∈ B.U d.1 d.2 := by
  let x : P.Y := ⟨d.1, P.left d hd⟩
  have ho : IsOpen ((Subtype.val : P.Y → X) ⁻¹' B.U d.1 d.2) :=
    (B.at_point _ _).2.preimage continuous_subtypeVal
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp ho x (B.at_point _ _).1
  obtain ⟨k, hk⟩ := P.near x (half_pos hr)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show 0 < r / 4 by positivity)
  have hi : radius (max k m) < r / 4 := (radius_anti (le_max_right _ _)).trans_lt hm
  refine ⟨max k m, fun p q hp hq ↦ hb (mem_ball.mpr ?_)⟩
  have hh := hk p (B.anti d.1 (le_max_left _ _) hp)
  linarith [dist_triangle_left q x p]

private theorem right_cut (r : X × ℕ) (hr : r ∈ T) :
    ∃ j, ∀ p q : P.Y, p.val ∈ B.U r.1 j → q.val ∈ B.U r.1 j →
      dist p q < 2 * radius r.2 := by
  let y : P.Y := ⟨r.1, P.right r hr⟩
  obtain ⟨j, hj⟩ := P.near y (radius_pos r.2)
  exact ⟨j, fun p q hp hq ↦ by linarith [dist_triangle_right p q y, hj p hp, hj q hq]⟩

include P in
/-- A compatible metric on the sample solves every selected constraint,
including those specified using the original ambient neighbourhoods. -/
theorem solvable : B.matrix.Solvable S T := by
  classical
  choose! f hf using P.left_cut
  choose! g hg using P.right_cut
  refine ⟨f, g, fun d hd r hr s k h ↦ ?_⟩
  change B.Conflict d r s k at h
  by_contra! hn
  obtain ⟨p, q, hp, hp', hq, hq'⟩ := P.witness d hd r hr s k h
  have he := hg r hr p q (B.anti _ hn.2 hp') (B.anti _ hn.2 hq)
  apply hq' (hf d hd p q (B.anti _ hn.1 hp.2) ?_)
  exact he.trans_le (by gcongr; exact radius_anti (hn.1.trans h.1))

end TopologyByExample.MooreGraphs.Bases.Sample
