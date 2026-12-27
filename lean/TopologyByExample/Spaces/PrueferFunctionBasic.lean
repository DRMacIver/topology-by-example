/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionTests
public import TopologyByExample.Spaces.PrueferCardinals
public import TopologyByExample.Spaces.PrueferCrossing
public import TopologyByExample.Spaces.PrueferDevelopment
import TopologyByExample.Theorems.LeafBundle026

/-!
# Pointwise functions on partially Prüferised half-planes

Every domain in this family is a Tychonoff space of size continuum
with a Gδ diagonal. The countable crossing lemma imposes a restriction
on the exceptional values along the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

/-- The open upper half-plane with one line of directions over every a in A. -/
abbrev Domain (A : Set ℝ) := Pruefer.Space A

/-- The real pointwise function space of a Prüfer domain. -/
abbrev Space (A : Set ℝ) := Cp (Domain A)

variable (A : Set ℝ)

scoped instance domain_tychonoff : T35Space (Domain A) := by
  have := Pruefer.t2 A
  have := OpenProblems.Solutions.Sweep30E1.PruferHalf.completelyRegularSpace
  exact ⟨⟩

scoped instance domain_uncountable : Uncountable (Domain A) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq (Pruefer.cardinality A).symm)

theorem domain_diagonal : IsGδ (diagonal (Domain A)) := by
  have := Pruefer.developable A
  exact Develop.diagonal

open Pruefer in
/-- The vertical and unit-slope directions are different points. -/
theorem edge_ne (a : A) : edge a 0 ≠ edge a 1 :=
  fun h ↦ zero_ne_one (congrArg Prod.fst (patch_eq_edge ((patch_zero a 0).trans h)).2)

end TopologyByExample.PrueferFunction
