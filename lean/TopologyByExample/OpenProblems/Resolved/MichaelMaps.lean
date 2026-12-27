/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Example
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Michael's countable compact-covering problem

One projection in the unit square answers both Question 1.1(a) and the
corresponding case in Remark 1.3. Its fibers are compact and every
countable compact set lifts. The entire interval does not lift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped unitInterval
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open MichaelMaps

/-- The unit-square form of Michael's question, TBE-OP-2216. -/
theorem tbeOp2216 :
    ¬Opit1GeneralContinuaAlgCp.MichaelSubspaceOfProductProjectionCountableCompactCovering := by
  intro h
  have hc := h square compact_vertical
    ⟨projection_continuous, projection_surjective, lift_countable⟩
  exact no_compact_surjection (hc.2.2 _ isCompact_univ)

/-- The general separable metrizable form, TBE-OP-2662. -/
theorem tbeOp2662 :
    ¬GeneralAndOrdered.MichaelCountableCompactCoveringImpliesCompactCovering := by
  intro h
  have hc := h square I inferInstance inferInstance inferInstance
    (fun x ↦ x.val.1) compact_vertical
    ⟨projection_continuous, projection_surjective, lift_countable⟩
  exact no_compact_surjection (hc.2.2 _ isCompact_univ)

end TopologyByExample.OpenProblems.Solutions
