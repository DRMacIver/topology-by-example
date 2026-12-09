/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Uac
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Chain3
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.SurjZ

/-!
# TBE-OP-0912: a weakly chainable uniquely arcwise connected continuum without the FPP

D. P. Bellamy asked (*Continua with the Houston Problem Book*, 1995, Ch. 3, p. 34) whether every
weakly chainable uniquely arcwise connected metric continuum has the fixed point property. M.
Sobolewski, *A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86 (read in full), answers this negatively by constructing
a counterexample; the Lean statement below is the negation of the question in this generality.

The witness `SobX` here is a variant of Sobolewski's continuum constructed by the agents, a
concrete subset of `ℝ⁴`: a countable family of double `sin (1/x)`-curves (pages) sharing their
two limit segments, an "accordion" of pages accumulating on the two pages `±1`, consecutive
accordion pages joined by small arcs (bridges), and a 5-od. Sobolewski identifies pairs of points
of consecutive pages instead of joining them by arcs, so `SobX` is not his quotient space and is
not claimed to be homeomorphic to it; it is a counterexample to the same question by the same
mechanism.

What follows the paper: the chainable "booklet" `ZSpace` (here realised in `ℝ⁴`, with exactly the
paper's identifications), the idea of mapping it onto the continuum, and the fixed-point-free map
(pages shifted along the accordion, limit segments exchanged, the centre of the 5-od sent to its end
`Q`). What is the agents' own: the model in `ℝ⁴` with bridges and all formulas; the proof of unique
arcwise connectedness (the paper states it without proof; here by gluing arcs along a sequence of
finite stages, with a `sin (1/x)` lemma); the proof that the booklet is chainable (the paper states
it without proof; here by explicit `ε`-maps); the concrete map of the booklet onto `SobX`. Not
claimed as new; not checked by a human.

* `isUniquelyArcwiseConnected_SobX`: `SobX` is a uniquely arcwise connected metric continuum;
* `isChainableContinuum_ZSpace`, `exists_continuous_surjective_ZSpace_SobX`: it is a continuous
  image of the chainable continuum `ZSpace`;
* `exists_fixedPointFree_SobX`: it has a fixed-point-free continuous self-map.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0912

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua
open TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The continuum `SobX` is weakly chainable. -/
theorem isWeaklyChainableContinuum_SobX : IsWeaklyChainableContinuum SobX := by
  obtain ⟨f, hf, hs⟩ := exists_continuous_surjective_ZSpace_SobX
  exact ⟨isMetricContinuum_SobX, ZSpace, inferInstance, f, isChainableContinuum_ZSpace, hf, hs⟩

/-- Bellamy's question has a negative answer: some weakly chainable uniquely arcwise connected
metric continuum lacks the fixed point property (Sobolewski 2015; the witness here is a variant
of his example). -/
theorem disproved : ¬ BellamyWeaklyChainableUniquelyArcwiseConnectedFpp := by
  intro h
  obtain ⟨g, hg, hfix⟩ := exists_fixedPointFree_SobX
  obtain ⟨x, hx⟩ :=
    h SobX isWeaklyChainableContinuum_SobX isUniquelyArcwiseConnected_SobX g hg
  exact hfix x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0912
