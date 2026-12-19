/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A countably compact nonclosed subspace under diamond (TBE-OP-0733)

Use the Ostaszewski space inside its one-point compactification. The latter
has countable tightness, and the original sequentially compact space is a
proper dense subspace. This concerns the negative consistency direction.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.DowClosed

open Set Ostaszewski OrdinalCombinatorics

/-- Under diamond, even a compact Hausdorff ambient space can witness failure. -/
public theorem counterexample (h : Diamond) :
    ¬ Opit1SetTheoretic.DowCountablyTightCountablyCompactClosed := by
  intro hall
  have := compactSpace_ostaszewskiCompact h
  have := t2Space_ostaszewskiCompact h
  let f : OstaszewskiSpace h → OstaszewskiCompact h := (↑)
  have hseq : SeqCompactSpace (range f) :=
    isSeqCompact_iff_seqCompactSpace.mp (IsSeqCompact.range OnePoint.continuous_coe.seqContinuous)
  have hcl := hall (OstaszewskiCompact h) inferInstance inferInstance
    (countablyTightSpace_ostaszewskiCompact h) (range f) inferInstance
  have : NoncompactSpace (OstaszewskiSpace h) :=
    not_compactSpace_iff.mp (not_compactSpace_ostaszewskiSpace h)
  obtain ⟨x, hx⟩ := hcl.closure_subset
    (OnePoint.denseRange_coe (OnePoint.infty : OstaszewskiCompact h))
  exact OnePoint.coe_ne_infty x hx

assert_standard_axioms counterexample

end TopologyByExample.OpenProblems.Resolved.DowClosed
