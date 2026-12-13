/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp4868

/-!
# A first-countable regular space excluded from sequential groups

Question 20(c) of Hrušák and Shibakov, *Convergent sequences in groups and ideals*,
QAGT 41 (2023), p. 41, includes the variant asking for regularity and first countability.
Under the Hausdorff convention on p. 30, this variant follows from the example used in
TBE-OP-4868. The right uniformity makes any topological group completely regular,
and complete regularity passes to subspaces.

The normal first-countable variant in the same question remains separate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0891

open TopologyByExample.S2MillerRefinements

/-- The deleted rational Bernstein–Niemytzki corkscrew has no embedding into any
topological group, so in particular none into a sequential Hausdorff group. -/
theorem solution : QagtPartQ3.HrusakShibakovFirstCountableRegularNotEmbedInSeqGroupZfc := by
  refine ⟨DeletedRatNiemytzkiCorkscrew, inferInstance, TbeOp4868.firstCountableTopology,
    inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, hG, -, -, he⟩
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  exact DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace
    he.isInducing.completelyRegularSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0891
