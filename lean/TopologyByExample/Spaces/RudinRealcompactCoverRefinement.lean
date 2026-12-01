/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinRealcompactCoverBounds
public import TopologyByExample.Theorems.OrdinalOpenRefinement

/-!
# Local refinements of open covers in the unrestricted Rudin space

Countable-cofinality suprema give disjoint strips. Otherwise the suprema define
a point of the unrestricted space, and a cover neighbourhood gives a good
coordinate cone. All other coordinate patterns have strictly lower rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

variable {ι : Type*} (cover : ι → Set Space)

/-- A cell is good when it is contained in a member of the given cover. -/
def CoverGood (U : Set Space) : Prop := ∃ i, U ⊆ cover i

/-- The local refinement structure with coordinate-supremum ranks. -/
abbrev CoverRefinement (U : Set Space) :=
  OrdinalOpenRefinement.LocalRefinement (CoverGood cover) upperOrdinal U

/-- Countable-cofinality suprema give disjoint strips of strictly smaller rank. -/
theorem nonempty_coverRefinement_of_countable {U : Set Space} (hU : IsOpen U)
    (hne : U.Nonempty) (k : ℕ) (hcof : (ordinal (upper U k)).cof ≤ ℵ₀) :
    Nonempty (CoverRefinement cover U) := by
  classical
  have heq : (ordinal (upper U k)).cof = ℵ₀ :=
    hcof.antisymm (aleph0_le_cof_upper hne k)
  obtain ⟨a, ha, hcofinal⟩ := RudinDowker.exists_nat_cofinal_of_cof_eq_aleph0 heq
  let b : ℕ → Coordinate k := fun n ↦ coordinate k (a n) ((ha n).le.trans (ordinal_le _))
  have hb (n : ℕ) : b n < upper U k := by
    apply ordinal_lt_ordinal.1
    simpa only [b, ordinal_coordinate] using ha n
  have hcover (x : U) : ∃ n, x.val.coord k ≤ b n := by
    have hxlt : ordinal (x.val.coord k) < ordinal (upper U k) := by
      apply lt_of_le_of_ne (ordinal_le_ordinal.2 (coord_le_upper x.property k))
      intro hxeq
      have hc := x.val.cofinalities k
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
  let V : U → Set Space := fun x ↦ U ∩ strip (index x)
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (hstripOpen _)
    mem := fun x ↦ ⟨x.property, hxstrip x⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    by_cases he : index x = index y
    · exact Or.inl (congrArg (fun n ↦ U ∩ strip n) he)
    · exact Or.inr ((hdisj he).mono inter_subset_right inter_subset_right)
  · intro x _
    have hbound : upper (V x) k ≤ b (index x) := upper_le_of_forall (fun _ hy ↦ hy.2.1)
    refine ⟨k, ?_⟩
    simpa only [ordinal_upper] using ordinal_lt_ordinal.2 (hbound.trans_lt (hb _))

/-- Uncountable-cofinality suprema define a covered endpoint; its cone is good,
and every other pattern has a smaller coordinate rank. -/
theorem nonempty_coverRefinement_of_uncountable
    (hcover : ∀ x : Space, ∃ i, x ∈ cover i) (hopen : ∀ i, IsOpen (cover i))
    {U : Set Space} (hU : IsOpen U) (ht : ∀ k, ℵ₀ < (ordinal (upper U k)).cof) :
    Nonempty (CoverRefinement cover U) := by
  classical
  let t : Space := ⟨upper U, ht⟩
  obtain ⟨i, hi⟩ := hcover t
  obtain ⟨f, htf, hcone⟩ := exists_box_self_subset (hopen i) hi
  let V : U → Set Space := fun x ↦ U ∩ coordinatePattern f x.val
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (isOpen_coordinatePattern f x.val)
    mem := fun x ↦ ⟨x.property, mem_coordinatePattern f x.val⟩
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
      refine ⟨i, fun y hy ↦ hcone ?_⟩
      intro k
      refine ⟨?_, coord_le_upper hy.1 k⟩
      exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hy.2 k).1 h))
    obtain ⟨k, hk⟩ := hsome
    have hbound : upper (V x) k ≤ f k := upper_le_of_forall (fun _ hy ↦ (hy.2 k).2 hk)
    refine ⟨k, ?_⟩
    simpa only [t, ordinal_upper] using ordinal_lt_ordinal.2 (hbound.trans_lt (htf k).1)

/-- Every open cell has a local cover refinement with progress on each bad piece. -/
theorem nonempty_coverRefinement
    (hcover : ∀ x : Space, ∃ i, x ∈ cover i) (hopen : ∀ i, IsOpen (cover i))
    {U : Set Space} (hU : IsOpen U) : Nonempty (CoverRefinement cover U) := by
  classical
  by_cases hne : U.Nonempty
  · by_cases hcount : ∃ k, (ordinal (upper U k)).cof ≤ ℵ₀
    · obtain ⟨k, hk⟩ := hcount
      exact nonempty_coverRefinement_of_countable cover hU hne k hk
    · push Not at hcount
      exact nonempty_coverRefinement_of_uncountable cover hcover hopen hU hcount
  · refine ⟨{
      cell := fun _ ↦ ∅
      isOpen := fun _ ↦ isOpen_empty
      mem := fun x ↦ False.elim (hne ⟨x.val, x.property⟩)
      subset := fun _ ↦ empty_subset _
      eq_or_disjoint := fun _ _ ↦ Or.inl rfl
      progress := fun x _ ↦ False.elim (hne ⟨x.val, x.property⟩) }⟩

/-- The ordinal-refinement data attached to an arbitrary open cover. -/
def coverData (hcover : ∀ x : Space, ∃ i, x ∈ cover i) (hopen : ∀ i, IsOpen (cover i)) :
    OrdinalOpenRefinement.Data Space where
  Good := CoverGood cover
  rank := upperOrdinal
  rank_mono h k := by simpa only [ordinal_upper] using ordinal_le_ordinal.2 (upper_mono h k)
  refine U hU := Classical.choice (nonempty_coverRefinement cover hcover hopen hU)

end TopologyByExample.RudinRealcompactification
