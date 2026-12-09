/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3117

/-!
# TBE-OP-3504: Alexandroff spaces need not have trivial `Z`-concordance

We disprove `Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffConcordanceTrivial`
(Georgiou–Iliadis–Mynard, Open Problems in Topology II, Ch. 3, Problem 9 (Alexandroff case),
p. 19) using the same counterexample `(SumY, Fin 3)` constructed in `TbeOp3117`: `Fin 3` with the
3-point upper-set topology `chain3Top` is Alexandroff (every `x : Fin 3` has smallest open
neighborhood `{y | x ≤ y}`), yet `SumY` is not `Fin 3`-concordant.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3504

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp3117

lemma isAlexandroffSpace_chain3 : @IsAlexandroffSpace (Fin 3) chain3Top := by
  intro x
  refine ⟨{y : Fin 3 | x ≤ y}, fun a b ha hle ↦ le_trans ha hle, Set.mem_ofPred_eq.mpr le_rfl, ?_⟩
  intro V hVo hxV y hxy
  exact hVo x y hxV hxy

/-- **TBE-OP-3504** is false: `(Fin 3, chain3Top)` is an Alexandroff space, yet `SumY` is not
`Fin 3`-concordant. -/
theorem disproved : ¬ Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffConcordanceTrivial := by
  intro h
  exact not_isZConcordant_sumY_chain3
    (@h SumY (Fin 3) sumYTop chain3Top isAlexandroffSpace_chain3)

end TopologyByExample.OpenProblems.Solutions.TbeOp3504
