/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Properties
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes

/-!
# Two fixed-point questions for compact connected CW complexes

The complex projective plane has nonzero second rational homology.
It is homogeneous, and every continuous self-map has a fixed point.
In particular every self-homeomorphism fixes a point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.ComplexPlane

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4969. The fixed-point property does not imply rational acyclicity. -/
theorem tbe_op_4969 :
    CompactConnectedCwComplexesRowMUA2x008NotRationallyAcyclicAndFixedPointProperty := by
  have := plane_path
  exact ⟨Plane, inferInstance, plane_compact, inferInstance, plane_cw,
    plane_fixedPoint, plane_not_acyclic⟩

/-- TBE-OP-4986. The example is homogeneous and every homeomorphism fixes a point. -/
theorem tbe_op_4986 :
    CompactConnectedCwComplexesRowMUA3x025NotRationallyAcyclicAndHomogeneousAH0865BE := by
  have := plane_path
  exact ⟨Plane, inferInstance, plane_compact, inferInstance, plane_cw,
    ⟨fun e ↦ plane_fixedPoint.out e e.continuous⟩, plane_homogeneous, plane_not_acyclic⟩

end TopologyByExample.ComplexPlane
