/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Spec

/-!
# Cardinal estimates for thinning

The bounds keep all closure constructions in the same universe. Ordinal indices
are taken in the well-orders `κ.ord.ToType`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X I : Type u} {κ δ : Cardinal.{u}}

namespace Size

/-- Union of two sets of size at most an infinite cardinal. -/
theorem union {s t : Set X} (hκ : ℵ₀ ≤ κ) (hs : #s ≤ κ) (ht : #t ≤ κ) :
    #(s ∪ t : Set X) ≤ κ :=
  (mk_union_le s t).trans (add_le_of_le hκ hs ht)

/-- Union over a small index type in the same universe. -/
theorem indexed {f : I → Set X} (hκ : ℵ₀ ≤ κ) (hi : #I ≤ κ) (hf : ∀ i, #(f i) ≤ κ) :
    #(⋃ i, f i) ≤ κ :=
  (mk_iUnion_le f).trans (mul_le_of_le hκ hi (ciSup_le' hf))

/-- Union over a finite index type, such as the coordinates. -/
theorem finite {J : Type} [Finite J] {f : J → Set X} (hκ : ℵ₀ ≤ κ)
    (hf : ∀ i, #(f i) ≤ κ) : #(⋃ i, f i) ≤ κ := by
  have h := mk_iUnion_le_lift f
  simp only [lift_uzero] at h
  exact h.trans (mul_le_of_le hκ ((lift_lt_aleph0.mpr (lt_aleph0_of_finite J)).le.trans hκ)
    (ciSup_le' hf))

/-- There are at most `κ` subsets of size below `δ` of a set of size at most
`κ` if `κ` is infinite and closed under powers below `δ`. -/
theorem smallSubsets {s : Set X} (hκ : ℵ₀ ≤ κ) (hδ : δ ≤ κ) (hp : κ ^< δ ≤ κ)
    (hs : #s ≤ κ) : #{t : Set X | t ⊆ s ∧ #t < δ} ≤ κ := by
  let A (i : δ.ord.ToType) :=
    range (fun f : i.toOrd.val.ToType → s ↦ range fun k ↦ (f k).val)
  have hA (i : δ.ord.ToType) : #(A i) ≤ κ := by
    refine mk_range_le.trans ?_
    rw [← power_def, mk_toType]
    exact (power_le_power_right hs).trans
      ((le_powerlt κ (lt_ord.mp i.toOrd.property)).trans hp)
  refine (mk_le_mk_of_subset ?_).trans (indexed hκ ((mk_ord_toType δ).le.trans hδ) hA)
  rintro t ⟨ht, hlt⟩
  let i : δ.ord.ToType := Ordinal.ToType.mk ⟨(#t).ord, ord_lt_ord.mpr hlt⟩
  have he : #i.toOrd.val.ToType = #t := by
    rw [mk_toType]
    simp only [i, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply, card_ord]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine mem_iUnion.mpr ⟨i, fun k ↦ ⟨(e k).val, ht (e k).property⟩, ?_⟩
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact (e k).property
  · intro hx
    obtain ⟨k, hk⟩ := e.surjective ⟨x, hx⟩
    exact ⟨k, congrArg Subtype.val hk⟩

/-- Short families of ordinals are strictly bounded at a regular cardinal. -/
theorem upper (hκ : κ.IsRegular) (hI : #I < κ) (f : I → κ.ord.ToType) :
    ∃ i, ∀ j, f j < i := by
  have h : ¬ IsCofinal (range f) := by
    intro hf
    have hle := (Order.cof_le hf).trans mk_range_le
    rw [Ordinal.cof_toType, hκ.cof_ord] at hle
    exact hI.not_ge hle
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp h
  exact ⟨i, fun j ↦ hi _ ⟨j, rfl⟩⟩

end Size

/-- An escape sequence of regular length gives a common escape for any
smaller family. -/
theorem Escape.common {E : X → X → Prop} {Y : Set X} (he : Escape E κ Y)
    (hκ : κ.IsRegular) {s : Set X} (hs : s ⊆ Y) (h : #s < κ) :
    ∃ x ∈ Y, ∀ y ∈ s, E x y := by
  obtain ⟨f, hf, htail⟩ := he
  choose stage hstage using fun y : s ↦ htail y.val (hs y.property)
  obtain ⟨i, hi⟩ := Size.upper hκ h stage
  exact ⟨f i, hf i, fun y hy ↦ hstage ⟨y, hy⟩ i (hi ⟨y, hy⟩).le⟩

end TopologyByExample.Forcing.Thinning
