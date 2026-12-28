/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LargePrivateExtension
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Small diagonals in large private extensions

A set of at most continuum many leaves is closed, so any family of
aleph-one off-diagonal pairs each involving a leaf stays off the
diagonal on taking closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.LargePrivateExtension

open Space

universe u

variable {X : Type u} [TopologicalSpace X]

/-- At most continuum many leaves together form a closed set. -/
theorem closed_small_leaves {A : Set (Space X)} (ha : ∀ x, root x ∉ A)
    (hs : #A ≤ 𝔠) : IsClosed A := by
  refine closed_leaves ha fun x ↦ ?_
  let f (d : leaf x ⁻¹' A) : A := ⟨leaf x d, d.property⟩
  have hf : Injective f := fun _ _ h ↦ Subtype.ext (leaf.inj (congrArg Subtype.val h)).2
  have hl := lift_mk_le_lift_mk_of_injective hf
  rw [lift_uzero] at hl
  exact lift_le_continuum.mp (hl.trans hs)

private theorem touching_leaves :
    SmallDiagonal.On ((diagonal (Space X))ᶜ \ (range root ×ˢ range root)) := by
  intro S hs hu
  have hb : #((ℵ₁ : Cardinal.{u}).ord.ToType) ≤ #S := by
    rw [mk_ord_toType, aleph_one_le_iff]
    exact lt_of_not_ge fun he ↦ hu (le_aleph0_iff_set_countable.mp he)
  obtain ⟨f⟩ := hb
  let g := Subtype.val ∘ f
  have hi : Injective g := Subtype.val_injective.comp f.injective
  let T := range g
  have hc : #T = ℵ₁ := (mk_range_eq g hi).trans (mk_ord_toType _)
  have ht : T ⊆ S := range_subset_iff.mpr fun i ↦ (f i).property
  refine ⟨T, ht, fun hn ↦ aleph0_lt_aleph_one.not_ge (hc ▸ hn.le_aleph0), ?_⟩
  let A := (Prod.fst '' T ∪ Prod.snd '' T) \ range root
  have hm : #T ≤ 𝔠 := hc.le.trans aleph_one_le_continuum
  have hA : IsClosed A := by
    apply closed_small_leaves (A := A) (fun x h ↦ h.2 (mem_range_self x))
    refine (mk_le_mk_of_subset sdiff_subset).trans ((mk_union_le _ _).trans ?_)
    exact (add_le_add (mk_image_le.trans hm) (mk_image_le.trans hm)).trans_eq
      (add_eq_self aleph0_le_continuum)
  rintro ⟨p, q⟩ hp he
  obtain rfl : p = q := he
  cases p with
  | root x =>
    have hx : root x ∈ Aᶜ := fun hh ↦ hh.2 (mem_range_self x)
    obtain ⟨z, ⟨hz, hz'⟩, hzt⟩ := mem_closure_iff.mp hp _
      (hA.isOpen_compl.prod hA.isOpen_compl) ⟨hx, hx⟩
    exact (hs (ht hzt)).2 ⟨by_contra fun hn ↦ hz ⟨.inl (mem_image_of_mem _ hzt), hn⟩,
      by_contra fun hn ↦ hz' ⟨.inr (mem_image_of_mem _ hzt), hn⟩⟩
  | leaf x d =>
    obtain ⟨z, ⟨hz, hz'⟩, hzt⟩ := mem_closure_iff.mp hp _
      ((open_leaf x d).prod (open_leaf x d)) ⟨rfl, rfl⟩
    exact (hs (ht hzt)).1 (Eq.trans hz (Eq.symm hz'))

/-- The small diagonal condition is preserved and reflected. -/
theorem smallDiagonal_iff : SmallDiagonal (Space X) ↔ SmallDiagonal X := by
  refine ⟨SmallDiagonal.of_injective embedding.continuous embedding.injective, fun h ↦ ?_⟩
  apply SmallDiagonal.iff_on.mpr
  refine (((SmallDiagonal.iff_on.mp h).image embedding).union touching_leaves).mono ?_
  intro p hp
  by_cases he : p ∈ range root ×ˢ range root
  · obtain ⟨x, hx⟩ := he.1
    obtain ⟨y, hy⟩ := he.2
    exact .inl ⟨(x, y), fun h ↦ hp (hx.symm.trans ((congrArg root h).trans hy)), Prod.ext hx hy⟩
  exact .inr ⟨hp, he⟩

end TopologyByExample.LargePrivateExtension
