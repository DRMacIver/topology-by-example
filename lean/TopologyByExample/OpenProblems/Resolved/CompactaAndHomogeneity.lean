/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Bundle01

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CompactaAndHomogeneity`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1778.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TbeOp3037.lean
section _Consolidated_002

/-!
# TBE-OP-3037: a ZFC countable dense homogeneous metrizable space of cardinality `ℵ₁`

Problem 6' of Fitzpatrick and Zhou (*Open Problems in Topology*, Ch. 15, p. 257) asks whether
there is, in ZFC, a countable dense homogeneous (CDH) metrizable space of cardinality `ℵ₁`.
Hernández-Gutiérrez, Hrušák and van Mill, *Countable dense homogeneity and λ-sets*,
Fund. Math. 226 (2014), 157–172, answer it positively: every uncountable λ-set in `2^ℕ`
saturated under tail equivalence is CDH (their Theorem 4.1), and for every cardinal `κ` with
`ω₁ ≤ κ ≤ 𝔟` there is a CDH metric space of size `κ` (their Corollary 4.3); in particular
there is one of size `ℵ₁`. A CDH set of reals of size `ℵ₁` had been obtained earlier in ZFC by
Farah, Hrušák and Martínez Ranero.

This file derives `proved` as a corollary of the development for TBE-OP-1778
(`TopologyByExample.Spaces.FitzpatrickZhouCdhMetric`): the space `TbeOp1778.Carrier` there,
the union of the eventual-equality classes of an `ω₁`-sequence in Baire space that is strictly
increasing modulo finite, is metrizable and CDH. The only new point is that it has cardinality
exactly `ℵ₁`: it is a union of `ℵ₁` countable classes, and it is uncountable.

The arXiv version of the paper was read (Theorem 4.1 and Corollaries 4.2–4.3). The Lean proof of
the TBE-OP-1778 development was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; the cardinality computation and the reduction in this file
were written by Claude. Neither has been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3037

open TbeOp1778

/-- The cardinality of the type of countable ordinals is `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The λ-set `TbeOp1778.Carrier` has cardinality exactly `ℵ₁`. -/
theorem mk_carrier : #Carrier = ℵ₁ := by
  refine le_antisymm ?_ ?_
  · have hsub : Carrier ⊆ ⋃ i : OmegaOne, tailClass (scale i) := fun x ⟨i, hi⟩ ↦
      mem_iUnion.2 ⟨i, hi⟩
    have hsup : (⨆ i : OmegaOne, #(tailClass (scale i))) ≤ ℵ₀ :=
      ciSup_le' fun i ↦ mk_le_aleph0_iff.2 (countable_tailClass (scale i)).to_subtype
    calc #Carrier ≤ #(⋃ i : OmegaOne, tailClass (scale i)) := mk_le_mk_of_subset hsub
      _ ≤ #OmegaOne * ⨆ i : OmegaOne, #(tailClass (scale i)) := mk_iUnion_le _
      _ ≤ ℵ₁ * ℵ₀ := by rw [mk_omegaOne]; gcongr
      _ = ℵ₁ := mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero
  · have := uncountable_carrier
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (aleph0_lt_mk_iff.2 this)

/-- The tail-invariant λ-set of TBE-OP-1778 answers Fitzpatrick and Zhou's Problem 6'. -/
theorem proved : CompactaAndHomogeneity.FitzpatrickZhouZfcCdhMetricCardAleph1 := by
  have := uncountable_carrier
  refine ⟨Carrier, inferInstance, inferInstance, ⟨inferInstance, ?_⟩, mk_carrier⟩
  intro D E hcD hD hcE hE
  exact match_dense hD hcD hE hcE

end TopologyByExample.OpenProblems.Solutions.TbeOp3037

end
end _Consolidated_002
