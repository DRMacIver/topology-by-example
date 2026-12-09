/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.Main

/-!
# TBE-OP-2081: arcwise connected homogeneous continua are uniformly path connected

Problem TBE-OP-2081 (J. R. Prajs, *Problems in continuum theory*, in *Problems from Topology
Proceedings*, E. Pearl (ed.), Topology Atlas, 2003, pp. 187–188) asks whether every arcwise
connected homogeneous continuum must be uniformly path connected (equivalently, a continuous image
of the Cantor fan). The answer is yes, since arcwise connected spaces are path connected and path
connected homogeneous continua are uniformly path connected:

* J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016)
  299–308, Theorem 2.7 (read in full).

The proof is `UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`; the module docstring
of `UniformlyPathConnected.Main` lists which steps follow the paper and which are the agents'
own replacements. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2081

/-- Every arcwise connected homogeneous metric continuum is uniformly path connected. -/
theorem proved :
    PearlTopologyProceedings2.PrajsArcwiseConnectedHomogeneousUniformlyPathConnected := by
  intro X _ hX _ hhom
  obtain ⟨⟨hnt, hcpt, -, -⟩, -⟩ := hX
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  exact UniformlyPathConnected.uniformlyPathConnected_of_homogeneous hhom

end TopologyByExample.OpenProblems.Solutions.TbeOp2081
