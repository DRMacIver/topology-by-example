/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Step
import Mathlib.Tactic.TypeStar

/-!
# Descent of the punctured-plane extension property

An extension on the full folded space gives an extension on a
neighbourhood of it. By compactness, this neighbourhood contains
a whole finite stage, from which we can transfer back.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [SecondCountableTopology X]

/-- The original space inherits the punctured-plane extension property
from the simultaneous three-sheet construction. -/
theorem descent (h : AvoidsZero (Space X)) : AvoidsZero X := by
  intro A g ha hg
  let f : C(Box X, ℂ) := ⟨fun z ↦ g z.1, g.continuous.comp continuous_fst⟩
  obtain ⟨u, hn, he⟩ := h.near closed_carrier f (ha.preimage continuous_fst)
    (fun z hz ↦ hg z.1 hz)
  have hd : Disjoint (u ⁻¹' {0}) (carrier X) :=
    disjoint_left.mpr fun _ hz hm ↦ hn _ hm hz
  have hc : IsCompact (u ⁻¹' {0}) := (isClosed_singleton.preimage u.continuous).isCompact
  obtain ⟨m, hm⟩ := hc.elim_directed_family_closed stage closed_stage hd
    (fun i j ↦ ⟨max i j, stage_antitone (le_max_left _ _), stage_antitone (le_max_right _ _)⟩)
  exact descend m A g hg u u.continuous.continuousOn
    (fun _ hu hz ↦ disjoint_left.mp hm hz hu) (fun _ _ hz ↦ he hz)

end Fold

end TopologyByExample.HyperspaceDimension
