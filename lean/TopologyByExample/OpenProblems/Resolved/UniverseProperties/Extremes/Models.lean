/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Extremes.Hypotheses
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FarRelationRows.JointRows
import TopologyByExample.Forcing.GradedFull.Models
import TopologyByExample.Forcing.JointProfiles.Continuum
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.OCAZFC.Model
import TopologyByExample.Forcing.ThinSets.Joint.Result

/-!
# A single model for each extremal answer set

The four power-gap constructions with a large bounding number all use the same
additional iterands. For the two ends of the numerical range we take the open
colouring model and the uniformising tower model, with both powers equal to ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.TopologicalExtremes

open Forcing Question

/-- All nine simultaneous witnesses. In particular the point principles used for K
hold in the very same extension as the thirteen specified signs. -/
theorem witnessed {s : Answers} (hs : s ∈ nice ∪ nasty) : Witnessed s := by
  simp only [nice, nasty, Finset.mem_union, Finset.mem_insert, Finset.mem_singleton] at hs
  have it := ThinSets.Joint.hasJointIterands_points.{0}
  rcases hs with (rfl | rfl | rfl | rfl | rfl | rfl | rfl) | (rfl | rfl)
  · obtain ⟨N, -, hma, hc, -⟩ := OCAZFC.exists_ctm_oca_ma_aleph1.{0}
    exact ⟨N, UniverseProfile.holds_martinAxiom hma, fun _ ↦ hc,
      fun _ h ↦ (h (by decide)).elim⟩
  · obtain ⟨N, hp, hc, hf, hs, ht, -⟩ :=
      FarRelationRows.exists_mathias_cohen_joint it true (.inl rfl)
    exact ⟨N, hp, fun _ ↦ hc, fun _ _ ↦ ⟨hf, hs, ht⟩⟩
  · obtain ⟨N, hp, hc, hf, hs, ht, -⟩ :=
      FarRelationRows.exists_mathias_joint it true (.inl rfl)
    exact ⟨N, hp, fun _ ↦ hc, fun _ _ ↦ ⟨hf, hs, ht⟩⟩
  · obtain ⟨N, hp, hc, -, -, hf, hs, ht, -⟩ :=
      FarRelationRows.exists_hechler_joint_hitting it true (.inl rfl)
    exact ⟨N, hp, fun _ ↦ hc, fun _ _ ↦ ⟨hf, hs, ht⟩⟩
  · obtain ⟨N, hp, hc, hf, hs, ht, -⟩ :=
      FarRelationRows.exists_laver_joint it true (.inl rfl)
    exact ⟨N, hp, fun _ ↦ hc, fun _ _ ↦ ⟨hf, hs, ht⟩⟩
  · obtain ⟨N, hp⟩ := NoNewReals.realised_continuumHypothesis_souslinHypothesis.{0}
    exact ⟨N, hp, fun h ↦ (h (by decide)).elim, by simp [paths]⟩
  · obtain ⟨N, hp, hc⟩ := UniverseProfile.realised_partition_uniformity_noTree_power_continuum.{0}
    exact ⟨N, hp, fun _ ↦ hc, by simp [paths]⟩
  · obtain ⟨N, hp, hc, -⟩ :=
      UniverseProfile.exists_qSet_uniformisingTower_compact.{0} false false false
    exact ⟨N, hp, fun _ ↦ hc, by simp⟩
  · obtain ⟨N, hp, hc⟩ := UniverseProfile.realised_qSet_unsplit_continuum.{0}
    exact ⟨N, hp, fun _ ↦ hc, by simp⟩

assert_standard_axioms witnessed

end TopologyByExample.TopologicalExtremes
