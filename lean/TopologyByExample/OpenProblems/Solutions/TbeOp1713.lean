/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Solutions.TbeOp1713.Main

/-!
# TBE-OP-1713: a C-sequence on `ω₁` with a special walk tree `T(ρ₁)`

Todorčević (*Walks on ordinals and their characteristics*, Question 2.2.18) asked for a condition
on a C-sequence on `ω₁` ensuring that the tree `T(ρ₁)` of the maximal-weight function `ρ₁` is
special; the catalogue records the question whether some C-sequence on `ω₁` has this property.
The answer is yes, in ZFC: T. Inamdar and A. Rinot, *Walks on uncountable ordinals and
non-structure theorems for higher Aronszajn lines*, arXiv:2410.08757, Lemma 6.5 and
Corollary 6.6 (the case `µ = ω`). This file
records the positive answer; the proof is in
`TopologyByExample.SpecialWalk.coherentCSequenceWithSpecialWalkTree`.

Sections 2 and 6 of Inamdar–Rinot's preprint were read. The C-sequence follows their Lemma 6.5 in
an explicit form, and the key step (`TopologyByExample.SpecialWalk.lad_zero_ne`) follows their
Lemma 6.4; the specialness of the tree is proved by a direct coding of nodes of the agents' own,
in place of their Lemma 2.8 and Todorčević's Fact 2.6.

The catalogue statement counts the points of `C β` at or below `α`, whereas Todorčević's `ρ₁`
counts the points of `C β ∩ α`. `proved` is the catalogue statement; `proved_strict` is the
version with the strict count, by the same construction.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1713

/-- **TBE-OP-1713 is proved.** There is a C-sequence on `ω₁` whose walk tree `T(ρ₁)` is special
(Inamdar–Rinot). -/
theorem proved : PorterWoodsMonkSetTheory.CoherentCSequenceWithSpecialWalkTree :=
  SpecialWalk.coherentCSequenceWithSpecialWalkTree

/-- The same with `ρ₁` counting the points of `C β` strictly below `α`, as in Todorčević's
definition. -/
theorem proved_strict : SpecialWalk.CoherentCSequenceWithSpecialWalkTreeStrict :=
  SpecialWalk.coherentCSequenceWithSpecialWalkTreeStrict

end TopologyByExample.OpenProblems.Solutions.TbeOp1713
