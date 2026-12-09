/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Mysior's space has finite Cantor–Bendixson rank

Mysior's space is regular and `T1` but not completely regular, hence not zero-dimensional. Its
Cantor–Bendixson derived sets are easily computed: the first derived set lies in the base line
together with the extra point `infty` (every point off the base line is isolated), the second
lies in `{infty}` (each base-line point is isolated in the base line by its wedge neighbourhood),
and the third is empty. So Mysior's space has finite Cantor–Bendixson rank.

This refutes the sharpness conjecture `TBE-OP-4857` of the open-problems catalogue,
`TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal`, which
asks whether every regular `T1` space of finite Cantor–Bendixson rank is zero-dimensional
(the corresponding statement with normality added holds).

## Main results

* `TopologyByExample.Mysior.finiteCantorBendixsonRankSpace`: Mysior's space has finite
  Cantor–Bendixson rank.
* `TopologyByExample.OpenProblems.Solutions.not_sharpnessRegularFiniteCbRankZdDropNormal`: the
  catalogued statement is false.

## References

* A. Mysior, *A regular space which is not completely regular*, Proc. Amer. Math. Soc. 81
  (1981), 652–653.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace Mysior

/-- A point lies outside the derived set of `s` when one of its open neighbourhoods meets `s`
in at most that point. -/
private theorem notMem_cbDerivedSet {X : Type*} [TopologicalSpace X] {s U : Set X} {x : X}
    (hU : IsOpen U) (hxU : x ∈ U) (hUs : U ∩ s ⊆ {x}) : x ∉ cbDerivedSet s := by
  rintro ⟨-, hx⟩
  obtain ⟨y, hyU, hys, hyx⟩ := (mem_closure_iff.1 hx) U hU hxU
  exact hyx (hUs ⟨hyU, hys⟩)

/-- The derived set is monotone. -/
private theorem cbDerivedSet_mono {X : Type*} [TopologicalSpace X] {s t : Set X} (h : s ⊆ t) :
    cbDerivedSet s ⊆ cbDerivedSet t := by
  rintro x ⟨hxs, hx⟩
  exact ⟨h hxs, closure_mono (Set.sdiff_subset_sdiff_left h) hx⟩

/-- The base line together with the extra point `infty`. -/
private def baseOrInfty : Set Mysior := {p | p = infty ∨ ∃ x : ℝ, p = mk x 0}

private theorem cbDerivedSet_univ_subset : cbDerivedSet (univ : Set Mysior) ⊆ baseOrInfty := by
  intro p hp
  cases p with
  | infty => exact Or.inl rfl
  | mk x y =>
    by_cases hy : y = 0
    · subst hy
      exact Or.inr ⟨x, rfl⟩
    · exact absurd hp (notMem_cbDerivedSet (isOpen_singleton_mk hy) (mem_singleton _)
        inter_subset_left)

private theorem cbDerivedSet_baseOrInfty_subset : cbDerivedSet baseOrInfty ⊆ {infty} := by
  intro p hp
  rcases hp.1 with rfl | ⟨x, rfl⟩
  · exact mem_singleton _
  · refine absurd hp (notMem_cbDerivedSet (isOpen_wedge x) (mk_mem_wedge_self x) ?_)
    rintro q ⟨hqw, hqB⟩
    rcases hqB with rfl | ⟨a, rfl⟩
    · exact absurd hqw (infty_notMem_wedge x)
    · obtain rfl := mk_zero_mem_wedge.1 hqw
      exact mem_singleton _

/-- The third derived set of Mysior's space is empty. -/
theorem cbDerivedSet_three_eq_empty :
    cbDerivedSet (cbDerivedSet (cbDerivedSet (univ : Set Mysior))) = ∅ := by
  have h2 : cbDerivedSet (cbDerivedSet (univ : Set Mysior)) ⊆ {infty} :=
    (cbDerivedSet_mono cbDerivedSet_univ_subset).trans cbDerivedSet_baseOrInfty_subset
  refine eq_empty_of_forall_notMem fun p hp ↦ ?_
  obtain rfl : p = infty := h2 hp.1
  refine notMem_cbDerivedSet isOpen_univ (mem_univ _) ?_ hp
  rintro y ⟨-, hy⟩
  exact h2 hy

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace : FiniteCantorBendixsonRankSpace Mysior :=
  ⟨⟨3, cbDerivedSet_three_eq_empty⟩⟩

end Mysior

namespace OpenProblems.Solutions

/-- `TBE-OP-4857` is false: Mysior's space is regular, `T1` and of finite Cantor–Bendixson rank,
but not zero-dimensional. -/
theorem not_sharpnessRegularFiniteCbRankZdDropNormal :
    ¬ FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal := fun h ↦
  Mysior.not_zeroDimensionalSpace
    (h Mysior Mysior.instRegularSpace Mysior.instT1Space Mysior.finiteCantorBendixsonRankSpace)

end OpenProblems.Solutions

end TopologyByExample
