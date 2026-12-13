/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.FixedPoint
public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes

/-!
# Fixed points on acyclic compact CW complexes

The rationally acyclic fixed-point theorem applies to homeomorphisms
as well as to arbitrary continuous self-maps. Integral acyclicity also
suffices by change of coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4968. A rationally acyclic compact CW complex has the fixed-point property. -/
theorem tbe_op_4968 :
    ¬CompactConnectedCwComplexesRowMUA2x007RationallyAcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, hk, _, hc, hn, ha⟩
  exact hn (fixedPoint X)

/-- TBE-OP-4978. In particular every self-homeomorphism has a fixed point. -/
theorem tbe_op_4978 :
    ¬CompactConnectedCwComplexesRowMUA2x017RationallyAcyclicAndNotHomeomorphisH3744E9 := by
  rintro ⟨X, t, hk, _, hc, hn, ha⟩
  exact hn ⟨fun e ↦ (fixedPoint X).out e e.continuous⟩

/-- TBE-OP-4989. Integral acyclicity implies rational acyclicity. -/
theorem tbe_op_4989 :
    ¬CompactConnectedCwComplexesRowMUA2x028AcyclicAndNotFixedPointProperty := by
  rintro ⟨X, t, ha, hk, _, hc, hn⟩
  have : RationallyAcyclicSpace X := CWComplexes.acyclic_rationallyAcyclic
  exact hn (fixedPoint X)

end TopologyByExample.Lefschetz
