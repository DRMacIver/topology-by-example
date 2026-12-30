/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.StarCovering

/-!
# Three levels with cocountable neighbourhoods

The lowest level bounds density. The middle level provides a common
point in continuum many prescribed neighbourhoods at the upper level,
which itself forms a large closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.CocountableThreeLevels

/-- Two copies of the reals surrounding a copy of their power set. -/
inductive Space
  | low (x : ℝ)
  | middle (i : Set ℝ)
  | high (r : ℝ)

open Space

/-- At every point the neighbourhoods omit at most countably many points
of each lower level. -/
instance : TopologicalSpace Space where
  IsOpen U :=
    (∀ i, middle i ∈ U → low ⁻¹' U ∈ cocountable) ∧
    (∀ r, high r ∈ U → low ⁻¹' U ∈ cocountable ∧ middle ⁻¹' U ∈ cocountable)
  isOpen_univ := by simp
  isOpen_inter _ _ h k :=
    ⟨fun i hi ↦ inter_mem (h.1 i hi.1) (k.1 i hi.2), fun r hr ↦
      ⟨inter_mem (h.2 r hr.1).1 (k.2 r hr.2).1, inter_mem (h.2 r hr.1).2 (k.2 r hr.2).2⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · intro i hi
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hi
      exact mem_of_superset ((h _ hU).1 i hx) (preimage_mono (subset_sUnion_of_mem hU))
    · intro r hr
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hr
      obtain ⟨hL, hM⟩ := (h _ hU).2 r hx
      exact ⟨mem_of_superset hL (preimage_mono (subset_sUnion_of_mem hU)),
        mem_of_superset hM (preimage_mono (subset_sUnion_of_mem hU))⟩

/-- The space contains points on distinct levels. -/
theorem nontrivial : Nontrivial Space :=
  ⟨low 0, high 0, by simp⟩

private theorem closed_of_traces {D : Set Space} (hl : (low ⁻¹' D).Countable)
    (hm : (middle ⁻¹' D).Countable) : IsClosed D := by
  apply isOpen_compl_iff.mp
  have hL : low ⁻¹' Dᶜ ∈ cocountable := by
    simpa only [mem_cocountable, preimage_compl, compl_compl] using hl
  have hM : middle ⁻¹' Dᶜ ∈ cocountable := by
    simpa only [mem_cocountable, preimage_compl, compl_compl] using hm
  exact ⟨fun _ _ ↦ hL, fun _ _ ↦ ⟨hL, hM⟩⟩

/-- Countable sets have countable traces. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  have hl : Function.Injective low := fun _ _ e ↦ Space.low.inj e
  have hm : Function.Injective middle := fun _ _ e ↦ Space.middle.inj e
  exact ⟨fun _ hd ↦ closed_of_traces (hd.preimage hl) (hd.preimage hm)⟩

/-- The high level is closed discrete of cardinality continuum. -/
theorem closedDiscreteContinuum :
    ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  have h (D : Set Space) (hd : D ⊆ range high) : IsClosed D := by
    apply closed_of_traces
    · apply countable_empty.mono
      intro x hx
      obtain ⟨_, he⟩ := hd hx
      cases he
    · apply countable_empty.mono
      intro x hx
      obtain ⟨_, he⟩ := hd hx
      cases he
  refine ⟨range high, h _ Subset.rfl, ?_, ?_⟩
  · exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun D hd ↦
      ⟨D, h _ hd, inter_eq_left.mpr hd⟩
  · have hh : Function.Injective high := fun _ _ e ↦ Space.high.inj e
    simpa only [lift_uzero, mk_real] using (mk_range_eq_of_injective hh).ge

/-- Every nonempty open set meets the lowest level. -/
theorem densityAtMostContinuum : Cardinals.density Space ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨range low, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨x, hx⟩
    have h (hl : low ⁻¹' U ∈ cocountable) : (U ∩ range low).Nonempty := by
      have he : (low ⁻¹' U)ᶜ ≠ univ := by
        intro e
        have hc := mem_cocountable.mp hl
        rw [e, countable_univ_iff] at hc
        exact not_countable hc
      obtain ⟨y, hy⟩ := nonempty_compl.mpr he
      exact ⟨low y, not_not.mp hy, mem_range_self _⟩
    cases x with
    | low r => exact ⟨low r, hx, mem_range_self _⟩
    | middle i => exact h (hU.1 i hx)
    | high r => exact h (hU.2 r hx).1
  · simpa only [mk_real] using (mk_range_le (f := low))

/-- One middle point suffices for all upper points. Add countably many
lower points missed by a fixed member at the top. -/
theorem stronglyStarLindelof : StarCover.StronglyStarLindelof Space := by
  intro 𝒰 ho hc
  choose U hU hhigh using fun r ↦ StarCover.covered hc (high r)
  let E r := (middle ⁻¹' U r)ᶜ
  have hm (r) : (E r).Countable := mem_cocountable.mp ((ho _ (hU r)).2 r (hhigh r)).2
  have hl : ((low ⁻¹' U 0)ᶜ).Countable := mem_cocountable.mp ((ho _ (hU 0)).2 0 (hhigh 0)).1
  have hsmall : #(⋃ r, E r) ≤ 𝔠 := by
    refine (mk_iUnion_le E).trans ?_
    have h : (⨆ r, #(E r)) ≤ ℵ₀ := ciSup_le fun r ↦ (hm r).le_aleph0
    exact (mul_le_mul' mk_real.le h).trans_eq continuum_mul_aleph0
  have he : (⋃ r, E r) ≠ univ := by
    intro h
    rw [h, mk_univ, mk_set, mk_real] at hsmall
    exact (cantor 𝔠).not_ge hsmall
  obtain ⟨z, hz⟩ := nonempty_compl.mpr he
  have hz' (r) : middle z ∈ U r :=
    Classical.byContradiction fun hn ↦ hz (mem_iUnion.mpr ⟨r, hn⟩)
  let A := insert (middle z) (low '' (low ⁻¹' U 0)ᶜ ∪ middle '' E 0)
  refine ⟨A, ((hl.image low).union ((hm 0).image middle)).insert _, eq_univ_of_forall ?_⟩
  have hstar (r) : U r ⊆ StarCover.star A 𝒰 := fun _ h ↦
    StarCover.mem_star.mpr ⟨_, hU r, h, middle z, mem_insert _ _, hz' r⟩
  rintro (r | i | r)
  · by_cases h : low r ∈ U 0
    · exact hstar 0 h
    apply StarCover.closure_subset_star ho hc
    exact subset_closure (mem_insert_of_mem _ (Or.inl ⟨r, h, rfl⟩))
  · by_cases h : middle i ∈ U 0
    · exact hstar 0 h
    apply StarCover.closure_subset_star ho hc
    exact subset_closure (mem_insert_of_mem _ (Or.inr ⟨i, h, rfl⟩))
  · exact hstar r (hhigh r)

end TopologyByExample.CocountableThreeLevels
