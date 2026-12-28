/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapInterval
import Mathlib.Tactic

/-!
# Failure of the interval formula for weak transfinite binary dimension

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {Y : Type} [TopologicalSpace Y]

/-- Index a closed pair by the two ordinals. -/
def pair (A : Bool → Set Y) : Fin 2 → Set Y := ![A false,A true]

omit [TopologicalSpace Y] in
/-- Reindexing preserves distinctness. -/
theorem pair_inj : Function.Injective (pair (Y := Y)) := by
  intro A B h
  funext i
  cases i
  · exact congrFun h 0
  · exact congrFun h 1

private theorem expansion_sides {A : Bool → Set Y} (ha : Good A) {O : Set Y → Set Y}
    (ho : ∀ V ∈ range (pair A), IsOpen (O V) ∧ V ⊆ O V)
    (hd : (range (pair A)).PairwiseDisjoint O) :
    ∃ P Q : Set Y, Sides A P Q ∧ (⋃ V ∈ range (pair A), O V) ⊆ P ∪ Q := by
  by_cases h : A false = A true
  · have hz : A true = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx ↦
      disjoint_left.mp ha.2.2 (show x ∈ A false from h.symm ▸ hx) hx
    exact ⟨univ,∅,by simp [Sides,hz],by simp⟩
  have h₀ : A false ∈ range (pair A) := ⟨0,rfl⟩
  have h₁ : A true ∈ range (pair A) := ⟨1,rfl⟩
  have he := hd h₀ h₁ h
  refine ⟨O (A false),O (A true),⟨(ho _ h₀).1,(ho _ h₁).1,he,
    he.mono_right (ho _ h₁).2,he.symm.mono_right (ho _ h₀).2⟩,?_⟩
  intro x hx
  obtain ⟨V,⟨i,rfl⟩,hi⟩ := mem_iUnion₂.mp hx
  fin_cases i
  · exact .inl hi
  · exact .inr hi

/-- The same obstruction gives weak binary rank above ω + 2. -/
theorem Challenge.weak (h : Challenge Y) : ¬ TransfiniteDimWmLe 2 (ω + 1 + 1) Y := by
  apply h.high pair pair_inj
  intro n A hg hh
  refine ⟨finite_range _,range_nonempty _,?_,?_,?_⟩
  · rintro _ ⟨i,rfl⟩
    constructor
    · intro j
      fin_cases j
      · exact (hg i).1
      · exact (hg i).2.1
    · intro j k hj
      fin_cases j <;> fin_cases k
      · exact (hj rfl).elim
      · exact (hg i).2.2
      · exact (hg i).2.2.symm
      · exact (hj rfl).elim
  · exact ⟨rangeFactorization (pair ∘ A) (.inl 0),range_nonempty _⟩
  · rintro ⟨O,ho,he⟩
    let d := rangeFactorization (pair ∘ A)
    choose U V hs ht using fun i ↦ expansion_sides (hg i) (ho (d i)).1 (ho (d i)).2
    refine hh ⟨U,V,hs,fun y ↦ ?_⟩
    obtain ⟨r,hr⟩ := iUnion_eq_univ_iff.mp he y
    obtain ⟨i,rfl⟩ := rangeFactorization_surjective (f := pair ∘ A) r
    exact ⟨i,ht i hr⟩

/-- The interval product formula fails for weak binary dimension. -/
theorem op4462 : ¬ FedorchukTransfiniteDimWmProductInterval := by
  intro h
  obtain ⟨X,t,hn,hc,hm,hs,ht⟩ := compactum
  let _ := metrizableSpaceMetric X
  obtain ⟨α,ha,hd,hmin⟩ := least_rank (R := fun β ↦ TransfiniteDimWmLe 2 β X) (Gap.weak_two hs)
  obtain ⟨r,hr,hp⟩ := (h 2 le_rfl X α hn hc hm hd hmin).1
  exact ht.weak ⟨r,hr.trans (add_le_add_left ha 1),hp⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
