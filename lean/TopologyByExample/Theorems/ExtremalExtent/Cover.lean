/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Families
public import TopologyByExample.Theorems.ExtremalExtent.Refinement

/-!
# The hereditary Lindelöf degree and extent

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every open family has a subfamily with the same union whose
cardinality is bounded by the size of a cellular family times ℵ₀. -/
theorem cellular_cover (hp : ∀ O : Set X, IsOpen O → ParaLindelofSpace O)
    {I : Type u} (U : I → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ A : Set (Set X), (∀ W ∈ A, IsOpen W ∧ W.Nonempty) ∧ A.PairwiseDisjoint id ∧
      ∃ S : Set I, #S ≤ #A * ℵ₀ ∧ ⋃ i ∈ S, U i = ⋃ i, U i := by
  let O := ⋃ i, U i
  have hop : IsOpen O := isOpen_iUnion ho
  have := hp O hop
  let V (i : I) := (Subtype.val : O → X) ⁻¹' U i
  have hv : ⋃ i, V i = univ := eq_univ_of_forall fun x ↦
    by
      obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
      exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨B, hb, hd, S, hs, he⟩ := disjoint_subcover V
    (fun i ↦ (ho i).preimage continuous_subtypeVal) hv
  let f := (Subtype.val : O → X)
  let A := Set.image f '' B
  have ha : #A = #B := mk_image_eq Subtype.val_injective.image_injective
  refine ⟨A, ?_, ?_, S, by rw [ha]; exact hs, Subset.antisymm
    (iUnion₂_subset fun i _ ↦ subset_iUnion _ i) ?_⟩
  · rintro _ ⟨W, hw, rfl⟩
    exact ⟨hop.isOpenEmbedding_subtypeVal.isOpenMap _ (hb _ hw).1, (hb _ hw).2.image _⟩
  · rintro _ ⟨V, hV, rfl⟩ _ ⟨W, hW, rfl⟩ hn
    exact disjoint_image_of_injective Subtype.val_injective
      (hd hV hW fun h ↦ hn (h ▸ rfl))
  intro y hy
  have hh : (⟨y, hy⟩ : O) ∈ ⋃ i ∈ S, V i := by rw [he]; exact trivial
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hh
  exact mem_iUnion₂.mpr ⟨i, hi, hm⟩

/-- In the extremally disconnected case the size bound is witnessed
by a closed discrete set whenever the subcover is uncountable. -/
theorem extent_cover [T1Space X] [ExtremallyDisconnected X]
    (hp : ∀ O : Set X, IsOpen O → ParaLindelofSpace O)
    {I : Type u} (U : I → Set X) (ho : ∀ i, IsOpen (U i)) :
    ∃ S : Set I, (⋃ i ∈ S, U i = ⋃ i, U i) ∧
      (S.Countable ∨ ∃ E : Set X, IsClosed E ∧ IsDiscrete E ∧ #S ≤ #E) := by
  obtain ⟨A, ha, hd, S, hs, he⟩ := cellular_cover hp U ho
  refine ⟨S, he, ?_⟩
  by_cases hc : A.Countable
  · exact .inl (mk_le_aleph0_iff.mp
      (hs.trans (mul_le_of_le le_rfl (mk_le_aleph0_iff.mpr hc) le_rfl)))
  have hl : ℵ₀ ≤ #A := le_of_not_ge (fun h ↦ hc (mk_le_aleph0_iff.mp h))
  have hml (O) (h : IsOpen (O : Set X)) : MetaLindelofSpace O := by
    have := hp O h
    exact meta_of_para
  obtain ⟨E, _, hE, hD, hk, _⟩ := cellular hml A ha hd hc
  exact .inr ⟨E, hE, hD, (hs.trans (mul_le_of_le hl le_rfl hl)).trans_eq hk.symm⟩

/-- A cardinal bound on the size of subfamilies with the same union
bounds the size of every discrete subset. -/
theorem discrete_bound {κ : Cardinal.{u}}
    (h : ∀ {I : Type u} (U : I → Set X), (∀ i, IsOpen (U i)) →
      ∃ S : Set I, #S ≤ κ ∧ ⋃ i ∈ S, U i = ⋃ i, U i)
    {D : Set X} (hd : IsDiscrete D) : #D ≤ κ := by
  choose U ho hu using fun x : D ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ x.property
  obtain ⟨S, hs, he⟩ := h U ho
  have hm : S = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x.val ∈ U x ∩ D := by rw [hu]; exact rfl
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp
      (show x.val ∈ ⋃ i ∈ S, U i by rw [he]; exact mem_iUnion.mpr ⟨x, hx.1⟩)
    have he : x = i := Subtype.ext (show x.val ∈ ({i.val} : Set X) by
      rw [← hu i]; exact ⟨hm, x.property⟩)
    exact he.symm ▸ hi
  rwa [hm, mk_univ] at hs

end TopologyByExample.ExtremalExtent
