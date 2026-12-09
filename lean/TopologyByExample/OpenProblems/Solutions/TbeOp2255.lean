/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameMeet
public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameRado

/-!
# A sober countable complete lattice that is not determined by its Scott-closed sets

Problem TBE-OP-2255 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 6) asks whether every countable
complete lattice whose Scott space is sober is `C_σ`-determined. Chen and He answered no
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
Theorem 6.11; `C_σ`-unique there means `C_σ`-determined): the countable frame `F` of
finite-support profiles over the lattice `Down(R)` of lower sets of the Rado order, with a new
bottom, has a proper sub-dcpo with the same lattice of Scott-closed sets and no greatest
element. Its Scott space is sober because `F` is a countable
meet-continuous lattice (Xu–Ji, *Every countable meet-continuous lattice is Scott sober*,
arXiv:2609.19612, preprint, Theorem 1.1).

The failure of `C_σ`-determination is the construction formalized in the files `CSigma/Frame*.lean`
(problem TBE-OP-0810, with the departures from Chen–He listed there). Here we add sobriety of the
Scott space of `F`: `ScottSober/Isolation.lean` and `ScottSober/Sober.lean` formalize the sobriety
half of Xu–Ji's theorem, by a direct selection argument instead of through their product-topology
identity, and `CSigma/FrameMeet.lean` proves that `F` is countable and meet-continuous.

## Main result

* `disproved`: not every countable complete lattice with sober Scott space is `C_σ`-determined.

The arXiv versions (v1) of Chen–He and of Xu–Ji, both unrefereed preprints, and Problem 6 of
Zhao's article were read directly.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 6.
* Chen, He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
  arXiv:2609.40191 (preprint).
* X. Xu, W. Ji, *Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612
  (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2255

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.CSigma

/-- Not every countable complete lattice with sober Scott space is `C_σ`-determined. -/
theorem disproved : ¬ ZhaoSoberCountableCompleteLatticeCSigmaDetermined := by
  intro hZ
  obtain ⟨hD, hdet⟩ := hZ (WithBot (Profile (LowerSet Rado))) inferInstance
    isSoberSpace_withBotProfile
  obtain ⟨hQ, hiso⟩ := isDcpo_and_areScottClosedIso hD radoCoordSystem.isTwoEquable_retained
  exact not_arePosetIso_of_top (t := (⊤ : WithBot (Profile (LowerSet Rado)))) (fun _ ↦ le_top)
    radoCoordSystem.retained_no_top (hdet _ hQ hiso)

end TopologyByExample.OpenProblems.Solutions.TbeOp2255
