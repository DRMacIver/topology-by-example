/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp4484.Knaster
public import TopologyByExample.OpenProblems.Solutions.TbeOp4484.Orbits

/-!
# TBE-OP-4484: an open finite-to-one map on an indecomposable chainable continuum

We disprove `PearlTopologyProceedings2.Lewis14FiniteToOneOpenMapChainableLocalHomeoDecomposition`.
Lewis's problem list (Problem 14, attributed to Duda) recalls the theorem of Duda and Kell that a
finite-to-one open map `f` of a hereditarily decomposable chainable continuum `X` onto a Hausdorff
space admits a finite cover of `X` by subcontinua `K j` with `f` a homeomorphism on each
`Int K j`, and asks whether hereditary decomposability can be dropped. It cannot, already for the
weaker conclusion that `f` is injective on each `Int K j`.

Reflection about `1/2` commutes with the three-branch sawtooth map of `[0, 1]`, so it induces an
involution of the inverse limit, a chainable indecomposable (Knaster-type) continuum (`Knaster`).
The orbit map of this involution is open, continuous, at most two-to-one and onto a Hausdorff
space (`Orbits`). Proper subcontinua of an indecomposable continuum are nowhere dense, so any
finite cover by subcontinua contains the whole space, on which the orbit map is not injective.

The answer is elementary for the question as printed (Lewis, *Continuum theory problems*,
Topology Proc. 8 (1983), Problem 14, read directly). No published source recording this answer
was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4484

attribute [local instance] knasterMetric

/-- The reflection orbit map on a three-branch Knaster continuum has no finite cover by
subcontinua on whose interiors the map is injective. -/
theorem disproved : ¬ Lewis14FiniteToOneOpenMapChainableLocalHomeoDecomposition := by
  obtain ⟨Y, tY, f, hY, hc, ho, hs, hf, hne⟩ :=
    exists_open_orbit_map reflection reflection.continuous
      reflection_involutive exists_reflection_ne
  intro h
  obtain ⟨n, K, hK, hcov⟩ := h Knaster Y f knaster_chainable hY hc ho hs hf
  have hproper (i : Fin n) : K i ≠ univ := by
    intro he
    exact hne (by simpa [he] using (hK i).2.2)
  have hnow := IsNowhereDense.iUnion
    (fun i ↦ knaster_indecomposable.isNowhereDense (hK i).1 (hK i).2.1.2 (hproper i))
  simp [IsNowhereDense, hcov] at hnow

end TopologyByExample.OpenProblems.Solutions.TbeOp4484
