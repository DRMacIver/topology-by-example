/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OpenHomomorphisms.SorgenfreySumHom
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-3922: an open homomorphism onto a paracompact group with discrete fibres

We disprove `ArhangelskiiTkachenkoGroups1.At327OpenHomParaOntoParacompactLocallyCompactFibers`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.2.7): a
Hausdorff paratopological group admitting an open continuous homomorphism with locally compact
fibres onto a paracompact Hausdorff paratopological group need not be locally paracompact.

The witness is the sum map `(x, y) ↦ x + y` of the Sorgenfrey plane onto the Sorgenfrey line
(`SorgenfreySumHom.sum`). The Sorgenfrey line is regular and Lindelöf, hence paracompact; the
fibres of `sum` are antidiagonals, which are discrete. If `U` is an open neighbourhood of the
identity of the plane, then `closure U` contains a clopen square `[0, δ) × [0, δ)`; this square is
separable and contains a closed discrete set of cardinality `𝔠` (a segment of an antidiagonal),
so it is not normal by Jones' lemma, and therefore `closure U` is not paracompact.

M. Tkachenko, *Report on solutions to open problems from the book "Topological groups and related
structures"*, Questions Answers Gen. Topology 37 (2019) 47–64, item 12, records that the answer is
negative by Example 3.3 of P. Y. Li, L. Mou and S. Wang, *Notes on questions about spaces with
algebraic structures*, Topology Appl. 159 (2012) 3619–3623. Tkachenko's report was read; the
paper of Li, Mou and Wang was not obtained or read, so the witness and the argument here are the
agents' own and may differ from theirs. The result is not claimed as new, and this proof has not
been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3922

open ArhangelskiiTkachenkoGroups1 SorgenfreySumHom

/-- The Sorgenfrey line, written multiplicatively, is paracompact. -/
theorem paracompactSpace_line : ParacompactSpace Line :=
  have : RegularSpace Line := inferInstanceAs (RegularSpace ℝₗ)
  have : LindelofSpace Line := inferInstanceAs (LindelofSpace ℝₗ)
  paracompactSpace_of_regularSpace_of_lindelofSpace

/-- Open Problem 3.2.7 of Arhangel'skii–Tkachenko has a negative answer: the sum map of the
Sorgenfrey plane onto the (paracompact) Sorgenfrey line is open and continuous with discrete
fibres, but no open neighbourhood of the identity of the plane has paracompact closure. -/
theorem disproved : ¬At327OpenHomParaOntoParacompactLocallyCompactFibers := by
  intro H
  obtain ⟨U, hU, h1, hpara⟩ := H Plane Line sum isParatopologicalGroup_plane inferInstance
    isParatopologicalGroup_line inferInstance paracompactSpace_line continuous_sum isOpenMap_sum
    surjective_sum locallyCompactSpace_fibre 1
  exact not_paracompactSpace_closure hU h1 hpara

end TopologyByExample.OpenProblems.Solutions.TbeOp3922
