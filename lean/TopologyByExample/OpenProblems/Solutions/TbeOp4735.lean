/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.LWid

/-!
# TBE-OP-4735: `ℒ-wid = S-wid` for a nonempty class of ordinary ANR-compacta

We prove `QagtPartQ1.FedorchukClassOfOrdinaryANRsHasSWid`, recorded from V. V. Fedorchuk,
*Questions on dimensions modulo simplicial complexes. II. Infinite-dimensional spaces*,
Questions Answers Gen. Topology 28 (2010) 27–53, Question 3.4 (the source was read): if every
member of a nonempty class `ℒ` of ANR-compacta is ordinary, does `ℒ-wid = S-wid` hold?

The answer to the question as printed follows from Theorem 2.15 and Proposition 2.25 of the same
paper: they give `S-wid ⊂ ℒ-wid ⊂ L-wid` for every `L ∈ ℒ`, and `L-wid = S-wid` when `L` is
ordinary. The source defines `ℒ-wid` through maps into cones over the members of `ℒ`; the
catalogue statement uses instead partial maps on closed sets and their extensions over open
neighbourhoods (as in Definition 1.21 of part I), for both `ℒ-wid` and ordinariness. The two
formulations are not literally the same, and the proof below works with the catalogue's.

The proof does not use those results. Ordinariness of each member `L` gives that a Smirnov weakly
infinite-dimensional space `X` is `L`-wid, and the `L`-wid condition applied to a constant
sequence gives the extension of a map from a closed subset of `X` over an open neighbourhood
(`FedorchukDim.exists_open_extension_of_isLWid`). The Smirnov condition applied to the pairs
`(F n, (W n)ᶜ)` then gives a finite inessential subsequence
(`FedorchukDim.isInessentialPCSeq_of_isSmirnovWid`). For the converse, a colouring constant at
one member reduces `ℒ-wid` to `L-wid`, which equals `S-wid` by
ordinariness. The argument through the pairs `(F n, (W n)ᶜ)` and pasting was proposed by an AI
model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean; obtaining the neighbourhood extensions from ordinariness is the agents' own change.
It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4735

open TopologyByExample.OpenProblems.QagtPartQ1 TopologyByExample.OpenProblems.Solutions.FedorchukDim

/-- **TBE-OP-4735.** For a nonempty class `ℒ` of ordinary ANR-compacta, a space is `ℒ`-wid if and
only if it is Smirnov weakly infinite-dimensional. -/
theorem proved : FedorchukClassOfOrdinaryANRsHasSWid := by
  intro ι L tL X _ hι hL
  obtain ⟨i₀⟩ := hι
  constructor
  · intro h
    exact ((hL i₀).2 X).1 ⟨h.1, h.2.1, fun F f hf => h.2.2 (fun _ => i₀) F f hf⟩
  · intro hS
    refine ⟨hS.1, hS.2.1, fun c F f hf => ?_⟩
    exact @isInessentialPCSeq_of_isSmirnovWid X _ hS (fun n => L (c n)) (fun n => tL (c n))
      (fun n => (hL (c n)).1.1) F f (fun n => (hf n).1) fun n =>
        @exists_open_extension_of_isLWid (L (c n)) (tL (c n)) X _
          (((hL (c n)).2 X).2 hS) (F n) (hf n).1 (f n) (hf n).2

end TopologyByExample.OpenProblems.Solutions.TbeOp4735
