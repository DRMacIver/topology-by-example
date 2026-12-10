/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3101.Menger

/-!
# TBE-OP-3101: small productively Lindelöf spaces are Menger

Problem TBE-OP-3101 is Problem 5.9 of the Sakai–Scheepers chapter of *Recent Progress in General
Topology III* (K. P. Hart, J. van Mill and P. Simon, eds., 2014), due to Tall: if `X` is a
productively Lindelöf regular `T₁` space of weight and cardinality at most `ℵ₁` in which every
compact set is `G_δ`, must `X` be Menger? (The chapter text was not read; only the catalogue's
statement of the problem was.) The answer is yes, in ZFC.

F. D. Tall, "Productively Lindelöf spaces may all be D", Canad. Math. Bull. 56 (2013) 203–212,
Corollary 8 (statement and numbering read in the arXiv version, arXiv:1104.2794v1; the published
version was not read) states that every productively Lindelöf space that is a union of at most
`ℵ₁` compact sets is Menger, all spaces there being assumed `T₃`; its proof rests on a theorem of
Alas, Aurichi, Junqueira and Tall on spaces of countable type, which was not read. A space of
cardinality at most `ℵ₁` is such a union, of singletons. Productive Lindelöfness is formalized
here by quantifying over all Lindelöf spaces, not only the `T₃` ones, which only strengthens the
hypothesis, so Tall's corollary applies to the statement as formalized.

The proof formalized here, `menger_of_productivelyLindelof_of_mk_le_aleph_one`, is a direct
argument that does not follow Tall's. It was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean; the partner space it
uses resembles the Michael-type space in Tall's proof of his Lemma 1. It uses only productive
Lindelöfness and the bound on the cardinality: neither regularity nor the hypotheses on compact
sets and on weight. Not claimed as new; not checked by a human.

## Main results

* `TbeOp3101.menger_of_productivelyLindelof_of_mk_le_aleph_one`:
  every productively Lindelöf space of cardinality at most `ℵ₁` is Menger.
* `TopologyByExample.OpenProblems.Solutions.TbeOp3101.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- TBE-OP-3101 has a positive answer: a productively Lindelöf regular `T₁` space of weight and
cardinality at most `ℵ₁` whose compact sets are `G_δ` is Menger. Only productive Lindelöfness and
the cardinality bound are used. -/
theorem proved : TallProductivelyLindelofCompactGDeltaAlephOneIsMenger :=
  fun _ _ _ _ hX _ _ hcard =>
    menger_of_productivelyLindelof_of_mk_le_aleph_one hX hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp3101
