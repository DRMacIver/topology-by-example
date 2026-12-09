/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.ConcreteClosure
public import TopologyByExample.OpenProblems.Solutions.Wallace.SeparationInterface

/-!
# From the local fusions to the Wallace counterexample

This module performs the final global assembly.  Its only input is the output of the countable
fusion: for each nonzero vector, a character on its concrete countable dependency closure which
detects that vector and satisfies the prescribed ultrafilter limits for all codes internal to the
closure.  The transfinite recursion extends each such character to the whole free group and
makes it admissible at every code.  The resulting characters form a separating family, so the
minimal construction interface yields the Wallace semigroup.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/GlobalAssembly.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Finsupp.subtypeDomain` is
applied to `(· ∈ closure N hN M x.val)` in `HasLocalSeparatingCharacters` and
`localCharacter_self_ne_zero`; numeric subtype projections replaced by `.val`, and `letI`
replaced by `have` in a proof.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace GlobalAssembly

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open TransfiniteExtension

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The exact local output required from the countable fusion. -/
def HasLocalSeparatingCharacters : Prop :=
  ∀ x : {x : ContinuumFreeGroup // x ≠ 0},
    ∃ χD : (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle,
      χD (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 ∧
        LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val) χD

variable (H : HasLocalSeparatingCharacters N hN M)

/-- The chosen local character for a nonzero vector. -/
def localCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    (closure N hN M x.val →₀ ℤ) →+ UnitAddCircle :=
  Classical.choose (H x)

theorem localCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    localCharacter N hN M H x
      (Finsupp.subtypeDomain (· ∈ closure N hN M x.val) x.val) ≠ 0 :=
  (Classical.choose_spec (H x)).1

theorem localCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    LocallyAdmissible (transfiniteData N hN M) (closure N hN M x.val)
      (localCharacter N hN M H x) :=
  (Classical.choose_spec (H x)).2

/-- Extend the chosen local character by the well-founded triangular recursion. -/
def globalCharacter (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    ContinuumFreeGroup →+ UnitAddCircle :=
  TransfiniteExtension.globalCharacter (transfiniteData N hN M)
    (closure N hN M x.val) (localCharacter N hN M H x)

theorem globalCharacter_self_ne_zero (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    globalCharacter N hN M H x x.val ≠ 0 := by
  rw [globalCharacter,
    TransfiniteExtension.globalCharacter_eq_local_restriction]
  · exact localCharacter_self_ne_zero N hN M H x
  · exact support_subset_closure N hN M x.val

theorem globalCharacter_admissible (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : ContinuumIndex) :
    Tendsto
      (fun n ↦ globalCharacter N hN M H x (prepared N hN M a n))
      (ultrafilter N hN a)
      (nhds (globalCharacter N hN M H x (codeBasisVector a))) := by
  exact TransfiniteExtension.globalCharacter_admissible
    (transfiniteData N hN M) (closure N hN M x.val)
    (localCharacter N hN M H x)
    (closure_closedUnderPreparedSupports N hN M x.val)
    (localCharacter_admissible N hN M H x) a

/-- The completely concrete separating package obtained from the local fusion theorem. -/
def separationPackage : SeparationPackage ContinuumIndex where
  Code := ContinuumIndex
  codeEquiv := sequenceCodeEquiv
  codeIndex := codeIndex
  subsequence := selector N hN M
  subsequence_strictMono := selector_strictMono N hN M
  ultrafilter := ultrafilter N hN
  ultrafilter_free := ultrafilter_free N hN
  character := globalCharacter N hN M H
  character_self_ne_zero := globalCharacter_self_ne_zero N hN M H
  character_limit := by
    intro a x
    exact globalCharacter_admissible N hN M H x a

/-- Once the local fusion has been proved for the concrete schedule, the existential Wallace
counterexample follows without any additional topological or set-theoretic assumption. -/
theorem wallaceCounterexampleExists_of_local
    (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)
    (H : HasLocalSeparatingCharacters N hN M) : WallaceCounterexampleExists := by
  have : Infinite ContinuumIndex := continuumIndex_infinite
  exact (separationPackage N hN M H).wallaceCounterexampleExists

end

end GlobalAssembly
end TopologyByExample.Wallace
