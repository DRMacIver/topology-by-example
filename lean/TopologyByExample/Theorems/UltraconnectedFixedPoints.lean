/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FullNormality
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Fixed points and countable dispersion in ultraconnected spaces

If there is no point in every singleton closure, well-order the space and recursively
choose a common specialization of the current point and all earlier choices when possible.
The first choice whose closure misses a given point defines a continuous fixed-point-free
map. A countable dispersion set gives a different covering conclusion by providing a
countable family of compact sets of generalizations.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.UltraconnectedSpace

variable {X : Type*} [TopologicalSpace X] [UltraconnectedSpace X]

/-- A point in every singleton closure exists under the fixed-point hypothesis. -/
theorem exists_common_specialization [FixedPointProperty X] : ∃ z : X, ∀ x, x ⤳ z := by
  classical
  by_contra hn
  push Not at hn
  let r : X → X → Prop := WellOrderingRel
  have hwf : WellFounded r := (inferInstance : IsWellOrder X WellOrderingRel).wf
  let pick : ∀ x, (∀ y, r y x → X) → X := fun x prev ↦
    if h : ∃ z, x ⤳ z ∧ ∀ y hy, prev y hy ⤳ z then h.choose else x
  let p : X → X := hwf.fix pick
  have hp (x : X) : x ⤳ p x := by
    rw [show p x = pick x (fun y _ ↦ p y) from hwf.fix_eq pick x]
    unfold pick
    split
    · exact (Exists.choose_spec ‹∃ z, x ⤳ z ∧ ∀ y, r y x → p y ⤳ z›).1
    · exact specializes_refl _
  let bad (z : X) : Set X := {x | ¬p x ⤳ z}
  have hab (z : X) : (bad z).Nonempty := by
    obtain ⟨x, hx⟩ := hn z
    exact ⟨x, fun h ↦ hx ((hp x).trans h)⟩
  let i (z : X) := hwf.min (bad z) (hab z)
  have miss (z : X) : ¬p (i z) ⤳ z := hwf.min_mem (bad z) (hab z)
  have earlier (z y : X) (hy : r y (i z)) : p y ⤳ p (i z) := by
    obtain ⟨u, hu, hzu⟩ := closure_inter_closure_nonempty (i z) z
    have possible : ∃ t, i z ⤳ t ∧ ∀ j, r j (i z) → p j ⤳ t := by
      refine ⟨u, specializes_iff_mem_closure.mpr hu, fun j hj ↦ ?_⟩
      have h : p j ⤳ z := by
        by_contra hbad
        exact hwf.not_lt_min (bad z) (x := j) hbad hj
      exact h.trans (specializes_iff_mem_closure.mpr hzu)
    rw [show p (i z) = pick (i z) (fun y _ ↦ p y) from hwf.fix_eq pick (i z)]
    unfold pick
    rw [dite_eq_left possible]
    exact possible.choose_spec.2 y hy
  have cont : Continuous (fun z ↦ p (i z)) := by
    refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    refine ⟨(closure {p (i z)})ᶜ, ?_, isClosed_closure.isOpen_compl,
      fun h ↦ miss z (specializes_iff_mem_closure.mpr h)⟩
    intro w hw
    change p (i w) ∈ U
    rcases trichotomous_of WellOrderingRel (i w) (i z) with h | h | h
    · exact (earlier z _ h).mem_open hU hz
    · rw [h]
      exact hz
    · exact (hwf.not_lt_min (bad w) (x := i z)
        (fun hs ↦ hw (specializes_iff_mem_closure.mp hs)) h).elim
  obtain ⟨z, hz⟩ := FixedPointProperty.out _ cont
  apply miss z
  rw [show p (i z) = z from hz]

omit [UltraconnectedSpace X] in
private theorem compact_generalizations (d : X) :
    IsCompact {x : X | x ⤳ d} := by
  simpa only [saturation_singleton_eq, SpecLE, specializes_iff_mem_closure] using
    isCompact_saturation_singleton d

/-- A point of every singleton closure belongs to no proper open set. -/
theorem compact_of_fixedPointProperty [FixedPointProperty X] : CompactSpace X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  exact ⟨(show {x | x ⤳ z} = univ from eq_univ_of_forall hz) ▸ compact_generalizations z⟩

