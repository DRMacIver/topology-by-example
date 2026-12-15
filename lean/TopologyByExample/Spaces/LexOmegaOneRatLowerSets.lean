/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Hom.Lex
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.HereditaryCovering
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous hereditarily separable space that is not hereditarily Lindelöf

Order `ω₁ × ℚ` lexicographically and declare the lower sets open. A homeomorphism of this
Alexandrov space is the same as an order automorphism.

* Every nonempty subset has a countable coinitial part: its points in the first block it meets.
  A coinitial subset of a set is dense in it, so the space is hereditarily separable.
* The open initial segments `Iio a` cover the space, and a countable family of them is bounded
  above since countable sets of countable ordinals are bounded; so the space is not Lindelöf.
* Given two points `x` and `y`, take `z` above both. The initial segment `Iio z` is a countable
  dense linear order without endpoints, hence isomorphic to `ℚ`, whose translations act
  transitively. An automorphism of `Iio z` moving `x` to `y`, extended by the identity on
  `Ici z`, is an automorphism of the whole order. So the space is homogeneous.

The homogeneity argument avoids ordinal arithmetic.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.LexOmegaOneRatLowerSets

/-- The countable ordinals times the rationals, ordered lexicographically. -/
def Space : Type := OmegaOne ×ₗ ℚ

instance : LinearOrder Space := inferInstanceAs (LinearOrder (OmegaOne ×ₗ ℚ))

instance : DenselyOrdered Space := inferInstanceAs (DenselyOrdered (OmegaOne ×ₗ ℚ))

instance : NoMaxOrder Space := inferInstanceAs (NoMaxOrder (OmegaOne ×ₗ ℚ))

instance : NoMinOrder Space := inferInstanceAs (NoMinOrder (OmegaOne ×ₗ ℚ))

/-- The lower sets are the open sets. -/
instance : TopologicalSpace Space := Topology.lowerSet Space

instance : Topology.IsLowerSet Space := ⟨rfl⟩

/-- The point with block `a` and rational coordinate `r`. -/
def pt (a : OmegaOne) (r : ℚ) : Space := toLex (a, r)

/-- The block of a point. -/
def block (w : Space) : OmegaOne := (ofLex (w : OmegaOne ×ₗ ℚ)).1

/-- The rational coordinate of a point. -/
def coord (w : Space) : ℚ := (ofLex (w : OmegaOne ×ₗ ℚ)).2

theorem pt_block_coord (w : Space) : pt (block w) (coord w) = w := rfl

theorem block_pt (a : OmegaOne) (r : ℚ) : block (pt a r) = a := rfl

theorem lt_iff {v w : Space} :
    v < w ↔ block v < block w ∨ block v = block w ∧ coord v < coord w :=
  Prod.Lex.lt_iff

theorem block_le_of_lt {v w : Space} (h : v < w) : block v ≤ block w := by
  rcases lt_iff.mp h with h | h
  · exact h.le
  · exact h.1.le

theorem lt_of_block_lt {v w : Space} (h : block v < block w) : v < w := lt_iff.mpr (Or.inl h)

theorem countable_Iio (z : Space) : (Iio z).Countable := by
  have : Countable (Iic (block z)) := (OmegaOne.countable_Iic (block z)).to_subtype
  refine (countable_range fun p : Iic (block z) × ℚ ↦ pt p.1.val p.2).mono fun w hw ↦ ?_
  exact ⟨(⟨block w, block_le_of_lt hw⟩, coord w), rfl⟩

/-- Every subset lies in the closure of a countable subset of it. -/
theorem exists_countable_coinitial (S : Set Space) :
    ∃ D ⊆ S, D.Countable ∧ ∀ s ∈ S, ∃ d ∈ D, d ≤ s := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, empty_subset _, countable_empty, fun s hs ↦ hs.elim⟩
  have hne' : (block '' S).Nonempty := hne.image _
  set a := WellFoundedLT.min (block '' S) hne'
  obtain ⟨c, hcS, hca⟩ : a ∈ block '' S := WellFounded.min_mem _ _ _
  refine ⟨S ∩ block ⁻¹' {a}, inter_subset_left, ?_, fun s hs ↦ ?_⟩
  · refine Set.Countable.mono (fun w hw ↦ ?_) (countable_range fun r : ℚ ↦ pt a r)
    refine ⟨coord w, ?_⟩
    rw [← (hw.2 : block w = a)]
    rfl
  · have hle : a ≤ block s := WellFoundedLT.min_le (mem_image_of_mem _ hs)
    rcases hle.eq_or_lt with h | h
    · exact ⟨s, ⟨hs, h.symm⟩, le_rfl⟩
    · exact ⟨c, ⟨hcS, hca⟩, (lt_of_block_lt (hca ▸ h)).le⟩

