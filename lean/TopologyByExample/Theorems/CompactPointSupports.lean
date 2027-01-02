/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointClosures
public import TopologyByExample.Theorems.SequentialOrderTwo
public import TopologyByExample.Theorems.HSpaceHopfEuler

/-!
# Multiplicity two on supports of chains

Compact point closures suffice to control finite families of simplices
in dimension at most one. In particular the Euler characteristic argument
for H-spaces applies without any global covering hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CompactPointClosures

open TailDimension CWComplexes CWComplexes.Hopf.Split

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]

/-- A finite family of simplices is supported on a compact sequential image. -/
theorem supports (hc : CompactPointClosures X) : BoundedSupports X 1 := by
  classical
  exact .of_images fun _ _ _ _ _ hf ↦ boundedRefinements (isCompact_range hf) fun _ hd hcl he ↦
    bounded_core_of_sequential_image hc hd hcl he hf

/-- Positive rational homology forces Euler characteristic zero for such H-spaces. -/
theorem euler [PathPreconnectedSpace X] [AdmitsHSpaceStructure X] (hc : CompactPointClosures X)
    (hs : LocalHomotopy.SemiContractible X) (hn : ¬RationallyAcyclicSpace X) :
    EulerCharacteristicZeroSpace X :=
  hSpace_euler_of_supports hs hn hc.supports

end TopologyByExample.CompactPointClosures
