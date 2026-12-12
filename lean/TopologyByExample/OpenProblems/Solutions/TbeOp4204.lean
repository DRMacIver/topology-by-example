/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.CaseB

/-!
# Ohsuda's question on the fixed set property for monotone maps (TBE-OP-4204)

Houston Problem 181 (Y. Ohsuda) asks: if an arcwise connected metric continuum has a free arc and
every nonempty closed subset is the fixed point set of a monotone map of the continuum onto itself,
must it be a simple closed curve? The answer is no: M. Doležal, P. Ludvík, P. Pošta, P. Pyrih,
M. Rmoutil and B. Vejnar, *Arcwise connected continuum with a free arc and with the fixed set
property for monotone onto maps*, Questions Answers Gen. Topology 30 (2012) 135–137, give a disc
with a spiral attached at the centre and winding onto the boundary circle.

We formalize a variant of their example, the space `X ⊆ ℂ × ℝ` of `TbeOp4204.Space`, in which the
spiral starts at the centre of the disc instead of being glued to it, and follow their maps: for a
closed set `F` the disc is rotated and the spiral advanced by a speed vanishing exactly on `F`
(`TbeOp4204.CaseA`); if `F` misses the centre, a small disc around the centre is first sent onto
an initial piece of the spiral and a surrounding annulus is stretched over the disc it bounds
(`TbeOp4204.CaseB`). Departures from the paper: the variant space avoids the quotient; the speed is
a quarter of the distance to `F` (the paper uses the distance itself, in another metric), which
makes the injectivity arguments immediate; the small radius is `min (dist(0, F) / 2) (1/4)`; and
the facts the paper states briefly (that the space is a continuum, is arcwise connected,
has a free arc and is not a circle, and the continuity, surjectivity and fibres of the maps) are
proved here in full by our own arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-- Every nonempty closed subset of `X` is the fixed point set of a monotone surjection
`X → X`. -/
theorem fixedSetProperty (A : Set X) (hA : IsClosed A) (hne : A.Nonempty) :
    ∃ f : X → X, IsMonotoneMap f ∧ {x : X | f x = x} = A := by
  by_cases hc : c0 ∈ A
  · exact ⟨_, isMonotoneMap_caseA hc hA hne, fixed_caseA hc hA hne⟩
  · exact ⟨_, isMonotoneMap_caseB hc hA hne, fixed_caseB hc hA hne⟩

/-- **TBE-OP-4204 is false.** The disc with a spiral is an arcwise connected metric continuum with
a free arc and the fixed set property for monotone surjections, but it is not a circle
(Doležal, Ludvík, Pošta, Pyrih, Rmoutil and Vejnar, 2012). -/
theorem disproved :
    ¬ HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle := by
  intro h
  exact not_nonempty_homeomorph_circle (h X isMetricContinuum_X inferInstance
    ⟨freeArc, isEmbedding_freeArc, freeArc_image_open⟩ fixedSetProperty)

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
