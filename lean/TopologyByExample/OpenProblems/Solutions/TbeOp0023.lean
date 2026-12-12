/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0023.Transfer
public import Palomar.Solution

/-!
# The infinitary counterexample yields a Polish permutation action

The Boolean coordinates in the independent challenge are the coordinates of the action.
Its syntax is purely relational, so the two atomic cases reduce to relations and equality
on tuple entries. The closure theorems for admissible predicates then apply recursively.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open PalomarChallenge FirstOrder.Language
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0023

variable {R : ℕ → Type 1} {n : ℕ}

private theorem term_var (t : (language R).Term (Empty ⊕ Fin n)) :
    ∃ i : Fin n, t = .var (.inr i) := by
  cases t with
  | var i =>
    cases i with
    | inl a => exact isEmptyElim a
    | inr i => exact ⟨i, rfl⟩
  | func f _ => exact isEmptyElim f

/-- Truth in the coded structures respects relabelling and can be made clopen. -/
theorem admissible_realize [Countable (Σ k, R k)] (φ : (language R).BoundedFormulaω Empty n) :
    Admissible (fun a (c : Tables R) =>
      letI := structureOfCode R c
      BoundedFormulaInf.Realize (M := ℕ) φ Empty.elim a) := by
  induction φ with
  | falsum => exact Admissible.falsum
  | equal t s =>
    obtain ⟨i, rfl⟩ := term_var t
    obtain ⟨j, rfl⟩ := term_var s
    exact Admissible.equal i j
  | rel r t =>
    choose args ht using fun i => term_var (t i)
    rw [funext ht]
    exact Admissible.rel (R := R) r args
  | imp _ _ hp hq => exact hp.imp hq
  | all _ hp => exact hp.all
  | iSup _ h => exact Admissible.iSup h
  | iInf _ h => exact Admissible.iInf h

/-- The independent infinitary counterexample refutes the topological Vaught conjecture
for the infinite symmetric group. -/
theorem not_vaught : ¬ TopologicalVaughtConjectureSInfinity := by
  obtain ⟨R, hR, φ, hcard, _, hthin⟩ := independent_challenge
  apply not_vaught_of_thin (admissible_realize φ) (modelSetoid R φ)
  · intro c d h
    exact (orbit_iff c.val d.val).mp h
  · intro h
    have hle := Cardinal.mk_le_aleph0_iff.mpr h
    exact Cardinal.aleph0_lt_aleph_one.not_ge (hcard.symm.trans_le hle)
  · rintro ⟨D, hd, hp, hm, ht⟩
    exact hthin ⟨D, hd, hp, hm, fun c hc d hd' hcd he =>
      ht c hc d hd' hcd ((orbit_iff c d).mpr he)⟩

end TopologyByExample.TierS.Op0023
