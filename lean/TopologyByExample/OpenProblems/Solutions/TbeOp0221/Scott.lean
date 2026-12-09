/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Bridge

/-!
# Order-theoretic sobriety for the catalogue's Scott topology

`ScottClosed` and `OrdIrred` are the order-theoretic forms of Scott-closed and irreducible
sets. A poset whose Scott-closed irreducible sets are all principal is sober in the catalogue's
sense; a Scott-closed irreducible set without a greatest element witnesses non-sobriety.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

variable {α : Type} [PartialOrder α]

/-- A Scott-closed set: a lower set closed under existing directed suprema. -/
def ScottClosed (S : Set α) : Prop := IsLowerSet S ∧ DirSupClosed S

/-- Order-theoretic irreducibility with respect to Scott-closed sets. -/
def OrdIrred (S : Set α) : Prop :=
  S.Nonempty ∧ ∀ F₁ F₂ : Set α, ScottClosed F₁ → ScottClosed F₂ → S ⊆ F₁ ∪ F₂ → S ⊆ F₁ ∨ S ⊆ F₂

/-- Principal lower sets are Scott-closed. -/
theorem scottClosed_Iic (x : α) : ScottClosed (Iic x) := ⟨IsLowerSet.Iic x, fun _ hd _ _ _ ha ↦
  ha.2 fun _ h ↦ hd h⟩

/-- The closed sets of `scottTop` are the Scott-closed sets. -/
theorem isClosed_scottTop_iff {S : Set α} : IsClosed[scottTop α] S ↔ ScottClosed S := by
  rw [scottTop_eq]
  let : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  exact Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed

/-- Irreducibility in `scottTop` is irreducibility with respect to Scott-closed sets. -/
theorem isIrreducible_scottTop_iff {S : Set α} :
    @IsIrreducible α (scottTop α) S ↔ OrdIrred S := by
  let : TopologicalSpace α := scottTop α
  unfold IsIrreducible OrdIrred
  rw [isPreirreducible_iff_isClosed_union_isClosed]
  simp only [isClosed_scottTop_iff]

/-- The closure of a point in `scottTop` is its principal lower set. -/
theorem closure_singleton_scottTop (x : α) : closure[scottTop α] {x} = Iic x := by
  rw [scottTop_eq]
  let : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  exact Topology.IsScott.closure_singleton

/-- If every Scott-closed irreducible set is principal, the Scott space is sober. -/
theorem isSoberSpace_of_forall (h : ∀ F : Set α, ScottClosed F → OrdIrred F → ∃ x, F = Iic x) :
    @IsSoberSpace α (scottTop α) := by
  intro F hF hirr
  rw [isClosed_scottTop_iff] at hF
  rw [isIrreducible_scottTop_iff] at hirr
  obtain ⟨x, rfl⟩ := h F hF hirr
  refine ⟨x, closure_singleton_scottTop x, fun y hy ↦ ?_⟩
  have hy : Iic y = Iic x := (closure_singleton_scottTop y).symm.trans hy
  have h1 : y ∈ Iic x := hy ▸ (mem_Iic.2 le_rfl : y ∈ Iic y)
  have h2 : x ∈ Iic y := hy.symm ▸ (mem_Iic.2 le_rfl : x ∈ Iic x)
  exact le_antisymm h1 h2

/-- A Scott-closed irreducible set without a greatest element shows non-sobriety. -/
theorem not_isSoberSpace_of {F : Set α} (hF : ScottClosed F) (hirr : OrdIrred F)
    (hng : ∀ x ∈ F, ∃ y ∈ F, ¬ y ≤ x) : ¬ @IsSoberSpace α (scottTop α) := by
  intro hs
  obtain ⟨x, hx, -⟩ := hs F (isClosed_scottTop_iff.mpr hF) (isIrreducible_scottTop_iff.mpr hirr)
  rw [closure_singleton_scottTop] at hx
  obtain ⟨y, hy, hyx⟩ := hng x (hx ▸ (mem_Iic.2 le_rfl : x ∈ Iic x))
  exact hyx (mem_Iic.1 (hx.symm ▸ hy : y ∈ Iic x))

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
