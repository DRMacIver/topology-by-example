/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Spaces.CrossedColumns
public import TopologyByExample.Spaces.CrossedColumnsTrace
public import TopologyByExample.Theorems.WellFilteredScott

/-!
# Attaching crossed columns to a topological space

Adjoin the columns as a disjoint set. Require every neighbourhood of an original
point to contain the top of the corresponding root column.
The original space is closed, with open dense complement the crossed columns.
To extend a given open set, use only the descendants of its corresponding roots.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace CrossedColumns

variable {R : Type*}

open Label

/-- The subexpressions of a label, including the label itself. -/
def Label.ancestors : Label R → Set (Label R)
  | root i => {root i}
  | branch p a f => insert (branch p a f) p.ancestors
  | crossing p q => insert (crossing p q) (p.ancestors ∪ q.ancestors)

/-- Every label has only finitely many ancestors. -/
theorem Label.finite_ancestors (p : Label R) : p.ancestors.Finite := by
  induction p with
  | root i => exact finite_singleton _
  | branch p a f hp => exact hp.insert _
  | crossing p q hp hq => exact (hp.union hq).insert _

/-- Each label is an ancestor of itself. -/
theorem Label.self_mem_ancestors (p : Label R) : p ∈ p.ancestors := by
  cases p with
  | root i => exact rfl
  | branch p a f | crossing p q => exact Or.inl rfl

private theorem ancestors_mono {p q : Label R} (h : p.Parent q) :
    p.ancestors ⊆ q.ancestors := by
  cases q with
  | root i => exact False.elim h
  | branch q a f => exact h ▸ subset_insert _ _
  | crossing q r =>
    rcases h with rfl | rfl
    · exact subset_union_left.trans (subset_insert _ _)
    · exact subset_union_right.trans (subset_insert _ _)

/-- The union of the column and every column descending from it. -/
def cone (p : Label R) : Set (CrossedColumns R) := {z | p ∈ z.label.ancestors}

/-- Cones are Scott-open, since membership depends only on the column. -/
theorem isOpen_cone (p : Label R) : IsOpen (cone p) := by
  apply isOpen_of_columns
  · rintro x y (⟨e, _⟩ | ⟨_, h, _⟩) hx
    · exact show p ∈ y.label.ancestors from e ▸ (show p ∈ x.label.ancestors from hx)
    · exact ancestors_mono h hx
  · rintro q s ⟨b, hb⟩ h
    exact ⟨b, hb, h⟩

end CrossedColumns

/-- A space with crossed columns attached to it at their root tops. -/
inductive CrossedExtension (X : Type*)
  | base (x : X)
  | col (z : CrossedColumns X)

namespace CrossedExtension

open CrossedColumns

variable {X : Type*} [TopologicalSpace X]

instance : Nonempty (CrossedExtension X) := ⟨col (Classical.arbitrary _)⟩

instance : TopologicalSpace (CrossedExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ IsOpen (col ⁻¹' U) ∧
    ∀ x, base x ∈ U → col (anchor x) ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, h.2.1.inter k.2.1,
    fun x hx ↦ ⟨h.2.2 x hx.1, k.2.2 x hx.2⟩⟩
  isOpen_sUnion F h := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).2.1
    · rintro x ⟨U, hu, hx⟩
      exact ⟨U, hu, (h U hu).2.2 x hx⟩

/-- An open set together with every column descending from one of its roots. -/
def expand (U : Set X) : Set (CrossedExtension X) :=
  {p | match p with
  | base x => x ∈ U
  | col z => ∃ x ∈ U, z ∈ cone (.root (some x))}

/-- An open set has an open expansion. -/
theorem open_expand {U : Set X} (h : IsOpen U) : IsOpen (expand U) := by
  refine ⟨h, ?_, fun x hx ↦ ⟨x, hx, rfl⟩⟩
  change IsOpen {z | ∃ x ∈ U, z ∈ cone (.root (some x))}
  convert isOpen_biUnion (s := U) (fun x _ ↦ isOpen_cone (.root (some x))) using 1
  ext z
  simp only [mem_ofPred_eq, mem_iUnion, exists_prop]

omit [TopologicalSpace X] in
/-- Only roots from the given set occur in its expansion. -/
theorem anchor_mem_expand {x : X} {U : Set X} : col (anchor x) ∈ expand U ↔ x ∈ U := by
  constructor
  · rintro ⟨y, hy, h⟩
    change Label.root (some y) = Label.root (some x) at h
    exact Option.some.inj (Label.root.inj h) ▸ hy
  exact fun h ↦ ⟨x, h, rfl⟩

/-- Open sets of the columns remain open after attachment. -/
theorem open_col {V : Set (CrossedColumns X)} (h : IsOpen V) : IsOpen (col '' V) := by
  have hb : base ⁻¹' (col '' V) = ∅ := by
    ext x
    simp only [mem_preimage, mem_image, reduceCtorEq, and_false, exists_false, mem_empty_iff_false]
  have hc : col ⁻¹' (col '' V) = V := preimage_image_eq _ (fun _ _ ↦ col.inj)
  refine ⟨hb.symm ▸ isOpen_empty, hc.symm ▸ h, ?_⟩
  rintro _ ⟨_, _, h⟩
  cases h

/-- The columns embed as an open subspace. -/
theorem columns : IsOpenEmbedding (col : CrossedColumns X → CrossedExtension X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ ↦ col.inj⟩, image_univ (f := col) ▸ open_col isOpen_univ⟩
  refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
  rw [isOpen_induced_iff]
  exact ⟨fun h ↦ ⟨col '' S, open_col h, preimage_image_eq _ (fun _ _ ↦ col.inj)⟩, by
    rintro ⟨U, h, rfl⟩
    exact h.2.1⟩

/-- The original space embeds as a closed subspace. -/
theorem original : IsClosedEmbedding (base : X → CrossedExtension X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ ↦ base.inj⟩, isOpen_compl_iff.mp ?_⟩
  · refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
    rw [isOpen_induced_iff]
    exact ⟨fun h ↦ ⟨expand S, open_expand h, rfl⟩, by rintro ⟨U, h, rfl⟩; exact h.1⟩
  have e : (range (base : X → CrossedExtension X))ᶜ = range col := by
    ext x
    cases x <;> simp
  rw [e]
  exact columns.isOpen_range

/-- Every nonempty open meets the columns. -/
theorem hits_col {U : Set (CrossedExtension X)} (ho : IsOpen U) (hne : U.Nonempty) :
    (col ⁻¹' U).Nonempty := by
  obtain ⟨x | z, hx⟩ := hne
  · exact ⟨_, ho.2.2 x hx⟩
  · exact ⟨_, hx⟩

instance : PreirreducibleSpace (CrossedExtension X) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  obtain ⟨z, hz⟩ := nonempty_preirreducible_inter hu.2.1 hv.2.1
    (hits_col hu hU) (hits_col hv hV)
  exact ⟨col z, hz⟩

/-- The open subspace of columns witnesses failure of the Baire property. -/
theorem not_baire : ¬BaireSpace (CrossedExtension X) :=
  fun _ ↦ CrossedColumns.not_baireSpace (columns (X := X)).baireSpace

end CrossedExtension

end TopologyByExample
