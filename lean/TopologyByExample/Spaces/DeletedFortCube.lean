/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.FortSpaces

/-!
# TBE-OP-4910: a zero-dimensional space of covering dimension greater than one

We prove `disproved : ¬ SharpnessZeroDimensionalDimAtMostOneNoLindelof`. Let `K` be the one-point
compactification of an uncountable discrete space and `X` the cube `K³` with the point
`(∞, ∞, ∞)` removed. It has a base of clopen sets. The three open sets `{p | p i ≠ ∞}` cover `X`,
but every open shrinking of this cover has a point lying in all three members: a neighbourhood of
an axis point omits only finitely many values in each other coordinate, and an uncountable index
set leaves room for a triple avoiding all these finite sets. The witness is not normal (it
contains a closed copy of the square `K²` with its corner removed), and the question restricted to
normal or metrizable spaces is not addressed here.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/
open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.Spaces.DeletedFortCube

private theorem free_triple {D : Type} [Uncountable D] (F : D → Set D)
    (hF : ∀ a, (F a).Finite) :
    ∃ g : Fin 3 → D, ∀ i j, j ≠ i → g j ∉ F (g i) := by
  classical
  have large {S : Set D} (hS : S.Countable) : Sᶜ.Infinite := by
    intro h
    exact not_countable_univ (by simpa using hS.union h.countable)
  obtain ⟨A, -, hAc, hAi⟩ := (infinite_univ (α := D)).exists_subset_countable_infinite
  let S := ⋃ a ∈ A, F a
  have hS : S.Countable := hAc.biUnion fun a _ ↦ (hF a).countable
  obtain ⟨B, hB, hBc, hBi⟩ := (large hS).exists_subset_countable_infinite
  let T := ⋃ b ∈ B, F b
  have hT : T.Countable := hBc.biUnion fun b _ ↦ (hF b).countable
  obtain ⟨z, hz⟩ := (large (hS.union hT)).nonempty
  obtain ⟨y, hy, hyz⟩ := hBi.exists_notMem_finite (hF z)
  obtain ⟨x, hx, hxyz⟩ := hAi.exists_notMem_finite ((hF y).union (hF z))
  have hxy : x ∉ F y := fun h ↦ hxyz (Or.inl h)
  have hxz : x ∉ F z := fun h ↦ hxyz (Or.inr h)
  have hyx : y ∉ F x := fun h ↦ hB hy (mem_iUnion₂.mpr ⟨x, hx, h⟩)
  have hzx : z ∉ F x := fun h ↦ hz (Or.inl (mem_iUnion₂.mpr ⟨x, hx, h⟩))
  have hzy : z ∉ F y := fun h ↦ hz (Or.inr (mem_iUnion₂.mpr ⟨y, hy, h⟩))
  refine ⟨![x, y, z], ?_⟩
  intro i j hij
  fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | assumption

/-- The cube `(OnePoint D)³` with `(∞, ∞, ∞)` removed. -/
public abbrev DeletedCube (D : Type) :=
  {p : Fin 3 → OnePoint D // ∃ i, p i ≠ ∞}

private def axis {D : Type} (i : Fin 3) (a : D) : DeletedCube D :=
  ⟨fun j ↦ if j = i then ↑a else ∞, i, by simp⟩

private def grid {D : Type} (g : Fin 3 → D) : DeletedCube D :=
  ⟨fun i ↦ ↑(g i), 0, by simp⟩

private theorem axis_box {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    {i : Fin 3} {a : D} {V : Set (DeletedCube D)} (hV : IsOpen V) (ha : axis i a ∈ V) :
    ∃ F : Set D, F.Finite ∧ ∀ g : Fin 3 → D, g i = a →
      (∀ j, j ≠ i → g j ∉ F) → grid g ∈ V := by
  classical
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨B, hB, hBW⟩ := isOpen_pi_iff'.mp hW (axis i a).val ha
  let bad (j : Fin 3) : Set D := if j = i then ∅ else ((↑) ⁻¹' B j : Set D)ᶜ
  have hbad (j : Fin 3) : (bad j).Finite := by
    by_cases h : j = i
    · simp [bad, h]
    · have hm : ∞ ∈ B j := by simpa [axis, h] using (hB j).2
      simpa [bad, h] using
        ((OnePoint.isOpen_iff_of_mem hm).mp (hB j).1).2.finite_of_discrete
  refine ⟨⋃ j, bad j, finite_iUnion hbad, fun g hgi hg ↦ hBW ?_⟩
  intro j _
  by_cases h : j = i
  · subst j
    simpa [grid, hgi, axis] using (hB i).2
  · have hj : g j ∉ bad j := fun hc ↦ hg j h (mem_iUnion.mpr ⟨j, hc⟩)
    simpa [grid, bad, h] using hj

private theorem obstruction (D : Type) [TopologicalSpace D] [DiscreteTopology D]
    [Uncountable D] : ¬ DimAtMostOneSpace (DeletedCube D) := by
  classical
  intro h
  let U (i : Fin 3) : Set (DeletedCube D) := {p | p.val i ≠ ∞}
  have hU (i) : IsOpen (U i) :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hcov : (⋃ i, U i) = univ := iUnion_eq_univ_iff.mpr fun p ↦ p.property
  obtain ⟨V, hV, hVU, hcover, horder⟩ := h.out 3 U hU hcov
  have haxis (i : Fin 3) (a : D) : axis i a ∈ V i := by
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcover (axis i a)
    have heq : j = i := by
      by_contra hn
      simpa [U, axis, hn] using hVU j hj
    exact heq ▸ hj
  choose E hE hbox using fun i a ↦ axis_box (hV i) (haxis i a)
  obtain ⟨g, hg⟩ := free_triple (fun a ↦ ⋃ i, E i a) fun a ↦ finite_iUnion fun i ↦ hE i a
  have hall (i : Fin 3) : grid g ∈ V i := hbox i (g i) g rfl fun j hj h ↦
    hg i j hj (mem_iUnion.mpr ⟨i, h⟩)
  have heq : {i : Fin 3 | grid g ∈ V i} = univ := eq_univ_of_forall hall
  simpa [heq] using horder (grid g)

/-- Discrete real numbers used as the uncountable index set of the deleted Fort cube. -/
public structure DiscreteReal where
  /-- The underlying real number. -/
  val : ℝ

public instance : TopologicalSpace DiscreteReal := ⊥

public instance : DiscreteTopology DiscreteReal := ⟨rfl⟩

private theorem uncountable_discreteReal : Uncountable DiscreteReal :=
  Function.Injective.uncountable (f := DiscreteReal.mk) (fun _ _ h ↦ congrArg DiscreteReal.val h)

/-- The cube `(OnePoint DiscreteReal)³` with the corner `(∞, ∞, ∞)` deleted. -/
public abbrev Space : Type := DeletedCube DiscreteReal

/-- The deleted Fort cube is zero-dimensional. -/
public theorem zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing
    (IsInducing.subtypeVal (t := {p : Fin 3 → OnePoint DiscreteReal | ∃ i, p i ≠ ∞}))

/-- The deleted Fort cube has covering dimension greater than one. -/
public theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace Space :=
  let : Uncountable DiscreteReal := uncountable_discreteReal
  obstruction DiscreteReal

end TopologyByExample.Spaces.DeletedFortCube
