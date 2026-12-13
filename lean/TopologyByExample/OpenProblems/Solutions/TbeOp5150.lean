/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-!
# TBE-OP-5150: a countable Baire KC-space that is not sober

The statement asks for a countable Baire $T_0$ space in which every compact set is closed but which
is not sober. The answer is yes: `UltraDenseIsolated` is two copies of the natural numbers, where a
set meeting the second copy is open exactly when its traces on both copies belong to a fixed free
ultrafilter. It is countable and $T_1$; the first copy is a dense set of isolated points, so the
space is Baire; a compact set has finite traces on both copies (an infinite trace contains an
infinite set outside the ultrafilter, and removing all but one of its points gives an open cover
with no finite subcover), so compact sets are finite and hence closed; and the second copy is closed
and irreducible (any two open sets meeting it have traces in the ultrafilter) but, by $T_1$, is not
the closure of a point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5150

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5150: there is a countable Baire KC-space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x034KcSpaceAndNotSoberAndCountableAndBaire :=
  ⟨UltraDenseIsolated, inferInstance, inferInstance, inferInstance, inferInstance,
    UltraDenseIsolated.not_soberSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5150
