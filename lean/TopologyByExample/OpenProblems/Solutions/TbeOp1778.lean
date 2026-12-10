/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1778.Fusion
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-!
# TBE-OP-1778: a ZFC countable dense homogeneous metrizable space that is not Polish

Problem 6 of Fitzpatrick and Zhou (*Open Problems in Topology*, Ch. 15, p. 257) asks whether
there is, in ZFC, a countable dense homogeneous (CDH) metrizable space that is not completely
metrizable. Hernández-Gutiérrez, Hrušák and van Mill, *Countable dense homogeneity and λ-sets*,
Fund. Math. 226 (2014), 157–172, answer it positively: every uncountable λ-set in `2^ℕ` that
is saturated under tail equivalence is CDH (their Theorem 4.1), and uncountable λ-sets exist in
ZFC; a λ-set is meagre in itself, so it is not completely metrizable.

This file proves `proved` by an adaptation of that argument, inside Baire space `ℕ → ℕ`:

* `TbeOp1778.Scale`: the space `Carrier` is the union of the eventual-equality classes of an
  `ω₁`-sequence that is strictly increasing modulo finite. It is uncountable, and every countable
  subset of it is relatively `Gδ` (it is a λ-set).
* `TbeOp1778.Moves`: for points `a`, `b` of `Carrier` agreeing on a prefix of length `n`, a
  digit-swap homeomorphism of `Carrier` sends `a` to `b`, is the identity off the cylinder of
  length `n` about `a`, and changes every other point only in finitely many coordinates.
* `TbeOp1778.Fusion`: a back-and-forth construction with these moves, frozen on an increasing
  sequence of closed sets exhausting the complement of a countable saturated set, converges
  coordinatewise to a homeomorphism carrying one countable dense set onto another.
* Not completely metrizable: a countable dense set and a disjoint countable dense saturated
  remainder are both dense `Gδ` sets, which cannot happen in a Baire space.

The local homeomorphisms (digit swaps in place of the paper's maps `h_{s,t}` and
Knaster–Reichbach covers) and the coordinatewise limit step differ from the published proof; the
construction of the λ-set from an `ω₁`-scale is the classical one. The arXiv version of the paper
was read. The Lean proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

/-- The uncountable tail-invariant λ-set answers Fitzpatrick and Zhou's Problem 6. -/
theorem proved : CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricNotPolish := by
  have := uncountable_carrier
  refine ⟨Carrier, inferInstance, inferInstance, ⟨inferInstance, ?_⟩, ?_⟩
  · intro D E hcD hD hcE hE
    exact match_dense hD hcD hE hcE
  · intro hc
    obtain ⟨D, hd, hD⟩ := exists_countable_dense Carrier
    obtain ⟨H, hH, _, _, hdense⟩ := exists_saturated hd
    obtain ⟨x, hx, _, hnot⟩ := (hD.inter_of_Gδ (isGdelta_countable hd)
      (isGdelta_countable (hH.mono sdiff_subset)) hdense).nonempty
    exact hnot hx

end TopologyByExample.OpenProblems.Solutions.TbeOp1778
