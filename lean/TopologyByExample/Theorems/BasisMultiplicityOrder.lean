/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# Specialization in spaces with point-finite bases

The number of basic open neighbourhoods strictly increases along strict
comparisons. A directed subset with an upper bound therefore has a greatest
element, so the Alexandrov topology coincides with the Scott topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HasPointFiniteBase

variable {X : Type*} [TopologicalSpace X]

/-- Point-finiteness yields a natural-number rank that strictly increases along
strict comparisons in the specialization preorder. -/
theorem exists_rank (h : HasPointFiniteBase X) :
    ∃ r : X → ℕ, ∀ x y, SpecLE x y → r x ≤ r y ∧ (r y ≤ r x → SpecLE y x) := by
  obtain ⟨B, hb, hf⟩ := h
  let N (x : X) := {U ∈ B | x ∈ U}
  refine ⟨fun x ↦ (N x).ncard, fun x y hxy ↦ ?_⟩
  have hs : N x ⊆ N y :=
    fun U hu ↦ ⟨hu.1, specLE_iff_forall_isOpen.mp hxy U (hb.isOpen hu.1) hu.2⟩
  refine ⟨ncard_le_ncard hs (hf y), fun hr ↦ ?_⟩
  have he := eq_of_subset_of_ncard_le hs hr (hf y)
  apply specLE_iff_forall_isOpen.mpr
  intro U ho hy
  obtain ⟨V, hv, hyv, hsub⟩ := hb.exists_subset_of_mem_open hy ho
  have hx : V ∈ N x := he.symm ▸ (show V ∈ N y from ⟨hv, hyv⟩)
  exact hsub hx.2

/-- A directed subset with any upper bound has a greatest element. -/
theorem greatest_of_bounded (h : HasPointFiniteBase X) {D : Set X} (hne : D.Nonempty)
    (hd : DirectedOn SpecLE D) {s : X} (hs : ∀ d ∈ D, SpecLE d s) :
    ∃ m ∈ D, ∀ d ∈ D, SpecLE d m := by
  obtain ⟨r, hr⟩ := h.exists_rank
  have hf : (r '' D).Finite := (finite_Iic (r s)).subset
    (image_subset_iff.mpr fun d hd ↦ (hr d s (hs d hd)).1)
  obtain ⟨m, hm, hu⟩ := hf.exists_maximalFor' r D hne
  refine ⟨m, hm, fun d hd' ↦ ?_⟩
  obtain ⟨z, hz, hmz, hdz⟩ := hd m hm d hd'
  exact hdz.trans ((hr m z hmz).2 (hu hz (hr m z hmz).1))

/-- The topology of a space with a point-finite basis is the Scott topology. -/
theorem scott (h : HasPointFiniteBase X) : ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    have := h.alexandrov
    constructor
    · refine fun hu ↦ ⟨IsOpen.isSaturated hu, fun D hne hd s hs hsu ↦ ?_⟩
      obtain ⟨m, hm, hdm⟩ := h.greatest_of_bounded hne hd hs.1
      exact ⟨m, hm, specLE_iff_forall_isOpen.mp (hs.2 m hdm) U hu hsu⟩
    intro hU
    rw [← hU.1]
    exact isOpen_sInter fun _ hw ↦ hw.1

/-- A homeomorphism cannot move a point strictly upwards, since its inverse
would yield an infinite decreasing sequence of ranks. -/
theorem comparable_orbits (h : HasPointFiniteBase X) (e : X ≃ₜ X) (x : X)
    (hx : e x ⤳ x) : x ⤳ e x := by
  obtain ⟨r, hr⟩ := h.exists_rank
  suffices ∀ (n : ℕ) (y : X), r y ≤ n → SpecLE y (e y) → SpecLE (e y) y from
    specLE_iff_specializes.mp (this _ x le_rfl (specLE_iff_specializes.mpr hx))
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro y hy he
    let z := e.symm y
    have hez : e z = y := e.apply_symm_apply y
    have hz := he.map e.symm.continuous
    rw [Homeomorph.symm_apply_apply] at hz
    by_cases hle : r y ≤ r z
    · have hs := ((hr z y hz).2 hle).map e.continuous
      rwa [hez] at hs
    have hs := (ih (r z) ((lt_of_not_ge hle).trans_le hy) z le_rfl
      (hez.symm ▸ hz : SpecLE z (e z))).map e.continuous
    rwa [hez] at hs

end TopologyByExample.HasPointFiniteBase