instance : HereditarilySeparableSpace Space :=
  hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ by
    obtain ⟨D, hDS, hD, hcof⟩ := exists_countable_coinitial S
    refine ⟨D, hDS, hD, fun s hs ↦ mem_closure_iff.mpr fun U hU hsU ↦ ?_⟩
    obtain ⟨d, hd, hds⟩ := hcof s hs
    exact ⟨d, (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hU) hds hsU, hd⟩

theorem exists_gt_of_countable {C : Set Space} (hC : C.Countable) : ∃ x, ∀ c ∈ C, c < x := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image block)
  obtain ⟨b', hb'⟩ := exists_gt b
  exact ⟨pt b' 0, fun c hc ↦ lt_of_block_lt ((hb (mem_image_of_mem _ hc)).trans_lt hb')⟩

theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace Space := by
  intro _
  obtain ⟨t, ht, heq⟩ := eq_open_union_countable (fun a : Space ↦ Iio a)
    fun _ ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr fun _ _ hba ha ↦ lt_of_le_of_lt hba ha
  obtain ⟨x, hx⟩ := exists_gt_of_countable ht
  obtain ⟨y, hy⟩ := exists_gt x
  have hmem : x ∈ ⋃ a ∈ t, Iio a := heq ▸ mem_iUnion.mpr ⟨y, hy⟩
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hmem
  exact lt_asymm (hx a ha) hxa

/-- An order automorphism of the space is a homeomorphism. -/
def toHomeomorph (e : Space ≃o Space) : Space ≃ₜ Space where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsLowerSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsLowerSet.monotone_iff_continuous.mp e.symm.monotone

instance (z : Space) : Countable (Iio z) := (countable_Iio z).to_subtype

instance (z : Space) : Nonempty (Iio z) := by
  obtain ⟨w, hw⟩ := exists_lt z
  exact ⟨⟨w, hw⟩⟩

instance (z : Space) : NoMaxOrder (Iio z) where
  exists_gt w := by
    obtain ⟨v, hwv, hvz⟩ := exists_between (show w.val < z from w.property)
    exact ⟨⟨v, hvz⟩, hwv⟩

instance (z : Space) : DenselyOrdered (Iio z) where
  dense v w h := by
    obtain ⟨u, hvu, huw⟩ := exists_between (show v.val < w.val from h)
    exact ⟨⟨u, huw.trans w.property⟩, hvu, huw⟩

/-- Below any point the order is that of the rationals, so its automorphisms act
transitively. -/
theorem exists_orderIso_Iio (z : Space) (x y : Iio z) : ∃ φ : Iio z ≃o Iio z, φ x = y := by
  obtain ⟨e⟩ : Nonempty (Iio z ≃o ℚ) := Order.iso_of_countable_dense (Iio z) ℚ
  refine ⟨(e.trans (OrderIso.addRight (e y - e x))).trans e.symm, ?_⟩
  simp

instance : TopologyByExample.HomogeneousSpace Space where
  out x y := by
    obtain ⟨z, hz⟩ := exists_gt_of_countable (C := {x, y}) (by simp)
    have hx : x < z := hz x (by simp)
    have hy : y < z := hz y (by simp)
    obtain ⟨φ, hφ⟩ := exists_orderIso_Iio z ⟨x, hx⟩ ⟨y, hy⟩
    let e : Space ≃o Space := ((OrderIso.sumLexIioIci z).symm.trans
      (OrderIso.sumLexCongr φ (OrderIso.refl _))).trans (OrderIso.sumLexIioIci z)
    refine ⟨toHomeomorph e, ?_⟩
    change e x = y
    simp only [e, OrderIso.trans_apply, OrderIso.sumLexIioIci_symm_apply_of_lt hx]
    simp [OrderIso.sumLexCongr, hφ, OrderIso.sumLexIioIci_apply_inl]

end TopologyByExample.LexOmegaOneRatLowerSets
