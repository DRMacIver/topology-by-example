/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerRealcompact
public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Theorems.PseudocompactSelectionsProducts

/-!
# Hereditary realcompactness and sequential selections

Countable powers are compact and first countable. In larger
powers a sequence of open boxes still needs only countably many
coordinates for the selection argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

variable (A : SplitSet) (I : Type)

theorem realcompact [Countable I] : HereditarilyRealcompactSpace (I → A.Point) := by
  have := A.first I
  exact hereditary_realcompact IsGδ.singleton

theorem selective : SelectivelySequentiallyPseudocompactSpace (I → A.Point) := by
  have : FirstCountableTopology A.Point :=
    ⟨fun p ↦ (nhds_basis_N p).isCountablyGenerated⟩
  exact SelectivelySequentiallyPseudocompactSpace.pi
    (A := fun _ : I ↦ A.Point) fun _ ↦ SelectivelySequentiallyPseudocompactSpace.of_seqCompact

end TopologyByExample.MartinPower
