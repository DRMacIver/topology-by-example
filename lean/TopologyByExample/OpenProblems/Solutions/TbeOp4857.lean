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
# A regular space of finite Cantor–Bendixson rank that is not zero-dimensional

We disprove `TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal`:
normality cannot be dropped from the theorem that a regular, normal `T₁` space of finite
Cantor–Bendixson rank is zero-dimensional.

The counterexample is Mysior's space `TopologyByExample.Mysior`, a regular `T₁` space that is not
completely regular, hence not zero-dimensional. Its points `(x, y)` with `y > 0` are isolated; each
point `(x, 0)` of the base line has the clopen wedge at `x` as a neighbourhood, which contains no
other point of the base line and not the extra point `infty`. So the first derived set lies in the
base line together with `infty`, the second derived set lies in `{infty}`, and the third is empty.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4857

open TopologyByExample.Mysior

/-- A point of the derived set of `s` has, in each of its open neighbourhoods, a point of `s` other
than itself. -/
theorem exists_mem_of_mem_cbDerivedSet {X : Type*} [TopologicalSpace X] {s U : Set X} {x : X}
    (hx : x ∈ cbDerivedSet s) (hU : IsOpen U) (hxU : x ∈ U) : ∃ y ∈ U, y ∈ s ∧ y ≠ x := by
  obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.1 hx.2 U hU hxU
  exact ⟨y, hyU, hys, hyx⟩

/-- Mysior's space has Cantor–Bendixson rank at most `3`. -/
theorem cbDerivedSetIter_three : cbDerivedSetIter 3 (univ : Set Mysior) = ∅ := by
  -- the first derived set consists of points of the base line and `infty`
  have h1 : ∀ p ∈ cbDerivedSetIter 1 (univ : Set Mysior), ∀ x y, p = mk x y → y = 0 := by
    rintro p hp x y rfl
    by_contra hy
    obtain ⟨q, hq, -, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp (isOpen_singleton_mk hy) rfl
    exact hqp hq
  -- the second derived set is contained in `{infty}`
  have h2 : ∀ p ∈ cbDerivedSetIter 2 (univ : Set Mysior), p = infty := by
    intro p hp
    rcases p with ⟨x, y⟩ | _
    · have hy : y = 0 := h1 _ hp.1 x y rfl
      subst hy
      obtain ⟨q, hq, hq1, hqp⟩ :=
        exists_mem_of_mem_cbDerivedSet hp (isOpen_wedge x) (mk_mem_wedge_self x)
      rcases q with ⟨a, b⟩ | _
      · have hb : b = 0 := h1 _ hq1 a b rfl
        subst hb
        exact (hqp (by rw [mk_zero_mem_wedge.1 hq])).elim
      · exact (infty_notMem_wedge x hq).elim
    · rfl
  ext p
  simp only [mem_empty_iff_false, iff_false]
  intro hp
  obtain ⟨q, -, hq2, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp isOpen_univ (mem_univ p)
  exact hqp ((h2 q hq2).trans (h2 p hp.1).symm)

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace : FiniteCantorBendixsonRankSpace Mysior :=
  ⟨⟨3, cbDerivedSetIter_three⟩⟩

/-- **TBE-OP-4857** is false: Mysior's space is regular, `T₁`, of finite Cantor–Bendixson rank,
and not zero-dimensional. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal :=
  fun h ↦ not_zeroDimensionalSpace (h Mysior inferInstance inferInstance
    finiteCantorBendixsonRankSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4857
