/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SequenceWedge
public import TopologyByExample.Spaces.CofiniteBranchTree
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.FreeUltrafilterTopology
import TopologyByExample.Theorems.DenseSetStructure
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Three countable sequence wedges

The cofinite example is compact. A free ultrafilter gives a submaximal
example and the tree of cofinite branches gives a quasi-regular one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.SequenceWedge

/-- Attach a convergent sequence at zero in the cofinite natural numbers. -/
abbrev FiniteComplement := Space (WithTopology.toTopology _ 0 : _root_.CofiniteTopology ℕ)

theorem cofinite_compact : CompactSpace FiniteComplement := by
  have : CompactSpace (_root_.CofiniteTopology ℕ) := ⟨CofiniteNat.isCompact univ⟩
  exact compact

theorem cofinite_not_cozero : ¬ CozeroComplementedSpace FiniteComplement := by
  have : PreirreducibleSpace (_root_.CofiniteTopology ℕ) := CofiniteTopology.preirreducibleSpace
  have : StronglyConnectedSpace (_root_.CofiniteTopology ℕ) :=
    PreirreducibleSpace.stronglyConnectedSpace
  exact not_cozero

private abbrev Base := UltrafilterTopology (hyperfilter ℕ)

private instance : Nontrivial Base := inferInstanceAs (Nontrivial ℕ)

private instance : T1Space Base := UltrafilterTopology.t1Space_hyperfilter

private instance : StronglyConnectedSpace Base := by
  have : PreirreducibleSpace Base := UltrafilterTopology.preirreducibleSpace_hyperfilter
  exact PreirreducibleSpace.stronglyConnectedSpace

/-- Attach a convergent sequence at zero in the free ultrafilter topology. -/
abbrev Free := Space ((UltrafilterTopology.equivNat (hyperfilter ℕ)).symm 0)

theorem free_t1 : T1Space Free := t1

theorem free_not_cozero : ¬ CozeroComplementedSpace Free := not_cozero

theorem free_submaximal : SubmaximalSpace Free := by
  have : DoorSpace Base := UltrafilterTopology.doorSpace
  exact submaximal SubmaximalSpace.of_door

/-- Attach a convergent sequence at the root of the tree of cofinite branches. -/
abbrev Branches := Space CofiniteBranchTree.root

theorem branches_not_cozero : ¬ CozeroComplementedSpace Branches := by
  have : StronglyConnectedSpace CofiniteBranchTree.Space :=
    stronglyConnectedSpace_of_preconnectedSpace_of_countable
  exact not_cozero

theorem branches_quasiRegular : QuasiRegularSpace Branches :=
  quasiRegular CofiniteBranchTree.quasiRegular

end TopologyByExample.SequenceWedge
