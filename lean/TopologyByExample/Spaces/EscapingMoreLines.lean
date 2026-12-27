/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreHomotopy
public import TopologyByExample.Spaces.EscapingTraceLines
public import Mathlib.Analysis.Convex.Contractible

/-!
# Homotopy of real-line extensions

The path components of the original examples are the individual lines.
Every extra point gives a singleton path component.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology

theorem real_part (x : ℝ) : ContractibleSpace (pathComponent x) := by
  have h : pathComponent x = univ :=
    eq_univ_of_forall (fun y ↦ PathConnectedSpace.joined x y)
  rw [h]
  exact (Homeomorph.Set.univ ℝ).contractibleSpace

theorem line_part (p : Lines) : ContractibleSpace (pathComponent p) := by
  obtain ⟨i, x⟩ := p
  have h : pathComponent (i, x) = range (Prod.mk i : ℝ → Lines) := by
    rw [pathComponent_prod]
    ext ⟨j, y⟩
    constructor
    · rintro ⟨hj, -⟩
      have he : i = j := isPreconnected_connectedComponent.subsingleton
        mem_connectedComponent (pathComponent_subset_component i hj)
      exact ⟨y, Prod.ext he rfl⟩
    rintro ⟨z, hz⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hz
    exact ⟨mem_pathComponent_self _, PathConnectedSpace.joined x _⟩
  rw [h]
  exact (isEmbedding_prodMkRight i).toHomeomorph.symm.contractibleSpace

theorem real_paths : ¬TotallyPathDisconnectedSpace ℝ := by
  intro h
  exact zero_ne_one (h.eq_of_joined 0 1 (PathConnectedSpace.joined _ _))

theorem line_paths : ¬TotallyPathDisconnectedSpace Lines := by
  intro h
  let i : Labels := (WithTopology.equiv ℝ ⊥).symm 0
  apply real_paths
  exact ⟨fun x y hxy ↦ (isEmbedding_prodMkRight i).injective
    (h.eq_of_joined _ _ (hxy.map (.prodMk_right i)))⟩

end TopologyByExample.EscapingTraces
