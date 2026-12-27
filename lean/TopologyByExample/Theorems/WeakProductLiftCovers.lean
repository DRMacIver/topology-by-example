/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverSteps

/-!
# Refining open covers by projection to finite faces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {U : Set (Set (Space b))} {F : Finset I}

/-- A property of indexed families of sets. -/
abbrev Condition (Y : Type) := ∀ {J : Type}, (J → Set Y) → Prop

/-- The finite faces allow open refinements with the specified property
after pulling back to the weak product. -/
def Liftable (b : ∀ i, X i) (P : Condition (Space b)) : Prop :=
  ∀ (F : Finset I) (W : Face X (F : Set I) → Set (Face X (F : Set I))),
    (∀ z, IsOpen (W z)) → (∀ z, z ∈ W z) →
    ∃ (J : Type) (V : J → Set (Face X (F : Set I))),
      (∀ j, IsOpen (V j)) ∧ (∀ z, ∃ j, z ∈ V j) ∧ (∀ j, ∃ z, V j ⊆ W z) ∧
        P (fun j ↦ project (b := b) F ⁻¹' V j)

omit [∀ i, TopologicalSpace (X i)] in
theorem remaining_lt {H : Finset I} {x : Space b} (h : F ⊆ H)
    (hx : ∃ i ∈ H, i ∉ F ∧ i ∈ supp x) : remaining H x < remaining F x := by
  obtain ⟨i, hi, hn, he⟩ := hx
  exact ncard_lt_ncard
    ⟨sdiff_subset_sdiff_right h, fun hs ↦ (hs ⟨he, hn⟩).2 hi⟩ (supp_finite x).sdiff

theorem lift_step [∀ i, T1Space (X i)] {P : Condition (Space b)}
    (h : Liftable b P) (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (F : Finset I) :
    ∃ s : Step b U F, P s.part := by
  choose u hu H hh W hw hz hm using box_trace (F := F) ho hc
  obtain ⟨J, V, hv, hvx, hr, hp⟩ := h F W hw hz
  choose f hf using hr
  let g (j : J) := {x : Space b | ∃ i ∈ H (f j), i ∉ F ∧ i ∈ supp x}
  have hg (j : J) : IsOpen (g j) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro x ⟨i, hi, hn, he⟩
    exact (preserve_support x).mono fun y hy ↦ ⟨i, hi, hn, hy he⟩
  exact ⟨{
    J := J
    part := fun j ↦ project (b := b) (F : Set I) ⁻¹' V j
    part_open := fun j ↦ (hv j).preimage (continuous_project (b := b) (F : Set I))
    covers := fun x ↦ hvx (project (b := b) F x)
    target := fun j ↦ u (f j)
    member := fun j ↦ hu _
    next := fun j ↦ H (f j)
    guard := g
    guard_open := hg
    misses := fun j x hx ↦ hm (f j) x (hf j hx)
    drop := fun j _ hx ↦ remaining_lt (hh (f j)) hx }, hp⟩

end Covers

end TopologyByExample.WeakProduct
