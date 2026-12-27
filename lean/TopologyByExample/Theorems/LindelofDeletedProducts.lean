/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.LindelofSums
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Deleted squares of products and sums

Separate the two coordinates of a pair according to a factor
on which they disagree. This gives two Lindelöf pieces in a
product and four in a sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.LindelofDeletedSquare

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The deleted squares of the summands together with one mixed product
determine the sum. -/
theorem sum_iff : LindelofDeletedSquare (X ⊕ Y) ↔
    LindelofDeletedSquare X ∧ LindelofDeletedSquare Y ∧ LindelofSpace (X × Y) := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr, (LindelofSquare.sum_iff.mp h.square).2.2⟩, ?_⟩
  rintro ⟨hx, hy, hxy⟩
  let l : X → X ⊕ Y := Sum.inl
  let r : Y → X ⊕ Y := Sum.inr
  have hl : Continuous l := continuous_inl
  have hr : Continuous r := continuous_inr
  have he : (diagonal (X ⊕ Y))ᶜ =
      (Prod.map l l '' (diagonal X)ᶜ ∪ Prod.map r r '' (diagonal Y)ᶜ) ∪
      (range (Prod.map l r) ∪ range ((Prod.map r l) ∘ Prod.swap)) := by
    refine Subset.antisymm ?_ ?_
    · rintro ⟨x | y, x' | y'⟩ hn
      · exact .inl (.inl ⟨(x, x'), fun h ↦ hn (congrArg l h), rfl⟩)
      · exact .inr (.inl ⟨(x, y'), rfl⟩)
      · exact .inr (.inr ⟨(x', y), rfl⟩)
      · exact .inl (.inr ⟨(y, y'), fun h ↦ hn (congrArg r h), rfl⟩)
    · rintro _ ((⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩) | (⟨p, rfl⟩ | ⟨p, rfl⟩)) hm
      · exact hp (Sum.inl.inj hm)
      · exact hp (Sum.inr.inj hm)
      · exact Sum.inl_ne_inr hm
      · exact Sum.inr_ne_inl hm
  rw [LindelofDeletedSquare, he]
  exact ((IsLindelof.image hx (hl.prodMap hl)).union
    (IsLindelof.image hy (hr.prodMap hr))).union
      ((isLindelof_range (hl.prodMap hr)).union
        (isLindelof_range ((hr.prodMap hl).comp continuous_swap)))

/-- One productive summand suffices for the mixed product. -/
theorem sum (h : LindelofDeletedSquare X) (k : LindelofDeletedSquare Y)
    (hp : ProductivelyLindelof X) : LindelofDeletedSquare (X ⊕ Y) := by
  have := k.lindelof
  exact sum_iff.mpr ⟨h, k, hp.prod_lindelof⟩

/-- Reflection to a factor when the other has a closed point. -/
theorem of_prod [HasClosedPoint Y] (h : LindelofDeletedSquare (X × Y)) :
    LindelofDeletedSquare X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  have he : range (fun x : X ↦ (x, y)) = Prod.snd ⁻¹' {y} := by
    ext z
    exact ⟨by rintro ⟨x, rfl⟩; exact rfl, fun h ↦ ⟨z.1, Prod.ext rfl (Eq.symm h)⟩⟩
  exact h.of_closedEmbedding ⟨isEmbedding_prodMkLeft y, he ▸ hy.preimage continuous_snd⟩

private theorem part (h : LindelofDeletedSquare X) (hp : ProductivelyLindelof Y) :
    IsLindelof {p : (X × Y) × (X × Y) | p.1.1 ≠ p.2.1} := by
  let S := (diagonal X)ᶜ
  have : LindelofSpace S := isLindelof_iff_lindelofSpace.mp h
  have : LindelofSpace ((Y × Y) × S) := (hp.prod hp).prod_lindelof
  let f := fun p : (Y × Y) × S ↦ ((p.2.val.1, p.1.1), (p.2.val.2, p.1.2))
  have he : range f = {p : (X × Y) × (X × Y) | p.1.1 ≠ p.2.1} := by
    refine Subset.antisymm (range_subset_iff.mpr fun a ↦ a.2.property) fun p hp ↦ ?_
    exact ⟨((p.1.2, p.2.2), ⟨(p.1.1, p.2.1), hp⟩), rfl⟩
  rw [← he]
  exact isLindelof_range (show Continuous f by unfold f; fun_prop)

/-- Two productive factors with Lindelöf deleted squares have a product
with Lindelöf deleted square. -/
theorem prod (h : LindelofDeletedSquare X) (k : LindelofDeletedSquare Y)
    (hp : ProductivelyLindelof X) (kp : ProductivelyLindelof Y) :
    LindelofDeletedSquare (X × Y) := by
  let f := Prod.map (@Prod.swap Y X) (@Prod.swap Y X)
  have he : (diagonal (X × Y))ᶜ = {p : (X × Y) × (X × Y) | p.1.1 ≠ p.2.1} ∪
      f '' {p : (Y × X) × (Y × X) | p.1.1 ≠ p.2.1} := by
    refine Subset.antisymm (fun p hn ↦ ?_) ?_
    · by_cases he : p.1.1 = p.2.1
      · exact .inr ⟨(p.1.swap, p.2.swap), fun h ↦ hn (Prod.ext he h), rfl⟩
      exact .inl he
    · rintro p (hp | ⟨q, hq, rfl⟩) hm
      · exact hp (congrArg Prod.fst hm)
      exact hq (congrArg Prod.snd hm)
  rw [LindelofDeletedSquare, he]
  exact (part h kp).union ((part k hp).image (continuous_swap.prodMap continuous_swap))

end TopologyByExample.LindelofDeletedSquare
