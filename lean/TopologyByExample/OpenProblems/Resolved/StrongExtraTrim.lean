/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.StrongExtraBlocks

/-!
# Making a subfamily disjoint by removing small sets

Suppose more than `κ` sets have pairwise intersections of size less
than `κ`. For regular `κ`, take the first `κ` sets and remove from each
its intersections with the earlier sets.

For singular strong limit `κ`, apply the block construction to the
intersection sizes. Remove intersections with all earlier blocks and
also with all other members of the same block. Each of these blocks
costs less than `κ` points because both its size and its bound on
intersection sizes are less than `κ`. There are fewer than `cf κ`
blocks to consider at each stage.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Order Cardinal
open TopologyByExample.OpenProblems.Resolved.Subuniform

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {κ : Cardinal.{0}} {I X : Type}

private theorem cofinal_bounds (hs : κ.IsSingular) :
    ∃ m : Idx κ → Cardinal.{0}, (∀ i, m i < κ) ∧ (∀ i, κ.ord.cof ≤ m i) ∧
      ∀ μ < κ, ∃ i, μ ≤ m i := by
  obtain ⟨r, hr⟩ := exists_rank (X := κ.ord.ToType) hs.aleph0_le (mk_ord_toType κ).le
  let A (i : Idx κ) := {x | r x ≤ i}
  refine ⟨fun i ↦ max κ.ord.cof #(A i), fun i ↦ max_lt hs.cof_ord_lt (hr i),
    fun i ↦ le_max_left _ _, fun μ hμ ↦ ?_⟩
  by_contra! h
  have hlt : #(⋃ i, A i) < κ :=
    (mk_iUnion_le A).trans_lt (mul_lt_of_lt hs.aleph0_le (mk_idx.trans_lt hs.cof_ord_lt)
      ((ciSup_le' fun i ↦ (le_max_right _ _).trans (h i).le).trans_lt hμ))
  have he : (⋃ i, A i) = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨r x, le_refl (r x)⟩
  rw [he, mk_univ, mk_ord_toType] at hlt
  exact hlt.false

private theorem singular_trim (hs : κ.IsSingular)
    (hp : ∀ μ, ℵ₀ ≤ μ → μ < κ → 2 ^ μ < κ)
    (hI : κ < #I) (D : I → Set X)
    (hd : ∀ i j, i ≠ j → #(D i ∩ D j : Set X) < κ) :
    ∃ (Y : Type) (F : Y → Set X), #Y = κ ∧ (∀ y, ∃ a, #(D a \ F y : Set X) < κ) ∧
      Pairwise (fun y z ↦ Disjoint (F y) (F z)) := by
  classical
  obtain ⟨m, hm, hc, hreach⟩ := cofinal_bounds hs
  have hex (a b : I) : ∃ i, a ≠ b → #(D a ∩ D b : Set X) ≤ m i := by
    by_cases hab : a = b
    · obtain ⟨i, _⟩ := hreach _ hs.pos
      exact ⟨i, fun h ↦ (h hab).elim⟩
    obtain ⟨i, hi⟩ := hreach _ (hd a b hab)
    exact ⟨i, fun _ ↦ hi⟩
  choose c hcol using hex
  obtain ⟨B, b, hlarge, hsmall, hb, hbound⟩ := blocks hs hp hI c m hm hc
  let Y := ⋃ i, B i
  have hy : #Y = κ := by
    apply le_antisymm
    · exact (mk_iUnion_le _).trans (mul_le_of_le hs.aleph0_le
        (mk_idx.trans_lt hs.cof_ord_lt).le (ciSup_le' fun i ↦ (hsmall i).le))
    · by_contra! h
      obtain ⟨i, hi⟩ := hreach _ h
      exact (hi.trans_lt (hlarge i)).not_ge (mk_le_mk_of_subset (subset_iUnion B i))
  choose level hlevel using fun y : Y ↦ mem_iUnion.mp y.property
  let R (y : Y) (i : Idx κ) := ⋃ a ∈ B i \ {y.val}, D a ∩ D y.val
  let F (y : Y) := D y.val \ ⋃ i ∈ Iic (level y), R y i
  have cost (y : Y) (i : Idx κ) (hi : i ≤ level y) : #(R y i) < κ := by
    refine (mk_biUnion_le _ _).trans_lt (mul_lt_of_lt hs.aleph0_le
      ((mk_le_mk_of_subset sdiff_subset).trans_lt (hsmall i)) ((ciSup_le' ?_).trans_lt (hb i)))
    intro a
    exact (hcol _ _ a.property.2).trans
      (hbound i _ hi _ a.property.1 _ (hlevel y) a.property.2)
  have sep (y z : Y) (hne : y ≠ z) (hle : level y ≤ level z) : Disjoint (F y) (F z) := by
    refine disjoint_left.mpr fun x hx hz ↦ hz.2 (mem_iUnion₂.mpr ⟨level y, hle, ?_⟩)
    exact mem_iUnion₂.mpr ⟨y.val, ⟨hlevel y, Subtype.val_injective.ne hne⟩, hx.1, hz.1⟩
  refine ⟨Y, F, hy, fun y ↦ ⟨y.val, ?_⟩, fun y z hne ↦ ?_⟩
  · apply lt_of_le_of_lt _ (mk_biUnion_lt hs.aleph0_le
      (mk_Iic_idx hs.aleph0_le (level y)) (cost y))
    exact mk_le_mk_of_subset fun x hx ↦ Classical.byContradiction fun h ↦ hx.2 ⟨hx.1, h⟩
  · rcases le_total (level y) (level z) with h | h
    · exact sep y z hne h
    · exact (sep z y hne.symm h).symm

/-- From more than `κ` sets with pairwise intersections of size less than
`κ`, extract `κ` disjoint refinements, losing fewer than `κ` points each.
This holds for regular cardinals and for singular strong limits. -/
public theorem trim (hk : ℵ₀ ≤ κ)
    (hp : κ.IsSingular → ∀ μ, ℵ₀ ≤ μ → μ < κ → 2 ^ μ < κ)
    (hI : κ < #I) (D : I → Set X)
    (hd : ∀ i j, i ≠ j → #(D i ∩ D j : Set X) < κ) :
    ∃ (Y : Type) (F : Y → Set X), #Y = κ ∧ (∀ y, ∃ a, #(D a \ F y : Set X) < κ) ∧
      Pairwise (fun y z ↦ Disjoint (F y) (F z)) := by
  classical
  rcases isRegular_or_isSingular hk with hr | hs
  · have he : #(Idx κ) = κ := mk_idx.trans hr.cof_ord
    obtain ⟨e⟩ := (le_def _ _).mp (he.trans_lt hI).le
    let F (y : Idx κ) := D (e y) \ ⋃ z ∈ Iio y, D (e z)
    have sep (y z : Idx κ) (hlt : y < z) : Disjoint (F y) (F z) :=
      disjoint_left.mpr fun _ hx hz ↦ hz.2 (mem_iUnion₂.mpr ⟨y, hlt, hx.1⟩)
    refine ⟨Idx κ, F, he, fun y ↦ ⟨e y, ?_⟩, fun y z hne ↦ ?_⟩
    · have hsmall : #(⋃ z ∈ Iio y, D (e z) ∩ D (e y)) < κ :=
        mk_biUnion_lt hk (mk_Iio_idx y) fun z hz ↦ hd _ _ (e.injective.ne (ne_of_lt hz))
      refine (mk_le_mk_of_subset ?_).trans_lt hsmall
      intro x hx
      have hx' : x ∈ ⋃ z ∈ Iio y, D (e z) := Classical.byContradiction fun h ↦ hx.2 ⟨hx.1, h⟩
      obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion₂.mpr ⟨z, hz, hxz, hx.1⟩
    · rcases lt_or_gt_of_ne hne with h | h
      · exact sep y z h
      · exact (sep z y h).symm
  · exact singular_trim hs (hp hs) hI D hd

end TopologyByExample.OpenProblems.Resolved.StrongExtra
