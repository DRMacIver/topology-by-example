/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCellBounds

/-!
# Local disjoint refinements for Rudin's space

An open cell can be partitioned into open pieces so that every piece still
meeting two members of a discrete family has a strictly smaller coordinate
supremum. A countable-cofinality coordinate gives successive cuts; if all
cofinalities are uncountable, the separation cone supplies the coordinate cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

variable {ι : Type*} (H : ι → Set Space)

/-- A set meets at most one member of the indexed family. -/
def GoodCell (U : Set Space) : Prop :=
  ∀ i j, (U ∩ H i).Nonempty → (U ∩ H j).Nonempty → i = j

/-- A disjoint open refinement of one open cell, selected by its points in the
union of the family. Bad pieces have smaller coordinate supremum. -/
structure CellRefinement (U : Set Space) where
  /-- The selected open piece for each point that needs covering. -/
  cell : ↥(U ∩ ⋃ i, H i) → Set Space
  /-- Each selected piece is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- It contains its selecting point. -/
  mem : ∀ x, x.val ∈ cell x
  /-- It refines the original cell. -/
  subset : ∀ x, cell x ⊆ U
  /-- Selected pieces form a partition. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)
  /-- A piece that still meets two members has strictly smaller coordinate supremum. -/
  progress : ∀ x, ¬GoodCell H (cell x) → ∃ k, upper (cell x) k < upper U k

/-- A cell already meeting at most one member needs no refinement. -/
def trivialCellRefinement {U : Set Space} (hU : IsOpen U) (hgood : GoodCell H U) :
    CellRefinement H U where
  cell _ := U
  isOpen _ := hU
  mem x := x.property.1
  subset _ := subset_rfl
  eq_or_disjoint _ _ := Or.inl rfl
  progress _ h := False.elim (h hgood)

/-- Below endpoints of uncountable cofinality, the cone's coordinate-cut patterns
supply the required local refinement. -/
theorem nonempty_cellRefinement_of_uncountable {U : Set Space} (hU : IsOpen U)
    (hH : IsDiscreteFamily H)
    (ht : ∀ k, ℵ₀ < (ordinal (upper U k)).cof) : Nonempty (CellRefinement H U) := by
  classical
  obtain ⟨f, hft, hcone⟩ := exists_discrete_family_cone H hH (upper U) ht
  let V : ↥(U ∩ ⋃ i, H i) → Set Space := fun x ↦ U ∩ coordinatePattern f x.val
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (isOpen_coordinatePattern f x.val)
    mem := fun x ↦ ⟨x.property.1, mem_coordinatePattern f x.val⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    rcases coordinatePattern_eq_or_disjoint f x.val y.val with he | hd
    · exact Or.inl (congrArg (U ∩ ·) he)
    · exact Or.inr (hd.mono inter_subset_right inter_subset_right)
  · intro x hbad
    have hsome : ∃ k, x.val.coord k ≤ f k := by
      by_contra! hnone
      apply hbad
      intro i j hi hj
      obtain ⟨y, hy, hyi⟩ := hi
      obtain ⟨z, hz, hzj⟩ := hj
      refine hcone i j y hyi z hzj (coord_le_upper hy.1) (coord_le_upper hz.1) ?_ ?_
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hy.2 k).1 h))
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hz.2 k).1 h))
    obtain ⟨k, hk⟩ := hsome
    refine ⟨k, (upper_le_of_forall (fun y hy ↦ (hy.2 k).2 hk)).trans_lt (hft k)⟩

