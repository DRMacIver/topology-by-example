/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PotentialStep

/-!
# Countable stages of a Boolean lift

A stage records a countable algebra satisfying both invariants. Each
requirement asks for a subgroup element and a separation test. If the
requested element already occurs as a cut, some other subgroup element
is still missing, so a fresh potential can meet the test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

/-- A countable algebra ready for extension. -/
abbrev Stage := {B : Set Potential // Good B ∧ B.Countable}

/-- A target cut and two labelled endpoints. -/
abbrev Requirement := ↥(subgroup : Set Bits) × Point × Point

/-- The two requirements at a given step. -/
def Meets (B : Set Potential) (d : Requirement) : Prop :=
  d.1.val ∈ cut '' B ∧ ∃ f ∈ B, d.2.1.1 ≠ d.2.2.1 → f d.2.1 ≠ f d.2.2

theorem missing (B : Stage) (g : (subgroup : Set Bits)) :
    ∃ h ∈ subgroup, h ∉ cut '' B.val ∧ (g.val ∈ cut '' B.val ∨ g.val = h) := by
  by_cases hg : g.val ∈ cut '' B.val
  · have hn : ¬ (subgroup : Set Bits) ⊆ cut '' B.val :=
      fun hs ↦ subgroup_uncountable ((B.property.2.image cut).mono hs)
    obtain ⟨h, hh, hx⟩ := not_subset.mp hn
    exact ⟨h, hh, hx, .inl hg⟩
  exact ⟨g.val, g.property, hg, .inr rfl⟩

theorem exists_step (B : Stage) (d : Requirement) : ∃ D : Stage, B.val ⊆ D.val ∧ Meets D.val d := by
  obtain ⟨h, hs, hn, ht⟩ := missing B d.1
  have hg := B.property.1
  obtain ⟨f, hf, he, hsep⟩ := exists_free hg B.property.2 h d.2.1 d.2.2
  have hD := good_adjoin hg hf (he.symm ▸ hs) (he.symm ▸ hn)
  have hsub := subset_adjoin hg.toBinaryAlgebra f
  have hm := mem_adjoin hg.toBinaryAlgebra f
  refine ⟨⟨_, hD, countable_adjoin B.property.2 f⟩, hsub, ?_, f, hm, hsep⟩
  rcases ht with ht | ht
  · exact image_mono hsub ht
  exact ⟨f, hm, he.trans ht.symm⟩

variable {ι : Type*} [LinearOrder ι] {B : ι → Stage}

/-- A chain of stages, including its initial constant algebra if empty. -/
def collect (B : ι → Stage) : Set Potential := constants ∪ ⋃ i, (B i).val

omit [LinearOrder ι] in
theorem subset_collect (B : ι → Stage) (i : ι) : (B i).val ⊆ collect B :=
  fun _ h ↦ .inr (mem_iUnion.mpr ⟨i, h⟩)

theorem collect_good (hm : Monotone fun i ↦ (B i).val) : Good (collect B) := by
  by_cases he : Nonempty ι
  · obtain ⟨j⟩ := he
    have heq : collect B = ⋃ i, (B i).val := union_eq_right.mpr
      ((constants_subset (B j).property.1.toBinaryAlgebra).trans
        (subset_iUnion (fun i ↦ (B i).val) j))
    rw [heq]
    refine ⟨⟨fun c ↦ mem_iUnion.mpr ⟨j, (B j).property.1.const_mem c⟩, ?_, ?_⟩, ?_, ?_⟩
    · intro a b ha hb
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      obtain ⟨k, hk⟩ := mem_iUnion.mp hb
      exact mem_iUnion.mpr ⟨max i k, (B _).property.1.add_mem (hm (le_max_left i k) hi)
        (hm (le_max_right i k) hk)⟩
    · intro a b ha hb
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      obtain ⟨k, hk⟩ := mem_iUnion.mp hb
      exact mem_iUnion.mpr ⟨max i k, (B _).property.1.mul_mem (hm (le_max_left i k) hi)
        (hm (le_max_right i k) hk)⟩
    · intro a ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact (B i).property.1.kernel hi
    · intro a ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact (B i).property.1.pure hi
  · have := not_nonempty_iff.mp he
    simpa [collect] using constants_good

omit [LinearOrder ι] in
theorem collect_countable [Countable ι] (B : ι → Stage) : (collect B).Countable :=
  (countable_range _).union (countable_iUnion fun i ↦ (B i).property.2)

end Lift

end TopologyByExample.ConnectedCuts.Boolean
