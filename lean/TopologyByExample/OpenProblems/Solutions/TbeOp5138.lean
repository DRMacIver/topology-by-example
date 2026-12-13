/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-!
# TBE-OP-5138: a countable Baire $T_1$ space that is not sober

The statement asks for a countable Baire $T_1$ space that is not sober. The answer is yes:
`DenseIsolatedCofinite`: two copies of the natural numbers, where a set is open when it lies in the
first copy or has finite complement. It is countable, $T_1$ and second countable; the first copy is
a dense set of isolated points, so every dense open set contains it and the space is Baire; and the
tails of the second copy are compact (each contains a point whose open neighbourhoods are cofinite),
form a filtered family and have empty intersection, so the space is not well-filtered; since sober
spaces are well-filtered, it is not sober. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5138

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5138: there is a countable Baire $T_1$ space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x020T1AndNotSoberAndCountableAndBaire :=
  ⟨DenseIsolatedCofinite, inferInstance, inferInstance, inferInstance,
    DenseIsolatedCofinite.not_soberSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5138
