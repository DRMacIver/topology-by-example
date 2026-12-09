/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GeorgiouZCompact.CantorCocountable

/-!
# TBE-OP-4759: `t_co ≠ t_co^{0,1}` can hold on `C(Y, {0, 1})`

Question 10(i) of D. Georgiou, A. Megaritis and K. Papadopoulos (arXiv:1710.06878, read directly;
QAGT 32 (2014)) asks, for an arbitrary space `Y` and the discrete space `Z = {0, 1}`, whether the
relation `t_co ≠ t_co^Z` on `C(Y, Z)` is true or false. The catalogue reads this as asking whether
the relation can hold, and we prove `GeorgiouTwoPointDiscreteCompactOpenDiffers`: it does for the
Cantor space refined by the cocountable topology (`GeorgiouZCompact.CantorCocountable`), whose
compact sets are finite although the whole space is `Bool`-compact. The relation does not hold for
every `Y`: for discrete `Y` the two topologies agree (`not_forall`, from
`GeorgiouZCompact.zCompactOpenTopology_eq_of_discrete`), so the answer depends on `Y`.

No published source recording this answer was found. The argument is the agents' own; it is not
claimed to be new, may well be known or folklore, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4759

open TopologyByExample.OpenProblems.QagtPartQ2 GeorgiouZCompact

/-- **TBE-OP-4759** holds: on `C(CantorCocountable, Bool)` the `Bool`-compact-open topology is
not the compact-open topology. -/
theorem proved : GeorgiouTwoPointDiscreteCompactOpenDiffers :=
  ⟨CantorCocountable, inferInstance,
    zCompactOpenTopology_ne (fun _ hW => isOpen_cantor_of_mem_zOpenSets_bool hW)
      (isOpen_discrete {true}) (b := false) (by decide)⟩

/-- The universal reading of Question 10(i) fails: for the discrete space `Bool` the two
topologies on `C(Bool, Bool)` agree. -/
theorem not_forall :
    ¬ ∀ (Y : Type) [TopologicalSpace Y], zCompactOpenTopology Y Bool ≠ ContinuousMap.compactOpen :=
  fun h => h Bool (zCompactOpenTopology_eq_of_discrete Bool (isOpen_discrete {true})
    (b := false) (by decide))

end TopologyByExample.OpenProblems.Solutions.TbeOp4759
