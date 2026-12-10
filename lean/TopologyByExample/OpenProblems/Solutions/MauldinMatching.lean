/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UnitInterval

/-!
# A Borel family of dense intersections of open sets

Use a sequence of indices in a countable basis to choose an open dense set. At every basic
open set choose a smaller basic open set, using the original one if an index is invalid.
A sequence of these choices codes a countable intersection of dense open sets. Every meagre
set misses some coded intersection. Evaluation is Borel in the point and the code.

The second ingredient is the countable chain condition for Borel sets modulo meagre sets.
Pairwise disjoint nonmeagre Borel sets agree, modulo meagre sets, with pairwise disjoint
nonempty open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.MauldinMatching

/-- The closed unit interval with its Borel structure. -/
abbrev Site := Set.Icc (0 : ℝ) 1
/-- A sequence of choices of refinements of the countable basis. -/
abbrev Code := ℕ → ℕ → ℕ

/-- Uncountably many pairwise disjoint Borel subsets of the interval cannot all be nonmeagre. -/
theorem some_meagre (F : ℝ → Set Site) (hm : ∀ i, MeasurableSet (F i))
    (hd : Pairwise (fun i j ↦ Disjoint (F i) (F j))) : ∃ i, IsMeagre (F i) := by
  classical
  by_contra! hn
  choose U hopen heq using fun i ↦ (hm i).residualEq_isOpen
  have nonempty (i : ℝ) : (U i).Nonempty := by
    by_contra! h
    have E : U i = ∅ := h
    apply hn i
    filter_upwards [heq i] with x hx
    simpa [E] using hx
  have disjoint : (univ : Set ℝ).PairwiseDisjoint U := by
    intro i _ j _ hij
    apply Set.disjoint_left.mpr
    intro x hi hj
    apply not_isMeagre_of_isOpen ((hopen i).inter (hopen j)) ⟨x, hi, hj⟩
    filter_upwards [heq i, heq j] with t hti htj
    exact fun ht ↦ Set.disjoint_left.mp (hd hij) (hti.mpr ht.1) (htj.mpr ht.2)
  exact Cardinal.not_countable_real (disjoint.countable_of_isOpen (fun i _ ↦ hopen i)
    (fun i _ ↦ nonempty i))

/-- A countable basis for the unit interval. -/
noncomputable def basis : ℕ → Set Site := (TopologicalSpace.exists_seq_basis Site).choose

private theorem hb : IsTopologicalBasis (range basis) :=
  (TopologicalSpace.exists_seq_basis Site).choose_spec

/-- A basic refinement indexed by `j`, with the original basic set as a fallback. -/
noncomputable def slot (i j : ℕ) : Set Site := by
  classical exact if (basis j).Nonempty ∧ basis j ⊆ basis i then basis j else basis i

private theorem slot_open (i j : ℕ) : IsOpen (slot i j) := by
  unfold slot
  split <;> exact hb.isOpen (mem_range_self _)

private theorem slot_subset (i j : ℕ) : slot i j ⊆ basis i := by
  unfold slot
  split
  · exact ‹_ ∧ _›.2
  · rfl

private theorem slot_nonempty (i j : ℕ) (h : (basis i).Nonempty) : (slot i j).Nonempty := by
  unfold slot
  split
  · exact ‹_ ∧ _›.1
  · exact h

/-- The open dense union of the selected basic refinements. -/
noncomputable def level (a : ℕ → ℕ) : Set Site := ⋃ i, slot i (a i)

private theorem level_open (a : ℕ → ℕ) : IsOpen (level a) := isOpen_iUnion fun _ ↦ slot_open _ _

private theorem level_dense (a : ℕ → ℕ) : Dense (level a) := by
  rw [dense_iff_inter_open]
  intro U hU
  rintro ⟨x, hx⟩
  obtain ⟨_, ⟨i, rfl⟩, hi, his⟩ := hb.exists_subset_of_mem_open hx hU
  obtain ⟨y, hy⟩ := slot_nonempty i (a i) ⟨x, hi⟩
  exact ⟨y, his (slot_subset _ _ hy), mem_iUnion.mpr ⟨i, hy⟩⟩

private theorem level_refines {U : Set Site} (ho : IsOpen U) (hd : Dense U) :
    ∃ a, level a ⊆ U := by
  classical
  have ex (i) : ∃ j, slot i j ⊆ U := by
    by_cases hi : (basis i).Nonempty
    · have hi' := hb.isOpen (mem_range_self i)
      obtain ⟨x, hix, hxu⟩ := hd.inter_open_nonempty _ hi' hi
      obtain ⟨_, ⟨j, rfl⟩, hj, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ basis i ∩ U from ⟨hix, hxu⟩) (hi'.inter ho)
      refine ⟨j, ?_⟩
      rw [slot, ite_eq_left ⟨⟨x, hj⟩, hs.trans inter_subset_left⟩]
      exact hs.trans inter_subset_right
    · exact ⟨i, fun _ h ↦ (hi ⟨_, slot_subset _ _ h⟩).elim⟩
  choose a ha using ex
  exact ⟨a, iUnion_subset ha⟩

/-- Each parameter codes an intersection of dense open sets. -/
noncomputable def row (a : Code) : Set Site := ⋂ n, level (a n)

/-- Every coded set is residual in the interval. -/
theorem row_residual (a : Code) : row a ∈ residual Site :=
  (countable_iInter_mem).mpr fun n ↦ residual_of_dense_open (level_open _) (level_dense (a n))

/-- Every meagre set is disjoint from some coded set. -/
theorem row_refines {S : Set Site} (hm : IsMeagre S) : ∃ a : Code, row a ⊆ Sᶜ := by
  obtain ⟨T, hT, hd, hct, hs⟩ := mem_residual_iff.mp hm
  classical
  by_cases hne : T.Nonempty
  · obtain ⟨v, rfl⟩ := hct.exists_eq_range hne
    choose a ha using fun i : ℕ ↦ level_refines (hT (v i) (mem_range_self i))
      (hd (v i) (mem_range_self i))
    refine ⟨a, fun x hx ↦ hs ?_⟩
    rw [sInter_range, mem_iInter]
    exact fun i ↦ ha i ((mem_iInter.mp hx) i)
  · have he : T = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    exact ⟨0, fun x _ ↦ hs (by simp [he])⟩

/-- Membership in a coded set is jointly Borel. -/
theorem row_measurable : MeasurableSet {p : Code × Site | p.2 ∈ row p.1} := by
  have E : {p : Code × Site | p.2 ∈ row p.1} =
      ⋂ n : ℕ, ⋃ i : ℕ, ⋃ j : ℕ, {p : Code × Site | p.1 n i = j} ∩
        {p : Code × Site | p.2 ∈ slot i j} := by
    ext p
    simp [row, level]
  rw [E]
  refine MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun i ↦ MeasurableSet.iUnion fun j ↦ ?_
  have H : Measurable (fun p : Code × Site ↦ p.1 n i) :=
    (measurable_pi_apply i).comp ((measurable_pi_apply n).comp measurable_fst)
  exact (H (measurableSet_singleton j)).inter (measurable_snd (slot_open i j).measurableSet)

end TopologyByExample.OpenProblems.Solutions.MauldinMatching
