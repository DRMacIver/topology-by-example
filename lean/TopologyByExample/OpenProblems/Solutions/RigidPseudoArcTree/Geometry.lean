/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Stages
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Schedule
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Punctures

/-!
# The scheduled finite stages of the pseudo-arc tree

The closed stages of the scheduled tree satisfy the one-point attachment hypotheses for
counting components of punctured finite stages. Each copy of the pseudo-arc has connected,
nonempty punctures.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidPseudoArcTree

open RigidPseudoArcTree.Schedule

/-- The scheduled pseudo-arc tree as a sequence of one-point finite attachments. -/
noncomputable def treeStages : PunctureStages (Attached base parent attachment) where
  stage := finiteStage
  piece n := range (stagePiece parent_lt base attachment n)
  attach n := stagePiece parent_lt base attachment n base
  stage_closed := isClosed_finiteStage
  piece_closed n := (isCompact_range (continuous_stagePiece parent_lt n)).isClosed
  piece_connected n := isConnected_range (continuous_stagePiece parent_lt n)
  piece_puncture n c := by
    let f := stagePiece parent_lt base attachment n
    have hf : Continuous f := continuous_stagePiece parent_lt n
    by_cases hc : c ∈ range f
    · obtain ⟨p, rfl⟩ := hc
      obtain ⟨q, hq⟩ := exists_ne p
      have hp : IsConnected ({p}ᶜ : Set PseudoArcConstruction.Space) :=
        ⟨⟨q, hq⟩, pseudoArc_preconnected_puncture p⟩
      have he : f '' ({p}ᶜ : Set PseudoArcConstruction.Space) = range f \ {f p} := by
        rw [compl_eq_univ_sdiff, image_sdiff (stagePiece_injective parent_lt n), image_univ,
          image_singleton]
      exact he ▸ hp.image f hf.continuousOn
    · rw [sdiff_eq_left.mpr (Set.disjoint_singleton_right.mpr hc)]
      exact isConnected_range hf
  stage_one := finiteStage_one_eq parent_lt
  stage_succ n _ := finiteStage_succ_eq parent_lt (fun i _ ↦ attachment_ne_base i) n
  piece_inter n _ := finiteStage_inter_piece parent_lt n

end TopologyByExample.RigidPseudoArcTree
