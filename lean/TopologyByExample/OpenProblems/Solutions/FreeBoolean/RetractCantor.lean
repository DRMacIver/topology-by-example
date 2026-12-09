/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.RetractRays
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ObstructionCantor

/-!
# The Cantor set with rays made open is a retract of its free Boolean group

`CantorLeft` (the Cantor set with its left rays made open) and `CantorRight` (with its right rays
made open) are retracts of their free Boolean topological groups
(`FreeBoolean.exists_retraction_cantorLeft`, `FreeBoolean.exists_retraction_cantorRight`). With
Reznichenko's obstruction this shows that the separable group
`B(CantorLeft) × B(CantorRight)` is not `ℝ`-factorizable
(`FreeBoolean.not_isRFactorizableGroup_freeBoolean_cantor`).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129, Theorem 7 (version 2).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

theorem cantorSet_nonempty : cantorSet.Nonempty := ⟨0, zero_mem_cantorSet⟩

/-- `CantorLeft` is a retract of its free Boolean topological group. -/
theorem exists_retraction_cantorLeft :
    ∃ r : FreeBoolean CantorLeft → CantorLeft, Continuous r ∧ LeftInverse r ι :=
  exists_retraction_leftRays cantorSet_nonempty dense_compl_cantorSet

/-- `CantorRight` is a retract of its free Boolean topological group. -/
theorem exists_retraction_cantorRight :
    ∃ r : FreeBoolean CantorRight → CantorRight, Continuous r ∧ LeftInverse r ι :=
  exists_retraction_rightRays cantorSet_nonempty dense_compl_cantorSet

/-- **Reznichenko's separable non-`ℝ`-factorizable group**: `B(CantorLeft) × B(CantorRight)` is
not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_freeBoolean_cantor :
    ¬ IsRFactorizableGroup (FreeBoolean CantorLeft × FreeBoolean CantorRight) :=
  not_isRFactorizableGroup_freeBoolean_rays dense_compl_cantorSet dense_compl_cantorSet
    (by rw [inter_self]; exact not_countable_cantorSet) fun _ hc => ⟨hc.1, hc.2⟩

/-- As a paratopological group, `B(CantorLeft) × B(CantorRight)` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_freeBoolean_cantor :
    ¬ IsRThreeFactorizableParatop (FreeBoolean CantorLeft × FreeBoolean CantorRight) :=
  not_isRThreeFactorizableParatop_freeBoolean_rays dense_compl_cantorSet dense_compl_cantorSet
    (by rw [inter_self]; exact not_countable_cantorSet) fun _ hc => ⟨hc.1, hc.2⟩

end TopologyByExample.FreeBoolean
