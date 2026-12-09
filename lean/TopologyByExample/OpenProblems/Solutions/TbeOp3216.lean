/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.KappaPseudocompact
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Linear
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Core

/-!
# `l`-equivalence preserves `κ`-pseudocompactness (TBE-OP-3216)

Tkachuk's Open Problem 4.4.2 (*A `C_p`-Theory Problem Book: Functional Equivalencies*, 2016; the
book was not consulted, the wording is the catalogue's), recording a question of
A. V. Arhangel'skii (1998): for an infinite cardinal `κ`, if `X` is `κ`-pseudocompact and
`C_p(X)` and `C_p(Y)` are linearly homeomorphic, must `Y` be `κ`-pseudocompact? The answer is
yes. It follows from M. Krupski, *On κ-pseudocompactess and uniform homeomorphisms of function
spaces*, arXiv:2211.13266 (read; a published version is listed as Results Math. 78 (2023),
paper 154, not read), Theorem 1.1, which proves the same for uniform homeomorphisms of
function spaces; the paper's introduction states that this answers Arhangel'skii's question
and Tkachuk's Problem 4.4.2. A linear homeomorphism of function spaces is a uniform
homeomorphism (`areUEquivalent_of_areLEquivalent`).

Krupski, following Kennison, calls `X` `κ`-pseudocompact if every continuous image of `X` in
`ℝ^κ` is compact; the catalogue asks instead for compact images in all Tychonoff spaces of weight
at most `κ`. For infinite `κ` the two agree, since `ℝ^κ` is Tychonoff of weight `κ` and a
Tychonoff space of weight at most `κ` embeds into `[0,1]^κ ⊆ ℝ^κ`
(`exists_isEmbedding_pi_unitInterval`); the proof below works with the catalogue's form
directly.

The proof assembles:
* `pseudocompactSpace_of_isKappaPseudocompact`, `pseudocompactSpace_of_areLEquivalent`: both
  spaces are pseudocompact. For the second space Krupski cites Uspenskii's theorem that
  pseudocompactness is preserved by uniform homeomorphisms of function spaces; only the linear
  case is needed here, a classical fact, proved by a standard Baire category argument written by
  the agents.
* `gKappaMeets_of_isKappaPseudocompact`, `isKappaPseudocompact_of_gKappaMeets`: for infinite
  `κ`, `κ`-pseudocompactness amounts to every nonempty `G_κ`-subset of the Stone–Čech
  compactification meeting the space. This is Retta's theorem (Czechoslovak Math. J. 43 (1993),
  cited by Krupski; not read), extending Hewitt's characterization of pseudocompactness; the
  proofs here are the agents' own.
* `gKappaMeets_of_uniform`: Krupski's support argument (his Section 2), with the agents'
  simplifications described in `Supports.lean` and `Core.lean` (tuples in place of a Vietoris
  hyperspace, no compactness argument for the nonemptiness of the support, no auxiliary sets
  `Y_n`).

Nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpVol4
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

/-- Open Problem 4.4.2 of Tkachuk's book has a positive answer: `l`-equivalence preserves
`κ`-pseudocompactness for every infinite cardinal `κ` (a consequence of Krupski's theorem for
uniform homeomorphisms). -/
theorem proved : LEquivPreservesKappaPseudocompact := by
  intro X Y _ _ κ _ _ hκ hXY hX
  have : PseudocompactSpace X := pseudocompactSpace_of_isKappaPseudocompact hκ hX
  have : PseudocompactSpace Y := pseudocompactSpace_of_areLEquivalent hXY
  obtain ⟨e, he, he'⟩ := areUEquivalent_of_areLEquivalent hXY
  refine isKappaPseudocompact_of_gKappaMeets hκ ?_
  exact gKappaMeets_of_uniform e.symm he' (by simpa using he) hκ
    (gKappaMeets_of_isKappaPseudocompact hκ hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
