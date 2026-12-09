/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Examples

/-!
# An abelian group that is not reflexively representable

Problem TBE-OP-0164 (Glasner and Megrelishvili; Question 6.3 in *Open Problems in Topology II*)
asks whether some Hausdorff abelian topological group fails to be reflexively representable,
that is, topologically isomorphic to a group of linear isometries of a reflexive Banach space with
the strong operator topology. Ferri and Galindo showed that the additive group of `c₀` is such a
group (Theorem 2.4 of their paper; `not_isReflexivelyRep_multiplicative_cZero`).

## Main result

* `proved`: the problem, witnessed by `c₀`.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0164

/-- **TBE-OP-0164** holds: the additive group of `c₀` is a Hausdorff abelian topological group that
is not reflexively representable (Ferri and Galindo). -/
theorem proved : GlasnerMegrelishviliAbelianGroupNotReflexivelyRepresentable :=
  ⟨Multiplicative cZeroSubmodule, inferInstance, inferInstance, inferInstance, inferInstance,
    not_isReflexivelyRep_multiplicative_cZero⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0164
