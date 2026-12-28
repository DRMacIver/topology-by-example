/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductGameCriteria

/-!
# Embedding arbitrary subspaces of countable-support products in W-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type}

variable (X) in
/-- The subgroup of tuples with countable support. -/
def countableGroup [∀ i, Group (X i)] : Subgroup (∀ i, X i) where
  carrier := {y | {i | y i ≠ 1}.Countable}
  one_mem' := countable_empty.mono fun _ hi ↦ (hi rfl).elim
  mul_mem' := by
    intro x y hx hy
    have hc : {i | x i ≠ 1}.Countable := hx
    have hd : {i | y i ≠ 1}.Countable := hy
    refine (hc.union hd).mono ?_
    intro i hi
    by_cases h : x i = 1
    · exact Or.inr fun he ↦ hi (show x i * y i = 1 by rw [h, one_mul]; exact he)
    exact Or.inl h
  inv_mem' := by
    intro x hx
    have hc : {i | x i ≠ 1}.Countable := hx
    refine hc.mono ?_
    intro i hi h
    exact hi (show (x i)⁻¹ = 1 by rw [show x i = 1 from h, inv_one])

namespace Games

variable [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem wGroup_of_countable_support {A : Set (∀ i, X i)}
    (hc : ∀ x : A, {i | x.val i ≠ b i}.Countable)
    (hw : ∀ i, EmbedsInWGroup (X i)) : EmbedsInWGroup A := by
  choose G t g w e he using fun i ↦ (hw i).out
  choose H ht using fun i ↦ (g i).out
  let u (i : I) := Homeomorph.mulLeft (e i (b i))⁻¹
  let f : A → ↥(countableGroup G) := fun x ↦ ⟨fun i ↦ u i (e i (x.val i)),
    (hc x).mono (by
      intro i hi h
      apply hi
      change (e i (b i))⁻¹ * e i (x.val i) = 1
      rw [show x.val i = b i from h, inv_mul_cancel])⟩
  have hm : IsEmbedding (Subtype.val ∘ f) :=
    (IsEmbedding.piMap (fun i ↦ (u i).isEmbedding.comp (he i))).comp IsEmbedding.subtypeVal
  have hs : WSpace ↥(countableGroup G) :=
    wSpace_of_countable_support (b := fun _ ↦ 1) (fun x ↦ x.property) w
  exact ⟨↥(countableGroup G), inferInstance, ⟨inferInstance, inferInstance⟩, hs, f,
    IsEmbedding.of_comp (IsInducing.subtypeVal.continuous_iff.mpr hm.continuous)
      continuous_subtypeVal hm⟩

end Games

end TopologyByExample.WeakProduct
