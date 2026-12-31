/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.StarCovering

/-!
# A continuum of limits on a common discrete set

A discrete set larger than the continuum has continuum many limit points
with the cofinite neighbourhood filter. This keeps the limits closed
discrete while allowing one point to meet any prescribed neighbourhood
at each limit simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.SharedCofiniteCore

/-- Isolated points and limits, indexed by the power set and the reals respectively. -/
inductive Space
  | isolated (i : Set ℝ)
  | limit (r : ℝ)

open Space

/-- Every neighbourhood of a limit contains all but finitely many isolated points. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ r, limit r ∈ U → isolated ⁻¹' U ∈ cofinite
  isOpen_univ _ _ := by simp
  isOpen_inter _ _ h k r hr := inter_mem (h r hr.1) (k r hr.2)
  isOpen_sUnion _ h r hr := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hr
    exact mem_of_superset (h _ hU r hx) (preimage_mono (subset_sUnion_of_mem hU))

/-- Both layers are inhabited. -/
theorem nontrivial : Nontrivial Space :=
  ⟨isolated ∅, limit 0, by simp⟩

/-- Deleting a single point leaves a cofinite trace on the discrete layer. -/
theorem t1 : T1Space Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro r _
  rw [preimage_compl]
  have hi : Function.Injective isolated := fun _ _ e ↦ Space.isolated.inj e
  exact ((finite_singleton x).preimage hi.injOn).compl_mem_cofinite

private theorem closed_limits {D : Set Space} (hD : D ⊆ range limit) : IsClosed D := by
  apply isOpen_compl_iff.mp
  intro r _
  apply mem_of_superset univ_mem
  intro i _ hi
  obtain ⟨_, he⟩ := hD hi
  cases he

/-- The whole upper layer is closed discrete of cardinality continuum. -/
theorem closedDiscreteContinuum :
    ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  refine ⟨range limit, closed_limits Subset.rfl, ?_, ?_⟩
  · exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun D hd ↦
      ⟨D, closed_limits hd, inter_eq_left.mpr hd⟩
  · have hl : Function.Injective limit := fun _ _ e ↦ Space.limit.inj e
    simpa only [lift_uzero, mk_real] using (mk_range_eq_of_injective hl).ge

/-- From a cover choose one set per limit, a point common to all those sets
and the finitely many isolated points missed by the first set. -/
theorem stronglyStarCompact : StarCover.StronglyStarCompact Space := by
  intro 𝒰 ho hc
  choose U hU hlim using fun r ↦ StarCover.covered hc (limit r)
  let E r := (isolated ⁻¹' U r)ᶜ
  have hf (r) : (E r).Finite := mem_cofinite.mp (ho _ (hU r) r (hlim r))
  have hsmall : #(⋃ r, E r) ≤ 𝔠 := by
    refine (mk_iUnion_le E).trans ?_
    have h : (⨆ r, #(E r)) ≤ ℵ₀ := ciSup_le fun r ↦ (hf r).countable.le_aleph0
    exact (mul_le_mul' mk_real.le h).trans_eq continuum_mul_aleph0
  have he : (⋃ r, E r) ≠ univ := by
    intro h
    rw [h, mk_univ, mk_set, mk_real] at hsmall
    exact (cantor 𝔠).not_ge hsmall
  obtain ⟨z, hz⟩ := nonempty_compl.mpr he
  have hz' (r) : isolated z ∈ U r :=
    Classical.byContradiction fun hn ↦ hz (mem_iUnion.mpr ⟨r, hn⟩)
  let A := insert (isolated z) (isolated '' E 0)
  refine ⟨A, ((hf 0).image isolated).insert _, eq_univ_of_forall ?_⟩
  have hstar (r) : U r ⊆ StarCover.star A 𝒰 := fun _ h ↦
    StarCover.mem_star.mpr ⟨_, hU r, h, isolated z, mem_insert _ _, hz' r⟩
  rintro (i | r)
  · by_cases hi : isolated i ∈ U 0
    · exact hstar 0 hi
    apply StarCover.closure_subset_star ho hc
    exact subset_closure (mem_insert_of_mem _ ⟨i, hi, rfl⟩)
  · exact hstar r (hlim r)

end TopologyByExample.SharedCofiniteCore
