/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCompletion
public import TopologyByExample.Spaces.PrueferAttachmentStage

/-!
# The concrete positive attachment interface

The constructed attachment consists of actual slit-completion data, its proved
geometric controls, a closed forbidden set containing the nonlower old origins,
and the selected compact-fibre convergence at limit stages. Its existence is
supplied by the explicit selected or unselected attachment construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The literal set of all origins already present in an old stage. -/
def oldOriginSet (a : Index) : Set (old a) := {p | ∃ b : PositiveIndex, p.val = origin b}

/-- Compact selected fibre tails at the newly inserted origin, when its index is a limit. -/
def NewCompactTail (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    [TopologicalSpace (old a.val)] (C : SlitCompletion.Data (old a.val) Fibre) : Prop :=
  ∀ h : IsSuccLimit a.val, ∀ K : Set Fibre, IsCompact K →
    ∀ U ∈ 𝓝 (C.fibre icoZero), ∃ k : ℕ, ∀ n ≥ k, Active G S ⟨a.val, h⟩ n →
      (fun r : Fibre ↦ C.old ⟨fibrePoint (positiveLadder G ⟨a.val, h⟩ n) r,
        (G.ladder ⟨a.val, h⟩).below (n + 1)⟩) '' K ⊆ U

/-- Actual completion data and the proved new-origin controls for one positive stage. -/
structure PositiveAttachment (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : PositiveIndex) [TopologicalSpace (old a.val)] where
  /-- The explicitly constructed completion. -/
  completion : SlitCompletion.Data (old a.val) Fibre
  /-- The old origins excluded near the new origin. -/
  forbidden : Set (old a.val)
  /-- The geometric control supplied by the concrete native slit construction. -/
  control : AttachmentControl a (oldOriginSet a.val) forbidden completion
  /-- Every old origin of rank at least the new rank belongs to the forbidden set. -/
  rankCover : ∀ b : PositiveIndex, ∀ hb : b.val < a.val, S.level a.val ≤ S.level b.val →
    (⟨origin b, hb⟩ : old a.val) ∈ forbidden
  /-- Compact old fibre pieces converge along the selected ladder when the new index is a limit. -/
  compactTail : NewCompactTail G S a completion

end TopologyByExample.GoodManifold
