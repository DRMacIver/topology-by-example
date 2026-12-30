/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.FreeSets
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Separation

/-!
# Cardinality bounds from local countability and complete normality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A locally countable space of size above ℵ₁ has a discrete subset of
full size. No separation hypothesis is necessary. -/
theorem discrete_of_locally_countable [LocallyCountableSpace X] (hx : ℵ₁ < #X) :
    ∃ D : Set X, #D = #X ∧ IsDiscrete D := by
  choose U hu hc using LocallyCountableSpace.out (X := X)
  obtain ⟨D, hd, hf⟩ := free_set U aleph0_lt_aleph_one.le hx
    fun x ↦ (hc x).le_aleph0.trans_lt aleph0_lt_aleph_one
  refine ⟨D, hd, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_⟩
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp (hu x)
  refine ⟨V, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hxv, hx⟩)⟩
  exact fun y hy ↦ by_contra fun he ↦ hf hx hy.2 (Ne.symm he) (hv hy.1)

variable [LocallyCountableSpace X] [SeparableSpace X] [CompletelyNormalSpace X]

/-- Above ℵ₁, Jones's bound for discrete subsets applies to the cardinality
of the whole space. -/
theorem powerset_bound (hx : ℵ₁ < #X) : 2 ^ #X ≤ 𝔠 := by
  obtain ⟨D, hd, hf⟩ := discrete_of_locally_countable hx
  have := isDiscrete_iff_discreteTopology.mp hf
  rw [← hd]
  exact two_pow_mk_le_continuum_of_completelyNormalSpace

/-- The whole space has at most continuum many points. -/
theorem size_bound : #X ≤ 𝔠 := by
  rcases le_or_gt (#X) ℵ₁ with h | h
  · exact h.trans aleph_one_le_continuum
  exact (cantor _).le.trans (powerset_bound h)

/-- Failure of the continuum hypothesis makes the bound strict. -/
theorem strict_size_bound (h : ¬ continuum.{0} = ℵ₁) : #X < 𝔠 := by
  have hc : (𝔠 : Cardinal.{u}) ≠ ℵ₁ := fun he ↦ h (Cardinal.lift_injective.{u} (by
    rw [lift_continuum, lift_aleph, Ordinal.lift_one]
    exact he))
  rcases le_or_gt (#X) ℵ₁ with hx | hx
  · exact hx.trans_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm)
  exact (cantor _).trans_le (powerset_bound hx)

end TopologyByExample.Independence
