/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MADLabelled
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Basic

/-!
# The topology of van Douwen's countable space

For each member of the labelled maximal almost-disjoint family, every subset
together with the assigned limit is declared closed. Their complements
generate the topology on the actual carrier of natural numbers. The family
members converge along their cofinite filters, so adjoining their assigned
limits produces compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanDouwen

open MADSlicing

/-- The countable carrier equipped below with the topology of a labelled family. -/
def Space (_d : LabelledFamily) := ℕ

/-- Complements of subsets of family members with their assigned limit adjoined. -/
def subbasis (d : LabelledFamily) : Set (Set (Space d)) :=
  {U | ∃ A ∈ d.family, ∃ B ⊆ A, U = (insert (d.label A) B)ᶜ}

instance (d : LabelledFamily) : TopologicalSpace (Space d) := generateFrom (subbasis d)

/-- Every prescribed subset with its assigned limit is closed. -/
theorem isClosed_insert_label (d : LabelledFamily) {A B : Set ℕ}
    (hA : A ∈ d.family) (hB : B ⊆ A) :
    IsClosed (insert (d.label A) B : Set (Space d)) := by
  apply isOpen_compl_iff.mp
  exact isOpen_generateFrom_of_mem ⟨A, hA, B, hB, rfl⟩

/-- Surjectivity of the labels makes every singleton closed. -/
instance (d : LabelledFamily) : T1Space (Space d) := by
  constructor
  intro x
  obtain ⟨A, hA, hL⟩ := d.label_surjective x
  convert isClosed_insert_label d hA (empty_subset A) using 1
  ext y
  rw [hL]
  exact ⟨Or.inl, fun h ↦ h.elim id False.elim⟩

/-- Each family member converges cofinally to its assigned limit. -/
theorem tendsto_member (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    Tendsto (fun x : A ↦ (x.val : Space d)) cofinite
      (@nhds (Space d) inferInstance (d.label A)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro U ⟨C, hC, B, hB, rfl⟩ hx
  have hAC : A ≠ C := by
    intro h
    subst C
    exact hx (mem_insert _ _)
  have hfin : (A ∩ insert (d.label C) B).Finite := by
    apply ((d.maximal.finite_inter hA hC hAC).union (finite_singleton (d.label C))).subset
    rintro x ⟨hxA, hx⟩
    rcases hx with rfl | hx
    · exact Or.inr rfl
    · exact Or.inl ⟨hxA, hB hx⟩
  apply mem_cofinite.mpr
  apply (hfin.preimage Subtype.val_injective.injOn).subset
  intro x hx
  exact ⟨x.property, by simpa only [mem_compl_iff, mem_preimage, not_not] using hx⟩

/-- A family member with its assigned limit adjoined is compact. -/
theorem isCompact_insert_label (d : LabelledFamily) {A : Set ℕ} (hA : A ∈ d.family) :
    IsCompact (insert (d.label A) A : Set (Space d)) := by
  have h := @Tendsto.isCompact_insert_range_of_cofinite (Space d) A inferInstance
    (fun x : A ↦ x.val) (d.label A) (tendsto_member d hA)
  convert h using 1
  ext x
  constructor
  · rintro (hx | hx)
    · exact Or.inl hx
    · exact Or.inr ⟨⟨x, hx⟩, rfl⟩
  · rintro (hx | ⟨y, rfl⟩)
    · exact Or.inl hx
    · exact Or.inr y.property

/-- The union of finitely many whole family members and their labels. -/
def hull (d : LabelledFamily) (F : Set (Set ℕ)) : Set (Space d) :=
  ⋃ A ∈ F, insert (d.label A) A

/-- A finite family hull is compact. -/
theorem isCompact_hull (d : LabelledFamily) {F : Set (Set ℕ)}
    (hF : F.Finite) (hFA : F ⊆ d.family) : IsCompact (hull d F) :=
  hF.isCompact_biUnion (fun _ hA ↦ isCompact_insert_label d (hFA hA))

/-- Enlarging the finite family enlarges its hull. -/
theorem hull_mono (d : LabelledFamily) {F G : Set (Set ℕ)} (hFG : F ⊆ G) :
    hull d F ⊆ hull d G := by
  rintro x hx
  obtain ⟨A, hA, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨A, hFG hA, hx⟩

/-- The complement of each nonempty open set lies in a finite family hull. -/
theorem exists_finite_hull_of_isOpen (d : LabelledFamily) {U : Set (Space d)}
    (hU : IsOpen U) {x : Space d} (hx : x ∈ U) :
    ∃ F : Set (Set ℕ), F.Finite ∧ F ⊆ d.family ∧ Uᶜ ⊆ hull d F := by
  induction hU with
  | basic U hU =>
    obtain ⟨A, hA, B, hB, rfl⟩ := hU
    refine ⟨{A}, finite_singleton _, singleton_subset_iff.mpr hA, ?_⟩
    intro y hy
    apply mem_iUnion₂.mpr
    refine ⟨A, mem_singleton A, ?_⟩
    exact insert_subset_insert hB (not_not.mp hy)
  | univ => exact ⟨∅, finite_empty, empty_subset _, by simp⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨F, hF, hFA, hUF⟩ := ihU hx.1
    obtain ⟨G, hG, hGA, hVG⟩ := ihV hx.2
    refine ⟨F ∪ G, hF.union hG, union_subset hFA hGA, ?_⟩
    intro y hy
    rcases not_and_or.mp hy with hy | hy
    · exact hull_mono d subset_union_left (hUF hy)
    · exact hull_mono d subset_union_right (hVG hy)
  | sUnion S _ ih =>
    obtain ⟨V, hV, hxV⟩ := hx
    obtain ⟨F, hF, hFA, hVF⟩ := ih V hV hxV
    exact ⟨F, hF, hFA, fun y hy ↦ hVF (fun hyV ↦ hy ⟨V, hV, hyV⟩)⟩

end TopologyByExample.VanDouwen
