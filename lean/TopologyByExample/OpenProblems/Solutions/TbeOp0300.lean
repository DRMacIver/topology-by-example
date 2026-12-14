/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.Spaces.RudinTree

/-!
# A monotonically normal space which is not a `K₀`-space

Van Douwen asked whether every monotonically normal space is a `K₀`-space (TBE-OP-0300; van Mill
and Reed, *Open Problems in Topology* (1990), Ch. 14, Section 3, p. 249). A space is `K₀` if every
closed subspace `F` has an operator `κ` from open subsets of `F` to open subsets of the space with
`κ U ∩ F = U`, `κ ∅ = ∅` and `κ (U ∩ V) = κ U ∩ κ V`. The answer is negative, as the title of
M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, announces. Her space `TopologyByExample.RudinTree` and both facts are formalized
in `TopologyByExample.Spaces.RudinTree`; this file applies them to the catalogue statement. No
novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0300

/-- **TBE-OP-0300** (van Douwen's `K₀` problem for monotonically normal spaces) has a negative
answer: Rudin's space is monotonically normal and not a `K₀`-space. -/
theorem not_vanDouwenMonotonicallyNormalIsKZero :
    ¬ Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero := fun h =>
  RudinTree.not_kZeroSpace
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0300
