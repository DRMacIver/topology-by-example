/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Bridge
public import TopologyByExample.Theorems.OrderScottSobriety

/-!
# Order-theoretic sobriety for the catalogue's Scott topology

The definitions and Mathlib-Scott results live in `TopologyByExample.OrderScottSobriety`; this
file transfers them across `scottTop_eq` to the catalogue's `scottTop`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

variable {α : Type} [PartialOrder α]

/-- A Scott-closed set: a lower set closed under existing directed suprema. -/
abbrev ScottClosed (S : Set α) : Prop :=
  TopologyByExample.OrderScottSobriety.ScottClosed S

/-- Order-theoretic irreducibility with respect to Scott-closed sets. -/
abbrev OrdIrred (S : Set α) : Prop :=
  TopologyByExample.OrderScottSobriety.OrdIrred S

/-- Principal lower sets are Scott-closed. -/
theorem scottClosed_Iic (x : α) : ScottClosed (Iic x) :=
  TopologyByExample.OrderScottSobriety.scottClosed_Iic x

/-- The closed sets of `scottTop` are the Scott-closed sets. -/
theorem isClosed_scottTop_iff {S : Set α} : IsClosed[scottTop α] S ↔ ScottClosed S := by
  rw [scottTop_eq]
  exact TopologyByExample.OrderScottSobriety.isClosed_scott_iff

/-- Irreducibility in `scottTop` is irreducibility with respect to Scott-closed sets. -/
theorem isIrreducible_scottTop_iff {S : Set α} :
    @IsIrreducible α (scottTop α) S ↔ OrdIrred S := by
  rw [scottTop_eq]
  exact TopologyByExample.OrderScottSobriety.isIrreducible_scott_iff

/-- The closure of a point in `scottTop` is its principal lower set. -/
theorem closure_singleton_scottTop (x : α) : closure[scottTop α] {x} = Iic x := by
  rw [scottTop_eq]
  exact TopologyByExample.OrderScottSobriety.closure_singleton_scott x

/-- If every Scott-closed irreducible set is principal, the Scott space is sober. -/
theorem isSoberSpace_of_forall (h : ∀ F : Set α, ScottClosed F → OrdIrred F → ∃ x, F = Iic x) :
    @IsSoberSpace α (scottTop α) := by
  rw [scottTop_eq]
  exact TopologyByExample.OrderScottSobriety.isSoberSpace_scott_of_forall h

/-- A Scott-closed irreducible set without a greatest element shows non-sobriety. -/
theorem not_isSoberSpace_of {F : Set α} (hF : ScottClosed F) (hirr : OrdIrred F)
    (hng : ∀ x ∈ F, ∃ y ∈ F, ¬ y ≤ x) : ¬ @IsSoberSpace α (scottTop α) := by
  rw [scottTop_eq]
  exact TopologyByExample.OrderScottSobriety.not_isSoberSpace_scott_of hF hirr hng

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
