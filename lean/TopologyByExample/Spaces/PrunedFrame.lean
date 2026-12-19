/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineTree
public import TopologyByExample.Spaces.PrunedTree
import TopologyByExample.Spaces.PrunedRigidity
import TopologyByExample.Spaces.PseudoTreeLabels
import TopologyByExample.Theorems.DispersionSubspaceDimension

/-!
# A pruned tree of frames

Delete a countable dense set at infinite depth from the compact tree of frames.
All finite stages survive, so in particular the initial frame still embeds as a
retract. The puncture count gives rigidity and distinguishes the noncut roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PrunedFrame

open RigidPseudoArcTree

attribute [local instance] SineTree.frame_polish SineTree.frame_connected SineTree.frame_compact
  SineTree.polish SineTree.tpd SineTree.dispersion SineTree.compact

local instance : Nontrivial SineTree.Frame := ArclessFrame.nontrivial SineTree.ne

/-- Keep all finite stages and delete a countable dense set of infinite branches. -/
def keep : Set SineTree.Space := SineTree.marking.exists_pruned.choose

/-- The remaining subspace. -/
abbrev Space := ↥keep

/-- Each finite stage lies entirely in the subspace. -/
theorem retained (n : ℕ) : finiteStage n ⊆ keep :=
  SineTree.marking.exists_pruned.choose_spec.1 n

/-- The subspace is Polish. -/
theorem polish : PolishSpace Space := SineTree.marking.exists_pruned.choose_spec.2.1

/-- No point has a compact neighbourhood. -/
theorem nowhere : NowhereLocallyCompactSpace Space :=
  SineTree.marking.exists_pruned.choose_spec.2.2.1

/-- Two vertices in the initial frame are distinct. -/
theorem nontrivial : Nontrivial Space := SineTree.marking.nontrivial_subtree retained

/-- The connected union of finite stages is still dense. -/
theorem connected : ConnectedSpace Space := SineTree.marking.connected_subtree retained

/-- The initial frame still embeds in the tree. -/
def initial (x : SineTree.Frame) : Space :=
  ⟨stagePiece Schedule.parent_lt SineTree.marking.base SineTree.marking.label 0 x,
    retained 1 (stagePiece_mem Schedule.parent_lt 0 x)⟩

/-- Continuity of the initial frame inclusion. -/
theorem continuous_initial : Continuous initial :=
  (continuous_stagePiece Schedule.parent_lt 0).subtype_mk _

/-- The zeroth coordinate retracts onto the initial frame. -/
theorem initial_zero (x : SineTree.Frame) : (initial x).val.val 0 = x :=
  stagePiece_self Schedule.parent_lt 0 x

/-- The first frame is a nondegenerate continuum. -/
theorem not_punctiform : ¬PunctiformSpace Space := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne SineTree.Frame
  have e : initial x = initial y := h.out (range initial) (isCompact_range continuous_initial)
    (isPreconnected_range continuous_initial) (mem_range_self _) (mem_range_self _)
  exact hxy ((initial_zero x).symm.trans
    ((congrArg (fun z ↦ z.val.val 0) e).trans (initial_zero y)))

/-- A fixed point would give one on the first frame. -/
theorem not_fixed : ¬FixedPointProperty Space := by
  intro h
  apply ArclessFrame.not_fixedPointProperty SineTree.ne
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ initial (f (x.val.val 0))) (continuous_initial.comp
    (hf.comp ((continuous_apply 0).comp (continuous_subtypeVal.comp continuous_subtypeVal))))
  exact ⟨x.val.val 0, (initial_zero _).symm.trans (congrArg (fun z ↦ z.val.val 0) hx)⟩

/-- All paths in the ambient tree are constant. -/
theorem tpd : TotallyPathDisconnectedSpace Space :=
  ⟨fun _ _ h ↦ Subtype.ext (TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map continuous_subtypeVal))⟩

/-- Restrict a countable dispersion set from the ambient tree. -/
theorem dispersion : HasCountableDispersionSet Space :=
  countableDispersion_of_continuous_injective continuous_subtypeVal Subtype.val_injective
    SineTree.dispersion

/-- The dimension bound passes from the compact tree to this subspace. -/
theorem dimension : DimAtMostOneSpace Space := by
  let := metrizableSpaceMetric SineTree.Space
  exact PolishSpaces.dimAtMostOne_subspace_of_sigmaCompact_dispersion SineTree.Space keep

/-- Puncture counts still identify each mark. -/
theorem rigid : RigidSpace Space := SineTree.marking.rigid_subtree retained

/-- There are finitely many components after deleting any point. -/
theorem finite_puncture (x : Space) : Finite (ConnectedComponents ({x}ᶜ : Set Space)) :=
  SineTree.marking.finite_puncture_subtree retained x

/-- Distinct noncut points are available to label the attached copies. -/
theorem exists_roots :
    ∃ r : ℕ → Space, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set Space) := by
  let := polish
  exact SineTree.marking.exists_subtree_roots retained

end TopologyByExample.PrunedFrame