/-- An ultraconnected space with the fixed-point property is contractible: it contracts onto a
point lying in every singleton closure. -/
theorem contractibleSpace_of_fixedPointProperty [FixedPointProperty X] : ContractibleSpace X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  exact SpecializationContractions.contractible_of_extremum z (.inl hz)

/-- A countable dispersion set in an ultraconnected space implies σ-compactness. -/
theorem sigmaCompact_of_countableDispersion [HasCountableDispersionSet X] :
    SigmaCompactSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  by_cases hall : ∀ x : X, ∃ d ∈ D, x ⤳ d
  · have he : (⋃ d ∈ D, {x | x ⤳ d}) = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨d, hdD, hxd⟩ := hall x
      exact mem_iUnion₂.mpr ⟨d, hdD, hxd⟩
    apply isSigmaCompact_univ_iff.mp
    rw [← he]
    exact isSigmaCompact_biUnion hc (fun d _ ↦ (compact_generalizations d).isSigmaCompact)
  push Not at hall
  obtain ⟨x, hx⟩ := hall
  have hcl : closure ({x} : Set X) ⊆ Dᶜ :=
    fun z hz hD ↦ hx z hD (specializes_iff_mem_closure.mpr hz)
  have hs := hd _ hcl isPreconnected_singleton.closure
  have htop (y : X) : y ⤳ x := by
    obtain ⟨z, hz, hy⟩ := closure_inter_closure_nonempty x y
    have hzx : z = x := hs hz (subset_closure rfl)
    exact specializes_iff_mem_closure.mpr (hzx ▸ hy)
  have he : {y | y ⤳ x} = univ := eq_univ_of_forall htop
  exact isSigmaCompact_univ_iff.mp (he ▸ (compact_generalizations x).isSigmaCompact)

/-- Every open cover contains the entire space as a member, giving a point-star refinement. -/
theorem fullyT4_of_fixedPointProperty [FixedPointProperty X] : FullyT4Space X := by
  obtain ⟨z, hz⟩ := exists_common_specialization (X := X)
  refine ⟨fun U hU he ↦ ?_⟩
  obtain ⟨V, hV, hzV⟩ := mem_sUnion.mp (he.symm ▸ mem_univ z : z ∈ ⋃₀ U)
  exact ⟨U, hU, he, fun _ ↦ ⟨V, hV, fun _ _ _ x _ ↦ (hz x).mem_open (hU V hV) hzV⟩⟩

/-- In a countably compact ultraconnected space every sequence has a common specialization. -/
theorem seqCompact_of_countablyCompact [CountablyCompactSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  have finite_case (t : Finset ℕ) : ∃ z, ∀ i ∈ t, u i ⤳ z := by
    induction t using Finset.induction_on with
    | empty => exact ⟨u 0, by simp⟩
    | @insert a t _ ih =>
      obtain ⟨x, hx⟩ := ih
      obtain ⟨z, ha, hz⟩ := exists_specializes (u a) x
      refine ⟨z, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact ha
      · exact (hx i hi).trans hz
  have h : ∃ z, ∀ i, u i ⤳ z := by
    by_contra! hn
    let U (i : ℕ) := (closure ({u i} : Set X))ᶜ
    have hcov : univ ⊆ ⋃ i, U i := by
      intro z _
      obtain ⟨i, hi⟩ := hn z
      exact mem_iUnion.mpr ⟨i, fun hz ↦ hi (specializes_iff_mem_closure.mpr hz)⟩
    obtain ⟨t, ht⟩ := isCountablyCompact_iff_countable_open_cover.mp
      CountablyCompactSpace.isCountablyCompact_univ U
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨z, hz⟩ := finite_case t
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (ht (mem_univ z))
    exact hzi (specializes_iff_mem_closure.mp (hz i hi))
  obtain ⟨z, hz⟩ := h
  exact ⟨z, mem_univ _, id, strictMono_id, tendsto_def.mpr fun V hU ↦
    univ_mem' fun i ↦ show u i ∈ V from mem_of_mem_nhds ((hz i).nhds_le_nhds hU)⟩

end TopologyByExample.UltraconnectedSpace
