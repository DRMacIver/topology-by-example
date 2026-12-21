/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SparseTwin057
import TopologyByExample.Theorems.TinyBundle039

/-!
# Double transitivity on the Boolean cube indexed by a free ultrafilter

Independent flips of the two values in each coordinate act transitively. Clopen swaps give double
transitivity, while two countable dense subsets differ in their convergence properties.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.DoubleTransitiveCube

open Solutions.TbeOp5061.UltrafilterCantorCube

/-- TBE-OP-11565. A disconnected compact space with double transitivity without CDH. -/
public theorem op11565 : FrontierMined.HomeomorphismObstructionRowMUA11565 := by
  have : HomogeneousSpace Cube := by
    refine ⟨fun x y ↦ ⟨Homeomorph.piCongrRight (fun i : Idx ↦
      Homeomorph.ofDiscrete (Equiv.swap (x i) (y i))), funext fun i ↦ ?_⟩⟩
    exact Equiv.swap_apply_left (x i) (y i)
  have : Nonempty Idx := ⟨coordSeq 0⟩
  exact ⟨Cube, inferInstance, inferInstance, stronglyTwoHomogeneous_of_totallySeparated,
    not_cdh, inferInstance, fun _ ↦ not_subsingleton Cube
      subsingleton_of_preconnected_totallyDisconnected⟩

end TopologyByExample.OpenProblems.Resolved.DoubleTransitiveCube
