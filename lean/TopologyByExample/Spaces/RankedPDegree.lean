/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin049

/-!
# Indexed covers and the Lindelöf degree

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- A cardinal bound on subcovers of indexed open covers. -/
def CoverBound (Y : Type) [TopologicalSpace Y] (κ : Cardinal.{0}) : Prop :=
  ∀ ⦃ι : Type⦄ (U : ι → Set Y), (∀ i, IsOpen (U i)) → (∀ y, ∃ i, y ∈ U i) →
    ∃ C : Set ι, #C ≤ κ ∧ ∀ y, ∃ i ∈ C, y ∈ U i

theorem coverBound_iff : CoverBound X κ ↔ topLindelofDegree X ≤ κ := by
  constructor
  · intro h
    apply csInf_le (OrderBot.bddBelow _)
    intro U ho hc
    have hcov (x : X) : ∃ i : U, x ∈ i.val := by
      obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
      exact ⟨⟨V, hv⟩, hx⟩
    obtain ⟨C, hs, ht⟩ := h Subtype.val (fun i ↦ ho _ i.property) hcov
    refine ⟨Subtype.val '' C, fun _ ⟨i, _, he⟩ ↦ he ▸ i.property, mk_image_le.trans hs, ?_⟩
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi, hix⟩ := ht x
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hix⟩
  intro h ι U ho hc
  obtain ⟨V, hv, hs, ht⟩ :=
    Solutions.TbeOp0521.exists_subcover_le_topLindelofDegree (range U)
      (fun _ ⟨i, he⟩ ↦ he ▸ ho i) (by simpa [sUnion_range, eq_univ_iff_forall] using hc)
  choose f hf using fun i : V ↦ hv i.property
  refine ⟨range f, mk_range_le.trans (hs.trans h), fun x ↦ ?_⟩
  obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [ht]; trivial)
  exact ⟨_, mem_range_self ⟨W, hw⟩, (hf ⟨W, hw⟩).symm ▸ hx⟩

theorem isolation {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ D, y ∈ V → y = x := by
  by_cases hx : x ∈ D
  · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    have hmem : x ∈ V ∩ D := he.symm ▸ mem_singleton x
    exact ⟨V, hv, hmem.1, fun y hy hyv ↦
      mem_singleton_iff.mp (he ▸ (show y ∈ V ∩ D from ⟨hyv, hy⟩))⟩
  exact ⟨Dᶜ, hc.isOpen_compl, hx, fun y hy h ↦ (h hy).elim⟩

theorem CoverBound.discrete (h : CoverBound X κ) {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) : #D ≤ κ := by
  choose U ho hx hs using isolation hc hd
  obtain ⟨C, hb, ht⟩ := h U ho fun x ↦ ⟨x, hx x⟩
  refine (mk_le_mk_of_subset ?_).trans hb
  intro d hD
  obtain ⟨i, hi, hd'⟩ := ht d
  exact (hs i d hD hd').symm ▸ hi

end TopologyByExample.RankedP
