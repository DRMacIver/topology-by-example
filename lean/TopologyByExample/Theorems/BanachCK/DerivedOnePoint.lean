/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DerivedImages
public import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Derivatives of one-point compactifications

The point at infinity survives to the next Cantor–Bendixson derivative
exactly when the current derivative of the original space is noncompact.
In particular a final noncompact discrete layer determines the omitted
point intrinsically from the compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compactification only changes the derivatives at infinity. -/
theorem image_cbDerivedSetIter_coe (n : ℕ) :
    ((↑) : X → OnePoint X) '' cbDerivedSetIter n univ = cbDerivedSetIter n univ \ {∞} := by
  have he := preimage_cbDerivedSetIter_of_isOpenEmbedding
    (OnePoint.isOpenEmbedding_coe (X := X)) n univ
  rw [preimage_univ] at he
  rw [← he, image_preimage_eq_inter_range, ← OnePoint.compl_infty, sdiff_eq]

/-- The rank of infinity is detected by compactness of the preceding derivative. -/
theorem infty_mem_cbDerivedSetIter_succ_iff (n : ℕ) :
    (∞ : OnePoint X) ∈ cbDerivedSetIter (n + 1) univ ↔
      ¬ IsCompact (cbDerivedSetIter n (univ : Set X)) := by
  change ((∞ : OnePoint X) ∈ cbDerivedSetIter n univ ∧
    ∞ ∈ closure (cbDerivedSetIter n univ \ {∞})) ↔ _
  rw [← image_cbDerivedSetIter_coe]
  let D := cbDerivedSetIter n (univ : Set X)
  have hc : IsClosed D := isClosed_cbDerivedSetIter isClosed_univ n
  have hs : closure (((↑) : X → OnePoint X) '' D) ⊆ cbDerivedSetIter n univ := by
    apply closure_minimal _ (isClosed_cbDerivedSetIter isClosed_univ n)
    unfold D
    rw [image_cbDerivedSetIter_coe]
    exact sdiff_subset
  constructor
  · rintro ⟨-, h⟩ hk
    rw [(isClosed_image_coe.mpr ⟨hc, hk⟩).closure_eq] at h
    exact infty_notMem_image_coe h
  intro hk
  have h : (∞ : OnePoint X) ∈ closure ((↑) '' D) := by
    by_contra hn
    apply hk
    refine ((isClosed_image_coe (s := D)).mp ?_).2
    refine isClosed_of_closure_subset fun y hy ↦ ?_
    rw [show D = cbDerivedSetIter n (univ : Set X) from rfl, image_cbDerivedSetIter_coe]
    exact ⟨hs hy, fun he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩
  exact ⟨hs h, h⟩

/-- A last noncompact layer becomes a unique point one level higher. -/
theorem cbDerivedSetIter_onePoint_eq_singleton {n : ℕ}
    (hc : ¬ IsCompact (cbDerivedSetIter n (univ : Set X)))
    (he : cbDerivedSetIter (n + 1) (univ : Set X) = ∅) :
    cbDerivedSetIter (n + 1) (univ : Set (OnePoint X)) = {∞} := by
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr <|
    (infty_mem_cbDerivedSetIter_succ_iff _).mpr hc)
  have h := image_cbDerivedSetIter_coe (X := X) (n + 1)
  rw [he, image_empty] at h
  intro x hx
  by_contra hn
  exact (Set.eq_empty_iff_forall_notMem.mp h.symm) x ⟨hx, hn⟩

/-- A homeomorphism carries any unique point at a specified level to the unique
point at the same level of the target. -/
theorem homeomorph_eq_of_singleton_derived (e : X ≃ₜ Y) {n : ℕ}
    {x : X} {y : Y} (hx : cbDerivedSetIter n univ = {x}) (hy : cbDerivedSetIter n univ = {y}) :
    e x = y := by
  have h := mapsTo_cbDerivedSetIter e.continuous e.injective (mapsTo_univ e univ) n
  rw [hx, hy] at h
  exact h (mem_singleton _)

/-- One-point compactification reflects homeomorphism if infinity is uniquely marked
by a common finite Cantor–Bendixson level. -/
theorem nonempty_homeomorph_onePoint_iff_of_singleton_derived {n : ℕ}
    (hx : cbDerivedSetIter n (univ : Set (OnePoint X)) = {∞})
    (hy : cbDerivedSetIter n (univ : Set (OnePoint Y)) = {∞}) :
    Nonempty (OnePoint X ≃ₜ OnePoint Y) ↔ Nonempty (X ≃ₜ Y) := by
  refine ⟨fun ⟨e⟩ ↦ ?_, fun ⟨e⟩ ↦ ⟨e.onePointCongr⟩⟩
  have he := homeomorph_eq_of_singleton_derived e hx hy
  have h (x : OnePoint X) :
      x ∈ range ((↑) : X → OnePoint X) ↔ e x ∈ range ((↑) : Y → OnePoint Y) := by
    rw [← OnePoint.compl_infty, ← OnePoint.compl_infty, mem_compl_iff, mem_compl_iff,
      mem_singleton_iff, mem_singleton_iff, ← he, e.injective.eq_iff]
  let a := (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding.toHomeomorph
  let b := (OnePoint.isOpenEmbedding_coe (X := Y)).isEmbedding.toHomeomorph
  exact ⟨(a.trans (e.subtype h)).trans b.symm⟩

end TopologyByExample
