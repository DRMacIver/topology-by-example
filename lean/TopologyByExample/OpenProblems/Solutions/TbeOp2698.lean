/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CaoTomita

/-!
# Finite powers Baire do not make the Wijsman hyperspace Baire

We disprove `QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire`:
Cao's Question 4.4 asks whether a metric space `X` all of whose finite powers `Fin n → X` are
Baire must have a Baire Wijsman hyperspace.
The answer is no.

The counterexample is the auxiliary space of B. Beyer de Ryke, *On Baireness of the Wijsman
topology*, preprint, arXiv:2610.35921 (2026), Theorem 4.1 and Corollary 4.2, built over the space
of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), 1565–1573, Example 3.3, whose finite powers are Baire and whose
Vietoris hyperspace is not Baire. Both papers were read directly, as was the proof of Lemma 1 of
W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240. The proof
is in the supporting files `WijsmanBaire/CTDefs`, `CTHyper`, `CTLemma32`, `CTPowers`,
`CTCardinal` and `CaoTomita` (the Cao–Tomita space) and `WijsmanBaire/AuxSpace`, `Vietoris`,
`Baire` and `Reduction` (de Ryke's reduction).

The formal proof departs from the published arguments in the following steps, which are our own:

* de Ryke's auxiliary metric space is used as published, but instead of identifying the Vietoris
  hyperspace with an open subspace of the ball hyperspace and quoting Zsilinszky's theorem that
  the ball and Wijsman topologies are Baire together, we transfer the Baire property directly
  between the Vietoris hyperspace of the Cao–Tomita space and an open subset of the Wijsman
  hyperspace of the auxiliary space;
* Cao and Tomita state their Lemma 3.2 without proof, as similar to Fleissner and Kunen's
  Lemma 1; the proof here is our reconstruction of the Fleissner–Kunen argument for tuples,
  using Mathlib's pressing-down lemma;
* the non-Baireness of the Vietoris hyperspace is proved with explicit dense open sets with
  empty intersection rather than with a winning strategy in the Choquet game;
* the disjoint stationary subsets of `𝔠⁺`, recalled without proof by Cao and Tomita, are obtained
  here by an Ulam-matrix argument (only `𝔠` of them, as needed), and they may contain successor
  ordinals as well as ordinals of countable cofinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2698

open TopologyByExample.OpenProblems

/-- Cao's Question 4.4 has a negative answer. -/
theorem disproved : ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire :=
  TopologyByExample.OpenProblems.Solutions.WijsmanBaire.not_caoAllFinitePowersBaireWijsmanBaire

end TopologyByExample.OpenProblems.Solutions.TbeOp2698
