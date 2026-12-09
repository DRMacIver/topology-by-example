/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.RetractCantor
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear

/-!
# A separable Hausdorff topological group that is not `ℝ`-factorizable

Let `K` be the Cantor set, `CantorLeft` the space `K` with every left ray `(-∞, t] ∩ K`, `t ∈ K`,
made open, and `CantorRight` the space `K` with every right ray `[t, ∞) ∩ K` made open. The group
`CantorGroup := B(CantorLeft) × B(CantorRight)`, a product of two free Boolean topological groups,
is a separable Hausdorff topological group (`cantorGroup_separableSpace`, `cantorGroup_t2Space`)
that is not `ℝ`-factorizable (`not_isRFactorizableGroup_cantorGroup`). Being separable, it has
countable cellularity and caliber `ℵ₁`.

The construction is E. Reznichenko's (Theorem 5(2) of the paper cited below, where the groups
`B(L(A]) × B(R[B))` are built over a Bernstein-type partition of the real line), here with the
Cantor set in place of the real line and with rays made open at every point. The obstruction is the
same: the function `(x, y) ↦ [y < x]` on `CantorLeft × CantorRight` is continuous, the factors are
retracts of their free Boolean groups (Gartside, Reznichenko and Sipacheva), and the function does
not factor separately through spaces with a countable network. The first separable Hausdorff group
known not to be `ℝ`-factorizable is the free topological group of the Sorgenfrey line
(Reznichenko and Sipacheva, 2013), a different example which is not formalized here.

Reznichenko's paper was read in full, and the relevant parts of the paper of Gartside, Reznichenko
and Sipacheva (Theorem 7, version 2) directly. Two steps of the formal proof depart from the
published route: the retraction of each factor onto its space is found by a binary search
(`RetractCut.lean`) instead of by the formula of Gartside, Reznichenko and Sipacheva, and the
sections of the half graph are shown to have no countable network by a direct counting argument
(`Obstruction.lean`) instead of an embedding into the Sorgenfrey line. The 2013 paper of
Reznichenko and Sipacheva was not read; it is cited, as in Reznichenko's paper, for the first
example.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5 and Propositions 2–4.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.FreeBoolean

/-- The group `B(CantorLeft) × B(CantorRight)`. -/
abbrev CantorGroup : Type := FreeBoolean CantorLeft × FreeBoolean CantorRight

/-- `B(CantorLeft) × B(CantorRight)` is a topological group. -/
theorem cantorGroup_isTopologicalGroup : IsTopologicalGroup CantorGroup := inferInstance

/-- `B(CantorLeft) × B(CantorRight)` is Hausdorff. -/
theorem cantorGroup_t2Space : T2Space CantorGroup := inferInstance

/-- `B(CantorLeft) × B(CantorRight)` is separable. -/
theorem cantorGroup_separableSpace : TopologicalSpace.SeparableSpace CantorGroup := inferInstance

/-- `B(CantorLeft) × B(CantorRight)` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_cantorGroup : ¬ IsRFactorizableGroup CantorGroup :=
  not_isRFactorizableGroup_freeBoolean_cantor

/-- **A separable Hausdorff topological group that is not `ℝ`-factorizable.** -/
theorem exists_separable_not_isRFactorizableGroup :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      TopologicalSpace.SeparableSpace G ∧ ¬ IsRFactorizableGroup G :=
  ⟨CantorGroup, inferInstance, inferInstance, cantorGroup_isTopologicalGroup, cantorGroup_t2Space,
    cantorGroup_separableSpace, not_isRFactorizableGroup_cantorGroup⟩

end TopologyByExample.FreeBoolean
