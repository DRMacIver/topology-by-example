/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Base
import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Weight

/-!
# Weight of the space of marked compact sets

A Vietoris basis is indexed by finite subfamilies of a basis of the underlying space.
We bound the weight of countable powers using embeddings into cubes, and get the reverse
bound by embedding the space as constant marks on singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function
open TopologyByExample.OpenProblems.Solutions.TbeOp3216
open scoped Cardinal

private theorem infinite_weight (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    ℵ₀ ≤ topWeight X := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  let f : X → Set B := fun x ↦ {U | x ∈ U.val}
  have hf : Injective f := by
    intro x y h
    by_contra hne
    obtain ⟨U, hU, hx, hu⟩ := hB.exists_subset_of_mem_open
      (mem_compl_singleton_iff.mpr hne) isClosed_singleton.isOpen_compl
    have hm : (⟨U, hU⟩ : B) ∈ f x := hx
    rw [h] at hm
    exact (hu hm) rfl
  rw [← he]
  by_contra! hlt
  have : Finite B := Cardinal.lt_aleph0_iff_finite.mp hlt
  exact (Cardinal.aleph0_le_mk X).not_gt
    (Cardinal.lt_aleph0_iff_finite.mpr (Finite.of_injective f hf))

private theorem weight_le_of_embedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : topWeight X ≤ topWeight Y := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight Y
  exact (topWeight_le_of_isTopologicalBasis (hf.isInducing.isTopologicalBasis hB)).trans
    (Cardinal.mk_image_le.trans_eq he)

private theorem finite_subfamilies {X : Type} (B : Set X) [Infinite B] :
    #({u : Set X | u.Finite ∧ u.Nonempty ∧ u ⊆ B}) ≤ #B := by
  let A := {u : Set X | u.Finite ∧ u.Nonempty ∧ u ⊆ B}
  let f : A → Finset B := fun u ↦ (u.property.1.preimage Subtype.val_injective.injOn).toFinset
  have hf : Injective f := by
    intro u v h
    apply Subtype.ext
    ext x
    by_cases hx : x ∈ B
    · have he : (⟨x, hx⟩ : B) ∈ f u ↔ (⟨x, hx⟩ : B) ∈ f v := by rw [h]
      simpa only [f, Set.Finite.mem_toFinset, mem_preimage] using he
    · exact iff_of_false (fun hu ↦ hx (u.property.2.2 hu)) (fun hv ↦ hx (v.property.2.2 hv))
  exact (Cardinal.mk_le_of_injective hf).trans_eq (Cardinal.mk_finset_of_infinite B)

private theorem weight_nonemptyCompacts (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    topWeight (NonemptyCompacts X) ≤ topWeight X := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  have : Infinite B := Cardinal.aleph0_le_mk_iff.mp ((infinite_weight X).trans_eq he.symm)
  exact (topWeight_le_of_isTopologicalBasis hB.nonemptyCompacts).trans
    (Cardinal.mk_image_le.trans ((finite_subfamilies B).trans_eq he))

private theorem weight_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hX : topWeight X ≤ κ) (hY : topWeight Y ≤ κ) :
    topWeight (X × Y) ≤ κ := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  obtain ⟨C, hC, he'⟩ := exists_isTopologicalBasis_mk_eq_topWeight Y
  refine (topWeight_le_of_isTopologicalBasis (hB.prod hC)).trans
    (Cardinal.mk_image2_le.trans ?_)
  rw [he, he']
  exact (mul_le_mul' hX hY).trans_eq (Cardinal.mul_eq_self hκ)

private theorem weight_power (I : Type) [Countable I] {X : Type} [TopologicalSpace X]
    [T35Space X] {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hX : topWeight X ≤ κ) :
    topWeight (I → X) ≤ κ := by
  obtain ⟨J, e, hJ, he⟩ := exists_isEmbedding_pi_unitInterval hκ hX
  have hi : IsEmbedding (fun f : I → X ↦ fun i ↦ e (f i)) :=
    IsEmbedding.piMap (f := fun _ : I ↦ e) fun _ ↦ he
  have hc : (I → J → unitInterval) ≃ₜ (I × J → unitInterval) := Homeomorph.piCurry.symm
  refine (weight_le_of_embedding (hc.isEmbedding.comp hi)).trans
    (topWeight_pi_unitInterval_le hκ ?_)
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  exact (mul_le_mul' ((Cardinal.mk_le_aleph0_iff.mpr inferInstance).trans hκ) hJ).trans_eq
    (Cardinal.mul_eq_self hκ)

/-- Marking a finite family of compacta preserves the weight of an infinite compact
Hausdorff space. -/
theorem topWeight_obj (D X : Type) [Finite D] [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Infinite X] : topWeight (Obj D X) = topWeight X := by
  apply le_antisymm
  · have hκ := infinite_weight X
    exact (weight_le_of_embedding IsEmbedding.subtypeVal).trans
      (weight_prod hκ (weight_power D hκ (weight_nonemptyCompacts X))
        (weight_power ℕ hκ le_rfl))
  · let f : X → Obj D X := fun x ↦ ⟨(fun _ ↦ {x}, fun _ ↦ x), fun _ _ ↦ by simp⟩
    have hf : Continuous f := Continuous.subtype_mk
      ((continuous_pi fun _ ↦ NonemptyCompacts.continuous_singleton).prodMk
        (continuous_pi fun _ ↦ continuous_id)) _
    have hi : Injective f := fun _ _ h ↦ congrArg (fun z : Obj D X ↦ z.val.2 0) h
    exact weight_le_of_embedding (hf.isClosedEmbedding hi).isEmbedding

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
