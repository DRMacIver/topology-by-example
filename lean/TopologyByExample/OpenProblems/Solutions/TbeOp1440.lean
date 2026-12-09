/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.DiscreteSelection.PerfectTree
public import TopologyByExample.OpenProblems.Solutions.DiscreteSelection.Square
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Discrete selection on non-scattered compacta and on the Stone–Čech remainder

We answer Problems 50 and 51 on p. 110 of V. V. Tkachuk, *Cₚ-theory in 2022*,
Questions and Answers in General Topology 41 (2023), 75–133. The solutions use the
discrete selection game of Definition 5.35. The finite interpolation of responses
and the two-point exclusion argument follow the solution of TBE-OP-3187 and the proof
of Theorem 5.49 in the survey. Here the paired compact sets arise from an irreducible
map onto the square. This dispenses with the countable-character hypothesis.
No source read establishes the general answer. We make no claim of priority.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions

/-- Player P can win the discrete selection game on the interval-valued continuous functions
on every non-scattered compact Hausdorff space. -/
theorem TbeOp1440.proved : QagtPartQ3.TkachukNonScatteredCompactCpIDiscretelyGSelective := by
  intro X _ _ _ h
  obtain ⟨p, hp, hs⟩ := DiscreteSelection.exists_square_of_not_scattered h
  exact DiscreteSelection.selective_of_square p hp hs

/-- In particular Player P can win on the interval-valued functions on the free ultrafilters. -/
theorem TbeOp1434.proved : QagtPartQ3.TkachukBetaNatRemainderCpIDiscretelyGSelective := by
  have eq_set : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
      {u : Ultrafilter ℕ | u ∉ range (pure : ℕ → Ultrafilter ℕ)} := by
    ext u
    change ((u : Filter ℕ) ≤ cofinite) ↔ _
    constructor
    · rintro h ⟨n, rfl⟩
      have h' := le_cofinite_iff_compl_singleton_mem.mp h n
      simp at h'
    · intro h
      rcases u.le_cofinite_or_eq_pure with h' | ⟨n, rfl⟩
      · exact h'
      · exact (h ⟨n, rfl⟩).elim
  let e : BetaNatRemainder ≃ₜ TopologyByExample.StoneCechRemainder := Homeomorph.setCongr eq_set
  exact TbeOp1440.proved BetaNatRemainder e.symm.compactSpace inferInstance
    (fun hs ↦ StoneCechRemainder.not_scatteredSpace ((Homeomorph.scatteredSpace_iff e).mp hs))

end TopologyByExample.OpenProblems.Solutions
