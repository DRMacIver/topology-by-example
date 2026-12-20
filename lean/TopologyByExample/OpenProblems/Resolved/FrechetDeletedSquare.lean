/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.Resolved.PuncturedMad
import TopologyByExample.OpenProblems.Resolved.FrechetFamily
import TopologyByExample.OpenProblems.Resolved.PsiFrechet
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A Fréchet–Urysohn compactum with functionally countable deleted square

TBE-OP-2716 is the Fréchet–Urysohn restriction of TBE-OP-0827, Problem 76 of
V. V. Tkachuk, *Cₚ-theory in 2022*, Questions and Answers in General Topology
41 (2023), p. 120. A different almost disjoint family retains the matching
property needed by the deleted square argument. Its members converge to distinct
points in the usual real line, giving the additional Fréchet–Urysohn property.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open TopologyByExample.OpenProblems.Resolved.PsiCompact

namespace TopologyByExample.OpenProblems.Resolved.PuncturedMad

/-- Separability still fails under the Fréchet–Urysohn hypothesis. -/
public theorem frechet_counterexample :
    ¬ CpTheoryAndFunctionSpaces.CompactFrechetPuncturedSquareFuncCountableSeparable := by
  obtain ⟨A, ha, hd, hit, L, hL, ht⟩ := exists_frechet_family
  have ad : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite :=
    fun a b h ↦ hd _ a.property _ b.property (fun e ↦ h (Subtype.ext e))
  have : T2Space (Space A) := hausdorff ad
  have hf := deleted_square A (fun a ↦ (ha _ a.property).1)
    (fun a ↦ (ha _ a.property).2) ad hit
  exact fun h ↦ not_separable A
    (h (Space A) inferInstance inferInstance inferInstance (frechet A L hL ht) hf)

assert_standard_axioms frechet_counterexample

end TopologyByExample.OpenProblems.Resolved.PuncturedMad
