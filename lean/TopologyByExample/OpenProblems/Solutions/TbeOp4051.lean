/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
import TopologyByExample.OpenProblems.Solutions.TbeOp2915

/-!
# TBE-OP-4051: a metacompact countable-dimensional space without property `C`

We disprove `QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace`, Fedorchuk's Question 4.6 in
*Questions on dimensions modulo simplicial complexes. II* (whether every weakly paracompact
countable-dimensional space is a `C`-space). Michael's subspace of Bing's Example G has covering
dimension zero (`TbeOp2915.michael_dim_zero`), so the whole space is a single finite-dimensional
piece, and it is not a `C`-space (`TbeOp2915.michael_not_c`).

The answer is elementary for the question as printed; no published source recording it was found.
It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4051

/-- Michael's subspace disproves the countable-dimensional implication. -/
theorem disproved : ¬ QagtPartQ1.FedorchukMetacompactCountableDimIsCSpace := by
  intro h
  let X := BingExampleG.Michael
  have hd : QagtPartQ1.IsCountableDimCovering X :=
    ⟨fun _ ↦ univ, eq_univ_of_forall (fun _ ↦ mem_iUnion.mpr ⟨0, trivial⟩),
      fun _ ↦ ⟨inferInstance, 0,
        TbeOp1242.coveringDimLe_of_homeomorph (Homeomorph.Set.univ X).symm
          TbeOp2915.michael_dim_zero⟩⟩
  have hc := h X inferInstance inferInstance hd
  exact TbeOp2915.michael_not_c fun U ho hessential ↦ hessential (hc U ho)

end TopologyByExample.OpenProblems.Solutions.TbeOp4051