/-- A countable family of clopen coordinate upper cuts produces disjoint open
strips, choosing the first cut that contains a point. -/
theorem nonempty_cellRefinement_of_countable {U : Set Space} (hU : IsOpen U)
    (hne : U.Nonempty) (k : ℕ) (hcof : (ordinal (upper U k)).cof ≤ ℵ₀) :
    Nonempty (CellRefinement H U) := by
  classical
  have heq : (ordinal (upper U k)).cof = ℵ₀ :=
    hcof.antisymm (aleph0_le_cof_upper hne k)
  obtain ⟨a, ha, hcofinal⟩ := exists_nat_cofinal_of_cof_eq_aleph0 heq
  let b : ℕ → Coordinate k := fun n ↦ coordinate k (a n) ((ha n).le.trans (ordinal_le _))
  have hb (n : ℕ) : b n < upper U k := by
    apply ordinal_lt_ordinal.1
    simpa only [b, ordinal_coordinate] using ha n
  have hcover (x : U) : ∃ n, x.val.coord k ≤ b n := by
    have hxlt : ordinal (x.val.coord k) < ordinal (upper U k) := by
      apply lt_of_le_of_ne (ordinal_le_ordinal.2 (coord_le_upper x.property k))
      intro hxeq
      have hc := uncountable_cofinality x.val k
      rw [hxeq, heq] at hc
      exact hc.false
    obtain ⟨n, hn⟩ := hcofinal _ hxlt
    exact ⟨n, ordinal_le_ordinal.1 (by simpa only [b, ordinal_coordinate] using hn)⟩
  let index (x : U) : ℕ := Nat.find (hcover x)
  let strip (n : ℕ) : Set Space :=
    {x | x.coord k ≤ b n} ∩ ⋂ m : {m : ℕ // m < n}, {x | x.coord k ≤ b m.val}ᶜ
  have hstripOpen (n : ℕ) : IsOpen (strip n) :=
    (isClopen_coordinate_le k (b n)).isOpen.inter (PSpace.isOpen_iInter _
      (fun m ↦ (isClopen_coordinate_le k (b m.val)).isClosed.isOpen_compl))
  have hxstrip (x : U) : x.val ∈ strip (index x) := by
    refine ⟨Nat.find_spec (hcover x), mem_iInter.2 ?_⟩
    intro m
    exact Nat.find_min (hcover x) m.property
  have hdisj {n m : ℕ} (hnm : n ≠ m) : Disjoint (strip n) (strip m) := by
    rw [disjoint_left]
    intro x hx hy
    rcases lt_or_gt_of_ne hnm with h | h
    · exact (mem_iInter.1 hy.2 ⟨n, h⟩) hx.1
    · exact (mem_iInter.1 hx.2 ⟨m, h⟩) hy.1
  let V : ↥(U ∩ ⋃ i, H i) → Set Space := fun x ↦ U ∩ strip (index ⟨x.val, x.property.1⟩)
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (hstripOpen _)
    mem := fun x ↦ ⟨x.property.1, hxstrip ⟨x.val, x.property.1⟩⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    by_cases he : index ⟨x.val, x.property.1⟩ = index ⟨y.val, y.property.1⟩
    · exact Or.inl (congrArg (fun n ↦ U ∩ strip n) he)
    · exact Or.inr ((hdisj he).mono inter_subset_right inter_subset_right)
  · intro x _
    have hbound : upper (V x) k ≤ b (index ⟨x.val, x.property.1⟩) :=
      upper_le_of_forall (fun _ hy ↦ hy.2.1)
    exact ⟨k, hbound.trans_lt (hb _)⟩

/-- Every open cell admits a disjoint open refinement with strict decrease of
coordinate suprema on the pieces that still meet two family members. -/
theorem nonempty_cellRefinement (hH : IsDiscreteFamily H) {U : Set Space} (hU : IsOpen U) :
    Nonempty (CellRefinement H U) := by
  classical
  by_cases hne : U.Nonempty
  · by_cases hcount : ∃ k, (ordinal (upper U k)).cof ≤ ℵ₀
    · obtain ⟨k, hk⟩ := hcount
      exact nonempty_cellRefinement_of_countable H hU hne k hk
    · push Not at hcount
      exact nonempty_cellRefinement_of_uncountable H hU hH hcount
  · have he : U = ∅ := not_nonempty_iff_eq_empty.1 hne
    refine ⟨trivialCellRefinement H hU ?_⟩
    intro i j hi _
    simp only [he, empty_inter, Set.not_nonempty_empty] at hi

end TopologyByExample.RudinDowker
