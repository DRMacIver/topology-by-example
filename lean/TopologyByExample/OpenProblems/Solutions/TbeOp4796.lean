/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GeorgiouZCompact.CantorCocountable

/-!
# TBE-OP-4796: `t_co ≠ t_co^Z` can hold for `Z` a convergent sequence

Question 11(i) of D. Georgiou, A. Megaritis and K. Papadopoulos (arXiv:1710.06878, read directly;
QAGT 32 (2014)) asks, for an arbitrary space `Y` and `Z = {0, 1, 1/2, 1/3, …}` (a convergent
sequence with its limit, here `OnePoint ℕ`), whether the relation `t_co ≠ t_co^Z` on `C(Y, Z)` is
true or false. The catalogue reads this as asking whether the relation can hold, and we prove
`GeorgiouConvergentSequenceCompactOpenDiffers`: it does for the Cantor space refined by the
cocountable topology (`GeorgiouZCompact.CantorCocountable`). Its `OnePoint ℕ`-open sets are open in
the Cantor space, so the whole space is `OnePoint ℕ`-compact, while its compact sets are finite. The
relation does not hold for every `Y`: for discrete `Y` the two topologies agree (`not_forall`).

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4796

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- The point `0` of `OnePoint ℕ` is isolated. -/
theorem isOpen_singleton_zero : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  simpa using OnePoint.isOpen_image_coe.2 (isOpen_discrete ({0} : Set ℕ))

/-- **TBE-OP-4796** holds: on `C(CantorCocountable, OnePoint ℕ)` the `OnePoint ℕ`-compact-open
topology is not the compact-open topology. -/
theorem proved : GeorgiouConvergentSequenceCompactOpenDiffers :=
  ⟨CantorCocountable, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_onePoint hW)
      isOpen_singleton_zero (b := ((1 : ℕ) : OnePoint ℕ)) (by simp)⟩

/-- The universal reading of Question 11(i) fails: for the discrete space `Bool` the two
topologies on `C(Bool, OnePoint ℕ)` agree. -/
theorem not_forall :
    ¬ ∀ (Y : Type) [TopologicalSpace Y],
      zCompactOpenTopology Y (OnePoint ℕ) ≠ ContinuousMap.compactOpen :=
  fun h => h Bool (zCompactOpenTopology_eq_of_discrete Bool isOpen_singleton_zero
    (b := ((1 : ℕ) : OnePoint ℕ)) (by simp))

end TopologyByExample.OpenProblems.Solutions.TbeOp4796
