/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3453.Power
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# TBE-OP-3453: a non-`G_δ` subset of the Cantor cube with countable dense homogeneous power

Hrušák and Zamora Avilés asked whether there is a subset `X` of the Cantor cube `2^ℕ` which is not
Polish (equivalently, not a `G_δ`) but whose countable power `X^ℕ` is countable dense homogeneous.
A. Medini, *Countable dense homogeneity in powers of zero-dimensional definable spaces*, Canad.
Math. Bull. (2016), arXiv:1408.2137, Theorem 8.4, gives a ZFC answer: the complement of a
`λ′`-set of size `ω₁` which is h-homogeneously embedded in `2^ℕ`.

We prove `proved` along the lines of Medini's argument, with these changes.

* The `λ′`-set is the uncountable tail-saturated `λ′`-set of `TbeOp0149.exists_good_set` (built
  from a Hausdorff gap); tail saturation plays the role of Medini's Proposition 8.3, since
  replacing a prefix maps the set onto its trace on a cylinder.
* We work directly in `ℕ → ℕ → Bool` instead of transporting `(2^ℕ)^ℕ` to `2^ℕ`; the
  h-homogeneous embedding of `X^ℕ` is given by the moves of `TbeOp3453.Basic` (prefix
  replacements in finitely many rows), and countable control of `X^ℕ` is checked row by row
  (Medini's Propositions 8.1 and 8.2 for this case).
* In place of Knaster–Reichbach covers and systems (Medini's Lemma 5.1, Theorem 6.1 and
  Corollary 6.2) the homeomorphism of his Theorem 7.3 is obtained as the coordinatewise limit of
  a sequence of homeomorphisms (`TbeOp3453.Fusion`, `TbeOp3453.Core`): closed sets of the control
  family are frozen after refitting the current homeomorphism off the frozen set into one that is
  locally a move (`TbeOp3453.Refit`), and points are matched by flipping finitely many entries.
* That `X` is not a `G_δ` is shown with the Baire category theorem on a perfect compact subset of
  the complement, rather than by quoting that an uncountable Borel set contains a Cantor set.

The arXiv version of the paper (Sections 2 and 5–8) was read.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TopologyByExample.OpenProblems TbeOp0149

/-- In ZFC there is a non-`G_δ` subset of the Cantor cube whose countable power is countable
dense homogeneous: the complement of an uncountable tail-saturated `λ′`-set. -/
theorem proved : RecentProgress3Part1.ZfcNonGDeltaCantorSubsetCountablePowerCdh := by
  obtain ⟨Y, hs, hY, hL, hc⟩ := exists_good_set
  exact ⟨Yᶜ, not_isGδ_compl hL hc, cdh_power hs hY hL⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453
