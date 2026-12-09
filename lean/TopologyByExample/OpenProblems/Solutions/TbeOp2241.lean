/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp2241.GapFunction
public import TopologyByExample.OpenProblems.Solutions.MonotoneNormality.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp2241.NotLots
public import TopologyByExample.OpenProblems.Solutions.TbeOp2241.Space

/-!
# A compact separable zero-dimensional monotonically normal space that is not orderable

Problem TBE-OP-2241 (Purisch's orderability problem, Problem A15 of Rudin's list in Pearl's
*Problems from Topology Proceedings*) asks whether every compact, separable, totally
disconnected, monotonically normal Hausdorff space is orderable, that is, carries a linear order
whose order topology is the given topology. For compact Hausdorff spaces, totally disconnected
and zero-dimensional are equivalent. The answer is no:

* J. Nikiel, S. Purisch, L. B. Treybig, *Separable zero-dimensional spaces which are continuous
  images of ordered compacta*, Houston J. Math. 24 (1998), no. 1, 45–56, Theorem 4.2: there is a
  space which is compact, separable, zero-dimensional, the continuous image of an ordered
  compactum, monotonically normal, and not orderable. The paper presents this as answering
  negatively the 1973 conjecture of Purisch that monotone normality and orderability coincide for
  compact, separable, zero-dimensional spaces.

Sections 1 and 4 of the paper (Constructions 3–5, Proposition 4.1, Theorem 4.2 with its two
claims) were read; Sections 2–3 were only skimmed and are not used. The witness
`TopologyByExample.NikielPurischTreybig.Space` is the space of the paper's Construction 5,
presented here as the quotient of `[0, 1] ×ₗ {0, 1, 2}` that identifies `(t, 1)` with `(t, 2)`
for irrational `t`, `(q, 0)` with `(q, 2)` for rational `q ∈ (0, 1)`, and the three points over
`0` and over `1`. This presentation is ours; the paper defines the space directly, and its
Proposition 4.1 (whose proof it leaves to the reader) is not formalized.

What follows the paper and what is ours:

* Monotone normality comes, as in the paper, from the space being a continuous image of a
  compact linearly ordered space. The two results of Heath, Lutzer and Zenor that the paper cites
  (ordered spaces are monotonically normal; closed continuous images preserve monotone normality)
  were not read; they are proved here with our own arguments in
  `TopologyByExample.OpenProblems.isMonotonicallyNormal_of_orderTopology` (the operator chosen
  through a well-ordering) and
  `TopologyByExample.OpenProblems.IsMonotonicallyNormal.of_isClosedMap`.
* Non-orderability follows the structure of the paper's proof: a map `f` from the isolated points
  to the remaining points, finiteness of the set of isolated points separated from their image by
  each irrational cut, and a Baire category argument. The paper's Claim 1 is replaced by the
  weaker statement `TopologyByExample.NikielPurischTreybig.exists_gap_function`, with a variant
  of the paper's map `f` and a one-sided accumulation argument in place of monotone sequences,
  and Claim 2 is proved in the form "`P_n` minus a countable set is nowhere dense" with a
  neighbourhood argument in place of the paper's choice of `q₀`
  (`TopologyByExample.NikielPurischTreybig.NptData.isNowhereDense_level`).

This formalization has not been checked by a human. Not claimed as new.

## Main results

* `TopologyByExample.NikielPurischTreybig.Space.isMonotonicallyNormal`,
  `TopologyByExample.NikielPurischTreybig.Space.not_isLots`
* `TopologyByExample.OpenProblems.Solutions.TbeOp2241.disproved`

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

/-- Any space carrying the data `NptData` is not orderable (Nikiel–Purisch–Treybig). -/
theorem NptData.not_isLots {X : Type*} [TopologicalSpace X] [CompactSpace X] (D : NptData X) :
    ¬ ∃ o : LinearOrder X, @OrderTopology X ‹_› o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨f, hf, hA⟩ := @exists_gap_function X o _ ho _ D.Y D.isClosed_Y D.isOpen_singleton
    D.γ D.injOn_γ D.two_points
  exact D.not_isLots_of_gap f hf hA

/-- The Nikiel–Purisch–Treybig space is monotonically normal: it is a closed continuous image of
the compact ordered space `[0, 1] ×ₗ {0, 1, 2}`. -/
theorem Space.isMonotonicallyNormal : OpenProblems.IsMonotonicallyNormal Space :=
  (OpenProblems.isMonotonicallyNormal_of_orderTopology Base).of_isClosedMap mk
    continuous_mk (continuous_mk.isClosedMap) surjective_mk

/-- The Nikiel–Purisch–Treybig space is not orderable. -/
theorem Space.not_isLots :
    ¬ ∃ o : LinearOrder Space, @OrderTopology Space Space.instTopologicalSpace o.toPreorder :=
  nptData.not_isLots

end TopologyByExample.NikielPurischTreybig

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2241

open TopologyByExample.NikielPurischTreybig

/-- **Nikiel–Purisch–Treybig.** Not every compact, separable, totally disconnected, monotonically
normal Hausdorff space is orderable. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.RudinA15CompactSeparableTdMonotonicallyNormalOrderable := fun h ↦
  Space.not_isLots (h Space inferInstance inferInstance inferInstance inferInstance
    Space.isMonotonicallyNormal)

end TopologyByExample.OpenProblems.Solutions.TbeOp2241
