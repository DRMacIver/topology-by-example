/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.PairCover
import TopologyByExample.Theorems.ProjectiveTree.MapCones
import TopologyByExample.Theorems.ProjectiveTree.Clopen

/-!
# A Lindelöf criterion off the diagonal

An off-diagonal set in the square is Lindelöf if and only if
countably many bits separate its pairs. With connected colours,
every product across a clopen cut satisfies this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree

variable {Y : Type} {D : Data Y} [TopologicalSpace Y] [SecondCountableTopology Y]

variable {A : Set (D.Space × D.Space)} (ht : ReflectsPairs D.tree)

include ht

/-- A countable family of distinguishing coordinates suffices. -/
theorem separated_at_countably_many {I : Set OmegaOne} (hi : I.Countable)
    (h : ∀ x y, (x, y) ∈ A → ∃ i ∈ I, D.code x i ≠ D.code y i) : IsLindelof A := by
  have := hi.to_subtype
  let U (i : I) := {p ∈ A | D.code p.1 i.val ≠ D.code p.2 i.val}
  have he : A = ⋃ i, U i := by
    refine subset_antisymm ?_ (iUnion_subset fun _ ↦ sep_subset _ _)
    rintro ⟨x,y⟩ hm
    obtain ⟨i,hi',hne⟩ := h x y hm
    exact mem_iUnion.mpr ⟨⟨i,hi'⟩,hm,hne⟩
  exact he.symm ▸ isLindelof_iUnion (f := U) (fun i ↦
    separated_at_bit ht i.val (fun _ _ hp ↦ hp.2))

/-- The converse holds off the diagonal. -/
theorem lindelof_iff (hd : ∀ x y, (x, y) ∈ A → x ≠ y) :
    IsLindelof A ↔ ∃ I : Set OmegaOne, I.Countable ∧
      ∀ x y, (x, y) ∈ A → ∃ i ∈ I, D.code x i ≠ D.code y i := by
  refine ⟨fun h ↦ ?_,fun ⟨_,hi,h⟩ ↦ separated_at_countably_many ht hi h⟩
  let U (i : OmegaOne) := {p : D.Space × D.Space | D.code p.1 i ≠ D.code p.2 i}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_apply i).comp (D.continuous_code.comp continuous_fst))
      ((continuous_apply i).comp (D.continuous_code.comp continuous_snd))
  have hs : A ⊆ ⋃ i, U i := by
    rintro ⟨x,y⟩ hm
    exact mem_iUnion.mpr (Function.ne_iff.mp (D.code_injective.ne (hd x y hm)))
  obtain ⟨I,hi,hh⟩ := h.elim_countable_subcover U ho hs
  refine ⟨I,hi,fun _ _ hm ↦ ?_⟩
  obtain ⟨i,hi',hp⟩ := mem_iUnion₂.mp (hh hm)
  exact ⟨i,hi',hp⟩

/-- Every subset of a Lindelöf off-diagonal set is Lindelöf. -/
theorem hereditary_off_diagonal (hd : ∀ x y, (x, y) ∈ A → x ≠ y)
    (ha : IsLindelof A) {B : Set (D.Space × D.Space)} (hb : B ⊆ A) : IsLindelof B := by
  obtain ⟨I,hi,hh⟩ := (lindelof_iff ht hd).mp ha
  exact separated_at_countably_many ht hi (fun _ _ hm ↦ hh _ _ (hb hm))

/-- With connected colours every product across a clopen cut is
hereditarily Lindelöf. -/
theorem clopen_cut [PreconnectedSpace Y] {C : Set D.Space} (hc : IsClopen C)
    (hs : A ⊆ C ×ˢ Cᶜ) : IsLindelof A := by
  obtain ⟨a,ha⟩ := D.presentation.clopen_on_cones hc
  let H := {p ∈ A | a ≤ D.tree.height p.1 ∧ a ≤ D.tree.height p.2}
  have hH : IsLindelof H := by
    refine separated_at_countably_many ht (OmegaOne.countable_Iio a) ?_
    rintro x y ⟨hm,hx,hy⟩
    obtain ⟨s,he,hp⟩ := D.tree.initial x a hx
    by_contra! h
    have hy' := Data.common_prefix (D := D) (y := y) hp (he.trans_le hy)
      (fun i hi ↦ h i (hi.trans_eq he))
    obtain ⟨V,hv,hV⟩ := ha s he.ge
    have hv' := hv.eq_univ ⟨_,(hV x hp).mp (hs hm).1⟩
    exact (hs hm).2 ((hV y hy').mpr (hv'.symm.subset (mem_univ _)))
  have hL : IsLindelof (A \ H) := by
    refine countable_lines (L := {x | D.tree.height x ≤ a})
      ((SouslinDowker.ofBinary D.tree).countable_below a) ?_
    rintro x y ⟨hm,hn⟩
    by_cases h : D.tree.height x ≤ a
    · exact Or.inl h
    exact Or.inr (show D.tree.height y ≤ a from
      le_of_not_gt fun h' ↦ hn ⟨hm,le_of_not_ge h,h'.le⟩)
  rw [show A = H ∪ (A \ H) from by
    ext x
    exact ⟨fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨h,hn⟩,fun h ↦ h.elim (·.1) (·.1)⟩]
  exact hH.union hL

end TopologyByExample.ProjectiveFree
