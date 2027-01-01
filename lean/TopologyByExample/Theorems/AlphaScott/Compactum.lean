/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Spectral

/-!
# Realising a compact space as the maximal points

A compact space with separating clopen tests embeds into the space of
ideals of their finite observations. Compactness makes every observation
ideal consistent with at least one point. Separation makes the resulting
embedded points maximal in the specialisation order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.Alpha.SpectralModel

open Record

variable {X : Type*} {T : OmegaOne → Set X} {I : Model T} {x y : X}

/-- Membership in the test sets distinguishes points. -/
def Separates (T : OmegaOne → Set X) : Prop :=
  ∀ x y : X, (∀ i, x ∈ T i ↔ y ∈ T i) → x = y

/-- All finite observations of the given point form an ideal. -/
def encode (T : OmegaOne → Set X) (x : X) : Model T where
  carrier := {a | x ∈ a.cell}
  lower' := fun _ _ h hx ↦ cell_anti h hx
  nonempty' := ⟨read T x ⊥, mem_read T x _⟩
  directed' a ha b hb := by
    obtain ⟨s, hs, ht, -⟩ := Scope.join a.scope b.scope
    have hm := mem_read T x s
    exact ⟨_, hm, le_of_mem ha hm hs, le_of_mem hb hm ht⟩

/-- An observation belongs to the ideal of a point exactly when it is compatible. -/
theorem mem_encode {a : Record T} : a ∈ encode T x ↔ x ∈ a.cell := Iff.rfl

/-- The ideal of a point contains all its readings. -/
theorem read_mem (T : OmegaOne → Set X) (x : X) (s : Scope) :
    read T x s ∈ encode T x := mem_read T x s

/-- Comparable point ideals represent the same point. -/
theorem eq_of_encode_le (hs : Separates T) (h : encode T x ≤ encode T y) : x = y := by
  refine hs x y fun i ↦ ?_
  obtain ⟨s, hi⟩ := Scope.visible i
  exact ((mem_encode.mp (h (read_mem T x s))) i hi).symm

/-- Distinct points have distinct ideals. -/
theorem encode_injective (hs : Separates T) : Injective (encode T) :=
  fun _ _ he ↦ eq_of_encode_le hs he.le

variable [TopologicalSpace X]

/-- Each observation defines a clopen block. -/
theorem cell_clopen (hc : ∀ i, IsClopen (T i)) (a : Record T) : IsClopen a.cell := by
  obtain ⟨x, hx⟩ := a.realized
  let S (i : OmegaOne) := {y | y ∈ T i ↔ x ∈ T i}
  have he : a.cell = ⋂ i ∈ a.scope.labels, S i := by
    rw [hx]
    ext y
    simp only [mem_iInter₂, block, S, mem_ofPred_eq]
  rw [he]
  apply a.scope.finite.isClopen_biInter
  intro i _
  by_cases h : x ∈ T i
  · have e : S i = T i := Set.ext fun y ↦ by simp [S, h]
    exact e.symm ▸ hc i
  have e : S i = (T i)ᶜ := Set.ext fun y ↦ by simp [S, h]
  exact e.symm ▸ (hc i).compl

/-- The inverse image of each basic open set is clopen. -/
theorem continuous_encode (hc : ∀ i, IsClopen (T i)) : Continuous (encode T) := by
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨a, ha, h⟩ := hu (encode T x) hx
  exact ⟨a.cell, fun z hz ↦ h (show encode T z ∈ cone a from hz),
    (cell_clopen hc a).isOpen, ha⟩

omit [TopologicalSpace X] in
/-- The blocks in any ideal form a downward directed family. -/
theorem directed_cells (I : Model T) : Directed (· ⊇ ·) (fun a : I ↦ a.val.cell) := by
  intro a b
  obtain ⟨c, h, ha, hb⟩ := I.directed a.val a.property b.val b.property
  exact ⟨⟨c, h⟩, cell_anti ha, cell_anti hb⟩

variable [CompactSpace X]

/-- Every ideal is contained in one coming from a point. -/
theorem exists_extension (hc : ∀ i, IsClopen (T i)) (I : Model T) :
    ∃ x, I ≤ encode T x := by
  have : Nonempty I := I.nonempty.to_subtype
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
    (directed_cells I) (fun a ↦ a.val.cell_nonempty)
    (fun a ↦ (cell_clopen hc a.val).isClosed.isCompact)
    (fun a ↦ (cell_clopen hc a.val).isClosed)
  exact ⟨x, fun a ha ↦ mem_iInter.mp hx ⟨a, ha⟩⟩

/-- The image is precisely the set of maximal elements. -/
theorem mem_range_iff_isMax (hc : ∀ i, IsClopen (T i)) (hs : Separates T) :
    I ∈ range (encode T) ↔ IsMax I := by
  constructor
  · rintro ⟨x, rfl⟩ J h
    obtain ⟨y, hy⟩ := exists_extension hc J
    exact (eq_of_encode_le hs (h.trans hy)).symm ▸ hy
  intro h
  obtain ⟨x, hx⟩ := exists_extension hc I
  exact ⟨x, le_antisymm (h hx) hx⟩

/-- A compact space with a separating family of clopens indexed by ω₁
embeds into the space of ideals of its finite observations. -/
theorem embedding (hc : ∀ i, IsClopen (T i)) (hs : Separates T) :
    IsEmbedding (encode T) := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    ((continuous_encode hc).tendsto x).le_comap (fun U hu ↦ ?_), encode_injective hs⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  let A := encode T x
  have : Nonempty A := A.nonempty.to_subtype
  have hcover : Vᶜ ⊆ ⋃ a : A, (a.val.cell)ᶜ := by
    intro y hy
    by_contra hn
    have h : A ≤ encode T y := fun a ha ↦ mem_encode.mpr (by_contra fun ne ↦
      hn (mem_iUnion.mpr ⟨⟨a, ha⟩, ne⟩))
    exact hy (eq_of_encode_le hs h ▸ hx)
  obtain ⟨a, ha⟩ := ho.isClosed_compl.isCompact.elim_directed_cover
    (fun b : A ↦ (b.val.cell)ᶜ) (fun b ↦ (cell_clopen hc b.val).isClosed.isOpen_compl)
    hcover (fun b c ↦ by
      obtain ⟨d, hb, hc⟩ := directed_cells A b c
      exact ⟨d, compl_subset_compl.mpr hb, compl_subset_compl.mpr hc⟩)
  exact mem_comap.mpr ⟨cone a.val, (isOpen_cone _).mem_nhds a.property,
    fun _ hy ↦ hv ((compl_subset_compl.mp ha) hy)⟩

end TopologyByExample.Alpha.SpectralModel
