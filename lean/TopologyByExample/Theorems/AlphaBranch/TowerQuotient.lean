/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.DeleteMap
public import TopologyByExample.Theorems.AlphaBranch.TowerLabels
public import TopologyByExample.Theorems.TsabanSelection.Capture
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.TinyBundle051
import all TopologyByExample.Theorems.SparseTwin009

/-!
# A single convergent-sequence fibre destroys α₂

Use an unbounded tower together with the finite subsets as labels.
Even the branches of every continuous image give α₂. After collapsing
the finite-support tips together with infinity the remaining tower
does not have α₂. The punctured space becomes pseudonormal in the
process.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open ScaleSets SelectionPrinciples

private theorem infinite_finiteSupport : ScaleSets.finiteSupport.Infinite := by
  let e (n : ℕ) : Bits := fun i ↦ decide (i = n)
  have he : Injective e := by
    intro i j h
    simpa [e] using (congrFun h i).symm
  refine (infinite_range_of_injective he).mono ?_
  rintro _ ⟨i, rfl⟩
  exact (finite_singleton i).subset fun k hk ↦ of_decide_eq_true hk

/-- Deleting the finite supports from a tower changes the second
gap to the third and makes the punctured space pseudonormal. -/
theorem tower_transition {f : BoundingIndex → ℕ → ℕ}
    (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : ∀ i j, i < j → range (f j) ⊆* range (f i)) :
    let X := withFiniteSupport f
    let Y := range fun i ↦ rangeCode (f i)
    IsEventualSelectionSet X ∧ ¬PseudonormalSpace (branches X).Space ∧
      PseudonormalSpace (branches Y).Space ∧
      Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum ∧
      Space .three (branches Y).compactum ∧ ¬Space .two (branches Y).compactum := by
  let X := withFiniteSupport f
  let Y := range fun i ↦ rangeCode (f i)
  have hS := eventual_selection_of_tower hf hu hd
  have h₂ : Space .two (branches X).compactum := by
    have h := two_image hS continuous_subtypeVal
    rwa [Subtype.range_coe] at h
  have hn : ¬Space .two (branches Y).compactum := fun h ↦ hu (bounded_of_two_rangeCode hf h)
  obtain ⟨hh, hp⟩ := gap_of_deletion (show Y ⊆ X from subset_union_right) h₂ hn
  have hl := lambda_of_tower hf hu hd cardinal_initial_boundingIndex
  exact ⟨hS, hp, (branches.pseudonormalSpace_iff _).mpr hl, h₂, hh, (profile Y).2.2.2.2.2.2, hn⟩

/-- Under either cardinal hypothesis there is a closed surjection
between rank-three branch compacta in the second and third gaps.
The exceptional fibre is a convergent sequence. -/
theorem tower_quotient (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    ∃ X Y : Set Bits, #X = boundingNumber ∧ Y ⊆ X ∧
      ¬PseudonormalSpace (branches X).Space ∧ PseudonormalSpace (branches Y).Space ∧
      Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum ∧
      Space .three (branches Y).compactum ∧ ¬Space .two (branches Y).compactum ∧
      ∃ q : (branches X).compactum → (branches Y).compactum,
        Continuous q ∧ IsClosedMap q ∧ Surjective q ∧ q ∞ = ∞ ∧
        (∀ y, y ≠ ∞ → ∃ z, q ⁻¹' {y} = {z}) ∧
        Nonempty (OnePoint ℕ ≃ₜ ↥(q ⁻¹' {∞})) := by
  obtain ⟨f, hf, hu, hd⟩ := exists_unbounded_tower_of_eq_or_lt h
  let X := withFiniteSupport f
  let Y := range fun i ↦ rangeCode (f i)
  have he : X \ Y = ScaleSets.finiteSupport := by
    refine Subset.antisymm (fun _ hx ↦ hx.1.resolve_right hx.2) ?_
    intro x hx
    refine ⟨.inl hx, ?_⟩
    rintro ⟨i, rfl⟩
    exact rangeCode_notMem_finiteSupport (hf i) hx
  have hs : Y ⊆ X := subset_union_right
  obtain ⟨q, hc, hq, ho, hi, -, -, -, hy, he'⟩ :=
    quotient_by_deletion hs (he.symm ▸ countable_finiteSupport) (he.symm ▸ infinite_finiteSupport)
  obtain ⟨-, hp, hp', h₂, hh, h₃, hn⟩ := tower_transition hf hu hd
  exact ⟨X, Y, cardinal_withFiniteSupport_of_unbounded hf hu, hs,
    hp, hp', h₂, hh, h₃, hn, q, hc, hq, ho, hi, hy, he'⟩

/-- The closed and open membership tests can give opposite answers,
even when every continuous image gives α₂ on its branches. -/
theorem closed_not_open
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    ∃ X : Set Bits, #X = boundingNumber ∧ OnFamilies .two (fun U : Set X ↦ IsClosed U) ∧
      ¬OnFamilies .four (fun U : Set X ↦ IsOpen U) ∧
      (∀ g : X → Bits, Continuous g → Space .two (branches (range g)).compactum) ∧
      ¬LambdaSet X ∧ Space .two (branches X).compactum ∧ ¬Space .half (branches X).compactum := by
  obtain ⟨f, hf, hu, hd⟩ := exists_unbounded_tower_of_eq_or_lt h
  obtain ⟨hs, hp, -, h₂, hh, -⟩ := tower_transition hf hu hd
  exact ⟨_, cardinal_withFiniteSupport_of_unbounded hf hu, two_closed_iff.mpr hs,
    fun h' ↦ hh (half_iff_one.mpr (one_iff_uniform_open.mpr h')),
    fun _ hg ↦ two_image hs hg, fun hl ↦ hp ((branches.pseudonormalSpace_iff _).mpr hl), h₂, hh⟩

end TopologyByExample.Alpha.Branch
