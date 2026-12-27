/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductPacking

/-!
# Closed test spaces inside a weak product

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I J : Type} {X : I → Type} {Q : Set I}
variable (a d : ∀ i, X i) (hq : Q.Finite) (e : ↥(Qᶜ) ≃ J)

open Classical in
/-- Recover the mask by reading the non-base coordinates. -/
def decode (x : Space a) : Mask J :=
  ⟨fun j ↦ decide ((e.symm j).val ∈ supp x), by
    have hi : Function.Injective (Subtype.val ∘ e.symm) :=
      Subtype.val_injective.comp e.symm.injective
    exact ((supp_finite x).preimage hi.injOn).subset fun _ h ↦
      of_decide_eq_true (Bool.eq_true_of_not_eq_false h)⟩

theorem decode_active (x : Space a) (i : ↥(Qᶜ)) :
    (decode a e x).val (e i) = true ↔ i.val ∈ supp x := by
  simp [decode]

theorem pack_range :
    range (pack a d e hq) = ⋂ i ∈ Qᶜ, {x : Space a | x.val i = d i ∨ x.val i = a i} := by
  refine Set.ext fun x ↦ ⟨?_, ?_⟩
  · rintro ⟨z, rfl⟩
    refine mem_iInter₂.mpr fun i hi ↦ ?_
    simp only [mem_ofPred_eq, pack_out a d hq e z (show i ∉ Q from hi), bit]
    split <;> simp
  intro hx
  refine ⟨(project Q x, decode a e x), Subtype.ext ?_⟩
  funext i
  by_cases hi : i ∈ Q
  · exact pack_in a d hq e _ hi
  rw [pack_out a d hq e _ hi]
  simp only [bit]
  split
  next h =>
    exact ((mem_iInter₂.mp hx i hi).resolve_right ((decode_active a e x ⟨i, hi⟩).mp h)).symm
  next h =>
    exact (not_not.mp (show ¬ x.val i ≠ a i from mt (decode_active a e x ⟨i, hi⟩).mpr h)).symm

variable [∀ i, TopologicalSpace (X i)] [∀ i, T1Space (X i)]

theorem closed_pack (hd : ∀ i, d i ≠ a i) :
    IsClosedEmbedding (pack a d e hq) := by
  refine ⟨pack_embedding a d hq e hd, ?_⟩
  rw [pack_range]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ ?_
  exact ((isClosed_singleton (x := d i)).preimage (continuous_coord i)).union
    ((isClosed_singleton (x := a i)).preimage (continuous_coord i))

end TopologyByExample.WeakProduct
